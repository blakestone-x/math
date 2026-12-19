"""Generate the one-page overview of the low-order designs."""
from pathlib import Path
import json
import numpy as np
import matplotlib.pyplot as plt
from matplotlib.lines import Line2D

HERE=Path(__file__).parent
rows=json.loads((HERE/"inputs.json").read_text())
ink="#142E43"
faded="#426275"
green="#006B63"
blue="#3A61A0"
red="#A34D23"

fig=plt.figure(figsize=(8.5,11),facecolor="white")

def label(x,y,t,size=10,color=ink,bold=False):
    fig.text(x,y,t,va='top',color=color,fontsize=size,weight='bold' if bold else 'normal',
             linespacing=1.42)

def rule(y):
    fig.add_artist(Line2D([.075,.925],[y,y],lw=.8,color="#D1DEE3"))

label(.075,.954,"QUANTUM TRANSPORT      /      19 DECEMBER 2026",9,green,True)
label(.075,.919,"Three resonances, 5% more net power",21,ink,True)
label(.075,.867,"A fixed switch with two floating reservoirs beats the best direct one-mode\n"
                "engine under the same heat cap in this model. Each center and half-width\n"
                "can drift by 1% of its nominal half-width. No hardware has been tested.",11)
rule(.794)
label(.075,.770,"One filter controls four paths",13,ink,True)
label(.075,.738,"At low energies the hot lead H connects to probe B and the cold lead C to probe A.\n"
                "At higher energies the leads connect to each other and the probes share a path.",10)
x=np.linspace(-3,7,20001)
p,z,g=rows[0]["s"]
a=g*np.prod(x[:,None]-z,axis=1)
b=np.prod(x[:,None]-p,axis=1)
s=a*a/(a*a+b*b)
ax=fig.add_axes([.134,.514,.78,.151])
for t,name,color,ls in [(s,"H to B and A to C",green,"-"),(1-s,"H to C and A to B",blue,"--")]:
    ax.plot(x,t,label=name,color=color,lw=2,ls=ls)
ax.set(xlim=(-3,7),ylim=(-.06,1.06),yticks=[0,.5,1],xticks=range(-3,8))
ax.spines[['top','right']].set_visible(False)
ax.spines[['bottom','left']].set_color("#ABC1CC")
ax.tick_params(axis="both",length=0,pad=5,labelsize=8,colors=faded)
ax.grid(axis='y',color='#E9EFF3',lw=.7)
ax.set_ylabel('Probability',fontsize=9,color=faded)
ax.set_xlabel('Energy relative to the lead crossing, in units of $k_BT_C$',fontsize=9,color=faded)
ax.legend(loc="upper right",bbox_to_anchor=(1.02,1.245),ncols=2,frameon=False,fontsize=9)
label(.075,.445,"The two paths in each group share a nominal probability. The other two pairs are closed.",8.8,faded)
rule(.418)
label(.075,.398,"How much margin does the model allow?",13,ink,True)
label(.075,.365,"The direct engine produces 0.316347 power with 1.520925 heat input. At the same\n"
                "two-to-one temperature ratio, every row below uses less heat and delivers more power.",9.7)
cols=[.075,.252,.450,.625,.806]
for x0,t in zip(cols,["Resonances","Drift limit","Net power","Heat used","Gain"]):
    label(x0,.311,t,9,faded,True)
for y,k in zip([.285,.262,.239],[0,4,5]):
    row=rows[k]
    fields=[str(sum(map(len,row["root_centers"]))),f'{100*row["rho"]:g}%',
            f'> {row["net"]:.5f}',f'< {row["heat"]:.5f}',f'> {100*row["gain"]:g}%']
    for x0,t in zip(cols,fields):
        label(x0,y,t,10,green if x0==.806 else ink,x0==.806)
label(.075,.206,"Power and heat currents use units of $k_B^2 T_C^2/h$. All bounds include thermal leaks, loading,\n"
                "control costs, phase errors and a residual absolute probability tolerance of 0.00001.",9,faded)
rule(.154)
label(.075,.136,"An early test that could rule it out",12,ink,True)
label(.075,.104,"Test the three-resonance switch on a room-temperature analog. If H to B and A to C\n"
                "differ by more than 0.00002 after accounting for calibration uncertainty, the device\n"
                "fails this routing model. A separate electronic test must measure heat and power.",9.5)
fig.savefig(HERE/"brief.pdf",metadata={"Title":"Three resonances, 5% more net power"})
