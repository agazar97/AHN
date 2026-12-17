using Microsoft.Win32;
using System.Diagnostics;
using System.Runtime.InteropServices;
using System.Runtime.InteropServices.ComTypes;
using System.Runtime.Versioning;
using System.Text;

namespace Ahn8.Setup;

[SupportedOSPlatform("windows")]
internal static class WindowsIntegration
{
    private const string UninstallKey=@"Software\Microsoft\Windows\CurrentVersion\Uninstall\AHN8Studio";
    private const int YesNo=4, Yes=6, IconInfo=0x40, IconWarning=0x30, IconError=0x10;
    [DllImport("user32.dll",CharSet=CharSet.Unicode,ExactSpelling=true)]
    private static extern int MessageBoxW(IntPtr hwnd,string text,string title,uint flags);
    [DllImport("kernel32.dll",CharSet=CharSet.Unicode,ExactSpelling=true,SetLastError=true)]
    [return:MarshalAs(UnmanagedType.Bool)]
    private static extern bool MoveFileExW(string existing,string? destination,uint flags);
    private static string Folder(Environment.SpecialFolder value)
    {
        string path=Environment.GetFolderPath(value);
        if(string.IsNullOrWhiteSpace(path)||!Path.IsPathFullyQualified(path))throw new IOException("Windows folder is unavailable: "+value);
        return path;
    }
    internal static string Root=>Path.Combine(Folder(Environment.SpecialFolder.LocalApplicationData),"Programs",InstallFiles.Product);
    private static string Menu=>Path.Combine(Folder(Environment.SpecialFolder.Programs),InstallFiles.Product);
    private static string Desktop=>Path.Combine(Folder(Environment.SpecialFolder.DesktopDirectory),InstallFiles.Product+".lnk");
    internal static string Studio(string root)=>Path.Combine(root,"Ahn8.Studio.exe");
    private static string Guide(string root)=>Path.Combine(root,"docs","AHN-8_Studio_v2.1.0_User_Guide.pdf");
    private static string PreviousGuide(string root)=>Path.Combine(root,"docs","AHN-8_Studio_v2.0.0_User_Guide.pdf");
    private static string LegacyGuide(string root)=>Path.Combine(root,"docs","AHN-8_Studio_v1.0.0_User_Guide.pdf");
    private static string Uninstaller(string root)=>Path.Combine(root,InstallFiles.UninstallerName);
    private static string Title=>InstallFiles.Product+" "+InstallFiles.AppVersion+" Setup";
    internal static bool Ask(string text)=>MessageBoxW(IntPtr.Zero,text,Title,YesNo|IconInfo)==Yes;
    internal static void Info(string text)=>MessageBoxW(IntPtr.Zero,text,Title,IconInfo);
    internal static void Warn(string text)=>MessageBoxW(IntPtr.Zero,text,Title,IconWarning);
    internal static void Error(string text)=>MessageBoxW(IntPtr.Zero,text,Title,IconError);

