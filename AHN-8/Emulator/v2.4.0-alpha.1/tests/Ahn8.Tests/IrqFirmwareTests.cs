using Ahn8;
using Ahn8.Assembly;
using System.Text;

internal static partial class Tests
{
    private static void IrqFirmwareTests()
    {
        string examples=Path.Combine(AppContext.BaseDirectory,"examples");
        var rom=Assembler.Assemble(File.ReadAllText(Path.Combine(examples,"boot-rom.asm")));
        Check(rom.Image.SequenceEqual(File.ReadAllBytes(Path.Combine(examples,"boot-rom.bin"))),"IRQ ROM reproducibility");
        Check(Assembler.Assemble(File.ReadAllText(Path.Combine(examples,"irq-dispatch-diagnostic.asm"))).Image.SequenceEqual(File.ReadAllBytes(Path.Combine(examples,"irq-dispatch-diagnostic.bin"))),"IRQ diagnostic reproducibility");
        Check(rom.Symbols["reset"]==0x208&&rom.Symbols["bios_descriptor"]==0xF80,"IRQ ROM fixed entry points");
        for(int i=0;i<256;i++)
            Check((rom.Image[6+2*i]|rom.Image[7+2*i]<<8)==rom.Symbols["ignore_interrupt"],"INT vector "+i);
        var source=new StringBuilder(".org 0x1000\nNOP\nHALT\n");
        ushort[] acks=[0xF102,0xF306,0xF316,0xF326,0xF336,0xF400,0xF501,0xF805];
        int[] values=[7,1,1,1,1,0,12,255];
        for(int i=0;i<8;i++)
        {
            source.AppendLine($"handler{i}:");
            source.AppendLine($"    LDI R0,{i+1}\n    ST [0x{0x8020+i:X4}],R0");
            if(i==5)source.AppendLine("    LD R0,[0xF400]");
            else source.AppendLine($"    LDI R0,{values[i]}\n    ST [0x{acks[i]:X4}],R0");
            // Intentionally clobber all register pairs and switch expansion bank.
            source.AppendLine("    LDI R0,66\n    ST [0xF000],R0\n    LDI16 RP0,0x1234\n    LDI16 RP1,0x5678\n    LDI16 RP2,0xABCD\n    LDI16 RP3,0xFEDC\n    RET");
        }
        source.AppendLine("legacy:\n    LD R0,[0xF306]\n    ANDI R0,1\n    ST [0x8029],R0\n    LDI R0,0xA5\n    ST [0x8028],R0\n    RET");
        var app=Assembler.Assemble(source.ToString());
        const ushort Table=0x8010;
        const Flags status=Flags.I|Flags.Z|Flags.C|Flags.N|Flags.V;
        ushort[] registers=[0xA125,0xB236,0xC347,0xD458];
        void Word(Computer c,ushort address,ushort value)
        {
            c.Bus.Write(address,unchecked((byte)value));
            c.Bus.Write((ushort)(address+1),(byte)(value>>8));
        }
        ushort PeekWord(Computer c,ushort address)=>(ushort)(c.Bus.Peek(address)|c.Bus.Peek((ushort)(address+1))<<8);
        void Prepare(Computer c)
        {
            c.LoadRom(rom.Image);
            c.Bus.Write(0xF001,1);
            for(int i=0x1000;i<app.Image.Length;i++)c.Bus.Write((ushort)i,app.Image[i]);
            for(int i=0;i<8;i++)Word(c,(ushort)(Table+2*i),(ushort)app.Symbols["handler"+i]);
            Word(c,0x800E,Table);
            c.Bus.Write(0xF000,19);
            c.Cpu.State.PC=0x1000;c.Cpu.State.SP=0xE000;c.Cpu.State.Status=status;
            for(int i=0;i<4;i++)c.Cpu.State.SetPair(i,registers[i]);
        }
        void Raise(Computer c,int i)
        {
            switch(i)
            {
                case 0:c.Video.Write(3,1);c.Video.AdvanceDots(800UL*480);break;
                case >=1 and <=4:
                    ushort t=(ushort)((i-1)*16);
                    c.Timers.Write((ushort)(t+2),0);c.Timers.Write((ushort)(t+3),0);
                    c.Timers.Write(t,5);c.Timers.AdvanceTicks(1);break;
                case 5:c.Input.Write(3,5);c.Input.InjectKeyboard([0x42]);break;
                case 6:c.Storage.Write(2,1);c.Storage.Write(0,1);c.Storage.AdvanceMicroseconds(1);break;
                case 7:c.Gpio.Write(3,1);c.Gpio.Write(6,1);c.Gpio.SetExternalPin(0,true);c.Gpio.AdvanceSamples(1);break;
            }
        }
        void ReturnOne(Computer c,bool external=false)
        {
            Check(c.Step(new( Irq:external)).Kind==StepKind.IrqEntry,"IRQ entry");
            for(int i=0;i<500;i++)
            {
                Check(c.Step().Kind!=StepKind.Fault,"IRQ guest fault");
                if(c.Cpu.State.PC!=0x1000)continue;
                Check(c.Cpu.State.SP==0xE000&&c.Cpu.State.Status==status,"IRQ SP/flags restore");
                Check(c.Bus.Bank==19,"IRQ bank restore");
                for(int r=0;r<4;r++)Check(c.Cpu.State.Pair(r)==registers[r],"IRQ register restore "+r);
                return;
            }
            throw new Exception("IRQ callback did not return");
        }
        using(var c=new Computer())
        {
            Prepare(c);
            c.Bus.Write(0xF382,255);
            for(int i=0;i<8;i++)Raise(c,i);
            Check(c.Pic.Active==255,"all PIC sources asserted");
            for(int i=0;i<8;i++)
            {
                Check(c.Pic.Priority==i,"hardware priority order "+i);
                ReturnOne(c);
                Check(c.Bus.Peek((ushort)(0x8020+i))==i+1,"source callback "+i);
                Check((c.Pic.Active&(1<<i))==0,"source acknowledged "+i);
            }
            Check(c.Pic.Active==0&&c.Pic.Mask==255,"all eight sources handled");
            ReturnOne(c,true);
            Check(c.Pic.Mask==255,"spurious external IRQ did not disable sources");
        }
        using(var c=new Computer())
        {
            Prepare(c);
            Word(c,Table,0); // Missing video callback.
            Word(c,(ushort)(Table+4),0xE000); // Invalid banked timer1 callback.
            c.Bus.Write(0xF382,7);
            Raise(c,0);Raise(c,1);Raise(c,2);
            ReturnOne(c);
            Check(c.Pic.Mask==6&&c.Video.Irq,"unhandled video isolated, pending retained");
            ReturnOne(c);
            Check(c.Bus.Peek(0x8021)==2&&c.Pic.Mask==6,"registered timer still serviced");
            ReturnOne(c);
            Check(c.Pic.Mask==2&&(c.Pic.Raw&4)!=0,"invalid handler isolated");
        }
        using(var c=new Computer())
        {
            Prepare(c);
            Word(c,0x800E,(ushort)app.Symbols["legacy"]);
            c.Bus.Write(0xF382,2);Raise(c,1);ReturnOne(c);
            Check(c.Bus.Peek(0x8028)==0xA5&&c.Bus.Peek(0x8029)==0&&c.Pic.Active==0,"IRQ.1 legacy timer0 pre-ack");
        }
        using(var c=new Computer())
        {
            Prepare(c);Word(c,0x800E,0x9FF1);
            c.Bus.Write(0xF382,4);Raise(c,2);ReturnOne(c);
            Check(c.Pic.Mask==0,"out-of-range table rejected");
        }
        using(var c=new Computer())
        {
            Prepare(c);c.Bus.Write(0xF382,255);
            for(int i=0;i<8;i++)Raise(c,i);
            // Real resident software reset; stop just after shared cleanup returns.
            c.Cpu.State.PC=(ushort)rom.Symbols["reset"];
            for(int i=0;i<200;i++)
            {
                c.Step();
                if(c.Cpu.State.SP==0xE000&&c.Bus.Peek(0xF382)==0&&PeekWord(c,0x800E)==0&&c.Pic.Raw==0)break;
            }
            Check(c.Pic.Mask==0&&PeekWord(c,0x800E)==0&&c.Pic.Raw==0,"reset clears callback, enables and pending sources");
            for(int i=0;i<4;i++)Check(!c.Timers.Inspect(i).Running&&!c.Timers.Inspect(i).Expired,"reset timer "+i);
            Check(c.Input.KeyboardControl==4&&c.Input.PadControl==0,"keyboard RX retained");
        }
        using(var c=new Computer())
        {
            Prepare(c);
            // Valid one-byte staged application; CRC16/CCITT-FALSE of HALT.
            c.Bus.Write(0xF000,0);c.Bus.Write(0xE000,1);
            int crc=0xFFFF^(1<<8);
            for(int i=0;i<8;i++)crc=((crc<<1)^((crc&0x8000)!=0?0x1021:0))&0xFFFF;
            // Stack layout for C ABI: return, crc, length.
            c.Cpu.State.SP=0xDFFA;Word(c,0xDFFA,0x1000);Word(c,0xDFFC,(ushort)crc);Word(c,0xDFFE,1);
            c.Bus.Write(0xF382,255);
            for(int i=0;i<8;i++)Raise(c,i);
            c.Cpu.State.Status=Flags.None; // caller has entered BIOS with IRQ off for test
            c.Cpu.State.PC=0xFB5; // existing 16th slot, launch_staged
            for(int i=0;i<1000&&c.Cpu.State.PC!=0x1000;i++)
                Check(c.Step().Kind!=StepKind.Fault,"staged launch fault");
            Check(c.Cpu.State.PC==0x1000&&c.Cpu.State.SP==0xE000&&c.Bus.Peek(0x1000)==1,"staged handoff");
            Check(c.Pic.Mask==0&&PeekWord(c,0x800E)==0&&c.Pic.Raw==0,"staged handoff clears IRQ context");
        }
        Console.WriteLine("PASS IRQ 1.3: eight sources, priority, register/SP/flags/bank preservation, missing/invalid/spurious handling, legacy timer, reset and staged launch");
    }
}
