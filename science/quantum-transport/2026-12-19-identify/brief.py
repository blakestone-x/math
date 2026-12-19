"""Make a one-page guide to the conditional test from exact templates."""
from pathlib import Path
import matplotlib.pyplot as plt
from grid import F,target,X,R
ink='#16293A';gray='#475E71';green='#006760';red='#BA482D';blue='#3468A2'
plt.rcParams.update({'font.family':'DejaVu Sans','font.size':10,'axes.labelcolor':gray,
    'axes.spines.top':False,'axes.spines.right':False,'axes.spines.left':False,
    'axes.edgecolor':'#CCD3D9','xtick.color':gray,'ytick.color':gray})
fig=plt.figure(figsize=(8.5,11),facecolor='white')
def txt(x,y,s,size=10.5,color=ink,bold=False,**kw):
    fig.text(x,y,s,fontsize=size,color=color,weight='bold' if bold else 'normal',va='top',**kw)
def line(y):
    fig.add_artist(plt.Line2D([.084,.917],[y,y],color='#CFD9E1',lw=.8,transform=fig.transFigure))
txt(.084,.952,'QUANTUM TRANSPORT     /     19 DECEMBER 2026',9,green,True)
txt(.084,.917,'Can 19 frequencies decide?',23,ink,True)
txt(.084,.869,'Yes, if the entire reciprocal device has at most six determinant poles.\nA calibrated sweep then bounds power even with hidden cold channels.',11.6)
line(.817)
txt(.084,.797,'Measure six power fractions per frequency',14,ink,True)
txt(.084,.763,'Record the reflections at H, A, B and the transmissions HA, HB, AB. All 114 readings\nmust fit one reference, including the full measurement error. Otherwise the test is\ninconclusive. No phase readings or assumed linewidths are required.',10.4,gray)
ax=fig.add_axes((.125,.542,.493,.132))
x=[F(k,200) for k in range(-500,1501)]
ax.plot(x,[target(t)[0] for t in x],color=blue,lw=1.75)
ax.scatter(X,R,s=17,c=ink,zorder=3)
ax.set_xlim(-2.5,7.5);ax.set_ylim(-.05,1.05)
ax.set_xticks([-2,0,2,4,6])
ax.set_yticks([0,.5,1]);ax.grid(axis='y',lw=.5,color='#CCD3D9')
ax.tick_params(axis='both',length=0,pad=4,labelsize=9)
ax.set_xlabel('Shifted energy  E − 2v',fontsize=9)
txt(.647,.673,'Shared HB power',10.5,blue,True)
txt(.647,.64,'Fourteen of the 19 grid\npoints appear here. The\nreferences differ only in\ntheir three reflection\nmeasurements.',9.7,gray,linespacing=1.32)
line(.477)
txt(.084,.454,'Opposite outcomes at the same heat cap',14,ink,True)
for x,t in zip([.084,.375,.547,.736],['Reference','Point limit','Band limit','Gross power']):
    txt(x,.415,t,9.3,gray,True)
for y,col,row in [(.392,red,('2   Absorbing','40 ppm','25 ppm','0.31416 – 0.31610')),
                  (.367,green,('3   Reflecting','100 ppm','75 ppm','0.33041 – 0.34671'))]:
    for x,t in zip([.084,.375,.547,.736],row):txt(x,y,t,10.1,col,True)
txt(.084,.33,'Errors are parts per million of incident power. Bands must average power about each\ngrid point with that mean and half-width at most 0.0007 in shifted energy.',9.8,gray)
txt(.084,.284,'The best direct engine gives 0.316347. Row 2 also loses at its actual heat input.\nRow 3 retains over 4.3% gain with net power 0.999P − 0.0001 and 0.0004 added heat.',10.2)
line(.235)
txt(.084,.215,'Why the order limit needs separate evidence',13.3,ink,True)
txt(.084,.185,'Higher-order devices can agree even on every complex amplitude at all 19 points\nand give the opposite result. A sparse fit cannot verify the order cap. A 0.001 error\ncan distinguish two exact candidates but fails for an unknown degree-six device.',10.2)
line(.121)
txt(.084,.103,'Model and scope',9.5,green,True)
txt(.084,.081,'One hot mode at temperature 2, one common cold bus at temperature 1 and bias 1.538, two floating\nFermi probes and fixed thermal links. Heat cap 1.520925 in model units. Synthetic examples only.\nProposed computer-assisted proof for review. No device or instrument performance is claimed.',8.8,gray,linespacing=1.3)
assert sum(-2.5<x<7.5 for x in X)==14
fig.savefig(Path(__file__).with_name('brief.pdf'))
