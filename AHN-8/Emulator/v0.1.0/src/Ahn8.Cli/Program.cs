using Ahn8;
using System.Globalization;

internal static class Program
{
    private const string Usage = """
        AHN-8 v0.1.0   |   ISA v1.0 instruction interpreter

        ahn8 demo [--bus]
        ahn8 run IMAGE [--at HEX] [--trace] [--bus] [--max N]
        ahn8 debug [IMAGE] [--at HEX] [--max N]

        Without arguments, run the countdown demo. IMAGE is a flat binary at 0000
        with a little-endian reset vector. --at loads raw code at a hex address
        above 0001 and installs that reset vector. N is a decimal step limit.
        In the debugger, type help for commands.
        """;

    public static int Main(string[] args)
    {
        try
        {
            if (args.Length == 0) args = ["demo"];
            string cmd = args[0];
            if (cmd is "help" or "-h" or "--help") { Console.WriteLine(Usage); return 0; }
            if (cmd is not ("run" or "debug" or "demo")) throw new ArgumentException(Usage);
            int max = 1_000_000;
            bool trace = cmd == "demo", bus = false;
            string? path = null;
            ushort? origin = null;
            for (int i = 1; i < args.Length; i++)
            {
                string option = args[i];
                switch (option)
                {
                    case "--trace": trace = true; break;
                    case "--bus": bus = true; break;
                    case "--at" when i + 1 < args.Length: origin = Hex(args[++i]); break;
                    case "--max" when i + 1 < args.Length: max = Count(args[++i], int.MaxValue); break;
                    default:
                        if (option.StartsWith('-') || path != null || cmd == "demo")
                            throw new ArgumentException($"Unexpected option or missing value: {option}");
                        path = option;
                        break;
                }
            }
            if (path == null && (cmd == "run" || origin.HasValue)) throw new ArgumentException("Supply an image path.");
            path ??= Path.Combine(AppContext.BaseDirectory, "examples", "countdown.bin");
            if (new FileInfo(path).Length is < 1 or > FlatRam.Size)
                throw new ArgumentException("An image must contain 1 to 65536 bytes.");
            var image = File.ReadAllBytes(path);
            var ram = new FlatRam();
            if (origin is ushort at)
            {
                if (at < 2) throw new ArgumentException("--at would overlap the reset vector.");
                ram.Load(image, at);
                ram.Write(0, unchecked((byte)at));
                ram.Write(1, (byte)(at >> 8));
            }
            else
            {
                if (image.Length < 2) throw new ArgumentException("A flat image needs a reset vector.");
                ram.Load(image);
            }

            var session = new Session(ram, max, trace, bus);
            Console.WriteLine($"AHN-8  |  {Path.GetFileName(path)}  |  {image.Length} bytes");
            session.Reset();
            if (cmd == "debug") return session.Debug();
            int exit = session.Run(max);
            session.PrintState();
            if (cmd == "demo") Console.WriteLine($"Sum at [8000] = {ram.Read(0x8000):X2}  (expected 06)");
            return exit;
        }
        catch (Exception ex) when (ex is IOException or ArgumentException or UnauthorizedAccessException)
        {
            Console.Error.WriteLine(ex.Message);
            return 1;
        }
    }

    internal static ushort Hex(string s)
    {
        if (s.StartsWith("0x", StringComparison.OrdinalIgnoreCase)) s = s[2..];
        if (!ushort.TryParse(s, NumberStyles.AllowHexSpecifier, CultureInfo.InvariantCulture, out var value))
            throw new ArgumentException("Expected a hexadecimal address (0000 to FFFF).");
        return value;
    }

    internal static int Count(string s, int maximum)
    {
        if (!int.TryParse(s, out int n) || n < 1 || n > maximum)
            throw new ArgumentException($"Expected a decimal count between 1 and {maximum}.");
        return n;
    }
}
