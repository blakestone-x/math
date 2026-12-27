"""Plot complementary finite-volume fields. The rational certificates use verify.py."""
from coarse import solve
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle, Patch
from matplotlib.colors import ListedColormap, BoundaryNorm
plt.rcParams.update({'pdf.fonttype':42,'text.color':'#15324a','font.size':10,
                     'xtick.color':'#15324a','ytick.color':'#15324a'})
fig,axes=plt.subplots(2,2,figsize=(9.2,5.65))
fig.subplots_adjust(left=.07,right=.895,bottom=.11,top=.9,hspace=.39,wspace=.14)
colors=['#f4d391','#49989e','#173a58']
cmap=ListedColormap(colors)
for j,title in enumerate(('Before','After')):
    k,u=solve(8,bool(j),fields=True)
    for i,ax in enumerate(axes[:,j]):
        kwargs={'cmap':cmap,'norm':BoundaryNorm([0,3,10,201],3)} if not i else {'cmap':'inferno','vmin':0,'vmax':4}
        art=ax.imshow(k if i==0 else u,origin='lower',extent=[0,32,0,16],interpolation='nearest',**kwargs)
        ax.set_xticks([0,8,16,24,32])
        ax.set_yticks([0,8,16])
        ax.set_title(title+('   /   conductivity' if not i else '   /   temperature rise'),loc='left',weight='bold')
        if i==0:
            ax.add_patch(Rectangle((3,10),1,3,lw=1.5,ec='#f84a2a',fc='none'))
        else:
            x,y=np.unravel_index(u.argmax(),u.shape)[::-1]
            ax.scatter([(x+.5)/8],[(y+.5)/8],s=55,facecolors='none',edgecolors='cyan',lw=1.4,clip_on=False)
fig.colorbar(art,cax=fig.add_axes([.912,.117,.014,.31]))
fig.legend(handles=[Patch(color=c,label=str(k)) for c,k in zip(colors,[1,6,200])],
           loc='lower center',ncol=3,bbox_to_anchor=(.48,-.003),frameon=False)
fig.savefig('Plate.pdf',metadata={'CreationDate':None})
