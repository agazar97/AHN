#!/usr/bin/env python3
"""Regenerate the illustrated AHN-8 Studio user guide from source-release screenshots."""
from pathlib import Path
import os
from xml.sax.saxutils import escape
from reportlab.lib import colors
from reportlab.lib.pagesizes import A4
from reportlab.lib.styles import ParagraphStyle
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer, Table, TableStyle, Image, PageBreak, Preformatted
from PIL import Image as PILImage

ROOT=Path(__file__).resolve().parent.parent
OUTPUT=Path(__file__).resolve().parent/'AHN-8_Studio_v1.0.0_User_Guide.pdf'
FONT=Path(os.environ.get('AHN8_GUIDE_FONT_DIR','/usr/share/fonts/truetype/dejavu'))
for name,filename in [('Body','DejaVuSans.ttf'),('Bold','DejaVuSans-Bold.ttf'),('Mono','DejaVuSansMono.ttf')]:
    pdfmetrics.registerFont(TTFont(name,str(FONT/filename)))
pdfmetrics.registerFontFamily('Body',normal='Body',bold='Bold')
NAVY='#152538'; TEAL='#007762'; GRAY='#526277'; PALE='#EDF4F4'; INK='#172B40'
W,H=A4; M=40; WIDTH=W-2*M
ST={
 'body':ParagraphStyle('Body',fontName='Body',fontSize=10.4,leading=15.3,textColor=colors.HexColor(INK),spaceAfter=9),
 'small':ParagraphStyle('Small',fontName='Body',fontSize=8.5,leading=12.1,textColor=colors.HexColor(GRAY),spaceAfter=7),
 'table':ParagraphStyle('Table',fontName='Body',fontSize=9.0,leading=12.5,textColor=colors.HexColor(INK)),
 'th':ParagraphStyle('TH',fontName='Bold',fontSize=9.0,leading=12.5,textColor=colors.white),
 'h1':ParagraphStyle('H1',fontName='Bold',fontSize=24,leading=29,textColor=colors.HexColor(NAVY),spaceAfter=15),
 'h2':ParagraphStyle('H2',fontName='Bold',fontSize=13,leading=18,textColor=colors.HexColor(TEAL),spaceBefore=7,spaceAfter=5),
 'hero':ParagraphStyle('Hero',fontName='Bold',fontSize=39,leading=45,textColor=colors.HexColor(NAVY),spaceAfter=13),
 'code':ParagraphStyle('Code',fontName='Mono',fontSize=8.5,leading=12.0,textColor=colors.HexColor(INK),spaceBefore=3,spaceAfter=3),
}
story=[]
def p(s,style='body'): story.append(Paragraph(s,ST[style]))
def h(s): p(s,'h2')
def page(num,title):
    story.append(PageBreak());p(f'USER GUIDE  /  {num:02d}', 'small');p(title,'h1')
def code(s):
    t=Table([[Preformatted(s.strip(),ST['code'])]],colWidths=[WIDTH]);t.setStyle(TableStyle([('BACKGROUND',(0,0),(-1,-1),colors.HexColor(PALE)),('BOX',(0,0),(-1,-1),0.5,colors.HexColor('#C7D9D9')),('LEFTPADDING',(0,0),(-1,-1),10),('RIGHTPADDING',(0,0),(-1,-1),8),('TOPPADDING',(0,0),(-1,-1),7),('BOTTOMPADDING',(0,0),(-1,-1),7)]));story.extend([t,Spacer(1,9)])
def pic(name,caption,width=WIDTH):
    path=ROOT/(name+'.png')
    with PILImage.open(path) as im: a,b=im.size
    story.append(Image(str(path),width=width,height=width*b/a));story.append(Spacer(1,5));p(caption,'small')
def table(head,rows,widths):
    data=[[Paragraph(escape(str(x)),ST['th']) for x in head]]+[[Paragraph(escape(str(x)),ST['table']) for x in row] for row in rows]
    t=Table(data,colWidths=[WIDTH*x for x in widths],repeatRows=1,hAlign='LEFT')
    t.setStyle(TableStyle([('BACKGROUND',(0,0),(-1,0),colors.HexColor(NAVY)),('ROWBACKGROUNDS',(0,1),(-1,-1),[colors.white,colors.HexColor(PALE)]),('VALIGN',(0,0),(-1,-1),'TOP'),('LEFTPADDING',(0,0),(-1,-1),8),('RIGHTPADDING',(0,0),(-1,-1),8),('TOPPADDING',(0,0),(-1,-1),6),('BOTTOMPADDING',(0,0),(-1,-1),6),('LINEBELOW',(0,0),(-1,0),0.5,colors.HexColor(NAVY))]));story.extend([t,Spacer(1,8)])
