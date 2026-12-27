"""Run pdflatex twice on notes.tex, then run this file in the same directory.

Requires reportlab and pypdf. The cover reads page numbers from notes.aux.
"""
from io import BytesIO
from pathlib import Path
import re

from pypdf import PdfReader, PdfWriter
from pypdf.annotations import Link
from reportlab.pdfgen.canvas import Canvas
from reportlab.lib.colors import HexColor

titles = [
    "Two bridges with arbitrary attachments",
    "Joining two arms through a bridgeless component",
    "Two terminals in the same small set",
    "A logarithmic improvement for paths of bridges",
    "A bridgeless component rooted anywhere in the plane",
    "The structure forced by few hinges",
    "Pinned distances on thick rows at arbitrary real heights",
]
pages = [int(p) for p in re.findall(r"\\newlabel\{part\d+\}\{\{\}\{(\d+)\}", Path("notes.aux").read_text())]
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
label(61,671,"Bridges and pinned distances",35,"Times-Bold")
label(61,631,"in the plane",35,"Times-Bold")
label(62,603,"Blake Stone research repository    /    AI-assisted notes for independent review",11,"Helvetica",grey)


def diagram(points,edges,bridges,y,caption):
    for i,j in edges+bridges:
        rule(*points[i],*points[j],copper if (i,j) in bridges else green,
             2.25 if (i,j) in bridges else 1.65)
    canvas.setFillColor(ink)
    for x0,y0 in points:
        canvas.circle(x0,y0,3.9,stroke=0,fill=1)
    label(points[0][0]-4,y,caption,10,"Helvetica-Bold",green)


diagram([(72,517),(136,550),(188,475),(244,550),(299,517)],
        [(1,2),(2,3),(3,1)],[(0,1),(3,4)],449,"Two bridges at different vertices")
diagram([(362,489),(417,547),(476,488),(538,532)],
        [],[(0,1),(1,2),(2,3)],449,"A path with three bridges")
rule(62,432,550,432)
label(62,411,"The orange edges are bridges. Removing any one of them disconnects its graph.",10,"Helvetica",grey)
label(62,376,"CONTENTS",9,"Helvetica-Bold",green)
label(550,376,"PAGE",9,"Helvetica-Bold",green,True)
areas = []
for i, (name, page) in enumerate(zip(titles,pages),1):
    y = 350-25*(i-1)
    label(62,y,f"{i:02d}",10,"Helvetica-Bold",green)
    label(91,y,name,12,"Times-Roman")
    label(550,y,str(page),11,"Helvetica-Bold",green,True)
    areas.append((62,y-4,551,y+12))
rule(62,180,550,180)
label(62,155,"STATUS AND DEPENDENCIES",9,"Helvetica-Bold",copper)
for i, line in enumerate([
    "The proposed sharp bound for two bridges relies on intermediate results in Price’s",
    "preprint and the hinge reductions. For longer chains a logarithmic gap remains.",
    "The proof for rows uses a separate arithmetic argument. The unrestricted strong",
    "pinned problem and the universal formula for all graphs remain open in these notes.",
]):
    label(62,134-16*i,line,12,"Times-Roman")
canvas.showPage()
canvas.save()
cover.seek(0)
out = PdfWriter()
out.append(PdfReader(cover))
out.append(PdfReader("notes.pdf"))
for rect, page in zip(areas, pages):
    out.add_annotation(page_number=0, annotation=Link(rect=rect,target_page_index=page-1))
out.add_metadata({"/Title":"Bridges and pinned distances in the plane",
                  "/Author":"Blake Stone research repository"})
out.write("bridges.pdf")

