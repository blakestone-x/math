"""Regenerate Brief.pdf with Python 3 and ReportLab."""
from reportlab.pdfgen import canvas
from reportlab.lib.colors import HexColor
from pathlib import Path
p=canvas.Canvas(str(Path(__file__).with_name("Brief.pdf")),pagesize=(612,792),invariant=1)
p.setTitle("Six channels suffice. Test eight first.")
p.setAuthor("Quantum transport research | AI-assisted draft")
ink="#112E45";teal="#007267";grey="#40576A"; pale="#EAF5F3";brick="#A33820"
def line(x,y,X,Y,c="#BCCDD1",s=.65):
    p.setStrokeColor(HexColor(c));p.setLineWidth(s);p.line(x,y,X,Y)
def txt(x,y,t,s=11,c=ink,b=False,align="left"):
    font="Helvetica-Bold" if b else "Helvetica"
    p.setFont(font,s);p.setFillColor(HexColor(c))
    w=p.stringWidth(t,font,s)
    if align=="right": x-=w
    if align=="center": x-=w/2
    assert 25<x and x+w<590,(x,t,w)
    p.drawString(x,y,t)
def body(y,rows):
    for i,r in enumerate(rows):txt(43,y-15*i,r,10.8,grey)
txt(43,750,"QUANTUM TRANSPORT     /     RESEARCH BRIEF",9,teal,True)
txt(569,750,"19 DEC 2026    ·    MODEL ONLY",9,grey,True,"right")
line(43,739,569,739,teal,1.5)
txt(43,694,"Six channels suffice. Test eight first.",28,ink,True)
body(668,["We asked how few electron channels a tiny heat engine needs to meet two targets at once.",
          "At 2 K on the hot side and 1 K on the cold side, those targets mean about 5.75 femtowatts",
          "of power and 47.5% efficiency. The thermodynamic ceiling at those temperatures is 50%."])
txt(43,590,"The design",15,ink,True)
txt(569,591,"One of the parallel channels is shown",9,grey,False,"right")
line(85,546,527,546,ink,1.8)
for x,t,c in [(81,"Hot lead",brick),(180,"Probe A",ink),(432,"Probe B",ink),(531,"Cold lead","#255E99")]:
    p.setFillColor(HexColor(c));p.roundRect(x-36,531,72,30,5,stroke=0,fill=1)
    txt(x,542,t,10,"#FFFFFF",True,"center")
for x in [252,288,324,360]:
    p.setFillColor(HexColor(teal));p.circle(x,546,8.3,stroke=0,fill=1)
txt(306,518,"Four coupled sites filter electrons by energy",9,teal,True,"center")
body(489,["Each lead exchanges electrons with its own floating probe. In this arrangement, five or fewer",
          "internal channels fail even if we change the voltage and filter shape. Six smooth filters work",
          "in the model. Two extra filters leave more room for errors and unwanted heat flow."])
p.setFillColor(HexColor(pale));p.rect(43,341,526,93,stroke=0,fill=1)
for xx,lab in [(55,"Channels"),(221,"Power floor"),(364,"Efficiency floor"),(553,"Heat leak covered")]:
    txt(xx,413,lab,9,teal,True,"left" if xx==55 else "right")
for yy,cells in [(391,["6","5.76 fW","47.501%","0.40 aW"]),(367,["8","5.77 fW","47.695%","48.9 aW"])]:
    for xx,val in zip([55,221,364,553],cells):
        txt(xx,yy,val,11,ink,yy==367,"left" if xx==55 else "right")
txt(55,348,"Floors exclude leaks. The last column gives sufficient allowances to stay above 47.5%.",8.7,grey)
body(321,["These conservative allowances cover different ranges of filter settings. They assume heat can",
          "bypass the device without changing the electron flow. One femtowatt is a millionth of a billionth",
          "of a watt. An attowatt is a thousand times smaller. No device has been built or measured."])
txt(43,252,"What could pay off",15,ink,True)
body(231,["The strongest near-term use is a calibration check. A separate calculation caught a synthetic",
          "heat claim that passed an average-power check. It used the variation in current over time.",
          "A lab could test this on archived traces before committing to a new device."])
txt(43,168,"First decision for a lab",15,ink,True)
body(147,["Measure the filter spectrum and the background heat with the electronic path switched off.",
          "If the heat uncertainty alone exceeds 48.9 aW, this certificate cannot establish the eight-channel",
          "target. Improve the measurement or revise the design before building an array."])
line(43,88,569,88)
txt(43,68,"AI-assisted research draft    /    Independent review and experimental validation pending",9,grey)
url="https://github.com/blakestone-x/math/tree/main/science/quantum-transport/2026-12-20-steady-emulation"
txt(43,48,"Open the proofs, assumptions, code and checks on GitHub",10,teal,True)
p.linkURL(url,(43,42,360,62),relative=0)
p.save()
