using Avalonia;
using Ahn8.Compiler;
using Avalonia.Controls;
using Avalonia.Layout;
using Avalonia.Platform.Storage;

namespace Ahn8.Studio;

public partial class MainWindow
{
    private async Task<bool> CanReplace()
    {
        if (!Dirty) return true;
        if (confirming) return false;
        confirming = true;
        var dialog = new Window
        {
            Title = "Unsaved source", Width = 430, Height = 162, CanResize = false,
            WindowStartupLocation = WindowStartupLocation.CenterOwner
        };
        var cancel = new Button { Content = "Keep editing", IsCancel = true };
        var discard = new Button { Content = "Discard edits" };
        cancel.Click += (_, _) => dialog.Close(false);
        discard.Click += (_, _) => dialog.Close(true);
        dialog.Content = new StackPanel
        {
            Margin = new Thickness(22), Spacing = 24,
            Children =
            {
                new TextBlock { Text = $"Discard unsaved changes to {filename}?", TextWrapping = Avalonia.Media.TextWrapping.Wrap },
                new StackPanel { Orientation = Orientation.Horizontal, Spacing = 12, HorizontalAlignment = HorizontalAlignment.Right,
                    Children = { cancel, discard } }
            }
        };
        try { return await dialog.ShowDialog<bool>(this); }
        finally { confirming = false; }
    }

    private static readonly FilePickerFileType SourceType = new("AHN-8 source") { Patterns = ["*.asm", "*.s"] };
    private static readonly FilePickerFileType CType = new("C source and headers") { Patterns = ["*.c","*.h"] };
    private static readonly FilePickerFileType BinaryType = new("Flat binary") { Patterns = ["*.bin"] };

    private async Task Open()
    {
        Stop();
        try
        {
            var files = await StorageProvider.OpenFilePickerAsync(new()
            {
                Title = "Open source, project or binary (select multiple sources for project)",AllowMultiple=true,
                FileTypeFilter = [new FilePickerFileType("AHN-8 files") { Patterns = ["*.c", "*.h", "*.asm", "*.s", "*.bin","*.a8proj"] }, CType, SourceType, BinaryType, ProjectType]
            });
            if (files.Count == 0) return;
            if(files.Count>1)
            {
                List<ProjectSource> sources=[];
                foreach(var f in files) { using(f) sources.Add(new(f.Name,await ReadSource(f))); }
                var project=new SourceProject(sources.ToArray());project.Validate();
                if(await CanReplace())OpenProject(project,"untitled.a8proj");
                return;
            }
            using var file = files[0];
            if(file.Name.EndsWith(".a8proj",StringComparison.OrdinalIgnoreCase))
            {
                await using var input=await file.OpenReadAsync();
                using var reader=new StreamReader(input);
                var project=SourceProject.Deserialize(await reader.ReadToEndAsync());
                if(await CanReplace())OpenProject(project,file.Name,file.TryGetLocalPath());
                return;
            }
            bool image = file.Name.EndsWith(".bin", StringComparison.OrdinalIgnoreCase);
            await using var stream = await file.OpenReadAsync();
            int max = image ? 65536 : 2_000_000;
            byte[] data = new byte[max + 1];
            int length = await stream.ReadAtLeastAsync(data, data.Length, throwOnEndOfStream: false);
            if (length > max) throw new IOException($"Input exceeds {max:N0} bytes.");
            if (!await CanReplace()) return;
            if (image) OpenImage(file.Name, data[..length]);
            else
            {
                string text=System.Text.Encoding.UTF8.GetString(data,0,length).TrimStart('\uFEFF');
                if(SourceProject.IsHeader(file.Name))OpenProject(new([new(file.Name,text)]),"untitled.a8proj");
                else OpenSource(file.Name,text,path:file.TryGetLocalPath());
            }
        }
        catch (Exception ex) { Message($"Open failed. {ex.Message}", Red); }
    }

    private async Task Save(bool image, bool assembly = false)
    {
        Stop();
        if(InProject&&!image&&!assembly){await SaveProject();return;}
        if (binary || ((image || assembly) && (Stale || program == null)) || (assembly && compiled == null&&linked==null)) return;
        try
        {
            bool overlay=image&&linked?.OverlayBanks.Length>0;
            string ext = image ? (overlay?"a8x":"bin") : isC && !assembly ? "c" : "asm";
            using var file = await StorageProvider.SaveFilePickerAsync(new()
            {
                Title = image ? "Export machine code" : assembly ? "Export generated assembly" : "Save source as",
                SuggestedFileName = Path.ChangeExtension(filename, ext), DefaultExtension = ext,
                FileTypeChoices = [image ? (overlay?new FilePickerFileType("AHN-8 overlay application"){Patterns=["*.a8x"]}:BinaryType) : ext == "c" ? CType : SourceType], ShowOverwritePrompt = true
            });
            if (file == null) return;
            if (image && !file.Name.EndsWith("."+ext, StringComparison.OrdinalIgnoreCase))
                throw new IOException("Choose the required binary output extension.");
            if (!image && !file.Name.EndsWith("."+ext, StringComparison.OrdinalIgnoreCase)
                && !(ext == "asm" && file.Name.EndsWith(".s", StringComparison.OrdinalIgnoreCase)))
                throw new IOException($"Choose a .{ext} file for this source.");
            string text = assembly ? linked?.AssemblyText??compiled!.AssemblyText : Editor.Text;
            var bytes = image ? (overlay?Ahn8.Assembly.ApplicationImage.Package(linked!):program!.Image) : System.Text.Encoding.UTF8.GetBytes(text);
            await using (var stream = await file.OpenWriteAsync())
            {
                if (stream.CanSeek) stream.SetLength(0);
                await stream.WriteAsync(bytes);
            }
            if (!image && !assembly)
            {
                saved = text;
                foreach(var b in sourceBreaks.Where(b=>b.File==filename).ToArray())
                {
                    sourceBreaks.Remove(b);sourceBreaks.Add((file.Name,b.Line));
                }
                filename = file.Name;sourcePath=file.TryGetLocalPath();
                BindSourceBreakpoints();
                SelectExample(-1);
                Header();
            }
            Message($"Saved {file.Name}", Accent);
            if(!image&&!assembly&&!Stale)SaveBuildOutputs();
            DrawLog();
        }
        catch (Exception ex) { Message($"Save failed. {ex.Message}", Red); }
    }
}