def footer(c,d):
    c.setStrokeColor(colors.HexColor('#CCD7DF'));c.line(M,35,W-M,35)
    c.setFont('Body',8);c.setFillColor(colors.HexColor(GRAY))
    c.drawString(M,22,'AHN-8 STUDIO  /  1.0.0  •  ISA 1.0')
    c.drawRightString(W-M,22,f'{d.page}')
    c.setTitle('AHN-8 Studio v1.0.0 — User Guide');c.setAuthor('AHN-8 Project')
p('AHN-8 PROJECT   /   SOFTWARE TOOLCHAIN','small')
story.append(Spacer(1,20))
p('AHN-8 Studio','hero');p('Version 1.0.0','h1')
p('User guide for the original AHN-8 8-bit CPU: write C or assembly, build a complete executable image, and debug it in the instruction-level emulator.')
pic('Studio-Watches','Studio v1.0.0 paused at a C breakpoint in the Telemetry example. The Watches and Stats tabs are open.')
table(['In this guide','Pages'],[('Installing and navigating Studio','2–3'),('First programs, multi-file projects','4–6'),('Source debugging and inspection','7–8'),('Output files, memory model, CLI and verification','9–12')],[.78,.22])
p('December 2026  •  Windows x64 release  •  Freestanding C subset','small')
page(2,'Install or run Studio')
h('Option A — Windows setup')
p('Obtain the v1.0.0 <b>Setup_x64.exe</b> release file. Compare its SHA-256 hash with the supplied SHA256SUMS file before running it. Setup is offline and installs for your current user, without a separate .NET runtime or administrator rights.')
code(r'Get-FileHash .\AHN-8_Studio_v1.0.0_Setup_x64.exe -Algorithm SHA256')
p('Run setup, confirm the destination, and choose whether to add a desktop shortcut. Launch from the final prompt or find <b>AHN-8 Studio</b> in Start. The installed files are here:')
code(r'%LOCALAPPDATA%\Programs\AHN-8 Studio')
p('The setup is unsigned; Windows may show a reputation warning. Only run it if you trust the release and have verified its checksum. Follow organizational security policies. Do not disable protective software.')
h('Option B — portable build')
p('Extract the entire Windows_x64.zip to a directory you can write to. Open <b>Ahn8.Studio.exe</b> inside AHN-8-Studio, keeping all adjacent DLLs and data files. No system registration is needed. Ahn8.Cli.exe works from the same directory.')
h('Upgrade or remove')
p('Close Studio and CLI before running setup again. Store your .c, .asm and .a8proj work in a separate project directory, not in the application folder. Setup retains modified or extra files in the prior installation backup when needed.')
p('To remove the installed copy, open Settings → Apps → Installed apps → AHN-8 Studio → Uninstall, or use its Start menu uninstall shortcut. Setup removes unchanged owned files, preserving modified or extra ones. A temporary uninstall worker can remain in TEMP if Windows cannot schedule its removal.')
h('Supported environment and validation')
p('This package targets Windows x64 (Windows 10/11 with .NET 10 platform compatibility). The prior Studio 0.7.0 was user-tested on Windows. The 1.0.0 managed test suite and package/file checks passed; native Windows installation and removal have not yet been exercised in the release build environment.')
page(3,'Find your way around')
pic('Studio','C source, disassembly and CPU state at a breakpoint. Registers and values are hexadecimal unless the panel labels otherwise.')
table(['Area','What you can do'],[
 ('Top commands','Project, New C, New ASM, Open, Save as, Export ASM/BIN. Choose built-in examples.'),
 ('Execution toolbar','Compile/Assemble, Run/Pause, Step ASM, Into, Over, Reset; speed and O0/O1.'),
 ('Source editor','Edit text, view coloring, click the gutter or press F9 to set a breakpoint.'),
 ('Disassembly / CPU','Inspect instruction address, bytes, mnemonic, PC, SP, registers and flags; inject IRQ/NMI for ISA testing.'),
 ('Lower left','Memory, Variables, Watches, Stack, Symbols.'),
 ('Lower right','Trace, Bus, Breakpoints, Build, Stats. Inspect actual execution and output files.')
],[.25,.75])
p('At low speeds the GUI can follow individual instructions; faster modes are convenient for longer programs. Full speed is host-dependent, not a 4 MHz hardware simulation. The retired counter counts completed instructions.')
page(4,'Your first C program')
p('Studio opens the Fibonacci example. Select <b>Run</b> or F5 to execute it; the final RP0 value is 0059 (89 decimal). Memory starting at 8000 holds the twelve terms. Select New C to write your own program:')
code('''#include <stdint.h>
uint8_t result;
int main(void)
{
    result = 6 * 7;
    return result;
}''')
p('Press Ctrl+Enter to compile and load, then F5 to run. The startup code initializes globals and calls main. Your program returns 42 through RP0 (002A hexadecimal) and halts. In Memory, address 8000 contains 2A.')
pic('Studio-Maze','A larger C example: the maze solver. The example runs to RP0=0020 (32 decimal moves).')
p('Save the file before building if you want persistent build outputs. Changing source invalidates the previous loaded image until it is rebuilt; compiler diagnostics point to source lines.')
page(5,'Your first assembly program')
p('Choose New ASM. Enter a reset vector at 0000 and instructions at the normal program origin 1000. The assembler emits the complete flat load image.')
code('''.equ OUTPUT, 0x8000
.org 0
.word start

.org 0x1000
start:
    LDI R1, 42
    ST [OUTPUT], R1
    HALT''')
