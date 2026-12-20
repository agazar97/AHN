#!/usr/bin/env python3
"""Generate the four current 2.1.0 PDF reference manuals from stable Markdown.
Requires Python 3, ReportLab, DejaVu fonts and the included screenshots.
"""
from pathlib import Path
import re, html
from reportlab.lib import colors
from reportlab.lib.enums import TA_LEFT
from reportlab.lib.pagesizes import A4
from reportlab.lib.styles import ParagraphStyle
from reportlab.lib.units import mm
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer, Table, TableStyle, PageBreak, KeepTogether, Image, LongTable, Preformatted
from reportlab.platypus.tableofcontents import TableOfContents
from PIL import Image as PILImage

ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'docs'
FONT=Path('/usr/share/fonts/truetype/dejavu')
if not FONT.exists():
    import os
    FONT=Path(os.environ.get('AHN8_FONT_DIR',str(FONT)))
for name,file in [('Sans','DejaVuSans.ttf'),('SansBold','DejaVuSans-Bold.ttf'),('SansItalic','DejaVuSans-Oblique.ttf'),('Mono','DejaVuSansMono.ttf')]:
    pdfmetrics.registerFont(TTFont(name,str(FONT/file)))
pdfmetrics.registerFontFamily('Sans',normal='Sans',bold='SansBold',italic='SansItalic',boldItalic='SansBold')
NAVY=colors.HexColor('#172B40'); TEAL=colors.HexColor('#126E66'); MUTED=colors.HexColor('#53677A'); LINE=colors.HexColor('#D4E1E5'); LIGHT=colors.HexColor('#EAF3F3')
PAGE_W,PAGE_H=A4; M=45; W=PAGE_W-2*M
ST={
 'body':ParagraphStyle('body',fontName='Sans',fontSize=9.6,leading=14,textColor=NAVY,spaceAfter=7,allowWidows=0,allowOrphans=0),
 'h1':ParagraphStyle('h1',fontName='SansBold',fontSize=19,leading=24,textColor=NAVY,spaceBefore=10,spaceAfter=13,keepWithNext=True),
 'h2':ParagraphStyle('h2',fontName='SansBold',fontSize=13,leading=17,textColor=TEAL,spaceBefore=11,spaceAfter=6,keepWithNext=True),
 'h3':ParagraphStyle('h3',fontName='SansBold',fontSize=11,leading=15,textColor=NAVY,spaceBefore=9,spaceAfter=5,keepWithNext=True),
 'cell':ParagraphStyle('cell',fontName='Sans',fontSize=8.5,leading=11.9,textColor=NAVY,splitLongWords=True),
 'th':ParagraphStyle('th',fontName='SansBold',fontSize=8.5,leading=11.9,textColor=colors.white,splitLongWords=True),
 'code':ParagraphStyle('code',fontName='Mono',fontSize=8.1,leading=11,textColor=NAVY,backColor=LIGHT,borderPadding=6,spaceAfter=9,splitLongWords=True),
 'cap':ParagraphStyle('cap',fontName='SansItalic',fontSize=8.4,leading=11.5,textColor=MUTED,spaceAfter=12),
 'cover':ParagraphStyle('cover',fontName='SansBold',fontSize=32,leading=39,textColor=NAVY,spaceAfter=15),
 'subtitle':ParagraphStyle('subtitle',fontName='Sans',fontSize=15,leading=23,textColor=TEAL,spaceAfter=14),
 'small':ParagraphStyle('small',fontName='Sans',fontSize=10,leading=15,textColor=MUTED,spaceAfter=8),
}
def normalize(s):
    return s.replace('\u2011','-').replace('\u2013','-').replace('\u2014','-').replace('\u2212','-')
def mark(s):
    s=html.escape(normalize(s.strip()))
    # Preserve text, not internal path links; source is shipped alongside.
    s=re.sub(r'\[([^\]]+)\]\([^)]*\)',r'\1',s)
    s=re.sub(r'`([^`]+)`',r'<font name="Mono">\1</font>',s)
    s=re.sub(r'\*\*([^*]+)\*\*',r'<b>\1</b>',s)
    return s
class Manual(SimpleDocTemplate):
    def afterFlowable(self,f):
        if getattr(f,'_chap',None):
            title,key=f._chap
            self.canv.bookmarkPage(key)
            self.canv.addOutlineEntry(title,key,level=0,closed=False)
            self.notify('TOCEntry',(0,title,self.page,key))
