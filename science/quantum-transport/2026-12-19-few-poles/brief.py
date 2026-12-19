"""Generate the one-page overview from the exact design table."""
from pathlib import Path
import json
import numpy as np
import matplotlib.pyplot as plt
from matplotlib.lines import Line2D

HERE=Path(__file__).parent
row=json.loads((HERE/"inputs.json").read_text())[1]

ink="#142E43"
faded="#426275"
green="#006B63"
blue="#3A61A0"
red="#A34D23"

def gate(x,given):
    p,z,g=given
    a=g*np.prod(x[:,None]-z,axis=1)
    b=np.prod(x[:,None]-p,axis=1)
    return a*a/(a*a+b*b)


fig=plt.figure(figsize=(8.5,11),facecolor="white")

def label(x,y,t,size=10,color=ink,bold=False):
    fig.text(x,y,t,va='top',color=color,fontsize=size,weight='bold' if bold else 'normal',
             linespacing=1.42)

def rule(y,color="#D1DEE3"):
    fig.add_artist(Line2D([.075,.925],[y,y],lw=.8,color=color))

label(.075,.954,"QUANTUM TRANSPORT      /      19 DECEMBER 2026",9,green,True)
label(.075,.919,"A smaller switch for a heat engine",22,ink,True)
label(.075,.867,"A model with 17 resonances delivers over 12% more net power than the best\n"
                "direct elastic engine under the same heat cap. Two floating reservoirs and\n"
                "a fixed pair of filters do the routing. This result is a mathematical prediction.",11)
rule(.794)
label(.075,.770,"What changes with energy",13,ink,True)
label(.075,.738,"In the 17-pole design, the hot lead H switches between a floating reservoir B\n"
                "and the cold lead C. A second filter opens a separate path between A and B.",10)

x=np.linspace(-3,7,24001)
s,w=gate(x,row["s"]),gate(x,row["w"])
ax=fig.add_axes([.134,.514,.78,.151])
for t,name,color,ls in [(s,"H to B",green,"-"),(1-s,"H to C",blue,"--"),((1-s)*w,"A to B",red,"-.")]:
    ax.plot(x,t,label=name,color=color,lw=1.8,ls=ls)
ax.set(xlim=(-3,7),ylim=(-.06,1.06),yticks=[0,.5,1],xticks=range(-3,8))
ax.spines[['top','right']].set_visible(False)
ax.spines[['bottom','left']].set_color("#ABC1CC")
ax.tick_params(axis="both",length=0,pad=5,labelsize=8,colors=faded)
ax.grid(axis='y',color='#E9EFF3',lw=.7)
ax.set_ylabel('Probability',fontsize=9,color=faded)
ax.set_xlabel('Energy relative to the lead crossing, in units of $k_BT_C$',fontsize=9,color=faded)
ax.legend(loc="upper right",bbox_to_anchor=(1.02,1.245),ncols=3,frameon=False,fontsize=9)
label(.075,.445,"Three of the six nominal pair probabilities are shown. The proof includes all six.",8.8,faded)
rule(.418)
label(.075,.398,"Two separate guarantees at fixed bias",13,ink,True)
label(.075,.365,"The reference produces 0.316347 power with 1.520925 heat input. Both rows\n"
                "below use the same 17 poles and the same bias. Only the error assumptions differ.",10)
for x0,t in zip([.075,.450,.625,.806],["Error model","Net power","Heat used","Gain"]):
    label(x0,.311,t,9,faded,True)
for y,t,a,b,c in [(.284,"Up to 2% attenuation","> 0.35436","< 1.52012","> 12%"),
                  (.256,"Pole drift and phase noise","> 0.36127","< 1.520678","> 14%")]:
    for x0,u in zip([.075,.450,.625,.806],[t,a,b,c]):
        label(x0,y,u,10,green if x0==.806 else ink,x0==.806)
label(.075,.221,"Both bounds include passive leaks, loading, control costs and residual routing errors.\n"
                "Each terminal uses one mode. The cold temperature sets the unit and the hot lead is\n"
                "twice as warm. Power and heat currents are in units of $k_B^2 T_C^2/h$.",9,faded)
rule(.156)
label(.075,.137,"What to test first",12,ink,True)
label(.075,.106,"Try the simpler 10-pole version in a room-temperature interferometer. A resolved H to A\n"
                "probability above 0.00001 rules out both error models. Passing a sweep cannot establish\n"
                "power conversion. An electronic device must also meet the heat and probe balances.",9.5)
fig.savefig(HERE/"brief.pdf",metadata={"Title":"A smaller switch for a heat engine"})
