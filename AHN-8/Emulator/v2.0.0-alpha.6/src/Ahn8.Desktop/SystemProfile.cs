using Avalonia.Controls;

namespace Ahn8.Studio;

public partial class MainWindow
{
    private bool switchingProfile;
    private void InitSystemProfile()
    {
        PhysicalBank.ItemsSource = Enumerable.Range(0,128).Select(n => n.ToString("X2")).ToArray();
        PhysicalBank.SelectedIndex = 0;
        ToolTip.SetTip(SystemSummary,"* Provisional cycles: one per accepted byte plus one internal cycle per CPU boundary. Not hardware cycle-accurate.");
        MachineProfile.SelectionChanged += (_,_) =>
        {
            if (switchingProfile || MachineProfile.SelectedIndex < 0) return;
            Stop();
            try
            {
                machine.SelectProfile(MachineProfile.SelectedIndex == 1);
                SetSpeed();
                if(!machine.IsComputer){videoWindow?.Close();audioWindow?.Close();timingWindow?.Close();inputWindow?.Close();storageWindow?.Close();hostInput?.Dispose();hostInput=null;}
                MemorySource.SelectedIndex = 0;
                Refresh(true);
                Message(machine.IsComputer
                    ? "Computer profile: cold ROM boot; 512 KiB expansion RAM. Unimplemented peripherals read FF."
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

    private void DrawSystemSummary()
    {
        VideoButton.IsVisible=AudioButton.IsVisible=TimingButton.IsVisible=InputButton.IsVisible=StorageButton.IsVisible=machine.IsComputer;
        if (!machine.IsComputer)
        {
            SystemSummary.Text = "ISA v1.0 / Flat 64 KiB";
            return;
        }
        SystemSummary.Text = $"Program {(machine.ProgramRam?"RAM":"ROM")} · Bank {machine.Bank:X2} · {machine.Cycles:N0} cycles*"+(measuredPerformance?$" · {measuredMHz:F2} MHz / {measuredFps:F1} fps":"");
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
