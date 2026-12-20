using Ahn8;
using Ahn8.Compiler;
using Ahn8.Assembly;
using System.Globalization;

internal static class Program
{
    private const string Usage = """
        AHN-8 v2.3.2-alpha.2   |   ISA v1.0 instruction interpreter

        ahn8 compile SOURCE.c [-o IMAGE] [--asm ASSEMBLY] [--list LISTING] [--symbols TABLE]
        ahn8 assemble SOURCE [-o IMAGE] [--list LISTING] [--symbols TABLE]
        ahn8 compile SOURCE.c -c [-o FILE.a8o]
        ahn8 assemble SOURCE.asm -c [-o FILE.a8o]
        ahn8 link FILE.a8o ... -o IMAGE [--entry SYMBOL] [--map MAP] [--asm ASSEMBLY]
        ahn8 build SOURCE.c HEADER.h SOURCE.asm ... -o IMAGE [--map MAP] [--asm ASSEMBLY]
        ahn8 build PROJECT.a8proj -o IMAGE [--map MAP] [--asm ASSEMBLY]
        ahn8 build --boot SOURCE.c ... -o IMAGE [--map MAP] [--asm ASSEMBLY]
        ahn8 pack-boot IMAGE -o NEW_DISK.img
        ahn8 build --app SOURCE.c ... -o IMAGE
        ahn8 pack-app IMAGE -o NEW_FILE.A8X
        ahn8 make-disk MENU.bin FILE.A8X ... -o NEW_DISK.img
        ahn8 demo [--bus]
        ahn8 run IMAGE [--at HEX] [--trace] [--bus] [--system] [--max N]
        ahn8 debug [IMAGE] [--at HEX] [--system] [--max N]

        Without arguments, run the countdown demo. A .c, .asm or .s input is built
        in memory before run or debug. Otherwise IMAGE is a flat binary at 0000
        with a little-endian reset vector. --at loads raw code at a hex address
        above 0001 and installs that reset vector. N is a decimal step limit.
        Quoted headers are read beside each C source, or supplied to build.
        Target library objects are linked automatically when required.
        --boot links C for the resident BIOS; pack-boot wraps flat stage2 in A8B1.
        --app links for the launcher (main return reboots); -o NAME.A8X packages directly.
        Modules named ovl1_*.c through ovl8_*.c use A8X2, require --app and .A8X output.
        make-disk installs raw A8B1 stage2 and a standard FAT32 partition with A8X files.
        Boot images run only with a compatible resident ROM and mounted SD disk.
        C compilation and project builds accept -O0, -O1 (default), -O2, -O3, -Os.
        Add --artifacts to compile/assemble or build a .a8proj to save a build folder.
        --system selects the Computer profile (32 KiB ROM, 512 KiB banked RAM).
        --banks 128|256 selects the Computer expansion profile (512 KiB / 1 MiB).
        --disk IMAGE mounts a raw image read-only; --disk-write enables host image writes.
        Without --system the original writable flat RAM profile is used.
        In the debugger, type help for commands.
        """;

