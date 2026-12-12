"""Exact comparison of three adjacent dimension pairs using single-shell profiles."""
import json,math,sys
from fractions import Fraction as F
from pathlib import Path
if not __debug__: raise RuntimeError('Assertions must be enabled')
sys.path.insert(0,str(Path(__file__).resolve().parent.parent))
from verify import Z,Y,G,P,M0,M1,M2,quad,check
def build(B,N,stretch,dim):
 with open(Path(__file__).with_name(f"dim{dim}-{B}.json")) as stream:
  z,ks,scale,w=json.load(stream)
 assert all(type(k)==int and k>0 for k in [N,B,stretch])
 assert B%2==0 and scale>0 and len(ks)==1
 assert all(len(v)<dim and all(type(a)==int for a in v) for v in ks)
 ks=[10**6*sum(a*a for a in v) for v in ks]
 assert all(type(a)==int for a in z+ks+[scale]+[a for row in w for a in row])
 assert z[0]==0 and z[-1]*2==Z and len(w)==len(ks)
 assert all(k>=1 for k in ks)
 assert all(len(r)==2*len(z) and r[:2]==[0,0] and r[-1]==0 for r in w)
 b=B*B//2
 E=R=0
 C=[]
 for i in range(len(z)-1):
  d=z[i+1]-z[i]
  assert d>0
  cubics=[]
  for k,r in zip(ks,w):
   a,u,c,v=r[2*i:2*i+4]
   a,u,c,v=q=[Z*a,d*u,Z*c,d*v]
   t=(quad(M0,q)*k**2*d**4+2*quad(M1,q)*k*10**6*d*d*Z*Z+quad(M2,q)*Z**4*10**12)
   E+=-((-2*P*t)//(420*Y**2*Z**3*d**3*k*10**6))
   cubics.append((a,u,3*(c-a)-2*u-v,2*(a-c)+u+v))
  for j in range(N):
   Q=[0]*7
   for a,u,c,v in cubics:
    x=a*N**3+u*j*N*N+c*j*j*N+v*j**3
    y=u*N*N+2*c*j*N+3*v*j*j
    s=c*N+3*v*j
    for l,t in enumerate((x*x,2*x*y,2*x*s+y*y,2*x*v+2*y*s,s*s+2*y*v,2*s*v,v*v)):
     Q[l]+=t
   C.append((d,Q))
 assert E>0
 I=J=0
 cells=[]
 for d,Q in C:
  base=E*(Z*Y*N**3)**2
  q=[t*b*P for t in Q]
  q[0]+=base
  # positivity, reciprocal upper bound by expansion at mean
  m=sum(F(x,i+1) for i,x in enumerate(q))
  lo=min(sum(F(q[j]*math.comb(i,j),math.comb(6,j)) for j in range(i+1)) for i in range(7))
  assert lo>0
  v=sum(F(x*y,i+j+1) for i,x in enumerate(q) for j,y in enumerate(q))-m*m
  R+=math.ceil(2*d*base*P*(1/m+v/(lo*m*m))/(Z*N))
  g=int(scale*base*stretch/(m*10**6))
  cells.append((d,g))
  I+=2*d*g
  J+=2*d*g*g
 assert I>0
 upper=F((J+b*Z*N*G**2)*Z*N,I*I)
 return cells,P*10**6//R,math.ceil(10**6*upper)
def run(dim,B,N,stretch,expected):
 cells,lower,upper=build(B,N,stretch,dim)
 K=max(g for d,g in cells)**2//G**2
 radii={0}
 for _ in range(dim-2):
  radii={t+i*i for t in radii for i in range(math.isqrt(K-t)+1)}
 radii.remove(0)
 bad=[t for t in sorted(radii) if not check(cells,N,t,1,1)]
 assert (K,len(radii),lower,upper)==expected
 print(f"B={B}, t_max={K}, tests={len(radii)}, d={dim-1} upper={upper} < d={dim} lower={lower} (millionths)")
 assert not bad and lower>upper
if __name__=='__main__':
 run(3,14,6,1000100,(566,23,1834683,1834571))
 run(4,8,5,1000400,(203,80,1359298,1359067))
 run(5,4,6,1000050,(98,83,1107099,1107090))
