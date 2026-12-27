"""Rebuild the two vector illustrations with Python, Matplotlib and NumPy."""
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Polygon, Rectangle
from math import sqrt,cos,sin,pi
import numpy as np

dark, green, orange = '#133247','#006D65','#BE5A22'
plt.rcParams.update({'font.family':'DejaVu Sans','font.size':10,'text.color':dark,'pdf.fonttype':42})
fig,ax=plt.subplots(figsize=(7.1,2.2))
fig.subplots_adjust(left=.01,right=.99,bottom=.02,top=.98)
ax.set(xlim=(-.35,10.2),ylim=(-.4,3.3))
ax.axis("off")
def project(x,y,z):
    return x+.54*y,z+.27*y
def polygon(v,color,edge=dark):
    ax.add_patch(Polygon([project(*p) for p in v],closed=True,facecolor=color,
                         linewidth=.8,edgecolor=edge))
def room(x):
    polygon([(x+1,y,z) for y,z in [(0,0),(1,0),(1,1),(0,1)]],'#94b8c4')
    polygon([(x+s,0,z) for s,z in [(0,0),(1,0),(1,1),(0,1)]],'#c7e1e7')
    polygon([(x+s,y,1) for s,y in [(0,0),(1,0),(1,1),(0,1)]],'#eaf4f6')
    polygon([(x+s,y,0) for s,y in [(.3,.3),(.7,.3),(.7,.7),(.3,.7)]],'#f9cc9d',orange)
for x in [0,4]:
    room(x)
    ax.text(x+.5,.56,'Room',ha='center',va='center',fontsize=9.5)
points=[(.6,.5,1),(.6,.5,2.25),(.6,1.5,2.25),(4.4,1.5,2.25),(4.4,.5,2.25),(4.4,.5,1)]
xs,ys=zip(*[project(*p) for p in points])
ax.plot(xs,ys,lw=5,color=green,solid_capstyle='butt')
ax.plot(xs[1:-1],ys[1:-1],'s',ms=5.5,color='#3da29a',mec=green,mew=.7)
ax.text(3.35,2.9,'Bridge at its own height',color=green,ha='center')
ax.text(2.78,-.29,'Floor contacts',color=orange,ha='center')
for x in [.77,4.77]:
    ax.plot([x,2.78+(x-2.78)*.48],[.13,-.19],lw=.65,c=orange)
ax.plot([6.08,6.08],[0,3.12],color='#bbd3d8',lw=1)
ax.text(6.43,2.8,'Physical dimensions',weight='bold')
for idx,(name,eq) in enumerate([('Room side','$r$'),('Contact area',r'$b_i r^3$'),('Passage width',r'$a_e r$'),('Straight length',r'$S_e r$')]):
    ax.text(6.43,2.13-.61*idx,name)
    ax.text(9.18,2.13-.61*idx,eq,ha='left',color=green)
fig.savefig('passage.pdf')
plt.close(fig)

fig,ax=plt.subplots(figsize=(7.1,2.65))
fig.subplots_adjust(left=.01,right=.99,bottom=.02,top=.98)
ax.axis("off")
ax.set(xlim=(0,8.1),ylim=(-.2,2.7))
ax.set_aspect('equal')
x0,y0=1.8,.98
tri=np.array([[cos(a),sin(a)] for a in (pi/2,7*pi/6,11*pi/6)])*1.6+[x0,y0]
ax.add_patch(Polygon(tri,facecolor='#ecf6f5',edgecolor='#77acaa',lw=.8))
def rowpos(d):
    return np.array([.5+1.5*(1+d)/(2+d),.5+1.5/(2+d),.5])@tri/3
# Use exaggerated d=1 for legibility. The arc and simplex remain exact.
a,b=rowpos(-.5),rowpos(1)
theta1,theta2=[np.arctan2(y-y0,x-x0) for x,y in [a,b]]
ang=np.linspace(theta1,theta2,150)
radius=np.linalg.norm(a-[x0,y0])
ax.add_patch(plt.Circle([x0,y0],radius,fill=False,lw=1,ls='--',edgecolor='#75a3af'))
ax.plot(x0+radius*np.cos(ang),y0+radius*np.sin(ang),color=green,lw=3)
ax.scatter(*[x0,y0],color=dark,s=8)
for lab,pt,off in [('Cool',a,(-.47,-.2)),('Hot',b,(.07,.12))]:
    ax.scatter(*pt,color=orange,s=23,zorder=6)
    ax.text(*(pt+off),lab,fontsize=9,color=orange)
ax.text(3.62,2.06,'One row of the switch',weight='bold')
for i,lab in enumerate(['Each vertex denotes a pure output.', 'The center denotes the uniform law.', 'The radius fixes the column Gram matrix', 'for the cyclic family of switches.']):
    ax.text(3.62,1.54-.38*i,lab,fontsize=9.5)
fig.savefig('rotation.pdf')
