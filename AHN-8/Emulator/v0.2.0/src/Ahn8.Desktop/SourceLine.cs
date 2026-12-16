using Avalonia.Media;
using AvaloniaEdit.Document;
using AvaloniaEdit.Rendering;

namespace Ahn8.Studio;

internal sealed class SourceLine : DocumentColorizingTransformer
{
    private static readonly IBrush Highlight = Brush.Parse("#1A514A");
    public int Number { get; set; }
    protected override void ColorizeLine(DocumentLine line)
    {
        if (line.LineNumber == Number && line.Length > 0)
            ChangeLinePart(line.Offset, line.EndOffset, element =>
                element.TextRunProperties.SetBackgroundBrush(Highlight));
    }
}
