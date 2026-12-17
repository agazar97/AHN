using System.Runtime.Versioning;

namespace Ahn8.Setup;

internal static class Program
{
    [STAThread]
    public static int Main(string[] args)
    {
        if(args.Length==1&&args[0]=="--verify-package")
        {
            try
            {
                var payload=SetupPayload.Read(Environment.ProcessPath??"")??throw new InvalidDataException("No setup payload.");
                Console.WriteLine($"Verified bootstrap ({payload.Bootstrap.Length:N0} bytes) and archive ({payload.Zip.Length:N0} bytes).");
                return 0;
            }
            catch(Exception ex){Console.Error.WriteLine(ex.Message);return 1;}
        }
        if(!OperatingSystem.IsWindows())
        {
            Console.Error.WriteLine("AHN-8 Setup must run on Windows. Use the portable source build on other systems.");
            return 1;
        }
        return RunWindows(args);
    }

    [SupportedOSPlatform("windows")]
    private static int RunWindows(string[] args)
    {
        bool quiet=args.Contains("--quiet",StringComparer.OrdinalIgnoreCase);
        string executable=Environment.ProcessPath??throw new InvalidOperationException("Application path unavailable.");
        try
        {
            bool worker=args.Length>=2&&args[0]=="--remove-worker";
            if(worker)
            {
                // Refuse to use the internal worker switch outside our dedicated temp folder.
                string dir=Path.GetFileName(Path.GetDirectoryName(executable))??"";
                if(!dir.StartsWith("AHN8-Uninstall-",StringComparison.Ordinal)||
                   !int.TryParse(args[1],out int pid)||pid<1)
                    throw new ArgumentException("Invalid uninstall worker command.");
                WindowsIntegration.WaitForParent(pid);
            }
            using var mutex=new Mutex(false,@"Local\AHN8-Studio-Setup");
            bool held=false;
            try
            {
                try{held=mutex.WaitOne(TimeSpan.FromSeconds(5));}
                catch(AbandonedMutexException){held=true;}
                if(!held)throw new IOException("Another AHN-8 setup or uninstaller is running. Please close it and retry.");
                string root=WindowsIntegration.Root;
                if(worker)
                {
                    // Resolve shortcut targets before deleting them; removed target
                    // paths may no longer be resolvable by the shell.
                    string[] ownedShortcuts=WindowsIntegration.CaptureOwnedShortcuts(root);
                    var result=InstallFiles.RemoveOwned(root,()=>WindowsIntegration.Unregister(root,ownedShortcuts));
                    if(!result.Complete)throw new IOException("Some files could not be removed. Close Studio and the CLI, then retry.\n"+string.Join("\n",result.Errors.Take(6)));
                    if(!quiet)WindowsIntegration.Info(result.Preserved
                        ?"AHN-8 Studio was uninstalled. Modified or extra files were preserved in:\n"+root
                        :"AHN-8 Studio was uninstalled successfully. Your projects outside the installation directory were not touched.");
                    return 0;
                }
                if(!SetupPayload.HasPayload(executable))
                {
                    if(!args.Contains("--uninstall",StringComparer.OrdinalIgnoreCase)&&
                        !Path.GetFileName(executable).Equals(InstallFiles.UninstallerName,StringComparison.OrdinalIgnoreCase))
                        throw new InvalidDataException("This is not a complete AHN-8 Studio setup package.");
                    InstallFiles.ReadReceipt(root);
                    if(!quiet&&!WindowsIntegration.Ask("Uninstall AHN-8 Studio for this Windows user?\n\nClose Studio and its command line tools first.\nModified or extra files will be preserved."))
                        return 2;
                    WindowsIntegration.StartRemovalWorker(executable,quiet);
                    return 0;
                }
                if(args.Contains("--uninstall",StringComparer.OrdinalIgnoreCase))throw new ArgumentException("Run the installed uninstaller to remove Studio.");
                if(!quiet&&!WindowsIntegration.Ask($"Install AHN-8 Studio {InstallFiles.AppVersion} for this Windows user?\n\nLocation:\n{root}\n\nNo administrator rights or separate .NET installation required.\nClose any running copy before continuing."))
                    return 2;
                bool desktop=args.Contains("--desktop",StringComparer.OrdinalIgnoreCase)||!quiet&&WindowsIntegration.Ask("Create a desktop shortcut as well as a Start menu entry?");
                using var progress=quiet?null:new ProgressWindow();
                void Report(InstallProgress p)=>progress?.Update(p);
                Report(new(0,"Verifying installation package","Checking archive and bootstrap integrity"));
                var package=SetupPayload.Read(executable)??throw new InvalidDataException("Missing installation package.");
                Report(new(8,"Preparing installation",root));
                var installed=InstallFiles.Install(root,package,Report);
                string? backup=installed.Backup;
                // Keep the old image until Windows registration succeeded.
                Report(new(92,"Registering with Windows","Creating Start menu shortcuts and Settings uninstall entry"));
                WindowsIntegration.Register(installed,desktop);
                Report(new(96,"Finalizing installation","Checking previous files for safe cleanup"));
                string preserved="";
                if(backup!=null)
                {
                    try
                    {
                        var old=InstallFiles.RemoveOwned(backup);
                        if(old.Preserved||!old.Complete)preserved="\n\nPrevious modified or extra files were preserved at:\n"+backup;
                    }
                    catch(Exception){preserved="\n\nThe previous installation was preserved at:\n"+backup;}
                }
                Report(new(100,"Installation complete","AHN-8 Studio is ready to launch"));
                progress?.Dispose();
                if(!quiet&&WindowsIntegration.Ask($"AHN-8 Studio {InstallFiles.AppVersion} is installed.\n\nFind it in Start or remove it from Settings > Apps > Installed apps.{preserved}\n\nLaunch AHN-8 Studio now?"))
                    WindowsIntegration.Launch(root);
                return 0;
            }
            finally{if(held)mutex.ReleaseMutex();}
        }
        catch(Exception ex)
        {
            string error="AHN-8 setup could not finish.\n\n"+ex.Message;
            try
            {
                string log=Path.Combine(Path.GetTempPath(),"AHN8-Setup-"+Guid.NewGuid().ToString("N")+".log");
                File.WriteAllText(log,ex.ToString());error+="\n\nDetails: "+log;
            }catch{}
            if(!quiet)WindowsIntegration.Error(error);
            return 1;
        }
        finally
        {
            if(args.Length>=2&&args[0]=="--remove-worker")
            {
                string? name=Path.GetFileName(Path.GetDirectoryName(executable));
                if(name?.StartsWith("AHN8-Uninstall-",StringComparison.Ordinal)==true)
                    WindowsIntegration.ScheduleTempCleanup(executable);
            }
        }
    }
}
