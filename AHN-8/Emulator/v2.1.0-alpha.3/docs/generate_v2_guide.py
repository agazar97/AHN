from pathlib import Path
from reportlab.lib import colors
from reportlab.lib.pagesizes import A4
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.pdfgen import canvas
from reportlab.lib.utils import ImageReader
from reportlab.lib.styles import ParagraphStyle
from reportlab.platypus import Paragraph
root=Path(__file__).resolve().parents[1]
output=root/'docs/AHN-8_Studio_v2.0.0_User_Guide.pdf'
fonts=Path('/usr/share/fonts/truetype/dejavu')
for n,f in [('UI','DejaVuSans.ttf'),('UIB','DejaVuSans-Bold.ttf'),('Mono','DejaVuSansMono.ttf')]:pdfmetrics.registerFont(TTFont(n,str(fonts/f)))
pdfmetrics.registerFontFamily('UI',normal='UI',bold='UIB')
W,H=A4; M=45; CW=W-2*M; y=0; page=0
c=canvas.Canvas(str(output),pagesize=A4)
c.setTitle('AHN-8 Studio 2.0.0 User Guide');c.setAuthor('AHN-8 Project')
ink=colors.HexColor('#172B40');muted=colors.HexColor('#526277');teal=colors.HexColor('#007762'); pale=colors.HexColor('#EDF4F4')
style=ParagraphStyle('base',fontName='UI',fontSize=10.4,leading=15,textColor=ink)
def start(k,title,sub):
 global y,page
 if page:c.showPage()
 page=k
 c.setFillColor(teal);c.rect(0,H-8,W,8,fill=1,stroke=0)
 c.setFont('UIB',10);c.setFillColor(teal);c.drawString(M,H-44,'AHN-8 STUDIO  /  2.0.0')
 c.setFont('UIB',25);c.setFillColor(ink);c.drawString(M,H-82,title)
 c.setFont('UI',10);c.setFillColor(muted);c.drawString(M,H-102,sub)
 c.setStrokeColor(colors.HexColor('#D8E3E5'));c.line(M,52,W-M,52)
 c.setFont('UI',9);c.drawString(M,35,'AHN-8 Project • User guide');c.drawRightString(W-M,35,f'{k} / 5')
 y=H-124
def para(s):
 global y
 p=Paragraph(s,style);_,h=p.wrap(CW,1000);p.drawOn(c,M,y-h);y-=h+10
 assert y>58,(page,y)
def head(s):
 global y
 y-=3;c.setFillColor(teal);c.setFont('UIB',13);c.drawString(M,y-13,s);y-=25
def code(lines):
 global y
 y-=3;h=15*len(lines)+16;c.setFillColor(pale);c.roundRect(M,y-h,CW,h,5,fill=1,stroke=0)
 c.setFont('Mono',9);c.setFillColor(ink)
 for i,l in enumerate(lines):c.drawString(M+10,y-17-15*i,l)
 y-=h+10
def picture(name,width,caption):
 global y
 img=ImageReader(str(root/name));w,h=img.getSize();height=width*h/w
 c.drawImage(img,M+(CW-width)/2,y-height,width,height);y-=height+8
 c.setFont('UI',9);c.setFillColor(muted);c.drawString(M,y-10,caption);y-=26
 assert y>58,(page,y)
