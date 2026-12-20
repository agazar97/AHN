using System.Buffers.Binary;
using System.IO.Compression;
using System.Security.Cryptography;
using System.Text;
using System.Text.Json;

namespace Ahn8.Setup;

// .NET's single-file apphost is the uninstaller bootstrap. The setup EXE
// appends a separately verified ZIP and a fixed-size trailer. Windows loads
// only the PE sections; the .NET bundle's own offsets remain unchanged.
public sealed record SetupPayload(byte[] Bootstrap,byte[] Zip)
{
    public const int TrailerSize=80;
    private static readonly byte[] Magic=Encoding.ASCII.GetBytes("AHN8PKG1");
    private const int MaxPart=256*1024*1024;
    public static bool HasPayload(string executable)
    {
        using var f=File.OpenRead(executable);
        if(f.Length<TrailerSize)return false;
        f.Seek(-TrailerSize,SeekOrigin.End);
        Span<byte> magic=stackalloc byte[8];f.ReadExactly(magic);return magic.SequenceEqual(Magic);
    }
    public static SetupPayload? Read(string executable)
    {
        using var f=File.OpenRead(executable);
        if(f.Length<TrailerSize)return null;
        f.Seek(-TrailerSize,SeekOrigin.End);
        byte[] trailer=new byte[TrailerSize];f.ReadExactly(trailer);
        if(!trailer.AsSpan(0,8).SequenceEqual(Magic))return null;
        long zipSize=BinaryPrimitives.ReadInt64LittleEndian(trailer.AsSpan(8,8));
        long bootstrapSize=f.Length-TrailerSize-zipSize;
        if(zipSize is <1 or >MaxPart||bootstrapSize is <1 or >MaxPart)
            throw new InvalidDataException("Setup payload has an invalid length.");
        byte[] bootstrap=new byte[(int)bootstrapSize],zip=new byte[(int)zipSize];
        f.Position=0;f.ReadExactly(bootstrap);f.ReadExactly(zip);
        if(!CryptographicOperations.FixedTimeEquals(SHA256.HashData(zip),trailer.AsSpan(16,32))||
           !CryptographicOperations.FixedTimeEquals(SHA256.HashData(bootstrap),trailer.AsSpan(48,32)))
            throw new InvalidDataException("Setup integrity check failed. Download the package again.");
        return new(bootstrap,zip);
    }
    // Used by tests; release assembly is also checked with an independent Python implementation.
    public static void Pack(string output,byte[] bootstrap,byte[] zip)
    {
        using var f=File.Create(output);
        f.Write(bootstrap);f.Write(zip);
        Span<byte> trailer=stackalloc byte[TrailerSize];
        Magic.CopyTo(trailer);BinaryPrimitives.WriteInt64LittleEndian(trailer[8..],zip.Length);
        SHA256.HashData(zip).CopyTo(trailer[16..48]);SHA256.HashData(bootstrap).CopyTo(trailer[48..80]);f.Write(trailer);
    }
}
public sealed record InstalledFile(string Path,long Size,string Sha256);
public sealed record InstallReceipt(string Format,string Product,string Version,InstalledFile[] Files);
public sealed record InstallResult(string Root,string? Backup,InstallReceipt Receipt);
public sealed record InstallProgress(int Percent,string Stage,string Detail,int FilesDone=0,int FilesTotal=0,long BytesDone=0,long BytesTotal=0);
public sealed record RemovalResult(bool Complete,bool Preserved,IReadOnlyList<string> Errors);

public static class InstallFiles
{
    public const string AppVersion="2.3.2-alpha.2", Product="AHN-8 Studio", ReceiptName=".ahn8-install.json", UninstallerName="Ahn8.Uninstall.exe";
    private const string Format="AHN8-INSTALL-1";
    private const long MaxTotal=512L*1024*1024;
    private static readonly JsonSerializerOptions Json=new(){WriteIndented=true};
    private static readonly HashSet<string> Devices=new(StringComparer.OrdinalIgnoreCase)
    {"CON","PRN","AUX","NUL","COM1","COM2","COM3","COM4","COM5","COM6","COM7","COM8","COM9","LPT1","LPT2","LPT3","LPT4","LPT5","LPT6","LPT7","LPT8","LPT9","CLOCK$","CONIN$","CONOUT$"};
    public static bool ValidRelative(string name)
    {
        if(string.IsNullOrEmpty(name)||name.Length>240||name.Contains('\\')||name.StartsWith('/')||name.Contains(':'))return false;
        return name.Split('/').All(p=>p.Length>0&&p.Length<=160&&p!="."&&p!=".."&&!p.EndsWith('.')&&!p.EndsWith(' ')&&
            !p.Any(c=>char.IsControl(c)||c is '<' or '>' or '"' or '|' or '?' or '*')&&!Devices.Contains(p.Split('.')[0]));
    }

