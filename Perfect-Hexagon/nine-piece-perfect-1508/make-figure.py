import json, math
import matplotlib
matplotlib.use('Agg')
from matplotlib import pyplot as plt
from matplotlib.patches import Polygon
from pathlib import Path
d=json.load(open('certificate.json'));n=d['n'];pp=d['axial_vertices']
colors=['#92c6df','#f7c77e','#a6d29d','#c3b4df','#e6a7a2','#83cfcc','#f3e28c','#a7b9e9','#d4a8cc']
fig,ax=plt.subplots(figsize=(7.5,7.7),facecolor='white')
def xy(v):x,y=v;return (x+y/2)/n,math.sqrt(3)*y/(2*n)
for j,p in enumerate(pp):
 coords=[xy(v) for v in p]
 ax.add_patch(Polygon(coords,closed=True,edgecolor='#24384b',facecolor=colors[j],linewidth=1.6,joinstyle='miter'))
 # area centroid, robust for convex polygon
 dets=[a[0]*b[1]-a[1]*b[0] for a,b in zip(coords,coords[1:]+coords[:1])]
 cx=sum((a[0]+b[0])*c for a,b,c in zip(coords,coords[1:]+coords[:1],dets))/(3*sum(dets))
 cy=sum((a[1]+b[1])*c for a,b,c in zip(coords,coords[1:]+coords[:1],dets))/(3*sum(dets))
 ax.text(cx,cy,str(j+1),ha='center',va='center',fontsize=17,color='#1c3040',fontweight='bold')
H=[(n,0),(0,n),(-n,n),(-n,0),(0,-n),(n,-n)]
ax.add_patch(Polygon([xy(v) for v in H],closed=True,fill=False,edgecolor='#1c3040',linewidth=2.5))
ax.set_xlim(-1.08,1.08);ax.set_ylim(-.96,.96);ax.set_aspect('equal');ax.axis('off')
fig.text(.5,.972,'A perfect hexagon in nine pieces',ha='center',va='top',fontsize=23,fontweight='bold',color='#20354b')
fig.text(.5,.925,'504 lattice units per side  •  169,344 unit triangles in each piece',ha='center',va='top',fontsize=11,color='#425467')
fig.text(.5,.038,'Zero area defect. All nine convex lattice polygons are pairwise noncongruent.',ha='center',fontsize=10,color='#425467')
fig.subplots_adjust(left=.045,right=.955,top=.9,bottom=.075)
fig.savefig('perfect-nine-hexagon.png',dpi=220,facecolor='white')
fig.savefig('perfect-nine-hexagon.pdf',facecolor='white')
fig.savefig('perfect-nine-hexagon.svg',facecolor='white')
