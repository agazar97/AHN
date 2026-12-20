using Ahn8.Compiler;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Layout;
using Avalonia.Media;
using System.Text.RegularExpressions;

namespace Ahn8.Studio;

internal sealed class SdkReferenceWindow : Window
{
    private sealed record Entry(string Header,string Function,string Prototype,string Description,string Source)
    {
        public override string ToString()=>Function+"   ["+Header+"]";
    }
    private readonly TextBox search=new(){Name="SdkSearch",Watermark="Search function, header, or description…"};
    private readonly ComboBox headers=new(){Name="SdkHeaders",MinWidth=185};
    private readonly ListBox functions=new(){Name="SdkFunctions"};
    private readonly TextBlock heading=new(){FontSize=22,FontWeight=FontWeight.Bold,TextWrapping=TextWrapping.Wrap};
    private readonly TextBox prototype=new(){IsReadOnly=true,TextWrapping=TextWrapping.Wrap,FontFamily=new("monospace")};
    private readonly TextBlock description=new(){Name="SdkDescription",TextWrapping=TextWrapping.Wrap};
    private readonly TextBox headerText=new(){IsReadOnly=true,AcceptsReturn=true,TextWrapping=TextWrapping.NoWrap,FontFamily=new("monospace")};
    private readonly Button copy=new(){Content="Copy declaration",IsEnabled=false};
    private readonly Entry[] entries;
    internal SdkReferenceWindow()
    {
        Title="AHN-8 Studio · SDK Reference";Width=1040;Height=690;MinWidth=760;MinHeight=485;WindowStartupLocation=WindowStartupLocation.CenterOwner;
        var source=RuntimeLibrary.Sources().Where(p=>p.Name.StartsWith("ahn8_",StringComparison.Ordinal)||p.Name=="ahn8.h")
            .Where(p=>p.Name.EndsWith(".h",StringComparison.Ordinal)).ToArray();
        entries=source.SelectMany(p=>Regex.Matches(p.Text,@"(?m)^\s*(\w+\s+(ahn8_\w+)\([^\r\n;]*\);)\s*$").Cast<Match>()
            .Select(m=>new Entry(p.Name,m.Groups[2].Value,m.Groups[1].Value,
                SdkReferenceCatalog.Descriptions.GetValueOrDefault(m.Groups[2].Value,"See the header declaration and comments."),p.Text)))
            .OrderBy(x=>x.Function,StringComparer.Ordinal).ThenBy(x=>x.Header,StringComparer.Ordinal).ToArray();
        headers.ItemsSource=new[]{"All SDK headers"}.Concat(source.Select(p=>p.Name).Order()).ToArray();headers.SelectedIndex=0;
        var root=new Grid{Margin=new Thickness(18),RowDefinitions=new RowDefinitions("Auto,Auto,*"),RowSpacing=12};
        root.Children.Add(new TextBlock{Text="SDK Reference  •  BIOS 1.3",FontWeight=FontWeight.Bold,FontSize=24});
        var filter=new Grid{ColumnDefinitions=new ColumnDefinitions("*,Auto"),ColumnSpacing=12};
        filter.Children.Add(search);Grid.SetColumn(headers,1);filter.Children.Add(headers);Grid.SetRow(filter,1);root.Children.Add(filter);
        var body=new Grid{ColumnDefinitions=new ColumnDefinitions("2*,3*"),ColumnSpacing=16};
        body.Children.Add(functions);
        var details=new Grid{RowDefinitions=new RowDefinitions("Auto,Auto,Auto,Auto,*"),RowSpacing=10};
        void Put(Control c,int row){Grid.SetRow(c,row);details.Children.Add(c);}
        Put(heading,0);Put(prototype,1);Put(description,2);Put(copy,3);
        Put(new TabControl{ItemsSource=new[]{new TabItem{Header="Header source, constants and types",Content=headerText}}},4);
        Grid.SetColumn(details,1);body.Children.Add(details);Grid.SetRow(body,2);root.Children.Add(body);Content=root;
        search.TextChanged+=(_,_)=>Filter();
        headers.SelectionChanged+=(_,_)=>Filter();
        functions.SelectionChanged+=(_,_)=>ShowEntry();
        copy.Click+=async(_,_)=>{if(Clipboard!=null&&functions.SelectedItem is Entry e)await Clipboard.SetTextAsync("#include <"+e.Header+">\n"+e.Prototype);};
        Filter();
    }
    private void Filter()
    {
        string header=headers.SelectedItem as string??"All SDK headers",q=search.Text?.Trim()??"";
        var filtered=entries.Where(e=>(headers.SelectedIndex<=0||e.Header==header)&&
            (e.Function+" "+e.Header+" "+e.Prototype+" "+e.Description).Contains(q,StringComparison.OrdinalIgnoreCase)).ToArray();
        functions.ItemsSource=filtered;functions.SelectedIndex=filtered.Length>0?0:-1;ShowEntry();
    }
    private void ShowEntry()
    {
        if(functions.SelectedItem is not Entry e)
        {heading.Text="No matching SDK functions";prototype.Text=description.Text=headerText.Text="";copy.IsEnabled=false;return;}
        heading.Text=e.Function;prototype.Text="#include <"+e.Header+">\n"+e.Prototype;
        description.Text=e.Description;headerText.Text=e.Source;copy.IsEnabled=true;
    }
}
