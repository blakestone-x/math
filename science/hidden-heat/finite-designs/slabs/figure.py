"""Exact steady profiles of the six-layer examples. The proofs use verify.py."""
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle
plt.rcParams.update({'font.size':10,'axes.spines.right':False,'axes.spines.top':False,
'text.color':'#173752','axes.labelcolor':'#173752','xtick.color':'#173752',
'ytick.color':'#173752','axes.edgecolor':'#8d9fa7','pdf.fonttype':42,'axes.titlesize':12})
fig,(ax,bx)=plt.subplots(2,1,figsize=(8.25,4.8),gridspec_kw={'height_ratios':[.91,2.15]})
colors={3:'#efca87',5:'#9bcfc4',9:'#338b90',15:'#163952'}
for i,(path,tag,col,style) in enumerate([([5,3,9,3,15,15],'A','#bf521c','-'),([5,15,3,3,9,15],'B','#126c88','--')]):
    x=0
    for width in path:
        ax.add_patch(Rectangle((x,1-i),width,.79,fc=colors[width],ec='white'))
        ax.text(x+width/2,1.4-i,str(width),ha='center',va='center',color='white' if width>=9 else '#163952',weight='bold')
        x+=width
    j=[.268,.412][i]
    x,u=0.,0.
    X=[];U=[]
    for width in path:
        dx=np.linspace(0,width/50,201)
        vals=u+dx*(j-x-dx/2)/(width/3)**2
        X.extend(x+dx)
        U.extend(vals)
        u=vals[-1]
        x+=dx[-1]
    assert abs(u)<1e-14
    peak=[.016776,.015048][i]
    assert abs(max(U)-peak)<1e-7
    bx.plot(X,U,label=f'Stack {tag}',color=col,lw=2.2,ls=style)
    bx.scatter([j],[peak],color=col,ec='white',s=42,zorder=5)
    bx.text(j,peak+.0013,f'{tag}   {peak:.6f}',ha='center',color=col,weight='bold')
ax.set_xlim(0,50)
ax.set_ylim(-.05,1.85)
ax.set_yticks([1.39,.39],labels=['A','B'])
ax.set_xticks([])
ax.tick_params(length=0)
ax.spines['bottom'].set_visible(False);ax.spines['left'].set_visible(False)
ax.set_title('Thickness of each layer in units of 1/50',loc='left',weight='bold',pad=7)
bx.set_xlim(0,1)
bx.set_ylim(0,.0205)
bx.grid(axis='y',lw=.5,color='#d8e0e0')
bx.set_xlabel('Distance from the left face')
bx.set_title('Steady temperature rise',weight='bold',loc='left',pad=6)
bx.legend(frameon=False,loc='upper right')
fig.subplots_adjust(left=.095,right=.975,top=.91,bottom=.115,hspace=.39)
fig.savefig('Layers.pdf',metadata={'CreationDate':None})
