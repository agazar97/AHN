"""Render the system specification or user guide. Pass --guide for the user guide."""
import sys
guide="--guide" in sys.argv
from pathlib import Path
import re, html
from reportlab.lib import colors
from reportlab.lib.pagesizes import A4
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.lib.styles import ParagraphStyle
from reportlab.platypus import SimpleDocTemplate, Paragraph, Table, TableStyle, Spacer, Preformatted, PageBreak, Image, KeepTogether
root=Path(__file__).resolve().parents[1]
font=Path('/usr/share/fonts/truetype/dejavu')
for name,file in [('Body','DejaVuSans.ttf'),('Bold','DejaVuSans-Bold.ttf'),('Mono','DejaVuSansMono.ttf')]:pdfmetrics.registerFont(TTFont(name,str(font/file)))
pdfmetrics.registerFontFamily('Body',normal='Body',bold='Bold')
ink=colors.HexColor('#172B40'); teal=colors.HexColor('#007762'); pale=colors.HexColor('#EAF3F2'); muted=colors.HexColor('#526277')
W,H=A4; M=40; w=W-2*M
styles={
'body':ParagraphStyle('body',fontName='Body',fontSize=10.4,leading=14.5,textColor=ink,spaceAfter=6),
'heading':ParagraphStyle('heading',fontName='Bold',fontSize=17,leading=22,textColor=ink,spaceBefore=4,spaceAfter=11,keepWithNext=True),
'title':ParagraphStyle('title',fontName='Bold',fontSize=25,leading=31,textColor=ink,spaceAfter=6),
'sub':ParagraphStyle('sub',fontName='Bold',fontSize=11,leading=15,textColor=teal,spaceAfter=16),
'cell':ParagraphStyle('cell',fontName='Body',fontSize=9.2,leading=12.5,textColor=ink),
'headcell':ParagraphStyle('headcell',fontName='Bold',fontSize=9.2,leading=12.5,textColor=colors.white),
'code':ParagraphStyle('code',fontName='Mono',fontSize=8.3,leading=12,textColor=ink),
'caption':ParagraphStyle('caption',fontName='Body',fontSize=8.5,leading=12,textColor=muted,spaceAfter=6),
}
def esc(s):
 s=html.escape(s.replace('–','-').replace('—','-'))
 s=re.sub(r'\*\*(.*?)\*\*',r'<b>\1</b>',s)
 s=re.sub(r'`([^`]+)`',r'<font name="Mono">\1</font>',s)
 return s
def para(s,k='body'):return Paragraph(esc(s),styles[k])
story=[]
lines=(root/('M8C5-USER-GUIDE.md' if guide else 'M8C5-SYSTEM-SPEC.md')).read_text().splitlines();i=0
while i<len(lines):
 line=lines[i].strip()
 if not line:i+=1;continue
 if line.startswith('# '):story.append(para(line[2:],'title'))
 elif line.startswith('## '):story.append(para(line[3:],'sub'))
 elif line.startswith('### '):
    if (guide and line.startswith('### 3.')) or (not guide and re.match(r'### [2-7]\.',line)):story.append(PageBreak())
    story.append(para(line[4:],'heading'))
 elif line.startswith('|'):
    rows=[]
    while i<len(lines) and lines[i].strip().startswith('|'):
        cells=[c.strip() for c in lines[i].strip().strip('|').split('|')]
        if not all(re.fullmatch(r'[-:]+',c) for c in cells):rows.append(cells)
        i+=1
    cols=len(rows[0]);widths=([w*.42,w*.58] if rows[0][0]=="API" else [w*.31,w*.69]) if cols==2 else [w*.18,w*.30,w*.52]
    cells=[[para(v,'headcell' if j==0 else 'cell') for v in row] for j,row in enumerate(rows)]
    t=Table(cells,colWidths=widths,repeatRows=1,hAlign='LEFT')
    t.setStyle(TableStyle([('BACKGROUND',(0,0),(-1,0),colors.HexColor('#243D50')),('ROWBACKGROUNDS',(0,1),(-1,-1),[pale,colors.white]),('VALIGN',(0,0),(-1,-1),'TOP'),('LEFTPADDING',(0,0),(-1,-1),8),('RIGHTPADDING',(0,0),(-1,-1),8),('TOPPADDING',(0,0),(-1,-1),4),('BOTTOMPADDING',(0,0),(-1,-1),4),('LINEBELOW',(0,0),(-1,0),1,teal)]))
    story.extend([t,Spacer(1,10)]);continue
 elif line.startswith('```'):
    block=[];i+=1
    while i<len(lines) and not lines[i].startswith('```'):block.extend(__import__('textwrap').wrap(lines[i],width=95,break_long_words=False,break_on_hyphens=False) or ['']);i+=1
    t=Table([[Preformatted('\n'.join(block),styles['code'])]],colWidths=[w])
    t.setStyle(TableStyle([('BACKGROUND',(0,0),(-1,-1),pale),('LEFTPADDING',(0,0),(-1,-1),9),('TOPPADDING',(0,0),(-1,-1),7),('BOTTOMPADDING',(0,0),(-1,-1),7)]))
    story.extend([t,Spacer(1,9)])
 else:story.append(para(line))
 i+=1
story.append(PageBreak())
story.append(para('Actual guest display captures','heading'))
for f,caption in [('Editor','Actual guest editor: opened file, cursor and F2 workflow.'),('Shell','Actual guest shell: commands and persistent file operations.')]:
    story.append(Image(str(root/('Studio-System-'+f+'.png')),width=368,height=276,hAlign='LEFT'))
    story.append(para(caption,'caption'))
def frame(c,doc):
 c.setFillColor(teal);c.rect(0,H-7,W,7,fill=1,stroke=0)
 c.setFont('Bold',9);c.drawString(M,H-27,'AHN-8 PROJECT   /   '+('STUDIO 2.1.0 USER GUIDE' if guide else 'SYSTEM SOFTWARE REFERENCE v1.0'))
 c.setStrokeColor(colors.HexColor('#D6E4E4'));c.line(M,35,W-M,35)
 c.setFont('Body',8.5);c.setFillColor(muted);c.drawString(M,21,'M8C.5  |  Studio 2.1.0');c.drawRightString(W-M,21,str(doc.page))
out=root/'docs'/('AHN-8_Studio_v2.1.0_User_Guide.pdf' if guide else 'AHN-8_System_Software_Reference_Manual_v1.0.pdf')
doc=SimpleDocTemplate(str(out),pagesize=A4,leftMargin=M,rightMargin=M,topMargin=43,bottomMargin=45,title='AHN-8 Studio 2.1.0 User Guide' if guide else 'AHN-8 System Software Reference Manual v1.0',author='AHN-8 Project')
doc.build(story,onFirstPage=frame,onLaterPages=frame)
print(out)
