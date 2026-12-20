using Avalonia;
using Avalonia.Controls;
using Avalonia.VisualTree;
using Avalonia.Input;
using Avalonia.Interactivity;
using System.Runtime.InteropServices;

namespace Ahn8.Studio;

// Windows native gamepad polling is independent of the UI and emulator.
internal sealed class XInputReader:IDisposable
{
    [StructLayout(LayoutKind.Sequential)] internal struct Gamepad
    {public ushort Buttons;public byte LeftTrigger,RightTrigger;public short LX,LY,RX,RY;}
    [StructLayout(LayoutKind.Sequential)] private struct State
    {public uint Packet;public Gamepad Pad;}
    [DllImport("xinput1_4.dll")] private static extern uint XInputGetState(uint index,out State state);
    private readonly int[] reports=new int[2];
    private readonly Thread? thread;
    private volatile bool stop;
    internal string Status {get;private set;}="XInput unavailable on this host";
    internal XInputReader()
    {
        if(!OperatingSystem.IsWindows())return;
        if(Environment.GetEnvironmentVariable("AHN8_DISABLE_XINPUT")=="1"){Status="XInput disabled for managed testing";return;}
        Status="XInput controller slots 1–2";
        thread=new Thread(Poll){IsBackground=true,Name="AHN-8 controller input"};thread.Start();
    }
    internal static ushort Normalize(Gamepad p)
    {
        int b=p.Buttons,result=0;
        if((b&0x2000)!=0)result|=1;       // B
        if((b&0x8000)!=0)result|=2;       // Y
        if((b&0x20)!=0)result|=4;         // Back/Select
        if((b&0x10)!=0)result|=8;         // Start
        if((b&1)!=0||p.LY>=16384)result|=16;
        if((b&2)!=0||p.LY<=-16384)result|=32;
        if((b&4)!=0||p.LX<=-16384)result|=64;
        if((b&8)!=0||p.LX>=16384)result|=128;
        if((b&0x1000)!=0)result|=256;     // A
        if((b&0x4000)!=0)result|=512;     // X
        if((b&0x100)!=0)result|=1024;
        if((b&0x200)!=0)result|=2048;
        return (ushort)result;
    }
    private void Poll()
    {
        try
        {
            while(!stop)
            {
                for(uint i=0;i<2;i++)
                    Volatile.Write(ref reports[i],XInputGetState(i,out var s)==0?0x10000|Normalize(s.Pad):0);
                Thread.Sleep(8);
            }
        }
        catch(DllNotFoundException){Status="XInput 1.4 unavailable";}
        catch(EntryPointNotFoundException){Status="XInputGetState unavailable";}
        finally {for(int i=0;i<2;i++)Volatile.Write(ref reports[i],0);}
    }
    internal (ushort State,bool Connected) Get(int n){int v=Volatile.Read(ref reports[n]);return ((ushort)(v&0xFFF),(v&0x10000)!=0);}
    public void Dispose(){stop=true;thread?.Join();}
}