    public static int Main(string[] args)
    {
        try
        {
            if (args.Length == 0) args = ["demo"];
            string cmd = args[0];
            if (cmd is "help" or "-h" or "--help") { Console.WriteLine(Usage); return 0; }
            if(cmd=="pack-app")
            {
                if(args.Length!=4||args[2]!="-o")throw new ArgumentException("Usage: pack-app IMAGE -o NEW_FILE.A8X");
                DistinctPaths([args[1],args[3]]);
                var bytes=ApplicationImage.Package(File.ReadAllBytes(args[1]));
                using var output=new FileStream(args[3],FileMode.CreateNew,FileAccess.Write);output.Write(bytes);
                Console.WriteLine($"A8X1: {bytes.Length-16} payload bytes -> {args[3]}");return 0;
            }
            if(cmd=="make-disk")
            {
                if(args.Length<5||args[^2]!="-o")throw new ArgumentException("Usage: make-disk MENU.bin FILE.A8X ... -o NEW_DISK.img");
                DistinctPaths(args.Skip(1).Where(p=>p!="-o"));
                var entries=args[2..^2].Select(p=>new Fat32BootDisk.Entry(Path.GetFileName(p),File.ReadAllBytes(p))).ToArray();
                var bytes=Fat32BootDisk.Create(File.ReadAllBytes(args[1]),entries);
                using var output=new FileStream(args[^1],FileMode.CreateNew,FileAccess.Write);output.Write(bytes);
                Console.WriteLine($"FAT32 boot disk: {bytes.Length/512} sectors, {entries.Length} applications -> {args[^1]}");return 0;
            }
            if(cmd=="pack-boot")
            {
                if(args.Length!=4||args[2]!="-o")throw new ArgumentException("Usage: pack-boot IMAGE -o NEW_DISK.img");
                DistinctPaths([args[1],args[3]]);
                var bytes=BootDisk.Package(File.ReadAllBytes(args[1]));
                using var output=new FileStream(args[3],FileMode.CreateNew,FileAccess.Write);
                output.Write(bytes);
                Console.WriteLine($"A8B1: {bytes[517]} payload sectors, CRC {bytes[525]:X2}{bytes[524]:X2}, {bytes.Length} image bytes -> {args[3]}");
                return 0;
            }
            if (cmd is "link" or "build") return Link(args,cmd=="link");
            if (cmd is "assemble" or "compile")
                return args.Skip(2).Contains("-c")?Object(args,cmd=="compile"):Build(args,cmd=="compile");
            if (cmd is not ("run" or "debug" or "demo")) throw new ArgumentException(Usage);
            int max = 1_000_000;
            bool trace = cmd == "demo", bus = false, system=false;
            OptimizationLevel level=OptimizationLevel.O1;
            string? path = null,disk=null;
            bool diskWrite=false;
            int banks=128;bool bankOption=false;
            ushort? origin = null;
            for (int i = 1; i < args.Length; i++)
            {
                string option = args[i];
                switch (option)
                {
                    case "-O0":case "-O1":case "-O2":case "-O3":case "-Os":OptimizationProfiles.TryParseFlag(args[i],out level);break;
                    case "--trace": trace = true; break;
                    case "--bus": bus = true; break;
                    case "--system": system = true; break;
                    case "--banks" when i+1<args.Length: banks=Count(args[++i],256);if(banks is not (128 or 256))throw new ArgumentException("Choose 128 or 256 banks.");bankOption=true;break;
                    case "--disk" when i+1<args.Length: disk=args[++i];break;
                    case "--disk-write": diskWrite=true;break;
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
            bool project=Path.GetExtension(path).ToLowerInvariant()==".a8proj";
            bool c = Path.GetExtension(path).ToLowerInvariant() == ".c";
            bool source = c || project || Path.GetExtension(path).ToLowerInvariant() is ".asm" or ".s";
            if (source && origin.HasValue)
                throw new ArgumentException("--at is for raw binary input.");
            if (!source && new FileInfo(path).Length is < 1 or > FlatRam.Size)
                throw new ArgumentException("An image must contain 1 to 65536 bytes.");
            LinkedImage? linked=project?ProjectCompiler.Build(SourceProject.Deserialize(File.ReadAllText(path)),level):null;
            Compilation? compiled = c ? CCompiler.Compile(File.ReadAllText(path),level,Path.GetFileName(path),Headers(path)) : linked?.IsC==true?ProjectCompiler.DebugInfo(linked):null;
            byte[] image = linked?.Program.Image ?? compiled?.Program.Image ?? (source ? Assembler.Assemble(File.ReadAllText(path)).Image : File.ReadAllBytes(path));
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

            if(bankOption&&!system)throw new ArgumentException("--banks requires --system.");
            if((disk!=null||diskWrite)&&!system)throw new ArgumentException("--disk requires --system.");
            if(diskWrite&&disk==null)throw new ArgumentException("--disk-write requires --disk IMAGE.");
            using Computer? computer=system?new Computer(banks):null;
            if (computer!=null)
            {
                int length = origin is ushort start ? start+image.Length : image.Length;
                if (length > SystemBus.RomSize) throw new ArgumentException("Computer ROM image exceeds 32 KiB.");
                computer.LoadRom(ram.Bytes[..length]);
                if(disk!=null)
                {
                    DistinctPaths([path,disk]);
                    computer.Storage.Mount(disk,diskWrite);
                }
            }
            IInspectableBus memory = computer != null ? computer.Bus : ram;
            var session = new Session(memory, max, trace, bus, computer);
            Console.WriteLine($"AHN-8  |  {Path.GetFileName(path)}  |  {image.Length} bytes");
            session.Reset();
            if (cmd == "debug") return session.Debug();
            int exit = session.Run(max);
            session.PrintState();
            if (compiled != null && exit == 0)
            {
                if (compiled.FaultAt(session.S.PC) is string failure)
                {
                    Console.Error.WriteLine(failure);
                    return 4;
                }
                Console.WriteLine($"main returned {unchecked((short)session.S.Pair(0))}  (RP0 = 0x{session.S.Pair(0):X4})");
            }
            if (cmd == "demo") Console.WriteLine($"Sum at [8000] = {memory.Peek(0x8000):X2}  (expected 06)");
            return exit;
        }
        catch (Exception ex) when (ex is ProjectError or LinkError or CompileError or AssemblyError or IOException or ArgumentException or UnauthorizedAccessException)
        {
            Console.Error.WriteLine(ex.Message);
            return 1;
        }
    }

    private static HeaderResolver Headers(string source,IReadOnlyDictionary<string,HeaderSource>? supplied=null)
    {
        string directory=Path.GetDirectoryName(Path.GetFullPath(source))!;
        return name=>
        {
            if(supplied!=null&&supplied.TryGetValue(name,out var header))return header;
            if(!SourceProject.ValidName(name)||!SourceProject.IsHeader(name))return null;
            string path=Path.Combine(directory,name);
            if(!File.Exists(path))return null;
            if(new FileInfo(path).Length>2_000_000)throw new IOException("Header exceeds 2 MB: "+name);
            return new HeaderSource(name,File.ReadAllText(path));
        };
    }

    private static void DistinctPaths(IEnumerable<string?> paths)
    {
        var seen=new HashSet<string>(StringComparer.OrdinalIgnoreCase);
        foreach(string? path in paths)
            if(path!=null&&!seen.Add(Path.GetFullPath(path))) throw new ArgumentException("Input and output paths must be distinct.");
    }
    private static int Object(string[] args,bool c)
    {
        if(args.Length<3) throw new ArgumentException(Usage);
        string src=args[1],output=Path.ChangeExtension(src,".a8o");
        OptimizationLevel level=OptimizationLevel.O1;
        for(int i=2;i<args.Length;i++)
        {
            if(args[i]=="-c") continue;
            if(OptimizationProfiles.TryParseFlag(args[i],out var selected)){level=selected;continue;}
            if(args[i]=="-o"&&i+1<args.Length) output=args[++i];
            else throw new ArgumentException("Object assembly/compilation accepts -c and -o only.");
        }
        DistinctPaths([src,output]);
        ObjectFile obj=c?CCompiler.CompileObject(File.ReadAllText(src),level,Path.GetFileName(src),Headers(src)):
            Assembler.AssembleObject(File.ReadAllText(src),Path.GetFileName(src));
        string json=obj.Serialize();
        ObjectFile.Deserialize(json);
        File.WriteAllText(output,json);
        Console.WriteLine($"{obj.Name}: {obj.Text.Length} ROM bytes, {obj.BssSize} BSS bytes, {obj.Relocations.Length} relocations -> {output}");
        return 0;
    }
    private static int Link(string[] args,bool onlyObjects)
    {
        List<string> inputs=[];
        string? output=null,map=null,asm=null,entry=null;
        OptimizationLevel level=OptimizationLevel.O1;bool artifacts=false,bootImage=false,appImage=false;
        for(int i=1;i<args.Length;i++)
        {
            string word=args[i];
            if(OptimizationProfiles.TryParseFlag(word,out var selected)){level=selected;continue;}
            if(word=="--artifacts"){artifacts=true;continue;}
            if(word=="--boot"){bootImage=true;continue;}
            if(word=="--app"){appImage=true;bootImage=true;continue;}
            if(!word.StartsWith('-')) { inputs.Add(word); continue; }
            if(i+1==args.Length) throw new ArgumentException("Missing option value.");
            string value=args[++i];
            switch(word)
            {
                case "-o":output=value;break;
                case "--map":map=value;break;
                case "--asm":asm=value;break;
                case "--entry":entry=value;break;
                default:throw new ArgumentException($"Unknown option {word}");
            }
        }
        if(inputs.Count==0||output==null)throw new ArgumentException("Supply inputs and -o IMAGE.");
        DistinctPaths(inputs.Cast<string?>().Concat([output,map,asm]));
        bool project=!onlyObjects&&inputs.Count==1&&inputs[0].EndsWith(".a8proj",StringComparison.OrdinalIgnoreCase);
        if(artifacts&&!project)throw new ArgumentException("--artifacts requires a .a8proj project when linking.");
        LinkedImage result;
        SourceProject? snapshot=null;
        if(!onlyObjects&&inputs.Count==1&&inputs[0].EndsWith(".a8proj",StringComparison.OrdinalIgnoreCase))
        {
            if(entry!=null) throw new ArgumentException("Project has a default entry.");
            snapshot=SourceProject.Deserialize(File.ReadAllText(inputs[0]));
            result=ProjectCompiler.Build(snapshot,level,bootImage,appImage);
        }
        else
        {
            var headerFiles=inputs.Where(SourceProject.IsHeader)
                .ToDictionary(p=>Path.GetFileName(p),p=>new HeaderSource(Path.GetFileName(p),File.ReadAllText(p)),StringComparer.OrdinalIgnoreCase);
            if(onlyObjects&&headerFiles.Count>0)throw new ArgumentException("link expects object files; build accepts headers.");
            result=OverlayProjects.Link(inputs.Where(p=>!SourceProject.IsHeader(p)).Select(p=>onlyObjects?ObjectFile.Deserialize(File.ReadAllText(p)):
                ProjectCompiler.Compile(new(Path.GetFileName(p),File.ReadAllText(p)),level,Headers(p,headerFiles))).ToArray(),level,entry,bootImage,appImage);
        }
        bool packaged=result.OverlayBanks.Length>0||appImage&&output.EndsWith(".a8x",StringComparison.OrdinalIgnoreCase);
        if(result.OverlayBanks.Length>0&&!output.EndsWith(".a8x",StringComparison.OrdinalIgnoreCase))throw new LinkError("Overlay builds require -o NAME.A8X; a flat BIN would discard banks.");
        File.WriteAllBytes(output,packaged?ApplicationImage.Package(result):result.Program.Image);
        if(map!=null)File.WriteAllText(map,result.Map);
        if(asm!=null)File.WriteAllText(asm,result.AssemblyText);
        if(artifacts)Console.WriteLine("Build outputs: "+BuildArtifacts.Write(inputs[0],result.Program,result.IsC?ProjectCompiler.DebugInfo(result):null,result,projectSnapshot:snapshot));
        Console.WriteLine($"Linked {result.Modules.Length} modules, {result.Program.Image.Length} image bytes, {result.BssSize} BSS bytes -> {output}");
        return 0;
    }

    private static int Build(string[] args, bool c)
    {
        if (args.Length < 2) throw new ArgumentException(Usage);
        string input = args[1], output = Path.ChangeExtension(input, ".bin");
        string? list = null, symbols = null, asm = null;
        OptimizationLevel level=OptimizationLevel.O1;bool artifacts=false;
        for (int i = 2; i < args.Length; i++)
        {
            if(OptimizationProfiles.TryParseFlag(args[i],out var selected)){level=selected;continue;}
            if(args[i]=="--artifacts"){artifacts=true;continue;}
            if (i + 1 == args.Length) throw new ArgumentException($"Missing path after {args[i]}.");
            switch (args[i])
            {
                case "-o": output = args[i + 1]; break;
                case "--asm" when c: asm = args[i + 1]; break;
                case "--list": list = args[i + 1]; break;
                case "--symbols": symbols = args[i + 1]; break;
                default: throw new ArgumentException($"Unknown option {args[i]}.");
            }
            i++;
        }
        HashSet<string> paths = new(StringComparer.OrdinalIgnoreCase);
        foreach (var path in new[] { input, output, list, symbols, asm })
            if (path != null && !paths.Add(Path.GetFullPath(path)))
                throw new ArgumentException("Use distinct paths for the source and all outputs.");

        string source = File.ReadAllText(input);
        Compilation? compiled = c ? CCompiler.Compile(source,level,Path.GetFileName(input),Headers(input)) : null;
        var result = compiled?.Program ?? Assembler.Assemble(source);
        if (asm != null) File.WriteAllText(asm, compiled!.AssemblyText);
        File.WriteAllBytes(output, result.Image);
        if (list != null) File.WriteAllText(list, result.ListingText());
        if (symbols != null) File.WriteAllText(symbols, result.SymbolTable + Environment.NewLine);
        if(artifacts)Console.WriteLine("Build outputs: "+BuildArtifacts.Write(input,result,compiled,sourceAssembly:c?null:source,sourceSnapshot:source));
        Console.WriteLine($"{(c ? "Compiled" : "Assembled")} {result.Listing.Count(x => x.Instruction)} instructions, {result.Image.Length} bytes -> {output}");
        return 0;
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
