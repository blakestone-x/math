"""Exact p=1/16 three-one profile census and analytic tail constants. Python stdlib only. Source polynomial residual method: S. Riis, appendices/arithmetic/cubic.py, Zenodo 25448693. All finite sign gates use integer residual certification, not floating approximations. See accompanying manuscript for rank and tail bounds."""
from fractions import Fraction as F
import math,bisect,time
from functools import lru_cache
Q=F(15,16)
def profiles(n):
 z=n-3
 if z==0:return [(0,0,0)]
 res=[(t,-1,-1) for t in range(z//2+1)]
 for s in range(z//2+1):
  for t in range(s//2+1):
   if not (s==2*t and z==2*s):res.append((t,s,-1))
   if (z-s)%2==0 and 3*s-2*t<=z:res.append((t,s,(z+s)//2))
 return res
def ranks(n):
 z=n-3;den=15**z;L=16**n
 B=[16**j*15**(z-j) for j in range(z+1)]
 ps=[0];js=[0]
 for j in range(1,z+1):ps.append(ps[-1]+B[j]);js.append(js[-1]+j*B[j])
 rows=[]
 for t,s,r in profiles(n):
  P=ps[t];J=js[t]
  if s>=0:P+=16*B[s];J+=(s+1)*16*B[s]
  if r>=0:P+=256*B[r];J+=(r+2)*256*B[r]
  R=F(P,den)-F(n*P-J,L+P)
  rows.append((R,t,s,r))
 rows.sort()
 return rows

BITS=192;D=1<<BITS
@lru_cache(maxsize=10000)
def polynomial(P):
 m,o=P[-1];z=m-o;f=[0]*(m+1)
 for j,r in P:
  add=D*15**(z-j+r)//16**(m-j)
  f[m-j]+=add;f[m-j+1]-=add
 f[m]+=D*15**z//16**m
 assert f[0]==D
 return tuple(f)
def prof(n,t,s,r):
 return tuple((j,0) for j in range(1,t+1))+(((s+1,1),) if s>=0 else ())+(((r+2,2),) if r>=0 else ())+((n,3),)
def propose(P,Q):
    # Riis's dyadic approximate polynomial Bezout recursion, only used as proposal.
    m,n=len(P)-1,len(Q)-1;assert m<=n
    p=list(P)+[0]*(n-m);q=list(Q);steps=[]
    for i in range(n,0,-1):
        a,b=q[0],p[i];h=D*D-a*b;assert h
        q=[((D*q[j]-a*p[j])*D)//h for j in range(1,i+1)]
        p=[D]+[p[j]-((b*q[j-1])>>BITS) for j in range(1,i)]
        steps.append((a,b,h))
    r,t=[D],[]
    for a,b,h in reversed(steps):
        zt=[0]+t
        r=[(D*(x*D-b*y))//h for x,y in zip(r+[0],zt)]
        t=[y-((a*x)>>BITS) for x,y in zip(r,zt)]
    for _ in range(n-m):
        c=r[0]
        r=[x-((c*y)>>BITS) for x,y in zip(r[1:],P[1:])]+r[m+1:]
        t=[x+((c*y)>>BITS) for x,y in zip(t[1:]+[0],Q[1:])]
    return r,t
def certified(A,B):
    # Exact residual: uv z^m/(P Q) is the difference-wait Laurent series.
    # True inverse factor uv/(P Q) has nonnegative coefficients sum 1.
    if A[-1][0]>B[-1][0]:
        f,e=certified(B,A);return -f,e
    m,n=A[-1][0],B[-1][0]
    P,Q=polynomial(A),polynomial(B)[::-1]
    u=D*15**(m-A[-1][1])//16**m;v=D*15**(n-B[-1][1])//16**n
    R,T=propose(P,Q)
    assert len(R)==m and len(T)==n
    err=[0]*(m+n);err[m]=D*D
    for poly,coef in ((P,T),(Q,R)):
        for i,x in enumerate(poly):
            if x:
                for j,y in enumerate(coef):err[i+j]-=x*y
    norm=sum(map(abs,err))+(2*len(A)+1)*sum(map(abs,T))+(2*len(B)+1)*sum(map(abs,R))
    s,t=sum(R),sum(T);f=(u*t-v*s)*D+u*v*R[0]
    e=(norm+abs(s)+abs(t)+2*abs(R[0]))*D
    return f,e

def exactgate(n):
 u=F(15**(n-3),16**n);tau=52*n*n*u*u
 rows=ranks(n);rr=[x[0] for x in rows];N=len(rows);d=list(range(N-1,-1,-1));tests=0;swaps=[]
 for j,R in enumerate(rr):
  i=bisect.bisect_left(rr,(1-tau)*R,0,j)
  for k in range(i,j):
   P=prof(n,*rows[k][1:]);Q=prof(n,*rows[j][1:])
   f,e=certified(P,Q)
   assert abs(f)>e,(n,k,j,rows[k],rows[j],f,e)
   tests+=1
   if f<0:d[k]-=1;d[j]+=1;swaps.append((k,j,rows[k][1:],rows[j][1:]))
 assert sorted(d)==list(range(N)),(n,swaps)
 return n,N,tests,swaps

def coverage():
 from itertools import combinations
 for n in range(3,40):
  A={prof(n,*p) for p in profiles(n)}
  B=set()
  for pp in combinations(range(n),3):
   w=sum(1<<j for j in pp)
   B.add(tuple((j,(w&((1<<j)-1)).bit_count()) for j in range(1,n+1) if w&((1<<j)-1)==w>>(n-j)))
  assert A==B,(n,A-B,B-A)
 print("BRUTE COVERAGE PASS 3..39",flush=True)
def constants():
 q=F(15,16);c=F(1,500000)
 assert 16*q**14/256<F(1,32) # n*u peaks at n=15,16
 assert F(16,256)*q**14==F(15,256)*q**13
 assert F(9,8)==1+F(2,16)
 x=(1-F(1,256)-F(81,64)/16)/F(9,4)
 assert (1-F(1,256))*x-F(1,16)>F(1,3)
 assert (2+4*F(9,8))*3*F(9,8)<22
 assert (1+F(22,32))/(1-F(1,32))<2
 assert F(50,1)/(1-F(1,32))<52
 assert q+q**56<1-c and 1-q>c
 powers=[q**i for i in range(110)]
 xs=[powers[a]+powers[b]-1 for b in range(1,56) for a in range(1,b+1)]
 assert min(abs(x) for x in xs)>c
 rp=min(x for x in xs if x>0)
 assert powers[109]<rp/2 and rp/2>c
 assert min(abs(powers[j]-x) for x in xs if x>0 for j in range(1,109))>c
 assert 128*260*q**257/4096<16*c and F(261,260)*q<1
 assert 4*q**64<F(1,2) and 2*260*q**257/4096*576<8
 assert F(288,4096)<F(1,8)
 print("EXACT CONSTANTS PASS",len(xs),sum(x>0 for x in xs)*108,flush=True)

if __name__=='__main__':
 constants();coverage()
 from multiprocessing import get_context
 import sys
 N=int(sys.argv[1]) if len(sys.argv)>1 else 259
 with get_context('fork').Pool(4) as pp:
  rows=tests=pairs=swaps=0
  for n,z,t,s in pp.imap(exactgate,range(3,N+1)):
   rows+=z;tests+=t;pairs+=z*(z-1)//2;swaps+=len(s)
   print(n,z,t,len(s),s,flush=True)
 print('ALL PASS',N,rows,tests,pairs,swaps,flush=True)