def P(s,style='body'):return Paragraph(mark(s),ST[style])
def table(lines):
    n=len(lines[0].strip().strip('|').split('|'))
    vals=[[v.strip() for v in x.strip().strip('|').split('|',n-1)] for x in lines]
    vals=[v for v in vals if not all(re.fullmatch(r'[:\- ]+',i or '-') for i in v)]
    n=max(len(x) for x in vals)
    # If raw pipes occur in a code expression, preserve overflow in final cell.
    vals=[(x[:n-1]+[' | '.join(x[n-1:])]) if len(x)>n else x+['']*(n-len(x)) for x in vals]
    header=len(vals[0])
    rows=[[P(v,'th' if i==0 else 'cell') for v in row] for i,row in enumerate(vals)]
    if n==2:width=[W*.31,W*.69]
    elif n==3:width=[W*.25,W*.23,W*.52]
    elif n==4:width=[W*.23,W*.17,W*.20,W*.40]
    elif n==5:width=[W*.24]+[W*.19]*4
    else:width=[W/n]*n
    t=LongTable(rows,colWidths=width,repeatRows=1,splitByRow=1,splitInRow=1,hAlign='LEFT')
    t.setStyle(TableStyle([('BACKGROUND',(0,0),(-1,0),TEAL),('ROWBACKGROUNDS',(0,1),(-1,-1),[colors.white,LIGHT]),('VALIGN',(0,0),(-1,-1),'TOP'),('LEFTPADDING',(0,0),(-1,-1),7),('RIGHTPADDING',(0,0),(-1,-1),7),('TOPPADDING',(0,0),(-1,-1),6),('BOTTOMPADDING',(0,0),(-1,-1),6),('LINEBELOW',(0,0),(-1,0),.5,TEAL),('LINEBELOW',(0,-1),(-1,-1),.5,LINE)]))
    return [t,Spacer(1,9)]
def code(lines):
    # Wrap code at display width without losing content; preserve indentation and explicit newlines.
    import textwrap
    out=[]
    for l in lines:
        out.extend(textwrap.wrap(normalize(l),width=94,replace_whitespace=False,drop_whitespace=False,break_long_words=True,break_on_hyphens=False) or [''])
    return Preformatted('\n'.join(out),ST['code'],maxLineLength=96)
def parse(md):
    lines=md.splitlines(); story=[]; i=0; buf=[]; chap=0
    def flush():
        if buf:story.append(P(' '.join(t.strip() for t in buf)));buf.clear()
    while i<len(lines):
        line=lines[i]; s=line.strip()
        if not s:flush();i+=1;continue
        if s.startswith('```'):
            flush();block=[];i+=1
            while i<len(lines) and not lines[i].strip().startswith('```'):block.append(lines[i]);i+=1
            story.append(code(block));i+=1;continue
        if line.startswith('    '):
            flush();block=[]
            while i<len(lines) and (lines[i].startswith('    ') or (not lines[i] and i+1<len(lines) and lines[i+1].startswith('    '))):
                block.append(lines[i][4:] if lines[i].startswith('    ') else '');i+=1
            story.append(code(block));continue
        if s.startswith('|'):
            flush();rows=[]
            while i<len(lines) and lines[i].strip().startswith('|'):rows.append(lines[i]);i+=1
            story.extend(table(rows));continue
        img=re.fullmatch(r'!\[([^\]]*)\]\(([^)]+)\)',s)
        if img:
            flush();p=ROOT/img.group(2)
            with PILImage.open(p) as im:iw,ih=im.size
            w=min(W, 390*iw/ih); h=w*ih/iw
            story.append(KeepTogether([Image(str(p),width=w,height=h,hAlign='CENTER'),P(img.group(1),'cap')]));i+=1;continue
        h=re.match(r'^(#{1,6})\s+(.+)$',s)
        if h:
            flush();level=len(h.group(1));title=h.group(2)
            if level==1:
                if chap:story.append(PageBreak())
                chap+=1;p=P(title,'h1');p._chap=(normalize(title),f'chapter-{chap}');story.append(p)
            else:story.append(P(title,'h2' if level==2 else 'h3'))
            i+=1;continue
        if re.match(r'^[-*] ',s) or re.match(r'^\d+\. ',s):
            flush();story.append(P(s));i+=1;continue
        buf.append(line);i+=1
    flush();return story
