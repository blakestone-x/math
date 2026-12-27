"""Run pdflatex twice on proofs.tex, then run this file in the same directory.

Requires reportlab and pypdf. The cover reads page numbers from proofs.aux.
"""
from io import BytesIO
from pathlib import Path
import re

from pypdf import PdfReader, PdfWriter
from pypdf.annotations import Link
from reportlab.pdfgen.canvas import Canvas
from reportlab.lib.colors import HexColor

titles = [
    "Exterior pins on a union of arithmetic progressions",
    "Oblique rows with arbitrary spacing",
    "Simultaneous algebraic specialization of the rows",
    "Rational translates with squarefree denominators",
    "Arbitrary powers of the denominator primes",
    "Three bridges at a central component",
    "Paths and subdivided three-arm stars in arithmetic boxes",
    "Choosing the rectangle scale for a fixed graph",
    "A weighted estimate for restricted motions",
]
pages = [int(p) for p in re.findall(r"\\newlabel\{part\d+\}\{\{\}\{(\d+)\}", Path("proofs.aux").read_text())]
assert len(pages) == len(titles) and pages[0] == 2
cover = BytesIO()
canvas = Canvas(cover, pagesize=(612,792))
ink, green, copper, grey, mist = map(HexColor, ("#112333", "#0F5A5D", "#B34C25", "#455C67", "#C7D9D8"))


def label(x,y,s,size=11,font="Helvetica",color=ink,right=False):
    canvas.setFillColor(color)
    canvas.setFont(font,size)
    (canvas.drawRightString if right else canvas.drawString)(x,y,s)


def rule(x,y,u,v,color=mist,width=0.55):
    canvas.setStrokeColor(color)
    canvas.setLineWidth(width)
    canvas.line(x,y,u,v)


label(62,733,"DISCRETE GEOMETRY     /     RESEARCH DRAFT",9,"Helvetica-Bold",green)
label(550,733,"27 DECEMBER 2026",9,"Helvetica-Bold",green,True)
rule(62,721,550,721,green,1)
label(61,671,"Pinned distances on rows",35,"Times-Bold")
label(61,631,"and branching graphs",35,"Times-Bold")
label(62,603,"Blake Stone research repository    /    AI-assisted notes for independent review",11,"Helvetica",grey)


def diagram(points,edges,bridges,y,caption):
    for i,j in edges+bridges:
        rule(*points[i],*points[j],copper if (i,j) in bridges else green,
             2.25 if (i,j) in bridges else 1.65)
    canvas.setFillColor(ink)
    for x0,y0 in points:
        canvas.circle(x0,y0,3.9,stroke=0,fill=1)
    label(points[0][0]-4,y,caption,10,"Helvetica-Bold",green)


# An oblique array with nonuniform transverse gaps and a marked pin.
for offset in [0,19,58,86]:
    x0=72+offset*.49
    rule(x0-6,474+offset,x0+149,474+offset,mist,0.6)
    for x in range(7):
        canvas.setFillColor(copper if (offset,x)==(19,3) else ink)
        canvas.circle(x0+24*x,474+offset,4.3 if (offset,x)==(19,3) else 2.75,stroke=0,fill=1)
diagram([(350,551),(387,533),(425,513),(451,544),(475,515),(516,539),(543,556),(417,493),(379,468)],
        [(2,3),(3,4),(4,2)], [(0,1),(1,2),(4,5),(5,6),(2,7),(7,8)],445,"A subdivided three-arm star")
label(65,445,"Oblique rows with a marked pin",10,"Helvetica-Bold",green)
rule(62,429,550,429)
label(62,406,"Orange marks a pin on the left and the bridges of the graph on the right.",10,"Helvetica",grey)
label(62,376,"CONTENTS",9,"Helvetica-Bold",green)
label(550,376,"PAGE",9,"Helvetica-Bold",green,True)
areas = []
for i, (name, page) in enumerate(zip(titles,pages),1):
    y = 351-21*(i-1)
    label(62,y,f"{i:02d}",10,"Helvetica-Bold",green)
    label(91,y,name,12,"Times-Roman")
    label(550,y,str(page),11,"Helvetica-Bold",green,True)
    areas.append((62,y-4,551,y+12))
rule(62,166,550,166)
label(62,144,"STATUS AND DEPENDENCIES",9,"Helvetica-Bold",copper)
for i, line in enumerate([
    "The row arguments use separate arithmetic estimates. The result for subdivided",
    "stars starts in a slowly growing arithmetic box and relies on parts of Price’s",
    "preprint. The strong pinned conjecture for arbitrary planar sets and the graph",
    "formula in full generality both remain open in this work.",
]):
    label(62,123-16*i,line,12,"Times-Roman")
canvas.showPage()
canvas.save()
cover.seek(0)
out = PdfWriter()
out.append(PdfReader(cover))
out.append(PdfReader("proofs.pdf"))
for rect, page in zip(areas, pages):
    out.add_annotation(page_number=0, annotation=Link(rect=rect,target_page_index=page-1))
out.add_metadata({"/Title":"Pinned distances on rows and branching graphs",
                  "/Author":"Blake Stone research repository"})
out.write("rows-and-branches.pdf")