    private static string ToPath(string root,string relative)
    {
        if(!ValidRelative(relative))throw new InvalidDataException("Invalid package path: "+relative);
        string full=Path.GetFullPath(Path.Combine(root,relative.Replace('/',Path.DirectorySeparatorChar)));
        string prefix=Path.TrimEndingDirectorySeparator(Path.GetFullPath(root))+Path.DirectorySeparatorChar;
        if(!full.StartsWith(prefix,StringComparison.OrdinalIgnoreCase))throw new InvalidDataException("Package path escapes installation.");
        return full;
    }

    private static bool Reparse(string path)=>File.GetAttributes(path).HasFlag(FileAttributes.ReparsePoint);
    // Verify each existing descendant before opening or removing it. Never follow
    // a symlink or junction placed inside an existing application installation.
    private static void CheckSafe(string root,string relative)
    {
        if(Reparse(root))throw new IOException("Installation directory is a link or junction.");
        string current=root;
        foreach(string part in relative.Split('/'))
        {
            current=Path.Combine(current,part);
            try { if(Reparse(current))throw new IOException("Refusing to follow linked path: "+relative); }
            catch(FileNotFoundException){} catch(DirectoryNotFoundException){}
        }
    }

    private static string Hash(string file)
    {
        using var stream=File.OpenRead(file);
        return Convert.ToHexString(SHA256.HashData(stream)).ToLowerInvariant();
    }
    private static InstalledFile Measure(string root,string relative)
    {
        string file=ToPath(root,relative);
        return new(relative,new FileInfo(file).Length,Hash(file));
    }
    public static InstallReceipt ReadReceipt(string root)
    {
        if(!Directory.Exists(root))throw new DirectoryNotFoundException("No installed AHN-8 Studio directory was found.");
        CheckSafe(root,ReceiptName);
        var path=Path.Combine(root,ReceiptName);
        if(!File.Exists(path))throw new IOException("The folder is not a recognized AHN-8 Studio installation. No files have been overwritten.");
        if(new FileInfo(path).Length>4_000_000)throw new InvalidDataException("Installation manifest is too large.");
        var receipt=JsonSerializer.Deserialize<InstallReceipt>(File.ReadAllText(path),Json)??throw new InvalidDataException("Invalid manifest.");
        var seen=new HashSet<string>(StringComparer.OrdinalIgnoreCase);
        if(receipt.Format!=Format||receipt.Product!=Product||string.IsNullOrWhiteSpace(receipt.Version)||
           receipt.Files==null||receipt.Files.Length is <1 or >5000||
           receipt.Files.Any(f=>f==null||!ValidRelative(f.Path)||f.Path.Equals(ReceiptName,StringComparison.OrdinalIgnoreCase)||
               !seen.Add(f.Path)||f.Size<0||f.Size>MaxTotal||f.Sha256==null||f.Sha256.Length!=64||!f.Sha256.All(Uri.IsHexDigit))||
           !seen.Contains(UninstallerName))
            throw new InvalidDataException("Installation manifest is not valid for AHN-8 Studio.");
        return receipt;
    }

    private static InstallReceipt Extract(string stage,SetupPayload package,Action<InstallProgress>? progress)
    {
        List<InstalledFile> files=[];
        HashSet<string> seen=new(StringComparer.OrdinalIgnoreCase);
        long total=0;
        long copied=0,expected=0;
        using var zip=new ZipArchive(new MemoryStream(package.Zip,false),ZipArchiveMode.Read);
        if(zip.Entries.Count is <1 or >4999)throw new InvalidDataException("Invalid number of setup files.");
        foreach(var entry in zip.Entries)
        {
            if(entry.Length<0||entry.Length>MaxTotal||expected>MaxTotal-entry.Length)throw new InvalidDataException("Setup archive is too large.");
            expected+=entry.Length;
        }
        void Report(string name,int count) => progress?.Invoke(new(10+(int)(75*copied/Math.Max(1,expected)),"Extracting and verifying files",name,count,zip.Entries.Count,copied,expected));
        Report("Preparing files",0);
        foreach(var entry in zip.Entries)
        {
            string rel=entry.FullName;
            if(!ValidRelative(rel)||!seen.Add(rel)||rel.Equals(ReceiptName,StringComparison.OrdinalIgnoreCase)||
               rel.Equals(UninstallerName,StringComparison.OrdinalIgnoreCase)||((entry.ExternalAttributes>>16)&0xF000)==0xA000||
               entry.Length<0||entry.Length>MaxTotal||total>MaxTotal-entry.Length)
                throw new InvalidDataException("Unsafe or oversized setup entry: "+rel);
            total+=entry.Length;
            string dest=ToPath(stage,rel);Directory.CreateDirectory(Path.GetDirectoryName(dest)!);
            using(var src=entry.Open())
            using(var dst=new FileStream(dest,FileMode.CreateNew,FileAccess.Write,FileShare.None))
            {
                byte[] buffer=new byte[65536];long length=0;int n;
                while((n=src.Read(buffer))>0)
                {
                    if(length>entry.Length-n)throw new InvalidDataException("Unexpected file size in setup archive.");
                    dst.Write(buffer,0,n);length+=n;copied+=n;
                    Report(rel,files.Count);
                }
                if(length!=entry.Length)throw new InvalidDataException("Truncated setup entry.");
            }
            files.Add(Measure(stage,rel));
            Report(rel,files.Count);
        }
        foreach(string required in new[]{"Ahn8.Studio.exe","Ahn8.Cli.exe","hostfxr.dll","hostpolicy.dll","coreclr.dll","docs/AHN-8_Studio_v2.1.0_User_Guide.pdf"})
            if(!seen.Contains(required))throw new InvalidDataException("Package is missing "+required);
        progress?.Invoke(new(86,"Writing installation receipt","Installing uninstaller and manifest"));
        File.WriteAllBytes(Path.Combine(stage,UninstallerName),package.Bootstrap);
        files.Add(Measure(stage,UninstallerName));
        var receipt=new InstallReceipt(Format,Product,AppVersion,files.ToArray());
        File.WriteAllText(Path.Combine(stage,ReceiptName),JsonSerializer.Serialize(receipt,Json));
        return receipt;
    }

