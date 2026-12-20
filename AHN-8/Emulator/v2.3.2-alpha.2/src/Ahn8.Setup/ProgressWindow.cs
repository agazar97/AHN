using System.Runtime.InteropServices;
using System.Runtime.Versioning;
using System.Diagnostics;

namespace Ahn8.Setup;

// Native Windows shell progress window. Updates reflect completed work; no
// artificial timer increments. Closing/cancel is disabled during the commit.
[SupportedOSPlatform("windows")]
internal sealed class ProgressWindow : IDisposable
{
    [ComImport,Guid("F8383852-FCD3-11d1-A6B9-006097DF5BD4")]
    private class ProgressDialogClass {}
    [ComImport,Guid("EBBC7C04-315E-11d2-B62F-006097DF5BD4"),InterfaceType(ComInterfaceType.InterfaceIsIUnknown)]
    private interface IProgressDialog
    {
        void StartProgressDialog(IntPtr parent,IntPtr reserved,uint flags,IntPtr reserved2);
        void StopProgressDialog();
        void SetTitle([MarshalAs(UnmanagedType.LPWStr)]string title);
        void SetAnimation(IntPtr instance,uint resource);
        [PreserveSig][return:MarshalAs(UnmanagedType.Bool)] bool HasUserCancelled();
        void SetProgress(uint current,uint total);
        void SetProgress64(ulong current,ulong total);
        void SetLine(uint line,[MarshalAs(UnmanagedType.LPWStr)]string text,[MarshalAs(UnmanagedType.Bool)]bool compact,IntPtr reserved);
        void SetCancelMsg([MarshalAs(UnmanagedType.LPWStr)]string text,IntPtr reserved);
        void Timer(uint action,IntPtr reserved);
    }
    private IProgressDialog? dialog;
    private readonly Stopwatch throttle=Stopwatch.StartNew();
    private int last=-1,files=-1;
    private string? stage;
    internal ProgressWindow()
    {
        object? obj=null;
        try
        {
            obj=new ProgressDialogClass();
            dialog=(IProgressDialog)obj;
            dialog.SetTitle("Installing AHN-8 Studio "+InstallFiles.AppVersion);
            // PROGDLG_NOTIME | PROGDLG_NOCANCEL: stage-aware progress, no
            // misleading estimated time or cancellation during atomic upgrade.
            dialog.StartProgressDialog(IntPtr.Zero,IntPtr.Zero,0x24,IntPtr.Zero);
        }
        catch(COMException)
        {
            dialog=null;if(obj!=null)Marshal.FinalReleaseComObject(obj);
        }
    }
    internal void Update(InstallProgress p)
    {
        if(dialog==null)return;
        if(p.Percent==last&&p.FilesDone==files&&p.Stage==stage&&throttle.ElapsedMilliseconds<150)return;
        if(p.Stage==stage&&p.Percent==last&&p.FilesDone!=p.FilesTotal&&throttle.ElapsedMilliseconds<80)return;
        try
        {
            dialog.SetLine(1,$"{p.Percent}%  |  {p.Stage}",false,IntPtr.Zero);
            dialog.SetLine(2,p.Detail,true,IntPtr.Zero);
            string count=p.FilesTotal>0
                ? $"{p.FilesDone:N0} / {p.FilesTotal:N0} files  |  {p.BytesDone/1048576.0:F1} / {p.BytesTotal/1048576.0:F1} MiB"
                : "AHN-8 Studio 2.3.2-alpha.2";
            dialog.SetLine(3,count,false,IntPtr.Zero);
            dialog.SetProgress((uint)p.Percent,100);
            last=p.Percent;files=p.FilesDone;stage=p.Stage;throttle.Restart();
        }
        catch(COMException){Dispose();}
    }
    public void Dispose()
    {
        if(dialog is not {} d)return;dialog=null;
        try{d.StopProgressDialog();}catch(COMException){}
        finally{Marshal.FinalReleaseComObject(d);}
    }
}