def make(src,file,title,sub,scope):
    md=(ROOT/src).read_text()
    dest=OUT/file
    doc=Manual(str(dest),pagesize=A4,leftMargin=M,rightMargin=M,topMargin=49,bottomMargin=45,title=title,author='AHN-8 Project',subject='AHN-8 Studio 2.1.0 stable')
    cover=[Spacer(1,58),P('AHN-8 PROJECT  /  TECHNICAL DOCUMENTATION','subtitle'),Spacer(1,38),P(title,'cover'),P(sub,'subtitle'),Spacer(1,20)]
    summary=Table([[P('RELEASE','th'),P('REFERENCE CONTRACT','th')],[P('Studio 2.1.0 stable','cell'),P('ISA v1.0 | Resident ROM v1.2 | BIOS ABI 1.1','cell')],[P('17 December 2026','cell'),P('M8C.6.5 | Native AHN-8 toolchain','cell')]],colWidths=[W*.38,W*.62])
    summary.setStyle(TableStyle([('BACKGROUND',(0,0),(-1,0),TEAL),('BACKGROUND',(0,1),(-1,-1),LIGHT),('TOPPADDING',(0,0),(-1,-1),10),('BOTTOMPADDING',(0,0),(-1,-1),10),('LEFTPADDING',(0,0),(-1,-1),10),('VALIGN',(0,0),(-1,-1),'TOP')]))
    cover+=[summary,Spacer(1,28),P(scope,'body'),Spacer(1,12),P('Current stable manual. Earlier milestone documents are retained as development history. Hardware timing and native Windows acceptance are outside the verified Linux test scope.','small'),PageBreak(),P('Contents','h1')]
    toc=TableOfContents();toc.levelStyles=[ParagraphStyle('toc0',fontName='Sans',fontSize=11,leading=19,textColor=NAVY,spaceBefore=5)]
    cover.extend([toc,PageBreak()]); story=cover+parse(md)
    def frame(c,d):
        c.saveState();c.setFillColor(TEAL);c.rect(0,PAGE_H-5,PAGE_W,5,fill=1,stroke=0)
        if d.page>1:
            c.setFont('SansBold',8);c.setFillColor(TEAL);c.drawString(M,PAGE_H-28,'AHN-8 PROJECT  /  STUDIO 2.1.0')
            c.setFont('Sans',7.4);c.setFillColor(MUTED);c.drawRightString(PAGE_W-M,PAGE_H-28,title)
        c.setStrokeColor(LINE);c.line(M,32,PAGE_W-M,32);c.setFillColor(MUTED);c.setFont('Sans',8);c.drawString(M,19,'M8C.6.5   |   Stable software reference');c.drawRightString(PAGE_W-M,19,str(d.page));c.restoreState()
    doc.multiBuild(story,onFirstPage=frame,onLaterPages=frame)
    print(dest,doc.page,flush=True)
make('STUDIO-USER-GUIDE-v2.1.0.md','AHN-8_Studio_v2.1.0_User_Guide.pdf','Studio User Guide','Installation, development and debugging','A complete practical guide to installing Studio, developing C and assembly programs, using the debugger and optimizer, inspecting the emulated computer, and operating the native shell and persistent editor.')
make('COMPILER-TOOLCHAIN-v2.1.0.md','AHN-8_Compiler_Toolchain_Reference_v2.1.0.pdf','Compiler Toolchain Reference','Language, ABI, runtime, objects and optimization','Implementation-level reference for the freestanding C subset, target representation, extended arithmetic, native libraries, object/link contracts, debugging metadata and five optimization profiles.')
make('BIOS-SDK-v2.1.0.md','AHN-8_BIOS_SDK_Reference_v2.1.0.pdf','BIOS & SDK Reference','Resident ROM ABI 1.1 and native application services','Current firmware jump-table contract, native C HAL for peripherals, console and FAT32 read/write APIs, error semantics, memory constraints and application build workflow.')
make('BOOT-SYSTEM-v2.1.0.md','AHN-8_Bootloader_System_Reference_v2.1.0.pdf','Bootloader & System Software','A8B1 boot, A8X1 executables and native shell','Current resident boot sequence, exact disk and executable wire formats, recovery diagnostics, filesystem and shell behavior, bounded writable profile and firmware reconstruction.')
