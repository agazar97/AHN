namespace Ahn8.Compiler;
/// <summary>AHN-8/23 single-byte application text encoding.</summary>
public static class CharacterEncoding
{
    public const string Extension="ŐőŰű┌─┬┐│├┼┤└┴┘╔═╦╗║╠╬╣╚╩╝░▒▓█▲▼";
    public static int Encode(char ch)
    {
        if(ch<128 || ch>=160 && ch<=255)return ch;
        int n=Extension.IndexOf(ch);return n<0?-1:128+n;
    }
    public static char Decode(byte value)=>value>=128&&value<160?Extension[value-128]:(char)value;
}