p('Build with Ctrl+Enter. F12 steps once: LDI loads R1 with 2A; ST writes the value to RAM at 8000; HALT stops execution. F5 runs continuously. The Memory tab displays 2A at 8000. Use the Bus tab to inspect memory read/write events for the executed instruction.')
h('Address, data and instruction syntax')
table(['Syntax','Meaning'],[
 ('.org address','Set assembly origin; holes in the image are zero-filled.'),
 ('.byte / .word','Emit byte / little-endian 16-bit values.'),
 ('.equ NAME, expr','Define an address or value constant.'),
 ('label:','Define a symbolic instruction/data address.'),
 ('R0–R7, RP0–RP3','Byte registers and 16-bit register pairs.'),
 ('[address], [RP2]','Bracket syntax denotes a memory operand; mnemonic selects addressing mode.'),
 ('; comment','Comment to end of line.')
],[.35,.65])
p('The instruction encoding and legal combinations are authoritative in the bundled AHN-8 ISA Specification v1.0. See README.md for additional assembler examples and exact operand syntax. The assembler flags illegal register/addressing combinations, overlap and out-of-range branches. It does not silently rewrite an invalid instruction.')
page(6,'Organize a multi-file project')
p('Choose Project to create an embedded .a8proj. Use +C, +H, +ASM or Import to add files. Rename changes the selected file name and updates quoted includes when renaming a header. Use the file selector to work across translation units; remove a file with ×. For example:')
h('math.h')
code('''#pragma once
int square(int x);''')
h('math.c')
code('''#include "math.h"
int square(int x) { return x * x; }''')
h('main.c')
code('''#include "math.h"
int main(void) { return square(6) + 6; }''')
p('Save as a .a8proj in your project directory. Build and Run. Expect RP0=002A. Each C unit is compiled into a relocatable .a8o; the linker resolves symbols and adds the startup and required runtime families. Headers supply declarations and are not separate executable modules.')
pic('Studio-Runtime','Runtime example, including a header with executable code. Project-aware breakpoints follow the source file.',width=402)
page(7,'Debug source and machine code')
table(['Shortcut','Action'],[
 ('F5','Run / pause (run from HALT resets first)'),
 ('F9','Toggle source breakpoint on caret line'),
 ('F10','C Step Over; one machine boundary in ASM-only mode'),
 ('F11','C Step Into, including called functions'),
 ('F12','Step ASM: one instruction or interrupt entry'),
 ('Ctrl+Enter','Build and load'),
 ('Ctrl+R','Reset CPU; RAM is preserved by reset'),
 ('Ctrl+O / Ctrl+S','Open / save')
],[.29,.71])
p('Click the gutter next to an executable C line (gray marker). A red dot is a resolved breakpoint; amber means pending after edits or not yet mapped. F5 stops before the breakpointed instruction. Both C stepping modes obey user breakpoints, follow project files and stop at halt/fault or a 50,000-event command budget. On F10 calls at the current line are normally skipped; F11 can enter them.')
pic('Studio-Step-Into','Source stepping follows code across project files. Use F12 for instructions that do not map to editable source.',width=395)
p('Source stepping is line-based, not statement-based. Optimized code may map fewer lines. Step-out and caller-frame unwinding are not implemented. Reset clears measured peaks and execution state; C startup initializes its relevant globals again.')
page(8,'Inspect values and watches')
pic('Studio-Typed-Variables','Expand the triangles in Variables to inspect nested records and arrays, including signed fields.')
p('Variables lists typed globals, active locals and parameters during C debugging. Values reflect target widths and little-endian representation. Arrays preview up to 12 elements; use a watch for a valid later index.')
p('In the built-in Telemetry example, set a breakpoint on the return statement (line 40). Run, select Watches, enter each expression and click Add. These values should appear:')
table(['Read-only expression','Expected value'],[
 ('last.reading','20'),('samples[1].reading','−3'),('history[1][2] + totals[0]','38'),('STORE + 1','2')
],[.72,.28])
p('Watches support member/index access, pointers, arithmetic, comparisons and logical operators. They do not execute target functions or change CPU state. Invalid expressions display diagnostics; actual array bounds are checked, but arbitrary pointer allocation bounds are not tracked. Casts, sizeof, assignments and function calls are not available in watches. Breakpoints and watches are session-local.')
page(9,'Build outputs and statistics')
p('When you build a saved project, Studio writes a new generation beside the .a8proj. Use Stats → Outputs to open it. latest.txt identifies the most recent successful build; earlier generations remain until you remove them.')
code('''controller.a8proj
controller.build/
    latest.txt
    build-YYYYMMDD-HHMMSS-xxxxxxxx/
        project.a8proj     exact source snapshot
        image.bin          flat load image
        linked.asm         reassemblable assembly
        link.map           resolved section/symbol map
        listing.txt        address + machine bytes + source
        symbols.txt        symbol addresses
        statistics.json    machine-readable section sizes
        statistics.txt     human-readable summary
        debug.json         typed debug metadata & source map
        modules/
            000_main.c.a8o
            000_main.c.asm
            ...''')
