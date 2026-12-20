"""Plot the final cycle of oscillator.py."""
import numpy as np
import matplotlib.pyplot as plt
from matplotlib.ticker import FuncFormatter

data=np.loadtxt('wave.csv',delimiter=',',skiprows=1)
t=data[:,0]
temps=data[:,[2,4,6]]
hot=data[:,7]
hot=hot-(hot[:-1].mean())
ink='#153047'
colors=['#007672','#bb5016','#564799']
plt.rcParams.update({'font.family':'DejaVu Sans','font.size':10,'axes.spines.right':False,
                     'axes.spines.top':False,'axes.edgecolor':'#b0beca','axes.labelcolor':ink,
                     'xtick.color':ink,'ytick.color':ink,'text.color':ink,'pdf.fonttype':42})
fig=plt.figure(figsize=(9,6.8),facecolor='white')
fig.text(.085,.937,'Three probes oscillate at constant bias',fontsize=19,weight='bold')
fig.text(.085,.895,'Numerical model  /  15 reciprocal swap intervals  /  One cycle in 3.861 scaled time units',fontsize=10.5)
a=fig.add_axes([.085,.55,.88,.275])
b=fig.add_axes([.085,.115,.37,.29])
c=fig.add_axes([.585,.115,.38,.29])
for ax in [a,b,c]:
    ax.grid(True,color='#e2e9f0',lw=.8)
    ax.set_axisbelow(True)
    ax.tick_params(length=0,pad=5)
for i in range(3):
    a.plot(t,temps[:,i],label='Probe '+str(i+1),lw=2.35,color=colors[i])
a.set_ylabel('Temperature')
a.set_ylim(.99,2.01)
a.legend(loc='lower left',ncol=3,bbox_to_anchor=(.01,0),frameon=False)
b.plot(temps[:,0],temps[:,1],lw=2.2,color=ink)
for k in [30,175,325,450]:
    b.annotate('',xy=temps[k+6,:2],xytext=temps[k,:2],arrowprops={'arrowstyle':'-|>','color':ink,'lw':1.6})
b.set_xlabel('Probe 1 temperature')
b.set_ylabel('Probe 2 temperature')
b.set_title('Temperature loop',loc='left',weight='bold',fontsize=12,pad=8)
c.plot(t,hot,color=ink,lw=2.2)
c.fill_between(t,hot,color='#d1e7ee')
c.set_title('Hot current relative to its mean',loc='left',weight='bold',fontsize=12,pad=8)
c.set_ylabel(r'$(J_H-\overline{J_H})/10^{-8}$')
for ax in [a,c]:
    ax.set_xlabel('Fraction of cycle')
    ax.set_xlim(0,1)
    ax.set_xticks([0,.25,.50,.75,1])
    ax.xaxis.set_major_formatter(FuncFormatter(lambda x,p:'%g'%x))
fig.savefig('waveform.pdf')
fig.savefig('waveform.png',dpi=125)
