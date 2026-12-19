"""Draw the nominal matching sequence in increasing energy. Requires Matplotlib."""
import os
from pathlib import Path
from tempfile import TemporaryDirectory

here = Path(__file__).resolve().parent
cache = TemporaryDirectory()
os.environ.setdefault('MPLCONFIGDIR', cache.name)
os.environ.setdefault('XDG_CACHE_HOME', cache.name)
import matplotlib
matplotlib.use('Agg')
from matplotlib import pyplot as plt
from matplotlib.patches import Rectangle


def main():
    v,a,b,d,e,A,B,C,D,L,z,t = map(float, (here/'root.txt').read_text().split())
    cuts = [(C-v*(1-2*L))/(-L-D),(d-v)/(.5-e),-A/B,(v-a)/(b-1),z,
            (a-d)/(e-b),(A-C)/(D-B),t]
    assert all(p<q for p,q in zip(cuts,cuts[1:]))
    labels=['−∞']+[f'{x:.3f}'.replace('-','−') for x in cuts]+['+∞']
    names=['H ↔ B','A ↔ C','H ↔ C','B ↔ A']
    colors=['#0F766E','#0F766E','#315AA5','#AA571A']
    fig,ax=plt.subplots(figsize=(12,3.65))
    fig.subplots_adjust(0,0,1,1)
    ax.set_xlim(-1.20,9.40)
    ax.set_ylim(-1.46,5.80)
    ax.axis('off')
    ink='#132D40'
    grey='#4B6474'
    for left,right,caption,color in [(0,5,'Contact swaps and gaps',colors[0]),
                                     (5,8,'Direct lead swap',colors[2]),(8,9,'Return',colors[0])]:
        ax.plot([left+.03,right-.03],[4.38,4.38],lw=2.3,color=color,solid_capstyle='butt')
        ax.text((left+right)/2,4.67,caption,color=color,fontsize=13,ha='center',weight='bold')
    for row,name in enumerate(names):
        y=3-row
        ax.text(-.20,y+.5,name,ha='right',va='center',color=ink,fontsize=13,weight='bold')
        for col in range(9):
            on=col in ((0,2,3,4,8),(0,1,2,4,8),(5,6,7),(6,))[row]
            ax.add_patch(Rectangle((col+.018,y+.045),.964,.91,
                                    color=colors[row] if on else '#E8EEF2',lw=0))
    for i,label in enumerate(labels):
        ax.text(i,-.48,label,color=ink,fontsize=12,ha='center')
        ax.plot([i,i],[-.11,.03],color=grey,lw=1)
    ax.text(4.50,-1.10,'Increasing x = E − 2v     •     Rounded boundaries, equal column widths',
            color=grey,fontsize=12,ha='center')
    fig.savefig(here/'bands.png',dpi=155,facecolor='white')
    plt.close(fig)


if __name__=='__main__':
    main()
