"""Rebuild contact.pdf with Python and ReportLab."""
import math
from reportlab.pdfgen import canvas
from reportlab.lib.colors import HexColor

def diagram():
    # One vector diagram, with exactly six unoriented axes, each meeting
    # opposite edges at their perpendicular bisectors.
    c=canvas.Canvas("contact.pdf",pagesize=(202,184),invariant=1)
    c.translate(100,92)
    blue=HexColor("#1B4561")
    aqua=HexColor("#17776C")
    red=HexColor("#B54827")
    def coord(j,r):
        a=(math.pi*j)/12
        return r*math.cos(a),r*math.sin(a)
    p=c.beginPath()
    p.moveTo(*coord(0,70))
    for i in range(1,12):p.lineTo(*coord(2*i,70))
    p.close()
    c.setFillColor(HexColor("#EFF6F8"))
    c.setStrokeColor(blue)
    c.setLineWidth(1.35)
    c.drawPath(p,fill=1,stroke=1)
    c.setLineWidth(.7)
    c.setStrokeColor(aqua)
    for i in range(6):
        c.line(*coord(2*i+1,86),*coord(2*i+13,86))
    c.setStrokeColor(red)
    c.setLineWidth(1.3)
    c.line(*coord(1,-86),*coord(1,86))
    c.setFillColor(blue)
    for i in range(12):
        c.circle(*coord(2*i,70),1.6,stroke=0,fill=1)
    for i in range(12):
        c.setFillColor(red if i in (0,6) else aqua)
        c.circle(*coord(2*i+1,70*math.cos(math.pi/12)),2.1,stroke=0,fill=1)
    c.setFillColor(blue)
    c.circle(0,0,2,stroke=0,fill=1)
    c.showPage()
    c.save()

if __name__=='__main__':
    diagram()
