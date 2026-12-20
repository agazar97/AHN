using Ahn8;
using Ahn8.Assembly;

internal static partial class Tests
{
    private static void StorageTests()
    {
        string path=Path.Combine(Path.GetTempPath(),"ahn8-storage-"+Guid.NewGuid().ToString("N")+".img");
        string invalid=path+".invalid";
        try
        {
            byte[] original=Enumerable.Range(0,1536).Select(i=>unchecked((byte)(i*11+19))).ToArray();
            File.WriteAllBytes(path,original);File.WriteAllBytes(invalid,[1,2,3]);
            using var c=new Computer();
            var d=c.Storage;var b=c.Bus;
            void W(int a,byte v)=>b.Write((ushort)(0xF500+a),v);
            byte R(int a)=>b.Read((ushort)(0xF500+a));
            void Tick(ulong n)=>d.AdvanceMicroseconds(n);
            void Lba(uint value){for(int i=0;i<4;i++)W(4+i,unchecked((byte)(value>>(8*i))));}
            void CheckError(StorageError fault,string label){Check(R(1)==(byte)(12|((d.Inspect().Status&2)))&&R(3)==(byte)fault,label);}
            W(0,2);Check(R(1)==1&&R(3)==0,"missing media failure deferred");Tick(1);CheckError(StorageError.NoMedia,"no image");
            W(0,0xFF);Tick(1);CheckError(StorageError.Unsupported,"invalid command precedence");
            d.Mount(path);Check(d.Inspect().Image!=null&&!d.Inspect().Writable&&R(8)==0,"RO mount uninitialized");
            try{d.Mount(invalid);throw new Exception("Invalid sector image accepted");}catch(ArgumentException){}
            Check(d.Inspect().Image==path,"invalid mount retains old image");
            W(0,2);Tick(1);CheckError(StorageError.NotInitialized,"READ needs INIT");
            W(2,0xFF);Check(R(2)==3,"reserved control bits masked");
            W(0,1);Check(R(1)==1&&R(8)==0,"INIT starts");
            Tick(9999);Check(R(1)==1,"INIT not early");W(0,3);Lba(99);
            Check(d.Inspect().Command==1&&d.Inspect().Lba==0,"busy command and LBA ignored");
            Tick(1);Check(R(1)==6&&R(8)==3&&d.Irq&&c.Pic.Raw==0x40,"INIT capacity + IRQ6");
            b.Write(0xF382,0x40);Check(c.Pic.Active==0x40&&c.Pic.Priority==6,"PIC source 6");
            W(1,4);Check(R(1)==2&&!d.Irq,"completion W1C");W(1,0xFF);Check(R(1)==2,"RO bits retained");
            Lba(1);b.Write(0xF600,0xA7);W(0,2);
            Check(R(1)==3&&b.Read(0xF600)==255&&b.Peek(0xF600)==255,"buffer busy reads FF");
            b.Write(0xF600,0x99);Check(d.InspectBuffer()[0]==0xA7,"busy buffer writes ignored");
            Tick(999);Check(d.Busy&&d.InspectBuffer()[0]==0xA7,"READ atomic before deadline");Tick(1);
            Check(d.InspectBuffer().SequenceEqual(original.Skip(512).Take(512))&&R(1)==6,"READ completes full sector");
            Lba(3);W(0,2);Tick(1);CheckError(StorageError.Range,"last LBA excluded");
            Check(d.InspectBuffer().SequenceEqual(original.Skip(512).Take(512)),"failed read preserves buffer");
            W(1,8);Check(R(1)==6&&R(3)==4,"W1C error leaves error code");W(1,4);
            Lba(0xFFFFFFFF);W(0,3);Tick(1);CheckError(StorageError.Range,"range before write permission");
            Lba(0);W(0,3);Tick(1);CheckError(StorageError.WriteProtected,"RO host image blocks write");
            Check(File.ReadAllBytes(path).SequenceEqual(original),"RO unchanged");
            d.Eject();d.Mount(path,true);W(0,1);Tick(10000);Lba(1);W(0,3);Tick(1);CheckError(StorageError.WriteProtected,"guest permission required");
            W(2,3);for(int i=0;i<512;i++)b.Write((ushort)(0xF600+i),unchecked((byte)(255-i)));
            byte[] expected=d.InspectBuffer();W(0,3);W(2,0);b.Write(0xF600,0x11);Tick(4999);
            Check(d.Busy&&d.InspectBuffer().SequenceEqual(expected),"write snapshot and delay");
            Tick(1);Check(R(1)==6&&!d.Irq,"IRQ control can change during write");
            W(2,3);Check(d.Irq,"enabling pending IRQ acknowledges no flags");
            d.Eject();byte[] persisted=File.ReadAllBytes(path);
            Check(persisted.AsSpan(512,512).SequenceEqual(expected)&&persisted.AsSpan(0,512).SequenceEqual(original.AsSpan(0,512))&&persisted.AsSpan(1024,512).SequenceEqual(original.AsSpan(1024,512)),"persistent write only selected sector");
            d.Mount(path,true);W(0,1);Tick(10000);W(2,3);Lba(1);
            d.InjectNextError(StorageError.Io);W(0,3);Tick(5000);CheckError(StorageError.Io,"injected I/O failure");
            d.InjectNextError(StorageError.Timeout);W(0,2);Tick(1000);CheckError(StorageError.Timeout,"timeout invalidates ready");
            Check(R(8)==0&&(d.Inspect().Status&2)==0,"timeout capacity zero");
            W(0,1);Tick(10000);W(2,3);W(0,3);Tick(5);c.Step(new(Reset:true));
            Check(!d.Busy&&d.Inspect().Image==path&&R(1)==0&&R(8)==0&&d.InspectBuffer().All(v=>v==0),"warm reset cancels write, retains image");
            W(0,1);Tick(10000);W(2,3);W(0,3);d.Eject();
            CheckError(StorageError.NoMedia,"eject active reports failed completion");
            Check(File.ReadAllBytes(path).SequenceEqual(persisted),"failed, reset, and ejected writes never commit");
            // Program executes actual accepted bus transfers. IRQ6 must wake HALT.
            d.Mount(path);d.ConfigureLatency(10,20,30);
            c.LoadRom(Assembler.Assemble("""
                .org 0
                .word start,irq,irq
                .org 0x1000
                start:
                    LDI R0,1
                    ST [0xF502],R0
                    LDI R0,0x40
                    ST [0xF382],R0
                    EI
                    LDI R0,1
                    ST [0xF500],R0
                    HALT
                    LDI R0,2
                    ST [0xF500],R0
                    HALT
                    LD R0,[0xF600]
                    ST [0x8000],R0
                    DI
                    HALT
                irq:
                    PUSH R0
                    LDI R0,4
                    ST [0xF501],R0
                    POP R0
                    RETI
                """).Image);
            c.Step(new(Reset:true));
            int entries=0;
            for(int i=0;i<1000;i++)
            {
                var step=c.Step();
                if(step.Kind==StepKind.IrqEntry)entries++;
                if(c.Cpu.State.Mode==CpuMode.Halt&&!c.CanWakeFromHalt)break;
            }
            Check(entries==2&&b.Peek(0x8000)==original[0]&&c.Cpu.State.SP==0xE000&&!d.Irq,"real IRQ6 wakes HALT twice, reads data and restores stack");
            Check(b.Peek(0xF50C)==0xFF&&b.Peek(0xF5FF)==0xFF,"reserved addresses");
            d.Eject();
            try{StorageDevice.CreateImage(path,1);throw new Exception("Overwrote image");}catch(IOException){}
            Check(File.ReadAllBytes(path).SequenceEqual(persisted),"CreateNew never overwrites");
            Console.WriteLine("PASS  M8B.6 storage: validation order, 32-bit LBA, 512-byte buffer, virtual deadlines, IRQ6/HALT, RO/writable protection, persistence, error injection, reset/eject, safe image creation");
        }
        finally{File.Delete(path);File.Delete(invalid);}
    }
}
