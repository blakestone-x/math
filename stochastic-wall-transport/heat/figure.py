"""Generate the finite-design figure from the saved weights and energy formula."""
from pathlib import Path
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import json
from heat import one
from math import log
row=next(x for x in json.loads(Path("weighted-designs.json").read_text()) if x['p']==6)
B=10.**row['p']
x=np.linspace(0,14,22000)
z=.5*10**(-x)
def curve(k):
    def fn(r):return k*r**2*(1-r)**2*np.exp(-k*r)
    return .5*B**2*(fn(z)**2+fn(1-z)**2)/(2*one(k))
ks=row['k']
A=np.array([a*curve(k) for a,k in zip(row['energy_shares'],ks)])
fig,(ax,ay)=plt.subplots(1,2,figsize=(7.8,2.65),gridspec_kw={'width_ratios':[1.35,1]},layout='constrained')
teal='#006C70'; navy='#16354C'; rust='#B64B27'
for axes in [ax,ay]:
    axes.tick_params(colors=navy,labelsize=8)
    axes.spines[['right','top']].set_visible(False)
    axes.spines[['bottom','left']].set_color('#AFC0CA')
    axes.grid(axis='y',color='#DFE7EB',linewidth=.6,zorder=-10)
    axes.set_axisbelow(True)
    axes.set_xlim(0,13)
    axes.set_xticks([0,3,6,9,12])
    axes.set_xlabel(r'Wall distance   $-\log_{10}(2r)$',fontsize=9,color=navy)
for a in A: ax.plot(x,np.log10(1+a),lw=.7,color='#9AC2C4')
ax.plot(x,np.log10(1+A.sum(axis=0)),lw=1.6,color=teal)
ax.plot(x,np.log10(1+curve(22)),lw=1.3,ls='--',color=rust)
ax.set_title('Normal conductivity (log base 10)',loc='left',fontsize=10,color=navy)
ax.set_yticks([0,3,6,9,12])
for s,color,style,label in [(A.sum(axis=0),teal,'-','12 radii'),(curve(22),rust,'--','1 radius')]:
    f=z/(1+s)
    f=np.r_[0.,np.cumsum((f[1:]+f[:-1])/2)]
    ay.plot(x,f/f[-1],lw=1.7,color=color,ls=style,label=label)
ay.set_title('Cumulative share of resistance',loc='left',fontsize=10,color=navy)
ay.set_yticks([0,.25,.5,.75,1],['0','25%','50%','75%','100%'])
ay.legend(frameon=False,fontsize=8,loc='lower right')
plt.savefig('../paper/scales.pdf',bbox_inches='tight')
