namespace Ahn8.Compiler;

/// <summary>AHN-8 optimization profiles. O1 remains the default for compatibility.</summary>
public enum OptimizationLevel { O0, O1, O2, O3, Os }

public static class OptimizationProfiles
{
    public static bool TryParseFlag(string text,out OptimizationLevel level)
    {
        level=OptimizationLevel.O1;
        switch(text)
        {
            case "-O0":level=OptimizationLevel.O0;return true;
            case "-O1":return true;
            case "-O2":level=OptimizationLevel.O2;return true;
            case "-O3":level=OptimizationLevel.O3;return true;
            case "-Os":level=OptimizationLevel.Os;return true;
            default:return false;
        }
    }
    internal static bool Advanced(this OptimizationLevel level)=>level is OptimizationLevel.O2 or OptimizationLevel.O3 or OptimizationLevel.Os;
    internal static OptimizationLevel Legacy(bool optimize)=>optimize?OptimizationLevel.O1:OptimizationLevel.O0;
}
