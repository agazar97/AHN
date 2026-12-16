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
                if(!machine.IsComputer){videoWindow?.Close();audioWindow?.Close();}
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
        VideoButton.IsVisible=AudioButton.IsVisible=machine.IsComputer;
        if (machine.Computer is not { } system)
        {
            SystemSummary.Text = "ISA v1.0 / Flat 64 KiB";
            return;
        }
        var b = system.Bus;
        SystemSummary.Text = $"Program { (b.ProgramRam ? "RAM" : "ROM") } · Bank {b.Bank:X2} · {system.Cycles:N0} cycles*";
    }

    private int MemoryView => machine.IsComputer && memoryTab == 0 ? Math.Max(0,MemorySource.SelectedIndex) : 0;
    private int MemoryViewSize => MemoryView switch { 1 => SystemBus.RomSize, 3 => SystemBus.BankSize, _ => 65536 };
    private byte InspectMemory(ushort address)
    {
        var b = machine.Computer?.Bus;
        if (b == null) return machine.Peek(address);
        int a = address % MemoryViewSize;
        return MemoryView switch
        {
            1 => b.Rom[a],
            2 => b.FixedRam[a],
            3 => b.Expansion[Math.Max(0,PhysicalBank.SelectedIndex)*SystemBus.BankSize+a],
            _ => b.Peek(address)
        };
    }

    private void UpdateMemoryView()
    {
        SystemMemoryBar.IsVisible = machine.IsComputer && memoryTab == 0;
        PhysicalBank.IsEnabled = MemoryView == 3;
        if (machine.Computer is { } system)
        {
            var b = system.Bus;
            MemoryMapLabel.Text = $"Active: {(b.ProgramRam?"RAM":"ROM")} / {b.Bank:X2}";
            ToolTip.SetTip(MemoryMapLabel,
                "0000–0FFF fixed ROM; 1000–7FFF selectable; 8000–DFFF RAM; E000–EFFF bank; F000–FFFF MMIO."
                + (b.LastAccess is { } t ? $" Last: {(t.Write?"W":"R")}{t.Address:X4}={t.Value:X2} {t.Region}" + (t.Ignored?" ignored":"") : ""));
        }
    }
}
