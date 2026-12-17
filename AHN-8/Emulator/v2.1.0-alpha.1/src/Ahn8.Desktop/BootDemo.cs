namespace Ahn8.Studio;

public partial class MainWindow
{
    // Loading an example may cold-reset the machine, but it must not eject
    // or overwrite a user's mounted SD image. Mount bundled media read-only
    // only when the storage controller is empty.
    private void OpenBootDemo()
    {
        if(machine.Computer is not {} computer)return;
        try
        {
            string path=Path.Combine(AppContext.BaseDirectory,"examples","ahn8-boot-demo.img");
            bool alreadyMounted=computer.Storage.Inspect().Image!=null;
            if(!alreadyMounted)
            {
                if(!File.Exists(path))throw new IOException("Bundled boot demo image is missing. Mount examples/ahn8-boot-demo.img manually.");
                lock(machine.Gate)computer.Storage.Mount(path,false);
                Message("Boot ROM loaded; bundled SD image mounted read-only. Run to boot.",Accent);
            }
            else Message("Boot ROM loaded. Existing SD image retained; mount the boot demo image if needed.",Accent);
        }
        catch(Exception ex) when(ex is IOException or UnauthorizedAccessException or InvalidOperationException or ArgumentException)
        {Message(ex.Message,Orange);}
        OpenStorageWindow();storageWindow?.Refresh();
        OpenVideoWindow();videoWindow?.EnableGuestCapture();
        OpenMonitorWindow();
    }
}
