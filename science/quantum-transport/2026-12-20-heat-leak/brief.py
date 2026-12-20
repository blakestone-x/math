"""Regenerate Brief.pdf with Python 3 and ReportLab."""
from reportlab.pdfgen import canvas
from reportlab.lib.colors import HexColor
from pathlib import Path
p=canvas.Canvas(str(Path(__file__).with_name("Brief.pdf")),pagesize=(612,792),invariant=1)
p.setTitle("Can we tolerate more stray heat?")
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
url='https://github.com/blakestone-x/math/blob/main/science/quantum-transport/2026-12-20-heat-leak/'
def head(n,topic,title):
    txt(43,751,"QUANTUM TRANSPORT     /     "+topic,9,teal,True)
    txt(569,751,"19 DEC 2026    ·    0"+str(n)+" / 02",9,grey,True,"right")
    line(43,739,569,739,teal,1.3)
    txt(43,696,title,26,ink,True)
def end(label,file):
    line(43,87,569,87)
    txt(43,66,"AI-assisted research draft   /   Independent review pending",9,grey)
    txt(43,46,label,10,teal,True)
    p.linkURL(url+file,(43,42,370,62),relative=0)
    p.showPage()
def chart(y,rows,mx,unit):
    for i,(label,v,c) in enumerate(rows):
        yy=y-31*i
        txt(43,yy,label,10,ink,True)
        left=196
        p.setFillColor(HexColor("#E9EFF1"));p.rect(left,yy-3,278,13,stroke=0,fill=1)
        p.setFillColor(HexColor(c));p.rect(left,yy-3,v/mx*278,13,stroke=0,fill=1)
        txt(565,yy,str(v)+" "+unit,10,c,True,"right")
head(1,"HEAT ENGINE DESIGN","Where the heat goes matters")
body(665,["Give each probe a strong thermal connection to the reservoir on its own side. Count every bit",
          "of heat drawn from the hot reservoir. In this model, the change cuts the minimum number of",
          "electron channels between the probes from six to four. Three fail even with ideal filters."])
txt(43,592,"How much stray heat can eight channels tolerate?",15,ink,True)
txt(43,568,"1 K cold, 2 K hot    /    At least 5.75 fW of electrical power    /    47.5% efficiency target",10,grey)
chart(533,[("Earlier design",48.9,grey),("Earlier ideal ceiling",81.2,grey),("New design",172.6,teal),("New ideal ceiling",207.2,teal)],220,"aW")
body(402,["The design bars give sufficient allowances for specific filters with different error budgets.",
          "The two ceilings compare the best possible filters and voltages in each architecture. Adding",
          "the thermal connections raises that ceiling by a factor of 2.55. One aW is one attowatt."])
p.setFillColor(HexColor(pale));p.rect(43,260,526,80,stroke=0,fill=1)
txt(56,315,"What the calculation covers",12,teal,True)
txt(56,293,"All 72 modeled site energies and couplings in the eight-channel array can vary independently",10.4)
txt(56,277,"within the tested box. Each allowed device has a locally stable operating point.",10.4)
txt(43,226,"The hardware decision",15,ink,True)
body(201,["Test heat isolation before building the array. Unwanted heat routed across the device can",
          "erase the gain while electrical output barely changes. The proposed linear thermal contacts",
          "call for over 330,000 times the conductance of a single direct leak using the full allowance.",
          "No prototype has demonstrated that isolation. The output is at laboratory scale."])
txt(43,115,"All performance figures on this page are theoretical.",10.4,brick,True)
end("Open the design proof and assumptions on GitHub","Heat-Paths.pdf")
head(2,"MEASUREMENT STUDY","A calibration test on real measurements")
body(664,["Could the differential conductance reading predict the change in direct current across a bias",
          "sweep? We tested this on one published molecular junction, with 198 sweeps for fitting and",
          "110 held out in five blocks. Both candidate models used the same two fitted parameters."])
txt(43,590,"Average absolute prediction error",15,ink,True)
txt(43,568,"Lower is better. The predictions use the same sweep as the direct-current readout.",10,grey)
chart(534,[("Magnitude only",0.2708,grey),("Magnitude and phase",0.1645,teal)],.30,"pA")
txt(43,453,"39.25% lower error",20,teal,True)
body(427,["Including the recorded phase improved the prediction in all five held-out blocks. Adjacent",
          "sweeps can be correlated. This is a retrospective test on one device."])
txt(43,368,"Where the alarm failed",15,ink,True)
for i,(name,val) in enumerate([("Unmodified test blocks","0 of 5 flagged"),("Injected polarity reversal","5 of 5 flagged"),("Injected 10% gain change, either sign","2 of 5 flagged")]):
    y=336-26*i;line(43,y-8,568,y-8)
    txt(43,y,name,10.7,grey);txt(565,y,val,10.7,brick if i==2 else ink,True,"right")
body(249,["A quiet alarm cannot establish that an instrument is calibrated. The next test needs a second",
          "device with independently known gain changes. Heat validation also requires a simultaneous",
          "calorimeter reading and a time trace from a device that fits the physical model."])
txt(43,175,"Source and scope",12,ink,True)
txt(43,153,"Hsu and Gehring, 4TU archive 10.4121/13264931.v2, Figures 2 and 3. CC BY-NC 4.0.",10,grey)
txt(43,136,"Noncommercial research only. We sorted, projected, integrated and fitted the published readings.",10,grey)
txt(43,119,"The measurement study does not validate the engine on page one.",10,brick,True)
end("Open the data protocol, controls and analysis on GitHub","conductance/README.md")
p.save()
