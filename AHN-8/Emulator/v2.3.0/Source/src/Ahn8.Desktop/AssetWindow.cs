using Avalonia;
using Avalonia.Controls;
using Avalonia.Layout;
using Avalonia.Media;
using Avalonia.Platform.Storage;

namespace Ahn8.Studio;

internal sealed class AssetWindow:Window
{
    private readonly byte[] pixels=new byte[64];
    private readonly ushort[] palette=[0x000,0xFFF,0xF22,0x2F2,0x22F,0xFF2,0x2FF,0xF2F,0x888,0x444,0xF80,0x8F0,0x08F,0x80F,0xF8A,0xABC];
    private readonly Button[] cells=new Button[64];
    private readonly Button[] swatches=new Button[16];
    private readonly TextBox output=new(){AcceptsReturn=true,IsReadOnly=true,FontFamily=new("avares://Ahn8.Studio/Assets#DejaVu Sans Mono"),MinHeight=170,TextWrapping=TextWrapping.Wrap};
    private readonly TextBox rgb=new(){Text="FFF",Width=75};
    private readonly ComboBox type=new(){ItemsSource=new[]{"Sprite / tile (packed 4bpp)","Character (1bpp)","Bitmap (one byte per pixel)","Palette (RGB444)","FM effect"},SelectedIndex=0,Width=250};
    private readonly NumericUpDown note=new(){Minimum=0,Maximum=127,Value=69,Width=80};
    private readonly NumericUpDown volume=new(){Minimum=0,Maximum=255,Value=180,Width=80};
    private readonly NumericUpDown ratio=new(){Minimum=0,Maximum=255,Value=16,Width=80};
    private readonly NumericUpDown index=new(){Minimum=0,Maximum=255,Value=64,Width=80};
    private int selected=1;
    public AssetWindow()
    {
        Title="AHN-8 · Asset editor";Width=730;Height=690;MinWidth=650;MinHeight=600;
        WindowStartupLocation=WindowStartupLocation.CenterOwner;
        var root=new StackPanel{Spacing=10,Margin=new Thickness(14)};
        var header=new WrapPanel{Children={type,new TextBlock{Text="  RGB444",VerticalAlignment=VerticalAlignment.Center},rgb}};
        var apply=new Button{Content="Set colour"};header.Children.Add(apply);apply.Click+=(_,_)=>{if(ushort.TryParse(rgb.Text,System.Globalization.NumberStyles.HexNumber,null,out var value)&&value<=0xFFF){palette[selected]=value;Render();}};
        root.Children.Add(header);
        var swatchPanel=new WrapPanel();for(int i=0;i<16;i++)
        {
            int k=i;var b=new Button{Content=i.ToString("X"),Width=35,Height=32,Margin=new Thickness(2)};
            b.Click+=(_,_)=>{selected=k;rgb.Text=palette[k].ToString("X3");Render();};swatches[i]=b;swatchPanel.Children.Add(b);
        }
        root.Children.Add(swatchPanel);
        var grid=new StackPanel{Spacing=2};
        for(int y=0;y<8;y++)
        {
            var row=new StackPanel{Orientation=Orientation.Horizontal,Spacing=2};
            for(int x=0;x<8;x++)
            {
                int k=y*8+x;var b=new Button{Width=34,Height=30,Padding=new Thickness(0)};
                b.Click+=(_,_)=>{pixels[k]=(byte)selected;Render();};cells[k]=b;row.Children.Add(b);
            }
            grid.Children.Add(row);
        }
        var editor=new StackPanel{Orientation=Orientation.Horizontal,Spacing=18,Children={grid}};
        var actions=new StackPanel{Spacing=8};
        void ActionButton(string name,Action action){var b=new Button{Content=name};b.Click+=(_,_)=>{action();Render();};actions.Children.Add(b);}
        ActionButton("Clear pixels",()=>Array.Clear(pixels));
        ActionButton("Fill with colour",()=>Array.Fill(pixels,(byte)selected));
        ActionButton("Flip horizontally",()=>{for(int y=0;y<8;y++)for(int x=0;x<4;x++)(pixels[y*8+x],pixels[y*8+7-x])=(pixels[y*8+7-x],pixels[y*8+x]);});
        ActionButton("Flip vertically",()=>{for(int y=0;y<4;y++)for(int x=0;x<8;x++)(pixels[y*8+x],pixels[(7-y)*8+x])=(pixels[(7-y)*8+x],pixels[y*8+x]);});
        editor.Children.Add(actions);root.Children.Add(editor);
        var fm=new WrapPanel();
        foreach(var (label,control) in new[]{("MIDI note",note),("Volume",volume),("Ratio Q4.4",ratio),("FM index",index)})
        {fm.Children.Add(new TextBlock{Text=label,VerticalAlignment=VerticalAlignment.Center,Margin=new Thickness(5)});fm.Children.Add(control);control.ValueChanged+=(_,_)=>Render();}
        root.Children.Add(fm);root.Children.Add(output);
        var buttons=new StackPanel{Orientation=Orientation.Horizontal,Spacing=8};
        var copy=new Button{Content="Copy C source"};copy.Click+=async(_,_)=>{if(Clipboard!=null)await Clipboard.SetTextAsync(output.Text??"");};
        var save=new Button{Content="Save C header"};save.Click+=async(_,_)=>{try{using var f=await StorageProvider.SaveFilePickerAsync(new(){Title="Export asset",SuggestedFileName="asset.h",DefaultExtension="h",ShowOverwritePrompt=true});if(f!=null){await using var stream=await f.OpenWriteAsync();if(stream.CanSeek)stream.SetLength(0);await using var writer=new StreamWriter(stream);await writer.WriteAsync(output.Text);}}catch(Exception ex){output.Text=ex.Message;}};
        buttons.Children.Add(copy);buttons.Children.Add(save);root.Children.Add(buttons);
        type.SelectionChanged+=(_,_)=>Render();Content=new ScrollViewer{Content=root};Render();
    }
    private static Color ColorOf(ushort n)=>Color.FromRgb((byte)((n>>8)*17),(byte)(((n>>4)&15)*17),(byte)((n&15)*17));
    private void Render()
    {
        for(int i=0;i<64;i++)cells[i].Background=new SolidColorBrush(ColorOf(palette[pixels[i]]));
        for(int i=0;i<16;i++){swatches[i].Background=new SolidColorBrush(ColorOf(palette[i]));swatches[i].BorderThickness=new Thickness(i==selected?3:1);swatches[i].BorderBrush=Brushes.White;swatches[i].Foreground=i==0?Brushes.White:Brushes.Black;}
        if(type.SelectedIndex==4){output.Text=$"#include <ahn8_audio.h>\nstatic void play_asset(uint16_t voice)\n{{\n    ahn8_audio_note(voice, {note.Value??69}, {volume.Value??180});\n    ahn8_audio_timbre(voice, {ratio.Value??16}, {index.Value??64}, 0);\n}}";return;}
        if(type.SelectedIndex==3){output.Text="#include <stdint.h>\nstatic const uint16_t asset_palette[16] = {"+string.Join(", ",palette.Select(p=>$"0x{p:X3}"))+"};";return;}
        byte[] bytes=type.SelectedIndex switch
        {
            1=>Enumerable.Range(0,8).Select(y=>(byte)Enumerable.Range(0,8).Sum(x=>pixels[y*8+x]!=0?1<<(7-x):0)).ToArray(),
            2=>pixels.ToArray(),
            _=>Enumerable.Range(0,32).Select(i=>(byte)(pixels[i*2]<<4|pixels[i*2+1])).ToArray()
        };
        output.Text="#include <stdint.h>\nstatic const uint8_t asset["+bytes.Length+"] = {\n"+string.Join(",\n",bytes.Chunk(8).Select(row=>"    "+string.Join(", ",row.Select(b=>$"0x{b:X2}"))))+"\n};";
    }
}
public partial class MainWindow
{
    private AssetWindow? assetWindow;
    private void OpenAssets(){if(assetWindow!=null){assetWindow.Activate();return;}var w=new AssetWindow();assetWindow=w;w.Closed+=(_,_)=>assetWindow=null;w.Show(this);}
}