// UI thread owns host control state. Every guest injection happens between
// bounded worker bursts under the machine gate. Debugger text entry never enters
// the guest: only explicitly captured preview-window physical keys do.
internal sealed class HostInput(Machine machine):IDisposable
{
    private InputDevice? target;
    private ulong generation;
    private XInputReader? reader;
    private readonly HashSet<PhysicalKey> held=[];
    private readonly ushort[] virtualState=new ushort[2];
    private readonly bool[] virtualConnected=new bool[2];
    private bool keyboardConnected=true;
    // 0 keyboard plus P1; 1 keyboard plus P2; 2 keyboard only; 3 P1 only; 4 P2 only.
    private int mode;
    internal int Mode=>mode;
    internal bool KeyboardConnected=>keyboardConnected;
    internal string NativeStatus=>reader is {} r?$"{r.Status} · physical P1={(r.Get(0).Connected?"ON":"OFF")} P2={(r.Get(1).Connected?"ON":"OFF")}":"XInput inactive";
    private int KeyboardPad=>mode is 0 or 3?0:mode is 1 or 4?1:-1;
    private bool EmitKeyboard=>mode<=2;
    internal static ushort? HidUsage(PhysicalKey key)
    {
        if(key>=PhysicalKey.A&&key<=PhysicalKey.Z)return (ushort)(4+(int)key-(int)PhysicalKey.A);
        if(key>=PhysicalKey.Digit1&&key<=PhysicalKey.Digit9)return (ushort)(0x1E+(int)key-(int)PhysicalKey.Digit1);
        if(key>=PhysicalKey.F1&&key<=PhysicalKey.F12)return (ushort)(0x3A+(int)key-(int)PhysicalKey.F1);
        if(key>=PhysicalKey.NumPad1&&key<=PhysicalKey.NumPad9)return (ushort)(0x59+(int)key-(int)PhysicalKey.NumPad1);
        return key switch
        {
            PhysicalKey.Digit0=>0x27,PhysicalKey.Enter=>0x28,PhysicalKey.Escape=>0x29,PhysicalKey.Backspace=>0x2A,
            PhysicalKey.Tab=>0x2B,PhysicalKey.Space=>0x2C,PhysicalKey.Minus=>0x2D,PhysicalKey.Equal=>0x2E,
            PhysicalKey.BracketLeft=>0x2F,PhysicalKey.BracketRight=>0x30,PhysicalKey.Backslash=>0x31,
            PhysicalKey.Semicolon=>0x33,PhysicalKey.Quote=>0x34,PhysicalKey.Backquote=>0x35,
            PhysicalKey.Comma=>0x36,PhysicalKey.Period=>0x37,PhysicalKey.Slash=>0x38,PhysicalKey.CapsLock=>0x39,
            PhysicalKey.PrintScreen=>0x46,PhysicalKey.ScrollLock=>0x47,PhysicalKey.Pause=>0x48,
            PhysicalKey.Insert=>0x49,PhysicalKey.Home=>0x4A,PhysicalKey.PageUp=>0x4B,PhysicalKey.Delete=>0x4C,
            PhysicalKey.End=>0x4D,PhysicalKey.PageDown=>0x4E,PhysicalKey.ArrowRight=>0x4F,
            PhysicalKey.ArrowLeft=>0x50,PhysicalKey.ArrowDown=>0x51,PhysicalKey.ArrowUp=>0x52,
            PhysicalKey.NumLock=>0x53,PhysicalKey.NumPadDivide=>0x54,PhysicalKey.NumPadMultiply=>0x55,
            PhysicalKey.NumPadSubtract=>0x56,PhysicalKey.NumPadAdd=>0x57,PhysicalKey.NumPadEnter=>0x58,
            PhysicalKey.NumPad0=>0x62,PhysicalKey.NumPadDecimal=>0x63,PhysicalKey.IntlBackslash=>0x64,
            PhysicalKey.ContextMenu=>0x65,PhysicalKey.ControlLeft=>0xE0,PhysicalKey.ShiftLeft=>0xE1,
            PhysicalKey.AltLeft=>0xE2,PhysicalKey.MetaLeft=>0xE3,PhysicalKey.ControlRight=>0xE4,
            PhysicalKey.ShiftRight=>0xE5,PhysicalKey.AltRight=>0xE6,PhysicalKey.MetaRight=>0xE7,_=>null
        };
    }
    private static ushort PadBit(PhysicalKey key)=>key switch
    {
        PhysicalKey.X or PhysicalKey.Space=>1,PhysicalKey.S=>2,PhysicalKey.Tab=>4,PhysicalKey.Enter=>8,
        PhysicalKey.ArrowUp=>16,PhysicalKey.ArrowDown=>32,PhysicalKey.ArrowLeft=>64,PhysicalKey.ArrowRight=>128,
        PhysicalKey.Z=>256,PhysicalKey.A=>512,PhysicalKey.Q=>1024,PhysicalKey.W=>2048,_=>0
    };
    private InputDevice? SyncLocked()
    {
        var current=machine.Computer?.Input;
        if(!ReferenceEquals(target,current)||current!=null&&generation!=current.ResetGeneration)
        {
            target=current;generation=current?.ResetGeneration??0;held.Clear();
        }
        if(current!=null)
        {
            current.SetKeyboardConnected(keyboardConnected);
            ushort keyPad=0;foreach(var k in held)keyPad|=PadBit(k);
            for(int i=0;i<2;i++)
            {
                var physical=reader?.Get(i)??default;
                ushort simulated=virtualConnected[i]?virtualState[i]:(ushort)0;
                current.SetPadReport(i,(ushort)(physical.State|simulated|(KeyboardPad==i?keyPad:0)),
                    physical.Connected||virtualConnected[i]||KeyboardPad==i);
            }
        }
        return current;
    }
    internal void Poll()
    {
        if(machine.IsComputer)reader??=new();
        lock(machine.Gate)SyncLocked();
    }
    internal void SetMode(int value){if(value is <0 or >4)return;Release();mode=value;Poll();}
    internal void ConnectKeyboard(bool value){Release();keyboardConnected=value;Poll();}
    internal void Virtual(int n,ushort state,bool connected){virtualState[n]=(ushort)(state&0xFFF);virtualConnected[n]=connected;Poll();}
    internal (ushort State,bool Connected) GetVirtual(int i)=>(virtualState[i],virtualConnected[i]);
    internal void Release()
    {
        lock(machine.Gate)
        {
            SyncLocked()?.ReleaseKeys();held.Clear();SyncLocked();
        }
    }
    internal bool Key(PhysicalKey key,bool down)
    {
        ushort? usage=HidUsage(key);ushort bit=PadBit(key);
        if(!(EmitKeyboard&&usage!=null)&&!(KeyboardPad>=0&&bit!=0))return false;
        lock(machine.Gate)
        {
            var d=SyncLocked();if(d==null)return false;
            if(down?!held.Add(key):!held.Remove(key))return true;
            if(EmitKeyboard&&usage is ushort u)d.HostKey(u,down);
            SyncLocked();return true;
        }
    }
    internal void Inject(byte[] bytes){lock(machine.Gate)SyncLocked()?.InjectKeyboard(bytes);}
    internal void Error(){lock(machine.Gate)SyncLocked()?.ReportError();}
    internal void Attach(Window window,CheckBox capture,Action? changed=null)
    {
        void Event(KeyEventArgs e,bool down)
        {
            if(capture.IsChecked!=true||e.Source is Visual v&&(v is TextBox||v.GetVisualAncestors().OfType<TextBox>().Any()))return;
            if(e.Source is Visual source&&(source is ComboBox||source.GetVisualAncestors().OfType<ComboBox>().Any()))return;
            if(Key(e.PhysicalKey,down)){e.Handled=true;changed?.Invoke();}
        }
        window.AddHandler(InputElement.KeyDownEvent,(_,e)=>Event(e,true),RoutingStrategies.Tunnel);
        window.AddHandler(InputElement.KeyUpEvent,(_,e)=>Event(e,false),RoutingStrategies.Tunnel);
        window.Deactivated+=(_,_)=>{Release();changed?.Invoke();};
        window.Closed+=(_,_)=>Release();
        capture.IsCheckedChanged+=(_,_)=>{if(capture.IsChecked!=true){Release();changed?.Invoke();}};
    }
    public void Dispose(){Release();reader?.Dispose();reader=null;}
}
