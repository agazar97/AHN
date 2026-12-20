using Avalonia.Controls;

namespace Ahn8.Studio;

public partial class MainWindow
{
    private bool switchingProfile;
    private int preferredBankCount=128;
    private void UpdateBankSelector()
    {
        PhysicalBank.SelectedIndex=0;
        PhysicalBank.ItemsSource=Enumerable.Range(0,machine.IsComputer?machine.BankCount:preferredBankCount).Select(n=>n.ToString("X2")).ToArray();
        PhysicalBank.SelectedIndex=0;
    }
    private void ClosePeripheralWindows(bool closeMonitor)
    {
        videoWindow?.Close();audioWindow?.Close();timingWindow?.Close();inputWindow?.Close();storageWindow?.Close();gpioWindow?.Close();hostInput?.Dispose();hostInput=null;
        if(closeMonitor)monitorWindow?.Close();
    }
    private void ConfigureBanks(int banks)
    {
        if(!machine.IsComputer||machine.BankCount==banks)return;
        Stop();ClosePeripheralWindows(false);machine.SelectProfile(true,banks);preferredBankCount=banks;UpdateBankSelector();
        MemorySource.SelectedIndex=0;SetSpeed();Refresh(true);Message($"Cold boot: {banks*4} KiB banked RAM; disk ejected.",Accent);
    }
    private void InitSystemProfile()
    {
        UpdateBankSelector();
        ToolTip.SetTip(SystemSummary,"* Provisional cycles: one per accepted byte plus one internal cycle per CPU boundary. Not hardware cycle-accurate.");
        MachineProfile.SelectionChanged += (_,_) =>
        {
            if (switchingProfile || MachineProfile.SelectedIndex < 0) return;
            Stop();
            try
            {
                if(BootTarget&&MachineProfile.SelectedIndex==0)throw new ArgumentException("The Boot / BIOS target requires the Computer profile. Choose Bare metal first.");
                machine.SelectProfile(MachineProfile.SelectedIndex == 1,preferredBankCount);
                UpdateBankSelector();
                SetSpeed();
                if(!machine.IsComputer)ClosePeripheralWindows(true);
                MemorySource.SelectedIndex = 0;
                Refresh(true);
                Message(machine.IsComputer
                    ? $"Computer profile: cold ROM boot; {machine.BankCount*4} KiB expansion RAM."
                    : "CPU-only profile: flat writable 64 KiB. Current image reloaded.", Accent);
            }
            catch (ArgumentException ex)
            {
                switchingProfile = true;
                MachineProfile.SelectedIndex = machine.IsComputer ? 1 : 0;
                switchingProfile = false;
                Message(ex.Message, Orange);
            }
        };
        MemorySource.SelectionChanged += (_,_) =>
        {
            memoryBase = MemorySource.SelectedIndex == 0 ? (ushort)0x8000 : (ushort)0;
            Address.Text = memoryBase.ToString("X4");
            MemoryScroll.Offset = default;
            DrawMemory();
        };
        PhysicalBank.SelectionChanged += (_,_) => DrawMemory();
    }

    private void DrawSystemSummary(Machine.PerformanceSample? sample=null)
    {
        VideoButton.IsVisible=AudioButton.IsVisible=TimingButton.IsVisible=InputButton.IsVisible=StorageButton.IsVisible=GpioButton.IsVisible=MonitorButton.IsVisible=machine.IsComputer;
        if (!machine.IsComputer)
        {
            SystemSummary.Text = "ISA v1.0 / Flat 64 KiB";
            return;
        }
        SystemSummary.Text = $"Program {((sample?.ProgramRam??machine.ProgramRam)?"RAM":"ROM")} · Bank {(sample?.Bank??machine.Bank):X2} · {(sample?.Cycles??machine.Cycles):N0} cycles*"+(measuredPerformance?$" · {measuredMHz:F2} MHz / {measuredFps:F1} fps":"")+(Playing?" · Play (debugger frozen)":"");
    }

    private int MemoryView => machine.IsComputer && memoryTab == 0 ? Math.Max(0,MemorySource.SelectedIndex) : 0;
    private int MemoryViewSize => MemoryView switch { 1 => SystemBus.RomSize, 3 => SystemBus.BankSize, _ => 65536 };
    private byte InspectMemory(ushort address)
    {
        return machine.PeekPhysical(MemoryView,address%MemoryViewSize,Math.Max(0,PhysicalBank.SelectedIndex));
    }

    private void UpdateMemoryView()
    {
        SystemMemoryBar.IsVisible = machine.IsComputer && memoryTab == 0;
        PhysicalBank.IsEnabled = MemoryView == 3;
        if (machine.IsComputer)
        {
            MemoryMapLabel.Text = $"Active: {(machine.ProgramRam?"RAM":"ROM")} / {machine.Bank:X2}";
            ToolTip.SetTip(MemoryMapLabel,
                "0000–0FFF fixed ROM; 1000–7FFF selectable; 8000–DFFF RAM; E000–EFFF bank; F000–FFFF MMIO."
                + (machine.LastAccess is { } t ? $" Last: {(t.Write?"W":"R")}{t.Address:X4}={t.Value:X2} {t.Region}" + (t.Ignored?" ignored":"") : ""));
        }
    }
}
