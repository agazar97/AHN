using Ahn8.Assembly;

namespace Ahn8.Compiler;

// The C library is target source, compiled to ordinary relocatable AHN-8
// objects. Only families needed to satisfy imports are appended at link time.
public static class RuntimeLibrary
{
    private static string Load(string category,string name)
    {
        using var stream=typeof(RuntimeLibrary).Assembly.GetManifestResourceStream($"Ahn8.Runtime.{category}.{name}")
            ??throw new InvalidOperationException("Missing embedded runtime resource: "+name);
        using var reader=new StreamReader(stream);
        return reader.ReadToEnd();
    }
    internal static readonly IReadOnlyDictionary<string,string> Headers=
        new[]{"stdint.h","stdbool.h","stddef.h","limits.h","float.h","math.h","errno.h","string.h","ctype.h","stdlib.h","stdio.h","ahn8.h","ahn8_fs.h","ahn8_console.h","ahn8_system_console.h","ahn8_console_legacy.h","ahn8_gfx.h","ahn8_audio.h","ahn8_input.h","ahn8_file.h","ahn8_bank.h"}
            .ToDictionary(name=>name,name=>Load("Include",name),StringComparer.Ordinal);
    internal static bool RequiresLink(string header)=>header is "math.h" or "errno.h" or "string.h" or "ctype.h" or "stdlib.h" or "stdio.h" or "ahn8.h" or "ahn8_fs.h" or "ahn8_console.h" or "ahn8_system_console.h" or "ahn8_console_legacy.h" or "ahn8_gfx.h" or "ahn8_audio.h" or "ahn8_input.h" or "ahn8_file.h" or "ahn8_bank.h";

    private sealed record Family(string Name,string[] Exports,string Code)
    {
        internal readonly Lazy<ObjectFile> Object=new(()=>CCompiler.CompileObject(Code,Name));
        internal readonly Lazy<ObjectFile> Unoptimized=new(()=>CCompiler.CompileObject(Code,Name,optimize:false));
        private readonly System.Collections.Concurrent.ConcurrentDictionary<(OptimizationLevel,string),Lazy<ObjectFile>> specialized=new();
        internal ObjectFile Get(OptimizationLevel level,IReadOnlySet<string> required)
        {
            if(level==OptimizationLevel.O0)return Unoptimized.Value;
            if(level==OptimizationLevel.O1)return Object.Value;
            string key=string.Join(",",required.Order(StringComparer.Ordinal));
            return specialized.GetOrAdd((level,key),_=>new Lazy<ObjectFile>(()=>CCompiler.CompileRuntimeObject(Code,Name,level,required.ToHashSet(StringComparer.Ordinal)))).Value;
        }
    }
    private static readonly Family[] Families=[
        new("ahn8_format.c",["snprintf"],Load("Source","ahn8_format.c")),
        new("ahn8_string.c",["memcpy","memmove","memset","memcmp","memchr","strlen","strcpy","strncpy","strcat","strncat","strcmp","strncmp","strchr","strrchr","strstr"],Load("Source","ahn8_string.c")),
        new("ahn8_ctype.c",["isalnum","isalpha","isblank","iscntrl","isdigit","isgraph","islower","isprint","ispunct","isspace","isupper","isxdigit","tolower","toupper"],Load("Source","ahn8_ctype.c")),
        new("ahn8_stdlib.c",["abs","atoi","rand","srand"],Load("Source","ahn8_stdlib.c")),
        new("ahn8_heap.c",["malloc","calloc","realloc","free"],Load("Source","ahn8_heap.c")),
        new("ahn8_wmul.c",["__ahn8_wmul"],Load("Source","ahn8_wmul.c")),
        new("ahn8_wdiv.c",["__ahn8_wdiv"],Load("Source","ahn8_wdiv.c")),
        new("ahn8_softfloat.c",["__ahn8_farith","__ahn8_fcmp","__ahn8_fconvert"],Load("Source","ahn8_softfloat.c")),
        new("ahn8_math_class.c",["fpclassify","fpclassifyf","isnormalf","isnan","isinf","isfinite","isnormal","signbit","fabs","fabsf","copysign","copysignf"],Load("Source","ahn8_math_class.c")),
        new("ahn8_math_round.c",["trunc","floor","ceil","round","truncf","floorf","ceilf","roundf"],Load("Source","ahn8_math_round.c")),
        new("ahn8_math_scale.c",["frexp","ldexp","scalbn","frexpf","ldexpf","scalbnf"],Load("Source","ahn8_math_scale.c")),
        new("ahn8_math_sqrt.c",["sqrt","sqrtf","hypot","hypotf"],Load("Source","ahn8_math_sqrt.c")),
        new("ahn8_math_mod.c",["fmod","fmodf"],Load("Source","ahn8_math_mod.c")),
        new("ahn8_math_trig.c",["sin","cos","tan","sinf","cosf","tanf"],Load("Source","ahn8_math_trig.c")),
        new("ahn8_math_atan.c",["atan","atan2","atanf","atan2f"],Load("Source","ahn8_math_atan.c")),
        new("ahn8_math_asin.c",["asin","acos","asinf","acosf"],Load("Source","ahn8_math_asin.c")),
        new("ahn8_math_exp.c",["exp","expf"],Load("Source","ahn8_math_exp.c")),
        new("ahn8_math_log.c",["log","log2","log10","logf","log2f","log10f"],Load("Source","ahn8_math_log.c")),
        new("ahn8_math_pow.c",["pow","powf"],Load("Source","ahn8_math_pow.c")),
        new("ahn8_errno.c",["errno"],Load("Source","ahn8_errno.c")),
        new("ahn8_strtoint.c",["strtol","strtoul","strtoll","strtoull","atol","atoll","labs","llabs"],Load("Source","ahn8_strtoint.c")),
        new("ahn8_strtofloat.c",["strtod","strtof","atof"],Load("Source","ahn8_strtofloat.c")),
        new("ahn8_string_extra.c",["strspn","strcspn","strpbrk","strtok"],Load("Source","ahn8_string_extra.c"))
    ];

