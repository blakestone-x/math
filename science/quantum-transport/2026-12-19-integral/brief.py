"""Render a one-page protocol summary."""
from weights import CELLS,MASS,Q,M
from pathlib import Path
import matplotlib.pyplot as plt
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
txt(.084,.917,'A power test without a pole count',21,ink,True)
txt(.084,.869,'Four integrated power readings can certify a net gain. Twelve readings\nallow larger measurement errors. Both tests cover hidden cold channels.',11.6)
line(.817)
txt(.084,.797,'Measure the power missing from each target',14,ink,True)
txt(.084,.761,'Drive B and C separately. Within the shaded band, detect A for drive B and H for drive C.\nOutside that band, reverse the two outputs. Combine the four missing fractions using\nthe incident energy in each part. Repeat for each profile.',10.0,gray)
ax=fig.add_axes((.115,.523,.55,.157))
x=[a/M for a,b,k,u in CELLS]+[64]
for i,col,lab in zip(range(3),[gray,blue,green],['Broad','Middle','Fine']):
    y=[sum(u[i]) for a,b,k,u in CELLS]
    ax.stairs([p/max(y) for p in y],x,lw=1.45,color=col,label=lab)
ax.axvspan(.65,10,facecolor='#F2C761',alpha=.26)
ax.set_xlim(-45,45);ax.set_ylim(0,1.05)
ax.set_xticks([-40,-20,0,20,40])
ax.set_yticks([0,.5,1])
ax.tick_params(axis='both',length=0,pad=4,labelsize=9)
ax.set_xlabel('Shifted energy  E − 2v',fontsize=9)
ax.legend(loc='upper right',frameon=False,fontsize=8)
txt(.697,.672,'Incident profiles',10.4,ink,True)
txt(.697,.638,'Each curve sums the\ntwo drives and scales\nto its own peak. Use\nthe full profiles from\n−64 to 64, including\nall power between\ngrid points.',9.5,gray,linespacing=1.25)
line(.459)
txt(.084,.437,'Three scores set a floor on net gain',14,ink,True)
for x,t in zip([.084,.448,.613,.774],['Largest upper score','0.0023','0.0015','0.0010']):
    txt(x,.398,t,10.4,gray,True)
for x,t in zip([.084,.448,.613,.774],['Net power advantage','> 1.11%','> 3.92%','> 5.53%']):
    txt(x,.368,t,10.9,green,True)
txt(.084,.324,'Include the absolute uncertainty in each reading. With four readings, use the separate\ncombined profile. An upper missed fraction of 0.00113 certifies over 1.11% gain.',10.0)
line(.268)
txt(.084,.245,'What the test can miss',13.3,ink,True)
txt(.084,.211,'At a missing fraction of 0.0049, all target transmissions can agree at every energy\nwhile the power verdict reverses. Reflected current returns to the sender. Current\nabsorbed by the common cold bus can draw electrical power.',10.1)
line(.146)
txt(.084,.127,'Model and scope',9.5,green,True)
txt(.084,.104,'One hot mode at temperature 2, common cold bus at temperature 1 and bias 1.62, two floating Fermi\nprobes, fixed reciprocal law and three thermal links of 0.025. Net power is 0.999P − 0.0001, and heat\nplus 0.0004 stays below the direct optimum budget of 1.520925 in model units. Each passing law\nhas one equilibrium. Synthetic examples only. Proposed computer-assisted result for review.',8.8,gray,linespacing=1.3)
fig.savefig(Path(__file__).with_name('brief.pdf'))
