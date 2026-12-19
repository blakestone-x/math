"""Generate the optional one-page brief using the nominal full-matrix diagnostic."""
from pathlib import Path
import numpy as np
import matplotlib.pyplot as plt
from matplotlib.ticker import PercentFormatter
from replay import DATA,network
fig=plt.figure(figsize=(8.5,11),facecolor='white')
ink='#16293A';gray='#475E71';green='#006760';red='#BA482D';gold='#955E00'
plt.rcParams.update({'font.family':'DejaVu Sans','font.size':10,'axes.labelcolor':gray,
    'axes.spines.top':False,'axes.spines.right':False,'axes.spines.left':False,
    'axes.edgecolor':'#CCD3D9','xtick.color':gray,'ytick.color':gray})
def txt(x,y,s,size=10.5,color=ink,bold=False,**kw):
    fig.text(x,y,s,fontsize=size,color=color,weight='bold' if bold else 'normal',va='top',**kw)
def line(y):
    fig.add_artist(plt.Line2D([.084,.917],[y,y],color='#CFD9E1',lw=.8,transform=fig.transFigure))
txt(.084,.952,'QUANTUM TRANSPORT     /     19 DECEMBER 2026',9,green,True)
txt(.084,.916,'Where the missing current goes',23,ink,True)
txt(.084,.867,'Two devices agree on every visible transmission amplitude and the full\nscattering determinant. One beats the direct engine. The other loses.',12)
line(.811)
txt(.084,.791,'One cold terminal can hide an electrical debit',14,ink,True)
txt(.084,.755,'Both devices route 99.5% of incident power between visible ports. The rest returns\nto the sender or reaches auxiliary contacts wired to the same cold reservoir.',10.4,gray)
ax=fig.add_axes((.368,.577,.542,.121))
ax.set_xlim(.308,.342);ax.set_ylim(-.6,2.6)
ax.set_xticks([.310,.320,.330,.340]);ax.tick_params(axis='both',length=0,pad=7)
ax.set_yticks([2,1,0],['Reflection','Absorption, visible only','Absorption, all contacts'])
ax.axvline(.316346711,ls='--',color=gray,lw=1.1)
for y,v,col in [(2,.33871039,green),(1,.33842410,gold),(0,.31499466,red)]:
    ax.hlines(y,.308,v,color=col,lw=2,alpha=.65)
    ax.plot([v],[y],'o',color=col,ms=7)
    ax.text(v-.00045 if y else v+.0018,y+.28 if y else y,'%.6f'%v,color=col,weight='bold',ha='right' if y else 'left',va='center',fontsize=9)
txt(.084,.534,'Gross power in model units. The dashed line is the direct maximum 0.316347.',9.6,gray)
txt(.084,.505,'The auxiliary contacts draw 0.023429 to 0.023430 of electrical power. Counting\nthis debit reverses the verdict, even at exactly matched heat. One measurement\nof reflected hot-port power distinguishes these two candidates.',10.4)
line(.437)
txt(.084,.415,'A selective absorber can still win',14,ink,True)
x=np.linspace(-7.5,5,1100)
ax=fig.add_axes((.122,.233,.377,.137))
for row,col,lab in zip(DATA[:2],[green,'#3E6DB2'],['Three poles','Two poles']):
    S=network(x,row)
    D=1-np.sum(abs(S[:,:4,0])**2,axis=1)
    ax.plot(x,D,color=col,lw=1.8,label=lab)
ax.set_xlim(-7.5,5);ax.set_ylim(0,.072);ax.set_xticks([-7,-4,-1,2,5])
ax.set_yticks([0,.02,.04,.06]);ax.yaxis.set_major_formatter(PercentFormatter(1,0))
ax.grid(axis='y',lw=.5,color='#CCD3D9')
ax.tick_params(axis='both',length=0,pad=4,labelsize=9)
ax.legend(frameon=False,loc='upper left',fontsize=8.5)
ax.set_xlabel('Shifted energy  E − 2v',fontsize=9)
txt(.548,.374,'Certified net gain',10.5,ink,True)
txt(.548,.340,'> 2.06%    Three poles\n> 0.51%    Two poles',13,green,True,linespacing=1.4)
txt(.548,.276,'Each allows internal absorption,\nresonance drift, mixer errors, phase\nnoise, heat leaks and external loads.',9.5,gray)
txt(.084,.178,'The curves show simulated nominal missing power for hot incidence. The bounds\napply to parameter boxes. A spectrum alone cannot establish heat conversion.',9.8)
line(.129)
txt(.084,.111,'Model assumptions',9.5,green,True)
txt(.084,.089,'One hot mode at temperature 2, five common cold modes at temperature 1 and two floating Fermi\nprobes. The direct comparator may use the same cold modes. Heat cap 1.520925 in units with\nkB = h = 1. Proposed computer-assisted results for review. No device has been tested.',8.8,gray,linespacing=1.32)
fig.savefig(Path(__file__).with_name('brief.pdf'))
