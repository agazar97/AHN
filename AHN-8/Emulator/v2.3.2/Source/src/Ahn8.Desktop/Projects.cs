using Ahn8.Assembly;
using Ahn8.Compiler;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Layout;
using Avalonia.Platform.Storage;

namespace Ahn8.Studio;

public partial class MainWindow
{
    private List<ProjectSource>? files;
    private LinkedImage? linked;
    private string? projectBuilt, projectSaved;
    private string projectName="untitled.a8proj";
    private bool switching;
    private int activeFile;
    private bool InProject=>files!=null;
    private bool CProgram=>isC||files?.Any(f=>f.Name.EndsWith(".c",StringComparison.OrdinalIgnoreCase))==true;
    private string ProjectFingerprint()
    {
        if(files==null) return "";
        StoreActive();
        return new SourceProject(files.ToArray()){BuildTarget=BuildTarget.SelectedIndex,Optimization=Optimizer.SelectedIndex}.Serialize();
    }
    private void StoreActive()
    {
        if(files!=null&&!switching&&!loading&&activeFile>=0&&activeFile<files.Count)
            files[activeFile]=files[activeFile] with {Text=Editor.Text};
    }
    private void LeaveProject()
    {
        files=null; linked=null; projectSaved=projectBuilt=null;
        ProjectBar.IsVisible=false;
    }
    internal void OpenProject(SourceProject project,string name,string? path=null)
    {
        project.Validate();
        sourcePath=path;buildOutput=null;stats=null;
        Stop();
        ClearAllBreakpoints();
        SelectExample(-1);
        files=project.Sources.ToList();
        linked=null; program=null; compiled=null;
        projectName=name; projectBuilt=null; builtSource=null;
        activeFile=-1;
        if(project.BuildTarget is int target)BuildTarget.SelectedIndex=target;
        if(project.Optimization is int optimization)Optimizer.SelectedIndex=optimization;
        projectSaved=(project with {BuildTarget=BuildTarget.SelectedIndex,Optimization=Optimizer.SelectedIndex}).Serialize();
        activeFile=-1;
        ProjectBar.IsVisible=true;
        UpdateFilePicker(0);
        binary=Editor.IsReadOnly=false;
        Build();
    }
    private void UpdateFilePicker(int index)
    {
        switching=true;
        ProjectFiles.ItemsSource=files!.Select(f=>f.Name).ToArray();
        ProjectFiles.SelectedIndex=index;
        switching=false;
        ShowProjectFile(index);
    }
    private void ShowProjectFile(int index)
    {
        if(files==null||index<0||index>=files.Count) return;
        if(activeFile==index&&!loading) { StoreActive(); return; }
        StoreActive();
        switching=loading=true;
        activeFile=index;
        filename=files[index].Name;
        Language(SourceProject.IsCFile(filename),true);
        sourceMap=linked?.SourceMap.Where(x=>x.Value.File==filename).ToDictionary(x=>x.Key,x=>x.Value.Line)??[];
        Editor.Text=files[index].Text;
        Editor.Document.UndoStack.ClearAll();
        Editor.CaretOffset=0;
        Editor.ScrollToHome();
        lastEditText=Editor.Text;
        ProjectFiles.SelectedIndex=index;
        switching=loading=false;
        RefreshCColors();
        Header();
        HighlightSource(true);
    }
    private void FollowProjectSource()
    {
        if(files==null||linked==null||Stale||S.Mode!=CpuMode.Run||
            !linked.SourceMap.TryGetValue(S.PC,out var location)||location.File==filename) return;
        int idx=files.FindIndex(f=>f.Name==location.File);
        if(idx>=0) ShowProjectFile(idx);
    }
    private void NewProject()
    {
        OpenProject(new([new("main.c",CTemplate)]),"untitled.a8proj");
    }
    private void AddProjectSource(string ext)
    {
        if(files==null) return;
        Stop();
        StoreActive();
        string name;
        int n=1;
        do name=$"module{n++}{ext}"; while(files.Any(f=>f.Name.Equals(name,StringComparison.OrdinalIgnoreCase)));
        files.Add(new(name,ext==".h"?"#pragma once\n\n// Shared types, constants and function declarations.\n":ext==".c"?"// Add function definitions and extern declarations here.\n":"; Relocatable AHN-8 module\n.section .text\n"));
        UpdateFilePicker(files.Count-1);
        Message("Source added. Build the project to update the linked image.");
    }
    private async Task RenameProjectFile()
    {
        if(files==null||activeFile<0)return;
        Stop();StoreActive();
        string old=files[activeFile].Name;
        var dialog=new Window {Name="RenameDialog",Title="Rename project file",Width=440,Height=205,CanResize=false,WindowStartupLocation=WindowStartupLocation.CenterOwner};
        var entry=new TextBox {Name="RenameInput",Text=old,Watermark="Filename"};
        var error=new TextBlock {Name="RenameError",Foreground=Red,TextWrapping=Avalonia.Media.TextWrapping.Wrap};
        var ok=new Button {Name="RenameConfirm",Content="Rename",IsDefault=true};
        var cancel=new Button {Content="Cancel",IsCancel=true};
        cancel.Click+=(_,_)=>dialog.Close();
        ok.Click+=(_,_)=>{
            try
            {
                string name=entry.Text?.Trim()??"";
                if(name==old){dialog.Close();return;}
                var updated=new SourceProject(files.ToArray()).Rename(old,name);
                int index=activeFile;
                foreach(var b in sourceBreaks.Where(b=>b.File==old).ToArray())
                {sourceBreaks.Remove(b);sourceBreaks.Add((name,b.Line));}
                files=updated.Sources.ToList();
                activeFile=-1;
                UpdateFilePicker(index);
                Message($"Renamed {old} to {name}. Build to update the linked image.",Accent);
                dialog.Close();
            }
            catch(Exception ex) when(ex is LinkError or ArgumentException) {error.Text=ex.Message;}
        };
        dialog.Content=new StackPanel {Margin=new Thickness(20),Spacing=10,Children={
            new TextBlock {Text="New filename"},entry,error,
            new StackPanel {Orientation=Orientation.Horizontal,HorizontalAlignment=HorizontalAlignment.Right,Spacing=10,Children={cancel,ok}}
        }};
        dialog.Opened+=(_,_)=>{entry.Focus();entry.SelectAll();};
        await dialog.ShowDialog(this);
    }