pic('Studio-Stats','Stats of a saved project. The Outputs button opens the corresponding generation.',width=400)
p('ROM span excludes the vector padding; flat binary size includes padding. BSS measures allocated static RAM, including linked heap storage. Stack and C-frame high-water marks are observed for the executed path since reset/load, not bounds on every possible path. A8O is the relocatable format; ELF is not generated. Standalone saved files also produce outputs; maps and object modules require a relocatable build path.')
page(10,'Know the target')
p('AHN-8 is an 8-bit register-based processor with a 16-bit address space, 64 KiB of emulated memory, eight byte registers and four register pairs. Program data and word values are little-endian. The normal C toolchain placement is:')
table(['Address','Region','Capacity'],[
 ('0000–0FFF','Vectors / reserved','4 KiB'),
 ('1000–7FFF','Program ROM','28 KiB'),
 ('8000–9FFF','Static RAM / BSS','8 KiB'),
 ('A000–BFFF','C frame arena','8 KiB'),
 ('C000–DFFF','Machine stack','8 KiB'),
 ('E000–EFFF','Expansion','4 KiB'),
 ('F000–FFFF','MMIO window','4 KiB')
],[.29,.47,.24])
p('The C model uses 8-bit char, 16-bit int, short and pointers, and packed structs. It supports enums, typedefs, arrays, pointer arithmetic, functions, recursion, if/else, loops and switch. Standard freestanding headers include stdint.h, stdbool.h, stddef.h, limits.h, string.h, ctype.h and stdlib.h. The target runtime includes a bounded 2 KiB heap when needed.')
h('Important limitations')
p('No full hosted ISO C library, printf/stdio, floating-point, long integers, function pointers, unions, variadics, general function macros or C interrupt-handler syntax. Aggregate parameters/returns are passed via user-defined pointer conventions rather than by value. The standard library implementation is target C, not a host-side shortcut.')
p('The emulator validates CPU instruction semantics and software behavior, not physical signal timing, power, PCB layout or peripheral electrical behavior. SPI, I²C and UART remain mandatory future machine interfaces via dedicated controller chips. Hardware work remains frozen during this software release.')
page(11,'Command-line toolchain')
p('The installed CLI is beside Studio. With the portable version, set the path to the extracted folder instead. Run commands in a writable directory containing a copy of the examples.')
code(r'''$cli = "$env:LOCALAPPDATA\Programs\AHN-8 Studio\Ahn8.Cli.exe"
& $cli compile maze.c -O1 -o maze.bin --asm maze.generated.asm
& $cli run maze.bin --max 500000
& $cli assemble countdown.asm -o sum.bin --list sum.lst
& $cli debug sum.bin
& $cli compile project\main.c -c -O1 -o main.a8o
& $cli compile project\math.c -c -O1 -o math.a8o
& $cli link main.a8o math.a8o -o squares.bin --map squares.map
& $cli build runtime.a8proj -O1 -o demo.bin --artifacts
& $cli run runtime.a8proj --max 500000''')
p('CLI debug is a machine-instruction debugger; enter help for commands. --artifacts writes build generations. O1 is the default optimized code selection, while O0 is useful for comparisons.')
h('Observed optimization results')
table(['Example','ROM span O0 → O1','Retired O0 → O1'],[
 ('Fibonacci','192 → 168 B','479 → 367'),
 ('Maze','1,143 → 984 B','28,527 → 23,669'),
 ('Insertion sort','442 → 380 B','2,599 → 2,059'),
 ('Recursion','205 → 189 B','372 → 344'),
 ('Telemetry','674 → 612 B','798 → 637')
],[.33,.33,.34])
p('These are regression benchmark results for the supplied programs, not a universal performance estimate. The tests compare the executed output of O0 and O1. Review OPTIMIZATION-REFERENCE.md for transformations and limitations.')
page(12,'Troubleshoot and go further')
table(['Symptom','What to check'],[
 ('Studio will not start','Extract the entire x64 ZIP; keep all runtime files. Check supported Windows architecture and security policy.'),
 ('Setup cannot replace/remove files','Close Studio and CLI. Check the setup error details and TEMP log. Do not delete unknown project files.'),
 ('C build fails','Inspect Build for file/line diagnostics; check header names, type support, declarations and memory limits.'),
 ('Breakpoint remains amber','Build again; set it on an executable statement with a mapped address. Some optimized statements have no mapping.'),
 ('Watches show errors','Check spelling, active local scope and array bounds; inspect pointer values. Use Variables for aggregates.'),
 ('No .build folder','Save source/project to a writable path and rebuild. Check output-write diagnostics.'),
 ('Unexpected stop or values','Reset then run; check PC, flags, SP and trace. Locate the trap or HALT instruction in Disassembly.')
],[.37,.63])
h('Reference documents included in the release')
table(['Document','Purpose'],[
 ('ISA Specification v1.0 (PDF)','Authoritative hardware-visible ISA, encoding, flags, memory and interrupts.'),
 ('C-REFERENCE.md / LINKER-REFERENCE.md','Language subset, ABI, A8O relocations and project format.'),
 ('RUNTIME-REFERENCE.md','Headers, runtime API, heap and preprocessor.'),
 ('DEBUGGER-REFERENCE.md / OPTIMIZATION-REFERENCE.md','Debug protocol, statistics, stepping and code selection.'),
 ('README.md / BUILD-AND-RELEASE.md','Examples, development build, release and Windows acceptance steps.'),
 ('RELEASE-NOTES.md / TEST-RESULTS.txt','Release changes, scope, regression evidence.')
],[.45,.55])
p('For the physical processor, retain ISA v1.0, this software baseline and the test vectors. Compare future hardware execution with the emulator using the same machine-code images.','small')
SimpleDocTemplate(str(OUTPUT),pagesize=A4,leftMargin=M,rightMargin=M,topMargin=40,bottomMargin=50,title='AHN-8 Studio v1.0.0 User Guide',author='AHN-8 Project').build(story,onFirstPage=footer,onLaterPages=footer)
print(OUTPUT)
