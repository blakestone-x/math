"""Plot the central null and two peaks of the synthetic RF target."""
from pathlib import Path
import sys
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

src=Path(sys.argv[1])
rows=[r for r in src.read_text().splitlines() if not r.startswith(('!','#'))]
data=np.fromstring(' '.join(rows),sep=' ').reshape(-1,33)
f=(data[:,0]-5e9)/1e3
s=(data[:,1::2]+1j*data[:,2::2]).reshape(-1,4,4)
P=abs(s[:,1,0])**2
sel=abs(f)<=20
ink='#132F43'
sea='#007365'
orange='#A64017'
grey='#D7E0E0'
plt.rcParams.update({'font.family':'DejaVu Sans','font.size':10,'axes.spines.right':False,
    'axes.spines.top':False,'axes.edgecolor':grey,'axes.labelcolor':ink,'xtick.color':ink,
    'ytick.color':ink,'text.color':ink,'pdf.fonttype':42})
fig=plt.figure(figsize=(9,4.5))
fig.text(.08,.89,'A central null between two transmission peaks',fontsize=17,weight='bold')
fig.text(.08,.82,'Simulated 52-pole router     /     Power from port 1 to port 2     /     Matched 50 Ω ports',fontsize=10.5)
ax=fig.add_axes([.09,.155,.86,.59])
ax.grid(axis='y',color=grey,lw=.7)
ax.set_axisbelow(True)
ax.tick_params(length=0,pad=4)
ax.fill_between(f[sel],P[sel],color='#E6F1EF')
ax.plot(f[sel],P[sel],color=sea,lw=2.2)
for x,y in [(0,0),(8.256,1)]:
    ax.plot(x,y,'o',ms=7,color=orange,markeredgecolor='white',markeredgewidth=1)
ax.set_xlim(-20,20)
ax.set_ylim(-.05,1.06)
ax.set_xticks(range(-20,21,5))
ax.set_yticks(np.arange(0,1.01,.25),['0%','25%','50%','75%','100%'])
ax.set_xlabel('Frequency offset from 5 GHz (kHz)',labelpad=8)
ax.annotate('5.000000 GHz',xy=(0,.03),xytext=(0,.48),ha='center',weight='bold',color=orange,
            arrowprops={'arrowstyle':'->','color':orange})
ax.annotate('+8.256 kHz',xy=(8.52,.993),xytext=(13.1,.9),ha='left',weight='bold',color=orange,
            arrowprops={'arrowstyle':'->','color':orange})
fig.savefig('response.pdf')
