"""Generate the exact topology illustration on page 15, using Matplotlib."""
import matplotlib as mpl
mpl.use('Agg')
from matplotlib import pyplot as plt
from matplotlib.patches import Circle, Rectangle
mpl.rcParams.update({'pdf.fonttype':42,'font.family':'DejaVu Sans','font.size':10})
fig,ax=plt.subplots(figsize=(7.4,3.2))
fig.subplots_adjust(left=0,right=1,top=1,bottom=0)
ax.set(xlim=(0,555),ylim=(0,240),aspect='equal')
ax.axis('off')
ink='#133247'; teal='#006d65'; copper='#c14e1a'; grey='#638097'
B=[(210,126),(330,195),(330,57)]
A=[(250,195),(370,126),(250,57)]
leaves=[(221,225),(443,126),(221,27)]
def line(a,b,color=grey,w=1.65,style='-'):
    ax.plot(*zip(a,b),lw=w,color=color,linestyle=style,solid_capstyle='round',zorder=1)
def dot(p,s='',r=7,col=ink):
    x,y=p
    ax.add_patch(Circle(p,r,color=col,zorder=3))
    if s:ax.text(x,y,s,va='center',ha='center',color='white',fontsize=9,fontweight='bold',zorder=4)
def path(pts):
    for a,b in zip(pts,pts[1:]):line(a,b)
    for a in pts[1:-1]:dot(a)
    x,y=pts[-1]
    ax.add_patch(Rectangle((x-10,y-10),20,20,color=teal,zorder=3))
    ax.text(x,y,'T',ha='center',va='center',weight='bold',color='white',zorder=4)
path([B[0],(172,126),(134,126),(96,126),(58,126),(20,126)])
path([B[1],(416,195),(502,195)])
path([B[2],(502,57)])
for j in range(3):
    line(A[j],B[j],copper,3.4)
    line(A[j],B[(j+1)%3],teal,2.3,(0,(3,2)))
    line(A[j],leaves[j])
    dot(A[j],f'A{j}',13)
    dot(B[j],f'B{j}',13)
    dot(leaves[j],r'L'+str(j),12,copper if j==0 else ink)
def label(x,y,txt,color=ink):
    ax.text(x,y,txt,ha='center',va='center',fontsize=10,color=color)
label(105,147,'23/16 on four links')
label(190,146,'2')
label(422,216,'70/47 on both links')
label(430,76,'2')
label(146,224,'Peak at L0',copper)
label(290,133,'2 ↔ 1',copper)
label(290,113,'1 ↔ 2',teal)
line((15,78),(46,78),copper,3.4)
line((15,53),(46,53),teal,2.3,(0,(3,2)))
ax.text(55,78,'2 then 1',va='center',color=ink)
ax.text(55,53,'1 then 2',va='center',color=ink)
line((15,28),(46,28))
ax.text(55,28,'Unchanged',va='center',color=ink)
fig.savefig('switch.pdf',metadata={'CreationDate':None,'Title':'Fourteen sites with the same terminal response'})

