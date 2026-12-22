"""Construct the nine-piece pinwheel dissection by rational lattice-line clips.
No search or floating-point arithmetic. Compare with certificate.json.
"""
import json
from pathlib import Path
from fractions import Fraction as F
N=504
H=tuple((F(x*N),F(y*N)) for x,y in [(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1)])
def val(v,axis):x,y=v;return (x,y,x+y)[axis]
def cross(a,b,c):return (b[0]-a[0])*(c[1]-b[1])-(b[1]-a[1])*(c[0]-b[0])
def clip(P,k,h,less):
 Q=[]
 for a,b in zip(P,P[1:]+P[:1]):
  u,v=val(a,k)-h,val(b,k)-h
  if (u<=0 if less else u>=0):Q.append(a)
  if u*v<0:
   t=u/(u-v);Q.append(tuple(x+t*(y-x) for x,y in zip(a,b)))
 Q=list(dict.fromkeys(Q))
 while len(Q)>=3:
  for j in range(len(Q)):
   if cross(Q[j-1],Q[j],Q[(j+1)%len(Q)])==0:Q.pop(j);break
  else:break
 return tuple(Q)
def piece(*bounds):
 P=H
 for k,h,less in bounds:P=clip(P,k,F(h),less)
 return P
x,y,z=0,1,2
C=piece((x,-294,False),(y,-126,False),(y,210,True),(z,252,True))
B=piece((y,-126,True),(z,252,True))
R=piece((z,252,False),(y,210,True))
T=piece((y,210,False),(z,-84,False))
L=piece((x,-294,True),(y,-126,False),(z,-84,True))
P=[clip(C,z,0,True),clip(C,z,0,False),
   clip(B,x,259,False),clip(clip(B,x,259,True),z,-280,False),
   clip(clip(B,x,259,True),z,-280,True), R,
   clip(T,x,-141,True),clip(T,x,-141,False),L]
assert all(all(v.denominator==1 for xy in Q for v in xy) for Q in P)
ref=json.loads(Path(__file__).with_name('certificate.json').read_text())['axial_vertices']
def key(Q):
 return {tuple(xy) for xy in Q}
assert [key(Q) for Q in P]==[key(Q) for Q in ref]
print('PASS: 5 macro regions and 4 rational subdivision chords reconstruct the exact 9 listed polygons')
