namespace Ahn8;

// Architecture Reference Manual v1.0, chapter 8. Byte-addressed controller
// and 512-byte data window. The host owns the mounted image; the guest only
// sees sectors. All commands complete on virtual microsecond ticks.
public enum StorageError : byte
{
    None=0, NoMedia=1, NotInitialized=2, Unsupported=3, Range=4,
    WriteProtected=5, Timeout=6, Io=7
}
public readonly record struct StorageState(string? Image,bool Writable,uint MediaSectors,
    byte Status,byte Control,StorageError Error,uint Lba,uint Capacity,byte Command,
    uint ActiveLba,ulong RemainingMicroseconds);
public sealed class StorageDevice : ISystemDevice, IDisposable
{
    public const int SectorSize=512;
    public const long MaxImageBytes=32L*1024*1024*1024;
    private readonly byte[] buffer=new byte[SectorSize], writeSnapshot=new byte[SectorSize];
    private FileStream? stream;
    private string? image;
    private bool writable,ready,done,failed;
    private byte control,command;
    private uint mediaSectors,capacity,lba,activeLba;
    private ulong remaining;
    private StorageError error,pendingError,nextError;
    public uint InitMicroseconds {get;private set;}=10_000;
    public uint ReadMicroseconds {get;private set;}=1_000;
    public uint WriteMicroseconds {get;private set;}=5_000;
    public bool Busy=>remaining!=0;
    public bool Irq=>(done||failed)&&(control&1)!=0;
    public byte Status=>(byte)((Busy?1:0)|(ready?2:0)|(done?4:0)|(failed?8:0));
    // A separate adapter translates the CPU's F600-F7FF window. Reset is
    // owned by the controller mapping so the buffer cannot reset twice.
    public ISystemDevice BufferPort {get;}
    public StorageDevice()=>BufferPort=new DataPort(this);
    private sealed class DataPort(StorageDevice owner):ISystemDevice
    {
        public byte Peek(ushort address)=>address<SectorSize&&!owner.Busy?owner.buffer[address]:(byte)0xFF;
        public byte Read(ushort address)=>Peek(address);
        public void Write(ushort address,byte value){if(address<SectorSize&&!owner.Busy)owner.buffer[address]=value;}
        public void Reset(bool cold){} 
    }
    public StorageState Inspect()=>new(image,writable,mediaSectors,Status,control,error,lba,capacity,command,activeLba,remaining);
    // Inspector bypasses the busy mask, but is a detached, non-mutating copy.
    public byte[] InspectBuffer()=>buffer.ToArray();
    public void ConfigureLatency(uint init,uint read,uint write)
    {
        if(init==0||read==0||write==0)throw new ArgumentOutOfRangeException(nameof(init),"All delays must be positive microseconds.");
        InitMicroseconds=init;ReadMicroseconds=read;WriteMicroseconds=write;
    }
    public void InjectNextError(StorageError fault)
    {
        if(fault is not (StorageError.None or StorageError.Timeout or StorageError.Io))
            throw new ArgumentException("Only timeout and I/O error injection are supported.",nameof(fault));
        nextError=fault;
    }
    public static void CreateImage(string path,uint sectors)
    {
        long size=(long)sectors*SectorSize;
        if(size<=0||size>MaxImageBytes)throw new ArgumentOutOfRangeException(nameof(sectors),"Image must contain 1 to 67,108,864 sectors.");
        // Never truncate an existing host file, even if a file picker offered overwrite.
        using var file=new FileStream(path,FileMode.CreateNew,FileAccess.Write,FileShare.None);
        file.SetLength(size);file.Flush(true);
    }
    public void Mount(string path,bool writeEnabled=false)
    {
        if(Busy)throw new InvalidOperationException("Storage busy. Eject or wait for completion before mounting another image.");
        string full=Path.GetFullPath(path);
        if(string.Equals(image,full,OperatingSystem.IsWindows()?StringComparison.OrdinalIgnoreCase:StringComparison.Ordinal))
            throw new InvalidOperationException("Eject the current image before remounting it.");
        var file=new FileStream(full,FileMode.Open,writeEnabled?FileAccess.ReadWrite:FileAccess.Read,FileShare.Read,4096,FileOptions.RandomAccess);
        try
        {
            long length=file.Length;
            if(length<=0||length>MaxImageBytes||length%SectorSize!=0)
                throw new ArgumentException("Image must have a nonzero, sector-aligned length of at most 32 GiB.",nameof(path));
            stream?.Dispose();
            stream=file;image=full;writable=writeEnabled;mediaSectors=(uint)(length/SectorSize);
            Reset(false);
        }
        catch{file.Dispose();throw;}
    }
    public void Eject()
    {
        bool wasBusy=Busy;
        stream?.Dispose();stream=null;image=null;mediaSectors=0;writable=false;
        ready=false;capacity=0;remaining=0;pendingError=nextError=StorageError.None;
        if(wasBusy){done=failed=true;error=StorageError.NoMedia;}
        else{done=failed=false;error=StorageError.None;}
    }
    public void Dispose()=>Eject();
    public void Reset(bool cold)
    {
        // Mount and latency configuration survive both warm and cold guest
        // reset. An unfinished write has not touched the image.
        control=command=0;ready=done=failed=false;capacity=lba=activeLba=0;remaining=0;
        error=pendingError=nextError=StorageError.None;
        Array.Clear(buffer);Array.Clear(writeSnapshot);
    }
    private static byte ByteAt(uint n,int index)=>unchecked((byte)(n>>(8*index)));
    public byte Peek(ushort address)=>address switch
    {
        1=>Status,2=>control,3=>(byte)error,
        >=4 and <=7=>ByteAt(lba,address-4),>=8 and <=11=>ByteAt(capacity,address-8),_=>0xFF
    };
    public byte Read(ushort address)=>Peek(address);
    public void Write(ushort address,byte value)
    {
        switch(address)
        {
            case 0:if(!Busy)Accept(value);break;
            case 1:if((value&4)!=0)done=false;if((value&8)!=0)failed=false;break;
            case 2:control=(byte)(value&3);break;
            case >=4 and <=7:
                if(!Busy){int shift=8*(address-4);lba=(lba&~(255u<<shift))|((uint)value<<shift);}
                break;
        }
    }
    private StorageError Validate(byte cmd)
    {
        if(cmd is not (1 or 2 or 3))return StorageError.Unsupported;
        if(stream==null)return StorageError.NoMedia;
        if(cmd==1)return StorageError.None;
        if(!ready)return StorageError.NotInitialized;
        if(lba>=capacity)return StorageError.Range;
        if(cmd==3&&((control&2)==0||!writable))return StorageError.WriteProtected;
        return StorageError.None;
    }
    private void Accept(byte cmd)
    {
        command=cmd;activeLba=lba;done=failed=false;error=StorageError.None;
        pendingError=Validate(cmd);
        if(cmd==1){ready=false;capacity=0;}
        if(pendingError!=StorageError.None){remaining=1;return;}
        pendingError=nextError;nextError=StorageError.None;
        remaining=cmd switch {1=>InitMicroseconds,2=>ReadMicroseconds,_=>WriteMicroseconds};
        if(cmd==3)buffer.CopyTo(writeSnapshot,0);
    }
    public void AdvanceMicroseconds(ulong ticks)
    {
        if(!Busy||ticks==0)return;
        if(ticks<remaining){remaining-=ticks;return;}
        remaining=0;Complete();
    }
    private void Complete()
    {
        StorageError result=pendingError;pendingError=StorageError.None;
        if(result==StorageError.None)
        {
            if(stream==null)result=StorageError.NoMedia;
            else try
            {
                if(command==1){ready=true;capacity=mediaSectors;}
                else
                {
                    long offset=(long)activeLba*SectorSize;
                    if(command==2)
                    {
                        Span<byte> data=stackalloc byte[SectorSize];
                        stream.Position=offset;stream.ReadExactly(data);data.CopyTo(buffer);
                    }
                    else
                    {
                        // A failed host write may have partially reached the file.
                        // Preserve the old sector and attempt rollback if the OS
                        // reports failure; unrecoverable host errors are not
                        // guaranteed transactional. Injected failures never write.
                        Span<byte> original=stackalloc byte[SectorSize];
                        stream.Position=offset;stream.ReadExactly(original);
                        try{stream.Position=offset;stream.Write(writeSnapshot);stream.Flush(true);}
                        catch(IOException)
                        {
                            try{stream.Position=offset;stream.Write(original);stream.Flush(true);}
                            catch(IOException){ready=false;capacity=0;}
                            throw;
                        }
                    }
                }
            }
            catch(Exception ex) when(ex is IOException or UnauthorizedAccessException){result=StorageError.Io;}
        }
        if(result is StorageError.NoMedia or StorageError.Timeout){ready=false;capacity=0;}
        error=result;done=true;failed=result!=StorageError.None;
    }
}
