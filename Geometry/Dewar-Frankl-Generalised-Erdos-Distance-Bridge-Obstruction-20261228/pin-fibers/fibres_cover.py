"""Run pdflatex twice on fibres.tex, then run this file in the same directory.

Requires reportlab and pypdf. The cover reads page numbers from fibres.aux.
"""
from io import BytesIO
from pathlib import Path
import re

from pypdf import PdfReader, PdfWriter
from pypdf.annotations import Link
from reportlab.pdfgen.canvas import Canvas
from reportlab.lib.colors import HexColor

titles = [
    "Strong pinned distances on a progression times arbitrary levels",
    "A logarithmic side length suffices",
    "The endpoint for the shortest coefficient interval",
    "A grid obstruction on parallel rows with varying shifts and steps",
    "A sieve for sparse arithmetic rectangles",
    "Two rotations and a smaller arithmetic rectangle",
    "Iterating the denominator bound",
    "Four leaves at the endpoint of the comparison estimate",
]
pages = [int(p) for p in re.findall(r"\\newlabel\{part\d+\}\{\{\}\{(\d+)\}", Path("fibres.aux").read_text())]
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
label(61,671,"Pinned distances on products",35,"Times-Bold")
label(61,631,"and sparse grids",35,"Times-Bold")
label(62,603,"Blake Stone research repository    /    AI-assisted notes for independent review",11,"Helvetica",grey)


# Two finite examples of the point sets. One pin and an equal-radius class.
from math import sqrt
for j,offset in enumerate([0,21,54,93]):
    x0=68+offset*.26
    rule(x0-4,470+offset,x0+171,470+offset,mist)
    for a in range(5):
        for b in range(3):
            if (3*a+5*b+2*j)%11 == 0:
                continue
            x=x0+24*(a+sqrt(2)*b)
            pin=(a,b,j)==(2,1,2)
            canvas.setFillColor(copper if pin else ink)
            canvas.circle(x,470+offset,4 if pin else 2.25,stroke=0,fill=1)
cx,cy=443,518
canvas.setStrokeColor(copper)
canvas.setLineWidth(.75)
canvas.circle(cx,cy,12*sqrt(13),stroke=1,fill=0)
for a in range(-8,9):
    for b in range(-4,5):
        on=a*a+b*b==13
        if not on and (a or b) and (7*a+13*b+2*a*b)%11 < 6:
            continue
        canvas.setFillColor(copper if on or not (a or b) else ink)
        canvas.circle(cx+12*a,cy+12*b,3.7 if not (a or b) else 2.55 if on else 1.9,stroke=0,fill=1)
label(65,445,"Two spacings on arbitrary levels",10,"Helvetica-Bold",green)
label(345,445,"One pin and eight equidistant targets",10,"Helvetica-Bold",green)
rule(62,429,550,429)
label(62,406,"The first three notes treat dense products. Notes 5–7 examine what changes at lower density.",10,"Helvetica",grey)
label(62,376,"CONTENTS",9,"Helvetica-Bold",green)
label(550,376,"PAGE",9,"Helvetica-Bold",green,True)
areas = []
for i, (name, page) in enumerate(zip(titles,pages),1):
    y = 351-23*(i-1)
    label(62,y,f"{i:02d}",10,"Helvetica-Bold",green)
    label(91,y,name,12,"Times-Roman")
    label(550,y,str(page),11,"Helvetica-Bold",green,True)
    areas.append((62,y-4,551,y+12))
rule(62,166,550,166)
label(62,144,"STATUS AND DEPENDENCIES",9,"Helvetica-Bold",copper)
for i, line in enumerate([
    "The pinned arguments use arithmetic estimates described in the notes. The",
    "four-leaf bound also assumes an initial box and intermediate estimates from",
    "Price’s preprint. Neither the strong pinned problem on arbitrary planar sets",
    "nor the full graph distance formula is resolved here.",
]):
    label(62,123-16*i,line,12,"Times-Roman")
canvas.showPage()
canvas.save()
cover.seek(0)
out = PdfWriter()
out.append(PdfReader(cover))
out.append(PdfReader("fibres.pdf"))
for rect, page in zip(areas, pages):
    out.add_annotation(page_number=0, annotation=Link(rect=rect,target_page_index=page-1))
out.add_metadata({"/Title":"Pinned distances on products and sparse grids",
                  "/Author":"Blake Stone research repository"})
out.write("products-and-sparse-grids.pdf")

