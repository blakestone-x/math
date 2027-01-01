"""Draw the hexagonal prism on the title page using ReportLab."""
import math
from reportlab.pdfgen.canvas import Canvas
from reportlab.lib.colors import HexColor

def graph():
 c=Canvas('prism.pdf',pagesize=(186,144))
 ink=HexColor('#162F42'); teal=HexColor('#00756B'); grey=HexColor('#B5C9C8')
 def v(i,k):
    x=math.pi/3*i
    r=61-31*k
    return (93+1.14*r*math.cos(x),73+r*math.sin(x))
 c.setLineWidth(1.65)
 for i in range(6):
    c.setStrokeColor(grey)
    c.line(*v(i,0),*v(i,1))
    c.setStrokeColor(ink)
    for k in (0,1):c.line(*v(i,k),*v((i+1)%6,k))
 for i in range(6):
    for k in (0,1):
        x,y=v(i,k)
        marked=(i+k)%2==0
        c.setFillColor(teal if marked else HexColor('#FFFFFF'))
        c.setStrokeColor(teal if marked else ink)
        c.circle(x,y,5.5,stroke=1,fill=1)
 c.save()

graph()