    private static readonly FilePickerFileType ProjectType=new("AHN-8 project"){Patterns=["*.a8proj"]};
    private async Task ImportProjectSources()
    {
        if(files==null) return;
        Stop();
        try
        {
            var selections=await StorageProvider.OpenFilePickerAsync(new()
            {
                Title="Add source files to project",AllowMultiple=true,FileTypeFilter=[CType,SourceType]
            });
            if(selections.Count==0)return;
            var incoming=new List<ProjectSource>();
            foreach(var file in selections)
            {
                using(file) incoming.Add(new(file.Name,await ReadSource(file)));
            }
            StoreActive();
            new SourceProject(files.Concat(incoming).ToArray()).Validate();
            files.AddRange(incoming);
            UpdateFilePicker(files.Count-incoming.Count);
            Message($"Added {incoming.Count} source file(s). Build to link.");
        }
        catch(Exception ex) { Message(ex.Message,Red); }
    }
    private void RemoveProjectSource()
    {
        if(files==null||files.Count<=1)return;
        Stop();
        StoreActive();
        string removed=files[activeFile].Name;
        sourceBreaks.RemoveWhere(b=>b.File==removed);
        int next=Math.Min(activeFile,files.Count-2);
        files.RemoveAt(activeFile);
        activeFile=-1;
        UpdateFilePicker(next);
        Message($"Removed {removed} from the in-memory project. Build to link.");
    }
    private static async Task<string> ReadSource(IStorageFile file)
    {
        await using var stream=await file.OpenReadAsync();
        byte[] bytes=new byte[2_000_001];
        int n=await stream.ReadAtLeastAsync(bytes,bytes.Length,false);
        if(n==bytes.Length)throw new IOException("Source exceeds 2 MB.");
        return System.Text.Encoding.UTF8.GetString(bytes,0,n).TrimStart('\uFEFF');
    }
    private async Task SaveProject()
    {
        Stop();
        try
        {
            string json=ProjectFingerprint();
            using var file=await StorageProvider.SaveFilePickerAsync(new()
            {
                Title="Save project and all its source files",SuggestedFileName=projectName,
                DefaultExtension="a8proj",FileTypeChoices=[ProjectType],ShowOverwritePrompt=true
            });
            if(file==null)return;
            if(!file.Name.EndsWith(".a8proj",StringComparison.OrdinalIgnoreCase))throw new IOException("Choose a .a8proj file.");
            await using(var stream=await file.OpenWriteAsync())
            {
                if(stream.CanSeek)stream.SetLength(0);
                await stream.WriteAsync(System.Text.Encoding.UTF8.GetBytes(json));
            }
            projectSaved=json;projectName=file.Name;sourcePath=file.TryGetLocalPath();Header();
            Message($"Saved {projectName}",Accent);
            if(!Stale&&program!=null)SaveBuildOutputs();
            DrawLog();
        }
        catch(Exception ex){Message(ex.Message,Red);}
    }
    private async Task ExportObjects()
    {
        if(linked==null||Stale)return;
        Stop();
        try
        {
            // Save one portable archive of real object files and the link map.
            using var file=await StorageProvider.SaveFilePickerAsync(new()
            {
                Title="Export relocatable object files and map",SuggestedFileName=Path.ChangeExtension(projectName,".zip"),
                DefaultExtension="zip",FileTypeChoices=[new("Object archive"){Patterns=["*.zip"]}],ShowOverwritePrompt=true
            });
            if(file==null)return;
            using var bytes=new MemoryStream();
            using(var zip=new System.IO.Compression.ZipArchive(bytes,System.IO.Compression.ZipArchiveMode.Create,true))
            {
                foreach(var o in linked.Modules.Select(m=>m.Object).Concat(linked.OverlayObjects))
                {
                    using var writer=new StreamWriter(zip.CreateEntry(o.Name+".a8o").Open());
                    writer.Write(o.Serialize());
                }
                using(var writer=new StreamWriter(zip.CreateEntry("link.map").Open()))writer.Write(linked.Map);
                if(linked.OverlayBanks.Length>0)
                {
                    using var appStream=zip.CreateEntry("MYAPP.A8X").Open();
                    appStream.Write(Ahn8.Assembly.ApplicationImage.Package(linked));
                }
            }
            await using var output=await file.OpenWriteAsync();
            if(output.CanSeek)output.SetLength(0);
            bytes.Position=0;await bytes.CopyToAsync(output);
            Message($"Exported {linked.Modules.Length} object files and link map",Accent);
        }
        catch(Exception ex){Message(ex.Message,Red);}
    }
}

