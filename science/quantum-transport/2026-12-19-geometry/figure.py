"""Plot the nominal pole centers and normalized profiles. Requires Matplotlib."""
from roots_check import mp, folder, system, Path, json
import matplotlib as mpl
mpl.use('Agg')
import matplotlib.pyplot as plt
import numpy as np

mp.dps=60
here=Path(__file__).resolve().parent
points=json.loads((here/'pole_centers.json').read_text())
rows=sum([json.loads((folder/file).read_text()) for file in ('boxes.json','boxes9-20.json')],[])
mpl.rcParams.update({'font.size':11,'axes.titleweight':'bold','axes.titlepad':11,
                     'text.color':'#153049','axes.labelcolor':'#153049',
                     'xtick.color':'#345269','ytick.color':'#345269',
                     'axes.edgecolor':'#b5c5ca','axes.spines.right':False,
                     'axes.spines.top':False,'font.family':'DejaVu Sans'})
fig,(a,b)=plt.subplots(1,2,figsize=(10.,3.65),gridspec_kw={'width_ratios':[1.12,1.]})
fig.subplots_adjust(.07,.225,.98,.85,.25)
for ax in (a,b):
    ax.set_axisbelow(True)
    ax.grid(color='#e1e9eb',lw=.7)
a.set_aspect('equal',adjustable='box')
a.set_title('Conjugates of the resonances')
a.set_xlabel('Real part')
a.set_ylabel('Imaginary part')
a.set_xlim(-1.05,1.05)
a.set_ylim(0,1.05)
a.set_xticks([-1,-.5,0,.5,1])
a.set_yticks([0,.5,1])
th=np.linspace(0,np.pi,300)
a.plot(np.cos(th),np.sin(th),ls='--',color='#87a0a8',lw=1.2)
b.set_title('Transmission near the window edge')
b.set_xlabel(r'Scaled position $\,(x^2-1)/\kappa$')
b.set_ylabel('Transmission')
b.set_xlim(-2,2)
b.set_ylim(0,1)
b.set_yticks([0,.5,1])
for n,color,marker in [(4,'#ad470b','^'),(8,'#087f76','s'),(20,'#29378a','o')]:
    for root in points[n-2]:
        x,y=[u/10**30 for u in root]
        a.scatter([x,-x],[y,y],marker=marker,color=color,s=38,edgecolor='white',lw=.55,zorder=4)
    row=rows[n-2]
    _,(P,Q,*_),_=system(n)
    c=[mp.mpf(v)/10**82 for v in row['x']]+[1]
    k=2*abs(c[-2])
    def transmission(t):
        x=mp.sqrt(1+k*t)
        p,q=[mp.fsum(c[i]*x**j for j,i in poly.items()) for poly in (P,Q)]
        return float(q*q/(p*p+q*q))
    grid=np.linspace(-2.,2.,501)
    b.plot(grid,[transmission(t) for t in grid],color=color,lw=2,
           label=f'Order {n}',marker=marker,markersize=4,markevery=[250])
fig.legend(*b.get_legend_handles_labels(),loc='lower center',ncol=3,frameon=False)
fig.savefig(here/'geometry.png',dpi=190)
