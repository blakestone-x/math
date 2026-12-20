"""Illustrate a freshly verified M=11 trace. Run python3 waveform.py < wave.dat."""
import sys
import matplotlib as mpl
mpl.use('Agg')
import matplotlib.pyplot as plt
import numpy as np
from matplotlib.ticker import NullLocator

rows=[]
for line in sys.stdin:
    if line.startswith("panels "):
        n=int(line.split()[1])
        break
    rows.append(tuple(map(int,line.split())))
assert len(rows)==4*n
assert len(sys.stdin.read().splitlines())==11

# See Section 4 of the readout proof. Time intervals include both duration
# uncertainty and the range of times inside a slice. Render in floating point.
j=max(range(len(rows)),key=lambda i:rows[i][2])
P=sum(a for a,b,l,h in rows)
Q=sum(b for a,b,l,h in rows)
x=y=0
T=[]
for a,b,l,h in rows[j:]+rows[:j]:
    u=x/(x+Q-y)
    x+=a
    y+=b
    v=y/(y+P-x)
    T.append((u,v,l*1.e6/2**53,h*1.e6/2**53))
u,v,l,h=np.array(T).T
u=np.r_[u-1,u]
v=np.r_[v-1,v]
l=np.tile(l,2)
h=np.tile(h,2)

ink='#162F44'
sea='#00756C'
ember='#AE441D'
light='#B2DDD7'
mpl.rcParams.update({'font.size':10,'text.color':ink,'axes.labelcolor':ink,
    'axes.edgecolor':ink,'xtick.color':ink,'ytick.color':ink,
    'pdf.fonttype':42,'path.simplify':False})
fig=plt.figure(figsize=(7.2,6.5),facecolor='white')
fig.text(.103,.945,'Current pulses under constant voltage',size=18,weight='bold')
fig.text(.103,.902,'Static reciprocal path   ·   Lead potentials ±11   ·   Both lead temperatures 2',size=10)
fig.text(.103,.836,'One period',size=12,weight='bold',color=sea)
fig.text(.976,.836,'Current magnitude in millionths of a model unit',size=9,ha='right')

def draw(top,start,stop,log):
    ax=fig.add_axes([.105,top-.236,.865,.236])
    t=np.linspace(start,stop,2501)
    left=np.searchsorted(v,t[:-1]/100,side='left')
    right=np.searchsorted(u,t[1:]/100,side='right')
    assert np.all(right>left)
    lo=np.array([np.min(l[i:j]) for i,j in zip(left,right)])
    hi=np.array([np.max(h[i:j]) for i,j in zip(left,right)])
    ax.set_xlim(start,stop)
    if log:
        ax.set_yscale('log')
        ax.set_ylim(.5,1100)
        ax.set_yticks([1,10,100,1000],['1','10','100','1000'])
        ax.yaxis.set_minor_locator(NullLocator())
        ax.set_xticks([-25,0,25,50,75])
    else:
        ax.set_ylim(0,900)
        ax.set_yticks([0,200,400,600,800])
        ax.set_xticks([-.5,0,.5,1,1.5,2])
    ax.tick_params(length=0,pad=5,labelsize=9)
    ax.grid(color='#DFE7EA',lw=.6)
    for s in ax.spines.values():
        s.set_visible(False)
    ax.set_axisbelow(True)
    ax.fill_between(t,np.r_[lo,lo[-1]],np.r_[hi,hi[-1]],color=light,step='post',lw=0)
    for z in [lo,hi]:
        ax.stairs(z,t,baseline=None,color=sea,lw=.9)
    return ax

a=draw(.805,-25,75,True)
a.text(37,112,bbox=dict(fc='white',ec='none',pad=3),s='At least 39.72% of the period\nbelow 1',color=ink,ha='center',va='center',size=10)
a.annotate('',xy=(23,.85),xytext=(30,36),arrowprops=dict(arrowstyle='->',color=ink,lw=.9))
a.text(1.01,-.24,'Time as a percentage of the period',ha='right',transform=a.transAxes,size=9)
fig.text(.103,.443,'Pulse detail',size=12,weight='bold',color=sea)
fig.text(.976,.443,'Same units, linear scale',size=9,ha='right')
a=draw(.412,-.5,2,False)
a.hlines(800,-.5,2,color=ember,linestyle='--',lw=.9)
a.text(1.34,665,bbox=dict(fc='white',ec='none',pad=2),s='Above 800 for at least 0.2278%\nof the period',color=ember,ha='center',va='center',size=10)
a.text(1.01,-.24,'Time as a percentage of the period',ha='right',transform=a.transAxes,size=9)
fig.text(.103,.058,'The traces show bounds from the interval calculation. Time zero falls near the peak.',size=9)
fig.text(.103,.028,'The model requires an electrical input. Physical times depend on calibration.',size=9)
fig.savefig('waveform.pdf',metadata={'CreationDate':None})
fig.savefig('waveform.png',dpi=180)