    private static readonly string[] BiosExports=["ahn8_bios_version","ahn8_bank_count","ahn8_bank_select","ahn8_text_reset","ahn8_text_write","ahn8_pad","ahn8_key","ahn8_millis","ahn8_audio_stop","ahn8_sd_init","ahn8_sd_read","ahn8_sd_write","ahn8_sd_capacity","ahn8_reboot","ahn8_bank_current","ahn8_launch_staged"];
    private static readonly Family Hal=new("ahn8_hal.c",["ahn8_video_mode","ahn8_vram_write","ahn8_vram_read","ahn8_palette_set","ahn8_tile_set","ahn8_sprite_set","ahn8_scroll","ahn8_delay_ms","ahn8_wait_vblank","ahn8_tone","ahn8_note_off","ahn8_gpio_config","ahn8_gpio_read","ahn8_gpio_write","ahn8_irq_install","ahn8_irq_mask","ahn8_irq_get_mask"],Load("Source","ahn8_hal.c"));
    private static readonly Family Fs=new("ahn8_fs.c",["ahn8_fs_mount","ahn8_fs_root","ahn8_fs_enter","ahn8_fs_next","ahn8_fs_open","ahn8_fs_read","ahn8_fs_close"],Load("Source","ahn8_fs.c"));
    private static readonly Family Console=new("ahn8_console.c",["ahn8_console_clear","ahn8_console_put","ahn8_console_print","ahn8_console_hex","ahn8_console_backspace","ahn8_console_key"],Load("Source","ahn8_console.c"));
    private static readonly Family Gfx=new("ahn8_gfx.c",["ahn8_gfx_pixel","ahn8_gfx_line","ahn8_gfx_rect","ahn8_gfx_fill_rect","ahn8_gfx_circle","ahn8_gfx_blit","ahn8_gfx_load_font","ahn8_gfx_text"],Load("Source","ahn8_gfx.c"));
    private static readonly Family Audio=new("ahn8_audio.c",["ahn8_audio_hz","ahn8_audio_note","ahn8_audio_volume","ahn8_audio_pan","ahn8_audio_timbre","ahn8_audio_effect","ahn8_audio_master"],Load("Source","ahn8_audio.c"));
    private static readonly Family Input=new("ahn8_input.c",["ahn8_input_poll","ahn8_input_gamepad"],Load("Source","ahn8_input.c"));
    private static readonly Family LargeWrite=new("ahn8_fs_write_large.c",["ahn8_fs_replace_banked","ahn8_fs_replace_banked_at","ahn8_fs_create_banked_at","ahn8_file_rename","ahn8_file_remove"],Load("Source","ahn8_fs_write_large.c"));
    private static readonly Family FileStream=new("ahn8_file.c",["ahn8_file_open","ahn8_file_read","ahn8_file_write","ahn8_file_seek","ahn8_file_tell","ahn8_file_close","ahn8_file_error"],Load("Source","ahn8_file.c"));
    private static readonly Family Stdio=new("ahn8_stdio.c",["printf","puts","putchar","ahn8_console_printf"],Load("Source","ahn8_stdio.c"));
    private static readonly Family SysConsole=new("ahn8_system_console.c",["ahn8_sys_clear","ahn8_sys_print","ahn8_sys_put","ahn8_sys_hex","ahn8_sys_backspace","ahn8_sys_print_uint","ahn8_sys_set_color"],Load("Source","ahn8_system_console.c"));
    private static readonly Family Console2=new("ahn8_console2.c",["ahn8_console2_clear","ahn8_console2_put","ahn8_console2_print","ahn8_console2_hex","ahn8_console2_backspace","ahn8_console_println","ahn8_console_print_int","ahn8_console_print_uint","ahn8_console_set_cursor","ahn8_console_get_cursor","ahn8_console_set_color","ahn8_console_readline"],Load("Source","ahn8_console2.c"));
    private static readonly Family Input2=new("ahn8_input2.c",["ahn8_console2_key","ahn8_console_set_layout","ahn8_console_modifiers"],Load("Source","ahn8_input2.c"));
    private static readonly Lazy<ObjectFile> FontObject=new(()=>Assembler.AssembleObject(Load("Source","ahn8_font.asm"),"ahn8_font.asm"));
    private static readonly Family FsWrite=new("ahn8_fs_write.c",["ahn8_fs_create","ahn8_fs_replace","ahn8_fs_rename","ahn8_fs_remove","ahn8_fs_create_at","ahn8_fs_replace_at","ahn8_fs_remove_at","ahn8_fs_rename_at","ahn8_fs_mkdir_at","ahn8_fs_rmdir_at"],Load("Source","ahn8_fs_write.c"));
    private static readonly Family Bank=new("ahn8_bank.c",["ahn8_bank_read","ahn8_bank_write","ahn8_bank_fill"],Load("Source","ahn8_bank.c"));
    private static readonly Family Exec=new("ahn8_exec.c",["ahn8_exec"],Load("Source","ahn8_exec.c"));
    private static readonly Lazy<ObjectFile> FsCopyObject=new(()=>Assembler.AssembleObject(Load("Source","ahn8_fs_copy.asm"),"ahn8_fs_copy.asm"));
    private static readonly Lazy<ObjectFile> StageObject=new(()=>Assembler.AssembleObject(Load("Source","ahn8_stage.asm"),"ahn8_stage.asm"));
    private static readonly string[] IrqExports=["ahn8_irq_disable","ahn8_irq_enable"];
    private static readonly Lazy<ObjectFile> IrqObject=new(()=>Assembler.AssembleObject(Load("Source","ahn8_irq.asm"),"ahn8_irq.asm"));
    private static readonly Lazy<ObjectFile> BiosObject=new(()=>Assembler.AssembleObject(Load("Source","ahn8_bios.asm"),"ahn8_bios.asm"));

