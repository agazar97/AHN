using System.IO.Compression;
using System.Text;
using Ahn8.Setup;

static void Check(bool value,string label){if(!value)throw new Exception(label);}
static void Reject(Action action,string label)
{
    try{action();}catch(Exception ex) when(ex is IOException or InvalidDataException or UnauthorizedAccessException or ArgumentException){return;}
    throw new Exception("Accepted invalid input: "+label);
}
static byte[] Archive(params string[] extra)
{
    using var data=new MemoryStream();
    using(var z=new ZipArchive(data,ZipArchiveMode.Create,true))
        foreach(string name in new[]{"Ahn8.Studio.exe","Ahn8.Cli.exe","hostfxr.dll","hostpolicy.dll","coreclr.dll","docs/AHN-8_Studio_v2.1.0_User_Guide.pdf","examples/main.c"}.Concat(extra))
        {
            using var stream=z.CreateEntry(name).Open();
            stream.Write(Encoding.UTF8.GetBytes("payload "+name));
        }
    return data.ToArray();
}

string work=Directory.CreateTempSubdirectory("ahn8-setup-test-").FullName;
try
{
    var bootstrap=Encoding.ASCII.GetBytes("test executable prefix");
    var pkg=new SetupPayload(bootstrap,Archive());
    string packed=Path.Combine(work,"setup.bin");
    SetupPayload.Pack(packed,pkg.Bootstrap,pkg.Zip);
    var read=SetupPayload.Read(packed)!;
    Check(read.Bootstrap.SequenceEqual(pkg.Bootstrap)&&read.Zip.SequenceEqual(pkg.Zip),"envelope integrity and exact bytes");
    var damaged=File.ReadAllBytes(packed);damaged[1]^=1;File.WriteAllBytes(Path.Combine(work,"bad.bin"),damaged);
    Reject(()=>SetupPayload.Read(Path.Combine(work,"bad.bin")),"tampered bootstrap");
    damaged=File.ReadAllBytes(packed);damaged[bootstrap.Length+1]^=1;File.WriteAllBytes(Path.Combine(work,"bad.bin"),damaged);
    Reject(()=>SetupPayload.Read(Path.Combine(work,"bad.bin")),"tampered archive");
    File.WriteAllBytes(Path.Combine(work,"bootstrap.exe"),bootstrap);
    Check(SetupPayload.Read(Path.Combine(work,"bootstrap.exe"))==null,"bootstrap has no setup payload");

    string root=Path.Combine(work,"install");
    var progress=new List<InstallProgress>();
    var first=InstallFiles.Install(root,pkg,progress.Add);
    Check(progress.Count>5&&progress.Zip(progress.Skip(1),(a,b)=>a.Percent<=b.Percent).All(x=>x)&&progress[^1].Percent==90,"progress monotonic and reaches commit");
    var extraction=progress.Where(x=>x.FilesTotal>0).ToArray();
    Check(extraction[^1].FilesDone==extraction[^1].FilesTotal&&extraction[^1].BytesDone==extraction[^1].BytesTotal,"progress tracks exact extracted bytes and files");
    Check(first.Backup==null&&first.Receipt.Files.Length==8&&File.ReadAllBytes(Path.Combine(root,InstallFiles.UninstallerName)).SequenceEqual(bootstrap),"fresh install and uninstaller bytes");
    Check(InstallFiles.ReadReceipt(root).Version=="2.3.2-alpha.2","installed manifest");
    // Simulate the prior stable receipt to verify upgrade compatibility.
    string receiptPath=Path.Combine(root,InstallFiles.ReceiptName);
    File.WriteAllText(receiptPath,File.ReadAllText(receiptPath).Replace("2.3.2-alpha.2","1.0.0"));
    File.WriteAllText(Path.Combine(root,"examples","main.c"),"my modified source");
    File.WriteAllText(Path.Combine(root,"my-project.a8proj"),"my project");
    var second=InstallFiles.Install(root,pkg);
    Check(second.Backup!=null&&File.ReadAllText(Path.Combine(second.Backup,"my-project.a8proj"))=="my project","upgrade backups user data");
    Check(File.ReadAllText(Path.Combine(root,"examples","main.c")).StartsWith("payload"),"new build installed");
    var old=InstallFiles.RemoveOwned(second.Backup!);
    Check(old.Complete&&old.Preserved&&File.ReadAllText(Path.Combine(second.Backup!,"examples","main.c"))=="my modified source"&&
          File.Exists(Path.Combine(second.Backup!,"my-project.a8proj"))&&!File.Exists(Path.Combine(second.Backup!,"Ahn8.Studio.exe")),"backup removes only owned, unchanged files");
    File.WriteAllText(Path.Combine(root,"examples","main.c"),"new edits");
    File.WriteAllText(Path.Combine(root,"user.a8proj"),"keep");
    var removed=InstallFiles.RemoveOwned(root);
    Check(removed.Complete&&removed.Preserved&&File.Exists(Path.Combine(root,"user.a8proj"))&&
          File.ReadAllText(Path.Combine(root,"examples","main.c"))=="new edits"&&!File.Exists(Path.Combine(root,"Ahn8.Studio.exe")),"uninstall preserves modified and unknown files");
    string clean=Path.Combine(work,"clean");
    InstallFiles.Install(clean,pkg);Check(InstallFiles.RemoveOwned(clean).Complete&&!Directory.Exists(clean),"clean uninstall removes installation");
    string retry=Path.Combine(work,"retry");
    InstallFiles.Install(retry,pkg);
    var incomplete=InstallFiles.RemoveOwned(retry,()=>throw new IOException("simulated integration failure"));
    Check(!incomplete.Complete&&File.Exists(Path.Combine(retry,InstallFiles.UninstallerName))&&File.Exists(Path.Combine(retry,InstallFiles.ReceiptName)),"integration failure retains retry path");
    Check(InstallFiles.RemoveOwned(retry,()=>{}).Complete&&!Directory.Exists(retry),"retry after integration failure");
    string foreign=Path.Combine(work,"portable");Directory.CreateDirectory(foreign);File.WriteAllText(Path.Combine(foreign,"keep.txt"),"keep");
    Reject(()=>InstallFiles.Install(foreign,pkg),"refuse non-installer folder");
    Check(File.ReadAllText(Path.Combine(foreign,"keep.txt"))=="keep","unrelated folder preserved");
    foreach(string bad in new[]{"../outside.txt","bad/../../outside.txt","C:/windows/a.txt","\\server\\file","CON.txt","folder/NUL","bad:stream","examples/MAIN.C","Ahn8.Uninstall.exe",".ahn8-install.json"})
    {
        string rejected=Path.Combine(work,"badinstall");
        Reject(()=>InstallFiles.Install(rejected,new(bootstrap,Archive(bad))),bad);
        Check(!Directory.Exists(rejected),"no committed failed installation");
    }
    string good=Path.Combine(work,"good");
    InstallFiles.Install(good,pkg);
    Reject(()=>InstallFiles.Install(good,new(bootstrap,Archive("../outside.txt"))),"failed upgrade");
    Check(File.Exists(Path.Combine(good,"Ahn8.Studio.exe")),"failed upgrade preserves previous application");
    if(!OperatingSystem.IsWindows())
    {
        string outside=Path.Combine(work,"outside-dir");Directory.CreateDirectory(outside);
        File.WriteAllText(Path.Combine(outside,"main.c"),"external");
        Directory.Move(Path.Combine(good,"examples"),Path.Combine(good,"examples-original"));
        Directory.CreateSymbolicLink(Path.Combine(good,"examples"),outside);
        var result=InstallFiles.RemoveOwned(good);
        Check(!result.Complete&&File.ReadAllText(Path.Combine(outside,"main.c"))=="external","uninstall refuses linked directory traversal");
        Directory.Delete(Path.Combine(good,"examples"));
    }
    Console.WriteLine("PASS  exact byte/file progress, v1 receipt upgrade, setup envelope integrity, extraction, manifest, clean install/reinstall/uninstall, preservation, failed upgrade, traversal, reserved names, duplicate and junction refusal");
    if(args.Length>0)
    {
        var actual=SetupPayload.Read(Path.GetFullPath(args[0]))??throw new Exception("Missing release envelope.");
        string verify=Path.Combine(work,"release");
        var installed=InstallFiles.Install(verify,actual);
        Check(installed.Receipt.Files.Length>200&&File.ReadAllBytes(Path.Combine(verify,InstallFiles.UninstallerName)).SequenceEqual(actual.Bootstrap),"real installer extracted every file");
        var result=InstallFiles.RemoveOwned(verify);
        Check(result.Complete&&!result.Preserved&&!Directory.Exists(verify),"real payload uninstalls cleanly");
        Console.WriteLine($"PASS  exact release setup envelope, {installed.Receipt.Files.Length} installed files, actual package extraction and clean uninstall in test directory");
    }
}
finally {Directory.Delete(work,true);}