start(1,'Install and launch','Offline Windows x64 release • Self-contained runtime')
para('AHN-8 Studio combines the C compiler, assembler, linker and source debugger with a functional model of the AHN-8 computer. Version 2.0.0 preserves ISA v1.0, the C ABI, and existing project formats.')
head('Install the program')
para('Close running Studio and CLI windows. Run the supplied Setup x64 executable, confirm the destination and choose whether to create a desktop shortcut. Setup installs per user under LocalAppData\\Programs\\AHN-8 Studio, so elevation is not required.')
para('The native progress window reports package verification, extraction (percentage, current file, file count and MiB), installation receipt, activation, registration and cleanup. Cancellation is disabled during installation to avoid interrupting an upgrade. A completion dialog offers to launch Studio.')
head('Upgrade, portable use and removal')
para('Setup recognizes the v1.0.0 receipt. Modified or extra files in an older installation are preserved in a backup folder; projects stored outside the install directory are not changed. The final dialog identifies retained backups. For normal use, keep your own projects outside the application folder.')
para('For portable use, extract the complete ZIP and launch Ahn8.Studio.exe. To uninstall an installed copy, open Settings &gt; Apps &gt; Installed apps and choose AHN-8 Studio. Close Studio and CLI first.')
head('Release scope')
para('The Windows executable and offline installer are unsigned. The release was cross-published from Linux; the actual package was verified and installed/uninstalled in a managed test directory. Native Windows setup, shortcuts, audio and physical input require acceptance on Windows. The portable package does not install or register Windows components.')
start(2,'Build and debug','One IDE for C source, assembly, machine state and multi-file projects')
picture('Studio.png',CW,'Studio source, debugger, memory and disassembly (classic layout).')
head('Program workflow')
para('Choose a C or ASM example, edit the source and build with Ctrl+Enter. Save a project before building to generate build artifacts next to the project. Set a breakpoint by clicking the source gutter or pressing F9. Run and Pause control execution; use the speed selector to change pacing.')
para('<b>F10:</b> C step over; <b>F11:</b> C step into; <b>F12:</b> machine step. Inspect registers, disassembly, typed variables and expandable structures; the Watches panel accepts read-only C expressions. The Stats view shows section and stack usage.')
para('Choose CPU-only for original flat 64 KiB programs or Computer for the full system. Switching profiles cold-boots the loaded image. See the included v1.0.0 guide for detailed editor and toolchain procedures; the C, linker, runtime, optimization and debugger reference files remain valid.')
start(3,'The virtual computer','All eight interrupt sources are implemented and tested')
picture('Studio-System_Monitor.png',410,'System Monitor: one coherent snapshot of the emulated peripherals.')
para('Select Computer profile or choose a hardware example. The System button opens the monitor; Video, Audio, Timing, Input, Storage and GPIO open detailed inspectors. Pause freezes virtual time. The 4 MHz reference profile uses provisional CPU cycle costs, not FPGA-verified timing.')
para('Default expansion RAM: 128 banks (512 KiB). The optional 256-bank profile provides 1 MiB via the 4 KiB E000-EFFF window. Confirm the cold boot to change memory capacity: RAM/VRAM clear, mounted disks eject, and source/breakpoints remain.')
start(4,'Play Aster Trail','Original three-stage side-scrolling platform game')
picture('Studio-Aster-Trail.png',CW,'Real 320 × 240 guest frame, enlarged 2× with nearest-neighbor pixels.')
head('Controls and objective')
para('Select <b>C · Aster Trail</b> in Examples. Run, focus the Video window and press Enter to begin. Left/Right moves; Z, Space, X or Up jumps. Gamepad 1: D-pad, A/B jump, Start. The Video window enables keyboard capture automatically.')
para('Collect at least three energy crystals per stage, jump over pits, avoid the patrolling drones and reach the blinking beacon at the right. You have three lives. Collectibles remain collected if you respawn. Complete all three stages to restore the signal; Enter restarts after victory or game over.')
para('The game, pixel artwork, music and sound effects are original. The C program compiles into guest machine code and drives the AHN-VDP, FM APU and controller interface directly. Source and prebuilt binary are included under examples.')
start(5,'System interfaces and CLI','Guest-visible memory map and reference material')
head('Input, sound and media')
para('The Video window supports keyboard controller capture and the Input window can inject virtual gamepad states. Audio controls playback/recording. Real-time host audio and the deterministic guest PCM model are separate. Storage mounts raw block-image files read-only by default; writable mounts require explicit consent. No filesystem is implemented yet.')
head('GPIO quick test')
para('Choose ASM · GPIO panel, Run and toggle P0 and P2. Outputs P4 and P6 light; IN=55, OUT=50, DIR=F0. GPIO is a synchronized digital model with IRQ7 edge detection, not a physical electrical model.')
head('Command-line tools')
code([r'.\Ahn8.Cli.exe compile examples\aster-trail.c -o game.bin',r'.\Ahn8.Cli.exe debug examples\gpio-panel.asm --system',r'.\Ahn8.Cli.exe debug game.bin --system --banks 256'])
para('The compiler and assembler share Studio’s managed implementation. For system programs use --system; --banks 128 or 256 chooses expansion size. Debugger commands gpio, map, storage and mem inspect the guest. The raw keyboard/gamepad demo is intended for Studio’s interactive windows.')
head('Technical library')
para('The package contains the ISA Specification v1.0, Computer Architecture Reference Manual v1.0, historical toolchain user guide, C, linker, runtime, optimization and debugger references, milestone subsystem notes M8B1-M8B7, release validation, and this v2.0.0 guide.')
para('Next project phase: boot firmware, hardware abstraction, filesystem and application loading. FPGA implementation remains a separate hardware verification milestone; native 640 × 480 logical graphics is not part of this release.')
c.save()
print(output)