    public static LinkedImage Link(IEnumerable<ObjectFile> objects,string? entry=null,bool optimize=true,bool bootImage=false,bool appImage=false)
        => Link(objects,OptimizationProfiles.Legacy(optimize),entry,bootImage,appImage);
    public static LinkedImage Link(IEnumerable<ObjectFile> objects,OptimizationLevel level,string? entry=null,bool bootImage=false,bool appImage=false)
    {
        if(appImage)bootImage=true;
        var modules=objects.ToList();
        var selected=new Dictionary<string,(int Index,HashSet<string> Roots)>(StringComparer.OrdinalIgnoreCase);
        bool changed;
        do
        {
            changed=false;
            var defined=modules.SelectMany(o=>o.Symbols).Where(s=>s.Global&&s.Section!=ObjectSection.Undefined)
                .Select(s=>s.Name).ToHashSet(StringComparer.OrdinalIgnoreCase);
            var missing=modules.SelectMany(o=>o.Symbols).Where(s=>s.Section==ObjectSection.Undefined&&!defined.Contains(s.Name))
                .Select(s=>s.Name).ToHashSet(StringComparer.OrdinalIgnoreCase);
            if(!bootImage && BiosExports.Concat(IrqExports).Concat(Hal.Exports).Concat(Fs.Exports).Concat(FsWrite.Exports).Concat(Console.Exports).Concat(Console2.Exports).Concat(SysConsole.Exports).Concat(Stdio.Exports).Concat(Gfx.Exports).Concat(Audio.Exports).Concat(Input.Exports).Concat(FileStream.Exports).Concat(LargeWrite.Exports).Concat(Input2.Exports).Concat(Exec.Exports).Concat(Bank.Exports).Append("ahn8_font_load").Any(n=>missing.Contains(Parser.ExternalSymbol(n))))
                throw new LinkError("AHN-8 BIOS/HAL imports require the boot target: ahn8 build --boot ...");
            if(bootImage&&missing.Contains(Parser.ExternalSymbol("ahn8_font_load")))
            {
                if(modules.Any(m=>m.Name.Equals("ahn8_font.asm",StringComparison.OrdinalIgnoreCase)))throw new LinkError("Reserved font module name collision.");
                modules.Add(FontObject.Value);changed=true;
            }
            if(bootImage&&missing.Contains(Parser.ExternalSymbol("ahn8_fs_copy")))
            {
                if(modules.Any(m=>m.Name.Equals("ahn8_fs_copy.asm",StringComparison.OrdinalIgnoreCase)))throw new LinkError("Reserved FS copy module name collision.");
                modules.Add(FsCopyObject.Value);changed=true;
            }
            if(bootImage&&missing.Contains(Parser.ExternalSymbol("ahn8_stage_crc")))
            {
                if(modules.Any(m=>m.Name.Equals("ahn8_stage.asm",StringComparison.OrdinalIgnoreCase)))throw new LinkError("Reserved stage module name collision.");
                modules.Add(StageObject.Value);changed=true;
            }
            if(bootImage&&IrqExports.Any(n=>missing.Contains(Parser.ExternalSymbol(n))))
            {
                if(modules.Any(m=>m.Name.Equals("ahn8_irq.asm",StringComparison.OrdinalIgnoreCase)))throw new LinkError("Reserved IRQ module name collision.");
                modules.Add(IrqObject.Value);changed=true;
            }
            if(bootImage&&BiosExports.Any(n=>missing.Contains(Parser.ExternalSymbol(n))))
            {
                if(modules.Any(m=>m.Name.Equals("ahn8_bios.asm",StringComparison.OrdinalIgnoreCase)))throw new LinkError("Reserved BIOS module name collision.");
                modules.Add(BiosObject.Value);changed=true;
            }
            foreach(var family in bootImage?Families.Append(Hal).Append(Fs).Append(FsWrite).Append(Console).Append(Console2).Append(SysConsole).Append(Stdio).Append(Input2).Append(Gfx).Append(Audio).Append(Input).Append(FileStream).Append(LargeWrite).Append(Exec).Append(Bank):Families)
            {
                var roots=family.Exports.Where(n=>missing.Contains(Parser.ExternalSymbol(n))).ToHashSet(StringComparer.Ordinal);
                if(roots.Count==0)continue;
                if(selected.TryGetValue(family.Name,out var old))
                {
                    roots.UnionWith(old.Roots); // later family may request another export
                    if(roots.SetEquals(old.Roots))throw new LinkError("Runtime export could not be resolved: "+family.Name);
                    modules[old.Index]=family.Get(level,roots);
                    selected[family.Name]=(old.Index,roots);
                }
                else
                {
                    if(modules.Any(m=>m.Name.Equals(family.Name,StringComparison.OrdinalIgnoreCase)))
                        throw new LinkError("Reserved runtime module name collision: "+family.Name);
                    selected.Add(family.Name,(modules.Count,roots));
                    modules.Add(family.Get(level,roots));
                }
                changed=true;
            }
        }while(changed);
        return ObjectLinker.Link(modules,entry,bootImage,appImage);
    }

    public static IEnumerable<(string Name,string Text)> Sources()
    {
        foreach(var p in Headers)yield return (p.Key,p.Value);
        foreach(var family in Families.Append(Hal).Append(Fs).Append(FsWrite).Append(Console).Append(Console2).Append(SysConsole).Append(Stdio).Append(Input2).Append(Gfx).Append(Audio).Append(Input).Append(FileStream).Append(LargeWrite).Append(Exec).Append(Bank))yield return(family.Name,family.Code);
        yield return("ahn8_irq.asm",Load("Source","ahn8_irq.asm"));
        yield return("ahn8_bios.asm",Load("Source","ahn8_bios.asm"));
        yield return("ahn8_fs_copy.asm",Load("Source","ahn8_fs_copy.asm"));
        yield return("ahn8_stage.asm",Load("Source","ahn8_stage.asm"));
        yield return("ahn8_font.asm",Load("Source","ahn8_font.asm"));
    }
}
