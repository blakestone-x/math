"""Regenerate speed.png next to the verification log. Requires Matplotlib."""
from pathlib import Path
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import numpy as np
here=Path(__file__).resolve().parent
logtext=(here/'verification.txt').read_text()
rows=logtext.split('effective_width_minus_L_minus_3logL\n')[1].split('The errors')[0].splitlines()
a=np.array([[float(x) for x in line.split()] for line in rows if 'control' not in line])
fig,axs=plt.subplots(2,1,figsize=(8.6,7),sharex=True)
fig.subplots_adjust(top=.835,bottom=.165,left=.115,right=.955,hspace=.43)
navy,teal,rust='#152F43','#007674','#B24820'
fig.text(.045,.936,'A better speed estimate still misses the mark',fontsize=18,weight='bold',color=navy)
fig.text(.045,.893,'Binary branching with a 1 in 4 chance to advance one step',fontsize=12,color=navy)
for ax,title in zip(axs,['Speed deficit relative to the infinite population','Width left over after subtracting log N + 3 log log N']):
    ax.set_title(title,loc='left',fontsize=11.5,color=navy,weight='bold',pad=11)
    ax.spines[:].set_visible(False)
    ax.set_axisbelow(True)
    ax.grid(axis='y',color='#dce6e8')
    ax.tick_params(length=0,pad=6,colors=navy)
x=a[::2,0]
v=.810710375
axs[0].plot(x,v-a[::2,4],'--',c='#63778E',label='Leading term')
axs[0].plot(x,v-a[::2,5],'-',c=navy,label='Shifted width')
axs[0].set_yscale('log')
axs[0].set_yticks([.002,.005,.01,.02,.05],labels=['.002','.005','.010','.020','.050'])
axs[0].minorticks_off()
for mode,marker,col,lab in [(1,'o',teal,'Independent jumps'),(2,'s',rust,'Shared jumps')]:
    obs=a[a[:,1]==mode]
    deficit=v-obs[:,2]
    err=obs[:,3]
    axs[0].errorbar(x,deficit,2*err,fmt=marker,c=col,ms=5,label=lab)
    axs[1].errorbar(x,obs[:,6],np.sqrt(1.933547146/deficit)*err/deficit,
                    fmt=marker+'-',c=col,ms=5,lw=1,capsize=3)
axs[0].legend(loc='upper right',frameon=False,fontsize=9,labelcolor=navy)
axs[1].set_xticks(x.astype(int),labels=[f'$2^{{{int(i)}}}$' for i in x])
axs[1].set_xlabel('Population size N',color=navy,labelpad=7)
fig.text(.045,.033,'Bars show twice the between-run standard error from 20 runs. Width bars use linear error propagation.\nThe upper axis is logarithmic. The lower curves do not establish convergence to constants.',fontsize=9,color=navy)
fig.savefig(here/'speed.png',dpi=200)