    [ComImport,Guid("00021401-0000-0000-C000-000000000046")]
    private class ShellLinkCoClass{}
    [ComImport,Guid("000214F9-0000-0000-C000-000000000046"),InterfaceType(ComInterfaceType.InterfaceIsIUnknown)]
    private interface IShellLinkW
    {
        void GetPath([Out,MarshalAs(UnmanagedType.LPWStr)] StringBuilder file,int max,IntPtr findData,uint flags);
        void GetIDList(out IntPtr pidl);
        void SetIDList(IntPtr pidl);
        void GetDescription([Out,MarshalAs(UnmanagedType.LPWStr)] StringBuilder description,int max);
        void SetDescription([MarshalAs(UnmanagedType.LPWStr)] string description);
        void GetWorkingDirectory([Out,MarshalAs(UnmanagedType.LPWStr)] StringBuilder directory,int max);
        void SetWorkingDirectory([MarshalAs(UnmanagedType.LPWStr)] string directory);
        void GetArguments([Out,MarshalAs(UnmanagedType.LPWStr)] StringBuilder args,int max);
        void SetArguments([MarshalAs(UnmanagedType.LPWStr)] string args);
        void GetHotkey(out short key);
        void SetHotkey(short key);
        void GetShowCmd(out int show);
        void SetShowCmd(int show);
        void GetIconLocation([Out,MarshalAs(UnmanagedType.LPWStr)] StringBuilder icon,int max,out int index);
        void SetIconLocation([MarshalAs(UnmanagedType.LPWStr)] string icon,int index);
        void SetRelativePath([MarshalAs(UnmanagedType.LPWStr)] string path,uint reserved);
        void Resolve(IntPtr hwnd,uint flags);
        void SetPath([MarshalAs(UnmanagedType.LPWStr)] string path);
    }
    private static bool LinkMatches(string shortcut,string target)
    {
        if(!File.Exists(shortcut))return false;
        object obj=new ShellLinkCoClass();
        try
        {
            ((IPersistFile)obj).Load(shortcut,0);
            var b=new StringBuilder(32768);
            ((IShellLinkW)obj).GetPath(b,b.Capacity,IntPtr.Zero,4);
            return b.ToString().Equals(target,StringComparison.OrdinalIgnoreCase);
        }
        catch(COMException){return false;}
        finally{Marshal.FinalReleaseComObject(obj);}
    }
    private static void Shortcut(string shortcut,string target,string root,string description,string? args=null)
    {
        if(File.Exists(shortcut)&&!LinkMatches(shortcut,target))
            throw new IOException("A different shortcut already uses "+shortcut+". It was not overwritten.");
        Directory.CreateDirectory(Path.GetDirectoryName(shortcut)!);
        object obj=new ShellLinkCoClass();
        try
        {
            var link=(IShellLinkW)obj;
            link.SetPath(target);link.SetWorkingDirectory(root);link.SetDescription(description);
            link.SetIconLocation(Studio(root),0);
            if(args!=null)link.SetArguments(args);
            ((IPersistFile)obj).Save(shortcut,true);
        }
        finally{Marshal.FinalReleaseComObject(obj);}
    }
    private static void DeleteLink(string link,string target)
    {
        if(LinkMatches(link,target))File.Delete(link);
    }
    internal static void Register(InstallResult installed,bool desktop)
    {
        string root=installed.Root;
        using(var key=Registry.CurrentUser.CreateSubKey(UninstallKey,true))
        {
            key.SetValue("DisplayName",InstallFiles.Product);
            key.SetValue("DisplayVersion",InstallFiles.AppVersion);
            key.SetValue("Publisher","AHN-8 Project");
            key.SetValue("InstallLocation",root);
            key.SetValue("DisplayIcon",$"\"{Studio(root)}\",0");
            key.SetValue("UninstallString",$"\"{Uninstaller(root)}\" --uninstall");
            key.SetValue("QuietUninstallString",$"\"{Uninstaller(root)}\" --uninstall --quiet");
            key.SetValue("NoModify",1,RegistryValueKind.DWord);
            key.SetValue("NoRepair",1,RegistryValueKind.DWord);
            key.SetValue("EstimatedSize",(int)Math.Min(int.MaxValue,(installed.Receipt.Files.Sum(f=>f.Size)+1023)/1024),RegistryValueKind.DWord);
            key.SetValue("InstallDate",DateTime.Now.ToString("yyyyMMdd",System.Globalization.CultureInfo.InvariantCulture));
        }
        Shortcut(Path.Combine(Menu,"AHN-8 Studio.lnk"),Studio(root),root,"AHN-8 Studio CPU emulator and debugger");
        // Upgrade only the shortcut owned by an earlier installation; never overwrite unrelated links.
        string guideLink=Path.Combine(Menu,"User Guide.lnk");
        if(LinkMatches(guideLink,LegacyGuide(root))||LinkMatches(guideLink,PreviousGuide(root)))File.Delete(guideLink);
        Shortcut(guideLink,Guide(root),root,"AHN-8 Studio user guide");
        Shortcut(Path.Combine(Menu,"Uninstall AHN-8 Studio.lnk"),Uninstaller(root),root,"Remove AHN-8 Studio","--uninstall");
        if(desktop)Shortcut(Desktop,Studio(root),root,"AHN-8 Studio CPU emulator and debugger");
    }
    internal static string[] CaptureOwnedShortcuts(string root)
    {
        (string Link,string Target)[] expected=[
            (Path.Combine(Menu,"AHN-8 Studio.lnk"),Studio(root)),
            (Path.Combine(Menu,"User Guide.lnk"),Guide(root)),
            (Path.Combine(Menu,"User Guide.lnk"),LegacyGuide(root)),
            (Path.Combine(Menu,"User Guide.lnk"),PreviousGuide(root)),
            (Path.Combine(Menu,"Uninstall AHN-8 Studio.lnk"),Uninstaller(root)),
            (Desktop,Studio(root))];
        return expected.Where(x=>LinkMatches(x.Link,x.Target)).Select(x=>x.Link).ToArray();
    }
    internal static void Unregister(string root,string[] owned)
    {
        // Ownership was checked while targets still existed. Never remove the
        // directory recursively: a user may have placed additional shortcuts here.
        foreach(string link in owned)File.Delete(link);
        try{Directory.Delete(Menu,false);}catch(IOException){}catch(UnauthorizedAccessException){}
        using(var key=Registry.CurrentUser.OpenSubKey(UninstallKey))
        {
            if(key?.GetValue("InstallLocation") is string location&&location.Equals(root,StringComparison.OrdinalIgnoreCase))
            {
                key.Close();
                Registry.CurrentUser.DeleteSubKeyTree(UninstallKey,false);
            }
        }
    }
    internal static void Launch(string root)
    {
        Process.Start(new ProcessStartInfo(Studio(root)){UseShellExecute=true,WorkingDirectory=root});
    }
    // The running single-file bootstrap cannot remove itself on Windows. The
    // worker is a copy in a randomized temp directory; it waits for the parent.
    internal static void StartRemovalWorker(string executable,bool quiet)
    {
        string temp=Directory.CreateTempSubdirectory("AHN8-Uninstall-").FullName;
        string worker=Path.Combine(temp,InstallFiles.UninstallerName);
        File.Copy(executable,worker);
        var start=new ProcessStartInfo(worker){UseShellExecute=false,WorkingDirectory=temp};
        start.ArgumentList.Add("--remove-worker");
        start.ArgumentList.Add(Environment.ProcessId.ToString(System.Globalization.CultureInfo.InvariantCulture));
        if(quiet)start.ArgumentList.Add("--quiet");
        using var child=Process.Start(start)??throw new IOException("Could not start the uninstall worker.");
    }
    internal static void WaitForParent(int pid)
    {
        Process? parent=null;
        try{parent=Process.GetProcessById(pid);}catch(ArgumentException){}
        using(parent)
            if(parent!=null&&!parent.WaitForExit(30000))throw new IOException("The original uninstaller is still running.");
    }
    internal static void ScheduleTempCleanup(string executable)
    {
        // Best effort: this API may require additional rights. If unavailable
        // the transient worker remains under Windows TEMP for normal cleanup.
        MoveFileExW(executable,null,4);
        string? dir=Path.GetDirectoryName(executable);
        if(dir!=null)MoveFileExW(dir,null,4);
    }
}
