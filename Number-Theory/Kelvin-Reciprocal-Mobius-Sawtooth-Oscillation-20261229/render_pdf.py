import io, os, re, html, pathlib
os.environ.setdefault('MPLCONFIGDIR','/tmp/kelvin-mpl')
from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer, Image, KeepTogether
from reportlab.lib.styles import ParagraphStyle
from reportlab.lib.enums import TA_LEFT, TA_CENTER
from reportlab.lib import colors
from reportlab.lib.pagesizes import A4
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from matplotlib.mathtext import math_to_image
from PIL import Image as PILImage
import yaml

root=pathlib.Path(__file__).resolve().parent
raw=(root/'manuscript.md').read_text()
_,meta,body=raw.split('---',2); fields=yaml.safe_load(meta)
fonts='/usr/share/fonts/truetype/dejavu'
for name,file in [('KelvinSerif','DejaVuSerif.ttf'),('KelvinSerifBold','DejaVuSerif-Bold.ttf'),('KelvinSerifItalic','DejaVuSerif-Italic.ttf'),('KelvinSans','DejaVuSans.ttf')]:
    # Some distributions name the italic serif face Oblique.
    path=pathlib.Path(fonts)/file
    if not path.exists() and name=='KelvinSerifItalic': path=pathlib.Path(fonts)/'DejaVuSerifCondensed-Italic.ttf'
    if not path.exists(): path=pathlib.Path(fonts)/'DejaVuSerif.ttf'
    pdfmetrics.registerFont(TTFont(name,str(path)))
pdfmetrics.registerFontFamily('KelvinSerif',normal='KelvinSerif',bold='KelvinSerifBold',italic='KelvinSerifItalic',boldItalic='KelvinSerifBold')
navy=colors.HexColor('#163252'); ink=colors.HexColor('#172534'); gray=colors.HexColor('#45566c')
styles={
 'title':ParagraphStyle('title',fontName='KelvinSerifBold',fontSize=23,leading=28,textColor=navy,spaceAfter=13),
 'author':ParagraphStyle('author',fontName='KelvinSans',fontSize=10,leading=14,textColor=gray,spaceAfter=5),
 'abstract':ParagraphStyle('abstract',fontName='KelvinSerif',fontSize=10.2,leading=15,textColor=ink,spaceAfter=13,leftIndent=11,rightIndent=11,backColor=colors.HexColor('#eef3f7'),borderPadding=10),
 'h':ParagraphStyle('h',fontName='KelvinSerifBold',fontSize=13.5,leading=18,textColor=navy,spaceBefore=14,spaceAfter=6,keepWithNext=True),
 'body':ParagraphStyle('body',fontName='KelvinSerif',fontSize=10.15,leading=13,textColor=ink,spaceAfter=5,allowWidows=0,allowOrphans=0),
 'eq':ParagraphStyle('eq',fontName='KelvinSerif',fontSize=10.5,leading=15,textColor=ink,alignment=TA_CENTER,spaceAfter=7),
}
repls={r'\mathcal C':'C',r'\mathbb N':'N',r'\mathbb R':'R',r'\ge':'≥',r'\subseteq':'⊆',r'\in':'∈',r'\ni':'∋',r'\sum':'∑',r'\ldots':'…',r'\Sigma':'Σ',r'\{':'{',r'\}':'}',r'\quad':'  ',r'\qquad':'  '}
def imath(m):
    a=m.group(1)
    for k,v in repls.items(): a=a.replace(k,v)
    a=html.escape(a)
    if len(a)>45: return '<font name="KelvinSans" size="8.8">'+a+'</font>'
    a=re.sub(r'_\{([^{}]+)\}',r'<sub>\1</sub>',a)
    a=re.sub(r'_([A-Za-z0-9Σ])',r'<sub>\1</sub>',a)
    a=re.sub(r'\^\{([^{}]+)\}',r'<super>\1</super>',a)
    a=re.sub(r'\^([A-Za-z0-9])',r'<super>\1</super>',a)
    return '<i>'+a+'</i>'
def inline(s):
    # Escape prose chunks separately so generated markup is preserved.
    parts=re.split(r'(\$[^$\n]+\$)',s)
    out=[]
    for p in parts:
        if p.startswith('$') and p.endswith('$'): out.append(imath(re.match(r'\$(.*)\$',p)))
        else:
            x=html.escape(p).replace('–','-').replace('—','-').replace('‑','-')
            x=re.sub(r'\*\*([^*]+)\*\*',r'<b>\1</b>',x)
            x=re.sub(r'\*([^*]+)\*',r'<i>\1</i>',x)
            out.append(x)
    return ''.join(out)
def formula(expr):
    expr=expr.strip().replace('\\mathcal C','\\mathcal{C}').replace('\\mathbb R','\\mathbb{R}').replace('\\mathbb N','\\mathbb{N}')
    # Plain LaTeX newline means space; mathtext draws exact display equations.
    expr=' '.join(expr.split()).replace('\\ge','\\geq').replace('\\le','\\leq')
    buf=io.BytesIO()
    try: math_to_image('$'+expr+'$',buf,dpi=220,format='png',color='#182334')
    except ValueError:
        print('Fallback display:',expr)
        return Paragraph(inline('$'+expr+'$'),styles['eq'])
    buf.seek(0)
    with PILImage.open(buf) as img: w,h=img.size
    buf.seek(0);scale=min(72/125,470/w);res=Image(buf,width=w*scale,height=h*scale);res.hAlign='CENTER';return res
story=[Paragraph(inline(fields['title']),styles['title']),Paragraph(inline(fields['author']),styles['author']),Paragraph(inline(fields['date']),styles['author']),Spacer(1,7),Paragraph('<b>Abstract.</b> '+inline(fields['abstract'].strip()),styles['abstract'])]
for block in re.split(r'\n\s*\n',body.strip()):
    block=block.strip()
    if not block: continue
    if block.startswith('# '): story.append(Paragraph(inline(block[2:]),styles['h']))
    elif block.startswith('$$') and block.endswith('$$'):
        story.extend([Spacer(1,3),formula(block[2:-2]),Spacer(1,8)])
    else:
        for line in block.split('\n') if re.match(r'\d+\. ',block) else [' '.join(block.split())]:
            story.append(Paragraph(inline(line),styles['body']))
def draw(canvas,doc):
    canvas.setStrokeColor(colors.HexColor('#c5d2df'));canvas.line(50,45,A4[0]-50,45)
    canvas.setFillColor(gray);canvas.setFont('KelvinSans',8);canvas.drawString(50,31,'Kelvin mathematical research | independently audited draft');canvas.drawRightString(A4[0]-50,31,str(doc.page))
SimpleDocTemplate(str(root/'manuscript.pdf'),pagesize=A4,leftMargin=50,rightMargin=50,topMargin=49,bottomMargin=61,title=fields['title'],author=fields['author']).build(story,onFirstPage=draw,onLaterPages=draw)