    public static InstallResult Install(string root,SetupPayload package,Action<InstallProgress>? progress=null)
    {
        root=Path.GetFullPath(root);
        string parent=Path.GetDirectoryName(root)??throw new IOException("Invalid installation root.");
        Directory.CreateDirectory(parent);
        bool exists=Directory.Exists(root);
        if(exists)ReadReceipt(root); // refuse to replace a different application or portable folder
        if(File.Exists(root))throw new IOException("Installation path is a file.");
        string stage=Path.Combine(parent,Path.GetFileName(root)+".install-"+Guid.NewGuid().ToString("N"));
        string? backup=null;
        Directory.CreateDirectory(stage);
        bool commit=false;
        try
        {
            var receipt=Extract(stage,package,progress);
            progress?.Invoke(new(88,"Activating installation",exists?"Backing up the previous version":"Preparing application directory"));
            if(exists)
            {
                backup=Path.Combine(parent,Path.GetFileName(root)+".backup-"+Guid.NewGuid().ToString("N")[..12]);
                Directory.Move(root,backup);
            }
            try { Directory.Move(stage,root);commit=true; }
            catch
            {
                if(backup!=null&&!Directory.Exists(root))Directory.Move(backup,root);
                throw;
            }
            progress?.Invoke(new(90,"Application files installed","Ready to register Windows shortcuts and uninstall information"));
            return new(root,backup,receipt);
        }
        finally
        {
            // The stage was created by this installation and never contained
            // external user files. Extraction rejects links and path traversal.
            if(!commit&&Directory.Exists(stage))Directory.Delete(stage,true);
        }
    }

    public static RemovalResult RemoveOwned(string root,Action? beforeFinalize=null)
    {
        var receipt=ReadReceipt(root);
        List<string> errors=[];
        bool preserved=false;
        var dirs=new HashSet<string>(StringComparer.OrdinalIgnoreCase);
        foreach(var f in receipt.Files)
        {
            string? parent=Path.GetDirectoryName(ToPath(root,f.Path));
            while(parent!=null&&!parent.Equals(root,StringComparison.OrdinalIgnoreCase))
            {dirs.Add(parent);parent=Path.GetDirectoryName(parent);}
        }
        void Remove(InstalledFile f)
        {
            try
            {
                CheckSafe(root,f.Path);
                string path=ToPath(root,f.Path);
                if(!File.Exists(path))
                {
                    if(Directory.Exists(path))preserved=true;
                    return;
                }
                if(new FileInfo(path).Length!=f.Size||!Hash(path).Equals(f.Sha256,StringComparison.OrdinalIgnoreCase))
                {preserved=true;return;}
                File.Delete(path);
            }
            catch(Exception ex) when(ex is IOException or UnauthorizedAccessException)
            {errors.Add(f.Path+": "+ex.Message);}
        }
        // Keep the installed uninstaller until all other removal attempts finish,
        // so a locked program file doesn't prevent a later retry.
        foreach(var f in receipt.Files.Where(f=>!f.Path.Equals(UninstallerName,StringComparison.OrdinalIgnoreCase)))Remove(f);
        if(errors.Count==0 && beforeFinalize!=null)
        {
            try{beforeFinalize();}
            catch(Exception ex){errors.Add("Windows integration: "+ex.Message);}
        }
        if(errors.Count==0)
            Remove(receipt.Files.Single(f=>f.Path.Equals(UninstallerName,StringComparison.OrdinalIgnoreCase)));
        if(errors.Count==0)
        {
            try { File.Delete(Path.Combine(root,ReceiptName)); }
            catch(Exception ex) when(ex is IOException or UnauthorizedAccessException){errors.Add(ex.Message);}
        }
        foreach(string d in dirs.OrderByDescending(x=>x.Length))
        {
            try{if(Directory.Exists(d)&&!Reparse(d))Directory.Delete(d,false);}
            catch(IOException){}catch(UnauthorizedAccessException){}
        }
        if(errors.Count==0)
        {
            try{Directory.Delete(root,false);}
            catch(IOException){preserved=true;}
            catch(UnauthorizedAccessException){preserved=true;}
        }
        return new(errors.Count==0,preserved,errors);
    }
}
