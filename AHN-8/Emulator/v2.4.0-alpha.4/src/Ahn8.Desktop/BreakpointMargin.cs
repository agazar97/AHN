using Avalonia;
using Avalonia.Controls;
using Avalonia.Input;
using Avalonia.Media;
using AvaloniaEdit.Rendering;

namespace Ahn8.Studio;

// A dedicated gutter follows AvaloniaEdit's measured visual line positions,
// including vertical scrolling and wrapped/folded document rows.
internal sealed class BreakpointMargin : Control
{
    private readonly TextView view;
    private readonly Func<int,int> marker;
    private readonly Action<int> toggle;
    private static readonly IBrush Back=Brush.Parse("#111822"), DimDot=Brush.Parse("#46596D"),
        ActiveDot=Brush.Parse("#FF7784"), PendingDot=Brush.Parse("#EAB16F");
    public BreakpointMargin(TextView view,Func<int,int> marker,Action<int> toggle)
    {
        this.view=view;
        this.marker=marker;
        this.toggle=toggle;
        Name="BreakpointMargin";
        Width=22;
        Cursor=new Cursor(StandardCursorType.Hand);
        ToolTip.SetTip(this,"Click an executable source line to toggle its breakpoint. Amber means pending rebuild.");
        view.VisualLinesChanged+=(_,_)=>InvalidateVisual();
        view.ScrollOffsetChanged+=(_,_)=>InvalidateVisual();
    }
    public override void Render(DrawingContext context)
    {
        context.FillRectangle(Back,new Rect(Bounds.Size));
        if(!view.VisualLinesValid) return;
        foreach(var visual in view.VisualLines)
        {
            int state=marker(visual.FirstDocumentLine.LineNumber);
            if(state==0) continue;
            Point center=new(Bounds.Width/2,visual.VisualTop-view.VerticalOffset+Math.Min(visual.Height,view.DefaultLineHeight)/2);
            if(state==3) context.DrawEllipse(null,new Pen(PendingDot,1.8),center,5,5);
            else context.DrawEllipse(state==2?ActiveDot:DimDot,null,center,state==2?5:2,state==2?5:2);
        }
    }
    protected override void OnPointerPressed(PointerPressedEventArgs e)
    {
        base.OnPointerPressed(e);
        if(!view.VisualLinesValid||!e.GetCurrentPoint(this).Properties.IsLeftButtonPressed) return;
        double y=e.GetPosition(this).Y+view.VerticalOffset;
        foreach(var visual in view.VisualLines)
        {
            if(y<visual.VisualTop||y>=visual.VisualTop+visual.Height) continue;
            toggle(visual.FirstDocumentLine.LineNumber);
            InvalidateVisual();
            e.Handled=true;
            return;
        }
    }
}

