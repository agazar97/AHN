using System.Text.Json;

namespace Ahn8.Studio;

internal sealed record StudioPreferences
{
    public bool AudioEnabled {get;set;}=true;
    public int Volume {get;set;}=100;
    public int Target {get;set;}
    public int Optimization {get;set;}=1;
    public int Speed {get;set;}=14;
    public int ExecutionMode {get;set;}=0;
    public bool RealTime {get;set;}=true;
    private static string PathName=>Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData),"AHN-8 Studio","preferences.json");
    internal static StudioPreferences Load()
    {
        if(Environment.GetEnvironmentVariable("AHN8_TEST_PREFERENCES")=="1")return new();
        try{return JsonSerializer.Deserialize<StudioPreferences>(File.ReadAllText(PathName))??new();}
        catch(Exception ex) when(ex is IOException or UnauthorizedAccessException or JsonException){return new();}
    }
    internal void Save()
    {
        if(Environment.GetEnvironmentVariable("AHN8_TEST_PREFERENCES")=="1")return;
        try
        {
            Directory.CreateDirectory(Path.GetDirectoryName(PathName)!);
            string temp=PathName+"."+Guid.NewGuid().ToString("N")+".tmp";
            try{File.WriteAllText(temp,JsonSerializer.Serialize(this));File.Move(temp,PathName,true);}
            finally{if(File.Exists(temp))File.Delete(temp);}
        }
        catch(Exception ex) when(ex is IOException or UnauthorizedAccessException){}
    }
}
public partial class MainWindow
{
    private readonly StudioPreferences preferences=StudioPreferences.Load();
    private readonly AudioOutput hostAudio=new();
    private AudioDevice? hostAudioDevice;
    private bool audioAttempted;
    private bool restoringPreferences;
    private void InitPreferences()
    {
        restoringPreferences=true;
        AudioMute.IsChecked=!preferences.AudioEnabled;
        AudioVolume.Value=Math.Clamp(preferences.Volume,0,100);
        hostAudio.Volume=(int)AudioVolume.Value;
        Speed.SelectedIndex=Math.Clamp(preferences.Speed,0,Speed.Items.Count-1);
        RunMode.SelectedIndex=Math.Clamp(preferences.ExecutionMode,0,1);
        Optimizer.SelectedIndex=Math.Clamp(preferences.Optimization,0,4);
        BuildTarget.SelectedIndex=Math.Clamp(preferences.Target,0,2);
        restoringPreferences=false;
        AudioMute.IsCheckedChanged+=(_,_)=>SetAudioEnabled(AudioMute.IsChecked!=true);
        AudioVolume.ValueChanged+=(_,_)=>{hostAudio.Volume=(int)AudioVolume.Value;preferences.Volume=hostAudio.Volume;preferences.Save();};
        Speed.SelectionChanged+=(_,_)=>SavePreferences();
        RunMode.SelectionChanged+=(_,_)=>SavePreferences();
        Optimizer.SelectionChanged+=(_,_)=>SavePreferences();
        BuildTarget.SelectionChanged+=(_,_)=>SavePreferences();
    }
    private void SavePreferences()
    {
        if(restoringPreferences||loading||changingExample)return;
        preferences.Speed=Speed.SelectedIndex;preferences.ExecutionMode=RunMode.SelectedIndex;preferences.Optimization=Optimizer.SelectedIndex;
        preferences.Target=BuildTarget.SelectedIndex;preferences.Save();
    }
    private void SetAudioEnabled(bool enabled)
    {
        preferences.AudioEnabled=enabled;AudioMute.IsChecked=!enabled;preferences.Save();
        if(!enabled){hostAudio.Dispose();audioAttempted=false;}
        else if(Running&&machine.IsComputer)StartHostAudio();
    }
    private void StartHostAudio()
    {
        if(!machine.IsComputer)return;
        if(!ReferenceEquals(hostAudioDevice,machine.Computer!.Audio))
        {
            DetachHostAudio();hostAudioDevice=machine.Computer.Audio;
            hostAudioDevice.MonitorSampleProduced+=hostAudio.Push;
            hostAudioDevice.ResetCompleted+=hostAudio.Flush;
        }
        if(preferences.AudioEnabled&&!audioAttempted)
        {
            audioAttempted=true;
            _=hostAudio.Open();
        }
    }
    private void DetachHostAudio()
    {
        if(hostAudioDevice!=null){hostAudioDevice.MonitorSampleProduced-=hostAudio.Push;hostAudioDevice.ResetCompleted-=hostAudio.Flush;}
        hostAudioDevice=null;hostAudio.Flush();
    }
}
