"""Independent floating checks of witnesses and exact derivation of element matrices."""
import json
import numpy as np
from scipy.interpolate import CubicHermiteSpline
from scipy.linalg import cholesky_banded
from fractions import Fraction as F
from verify import M0,M1,M2,build,Z,G
p=[[1,0,-3,2],[0,1,-2,1],[0,0,3,-2],[0,0,-1,1]]
for matrix in [M0,M1,M2]:
 for a,row in zip(p,matrix):
  for b,entry in zip(p,row):
   assert entry==sum(F(420*x*y,i+j+1) for i,x in enumerate(a) for j,y in enumerate(b))
 p=[[i*x for i,x in enumerate(a) if i] for a in p]
for B,shr,LB,N in [(100,999994,11.050186,16),(1000,999978,271.652915,12)]:
 z,ks,scale,w=json.load(open(str(B)+'.json'))
 z=np.array(z)/Z
 w=np.array(w,dtype=float)/1e20
 x,y=np.polynomial.legendre.leggauss(64)
 h=np.diff(z)[:,None]
 a=z[:-1,None]+h*(x+1)/2
 e=q=0
 for k,r in zip(ks,w):
  s=CubicHermiteSpline(z,r[::2],r[1::2])
  e+=np.sum(y*h*(s(a,2)/k-k*s(a))**2)
  q+=s(a)**2
 b=B*B//2
 nu=1/np.sum(y*h/(1+b*q/e))
 print(e,nu,flush=True)
 assert LB<=nu<=LB+.0001
 cells=build(B,N,shr,2)
 d,g=np.array(cells+cells[::-1],float).T
 d/=N*Z
 g/=G
 # Assemble full domain, with shared slope degrees of freedom scaled locally.
 # Use Gauss integration and no derivative or mass caps. Check true cubic
 # stiffness on a denser logarithmic grid, independent floating sanity test.
 nodes=np.r_[0.,np.cumsum(d)]
 s=CubicHermiteSpline([0,1],[[1,0,0,0],[0,0,1,0]],[[0,1,0,0],[0,0,0,1]])
 X,W=np.polynomial.legendre.leggauss(5)
 L=np.zeros((3,4,2*len(nodes)))
 for j in range(3):
  V=s((1+X)/2,j)
  M=V.T@(V*(W/2)[:,None])
  coeff=np.ones_like(d) if j!=1 else np.ones_like(d)*2
  for i in range(4):
   for r in range(i,4):
    val=M[i,r]*d**(1-2*j+i%2+r%2)*coeff
    L[j,r-i,i:2*len(d)+i:2]+=val
    if j==0:L[1,r-i,i:2*len(d)+i:2]-=val*g*g
 for t in np.unique(np.rint(np.linspace(1,g.max(),1500)))**2:
  A=(L[2]+t*(L[1]+t*L[0]))[:,2:-2]
  cholesky_banded(A,lower=True)
 print('all cubic tests passed')
