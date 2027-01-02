from itertools import product
from fractions import Fraction as F
from math import gcd
def check(h,d):
 K=h;D=h*d;L=h//2
 m=next(m for m in range(1,d) if h*m%d in (1,d-1))
 assert m<=(d-1)//2
 labels=list(product(range(h),range(h),range(d),range(d)))
 qels=list(product(range(h),repeat=2))
 hs=list(product(range(d),repeat=2))
 N=len(labels)
 eps=F(1,10*D+10)
 def add(a,b):return tuple((x+y)%r for x,y,r in zip(a,b,(h,h,d,d)))
 def conv(p,q):
  r={a:F(0) for a in labels}
  for a,b in product(labels,repeat=2):r[add(a,b)]+=p[a]*q[b]
  return r
 ps=[]
 for i in range(2*m*L):
  chosen=labels[(13*i+7)%N]
  ps.append({a:(1-eps)/N+eps*(a==chosen) for a in labels})
 # Input p strictly PPT by norm bound: each point Bell PT norm1/D,
 # uniform PT I/D², epsilon<1/(D+1).
 def convolve(v):
  q=v[0]
  for p in v[1:]:q=conv(q,p)
  return q
 q=convolve(ps)
 # eta(zE)=(-1)^(alpha*l), inverse Fourier has four signed atoms
 eta=[(0,0,F(1,2)),(L,0,F(1,2)),(0,L,F(1,2)),(L,L,-F(1,2))]
 batches=[]
 for i in range(0,len(ps),L):
  b=convolve(ps[i:i+L])
  a={(x,y,r,t):sum(v*b[((x-u)%h,(y-w)%h,r,t)] for u,w,v in eta)
     for x,y,r,t in labels}
  batches.append(a)
 A=convolve(batches[:m]);B=convolve(batches[m:])
 inv2=(d+1)//2
 def C(k=0,v=1):
  z=[F(0)]*d;z[k%d]=F(v);return tuple(z)
 def plus(a,b):return tuple(x+y for x,y in zip(a,b))
 def mul(a,b):
  z=[F(0)]*d
  for i,c in enumerate(a):
   for j,t in enumerate(b):z[(i+j)%d]+=c*t
  return tuple(z)
 def conj(a):return tuple(a[(-i)%d] for i in range(d))
 def exacteq(a,b):
  z=[x-y for x,y in zip(a,b)]
  return all(v==z[0] for v in z)
 def density(arr,sign,e_label):
  a,b=e_label
  out={}
  for r,t in hs:
   row=C(0,0)
   for k in range(d):
    row=plus(row,C((r-t)*k,arr[(a,b,sign*(r+t)*inv2%d,k)]))
   out[r,t]=row
  # exact Hermitian and positive-definite sufficient diagonal dominance
  for r,t in hs:assert exacteq(out[r,t],conj(out[t,r]))
  for r in range(d):
   diag=out[r,r][0]
   bound=F(0)
   for t in range(d):
    if t==r:continue
    coeffs=out[r,t];avg=sum(coeffs)/d
    bound+=sum(abs(c-avg) for c in coeffs)
   assert diag>bound,(h,d,e_label,r,diag,bound)
  return out
 sigma={g:density(A,1,g) for g in qels}
 rho={g:density(B,-1,g) for g in qels}
 # sum all E character labels with product on H; unnormalized positive arrays
 out={a:C(0,0) for a in labels}
 for g,v in product(qels,repeat=2):
  eout=((g[0]+v[0])%h,(g[1]+v[1])%h)
  for a,b in hs:
   z=C(0,0)
   for r,t in hs:
    z=plus(z,mul(C(b*(t-r)),mul(rho[v][r,t],sigma[g][(r+a)%d,(t+a)%d])))
   key=eout+(a,b)
   out[key]=plus(out[key],tuple(x/d for x in z))
 for a in labels:assert exacteq(out[a],C(0,q[a])),(h,d,a)
 print('E exponent',h,'odd exponent',d,'m',m,'PPT factors',len(ps),
       'conditional positive matrices',2*h*h,'Bell decomposition equalities',N,'PASS',flush=True)
for h,d in [(2,3),(4,3),(2,5)]:
 check(h,d)
