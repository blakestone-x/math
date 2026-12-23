"""Exact finite rank census for p=q^7.
Profile superset generation and Laurent residual method adapted from
S. Riis, appendices/arithmetic/cubic.py (public companion, 2026).
Theorems justifying rank skips are developed separately; this script tests finite pair signs and rank-induced tournament transitivity.
Python stdlib only. Do not infer infinite-order claims from this script.
"""
from functools import lru_cache
from math import isqrt
import sys, time
assert __debug__
k=7
LIMIT=51
START=7
BITS=192; D=1<<BITS; E=D*D
lo,hi=0,E
while hi-lo>1:
    v=(lo+hi)//2
    if v**k+v*E**(k-1)<E**k: lo=v
    else: hi=v
assert lo**k+lo*E**(k-1)<E**k<hi**k+hi*E**(k-1)
Pow={0:D}
for i in range(1,LIMIT+5):
    Pow[i]=D*E**i//hi**i
    Pow[-i]=D*lo**i//E**i
    assert Pow[i]==D*E**i//lo**i and Pow[-i]==D*hi**i//E**i
basis=[(1,)+(0,)*(k-1)]
for _ in range(LIMIT+5):
    x=basis[-1];basis.append((x[-1],)+x[:-2]+(x[-2]+x[-1],))
def coord(p):
    return tuple(sum(basis[w][i] for w,j in p) for i in range(k))
def contained(pair,block):
    t,h=pair;d,L=block
    return t-h<=d-L and k*h-t<=k*L-d
def generate(limit):
    out=[set() for _ in range(limit+1)]
    out[0].add(())
    for j in range(1,limit+1):
        out[j].add(tuple((i,i) for i in range(1,j+1)))
        if k*j<=limit:out[k*j].add(tuple((k*i,i) for i in range(1,j+1)))
    for ones in range(1,limit//k+1):
        for zeros in range(1,limit-k*ones+1):
            out[k*ones+zeros].add(((k*ones+zeros,ones+zeros),))
    for t in range(limit//2+1):
        for tail in out[t]:
            end=tail[-1] if tail else (0,0);h=end[1]
            if t:
                for ones in range((limit-2*t)//k+1):
                    for zeros in range(limit-2*t-k*ones+1):
                        w=2*t+k*ones+zeros;n=2*h+ones+zeros
                        if n<w<k*n:out[w].add(tail+((w,n),))
            for y,u in ((0,0),)+tail:
                for ones in range(1,(limit-y)//(2*k)+1):
                    for zeros in range(1,(limit-y)//2-k*ones+1):
                        d,L=k*ones+zeros,ones+zeros
                        if d<=t or not contained(end,(d,L)):continue
                        chain=tail+((y+d,u+L),)
                        for r in range(2,(limit-y)//d+1):
                            w=y+r*d;chain+=((w,u+r*L),)
                            if w>2*d:out[w].add(chain)
    return out
def scaled(out,s):
    if s>=k+1:
        z=s-k;yield tuple((i,i) for i in range(1,z+1)),False
    if s>=k+1 and (s-1)%k==0:
        z=(s-1)//k;yield tuple((k*i,i) for i in range(1,z+1)),False
    for p in out[s]:
        n=p[-1][1]
        if n<s<k*n:yield p,True
class Entry:
    __slots__='p','ml','mh','rl','rh','cl','ch','n','s','mixed','exact'
    def __init__(self,p,s,mixed):
        self.p=p;w,self.n=p[-1];self.s=s;self.mixed=mixed;self.exact=coord(p)
        self.ml=sum(Pow[w] for w,j in p);self.mh=self.ml+len(p)
        J=sum(j*Pow[w] for w,j in p)
        self.rl=self.ml+D*J//self.mh
        self.rh=self.mh+D*(J+sum(j for w,j in p))//self.ml+1
        self.cl=D*self.ml//(Pow[w]+1);self.ch=D*self.mh//Pow[w]+1
@lru_cache(maxsize=10000)
def polynomial(p):
    w,m=p[-1];f=[0]*(m+1)
    for t,j in p:
        f[m-j]+=Pow[t-w];f[m-j+1]-=Pow[t-w]
    f[m]+=Pow[-w];assert f[0]==D
    return tuple(f)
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
    if A[-1][1]>B[-1][1]:
        f,e=certified(B,A);return -f,e
    m,n=A[-1][1],B[-1][1]
    P,Q=polynomial(A),polynomial(B)[::-1]
    u,v=Pow[-A[-1][0]],Pow[-B[-1][0]]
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
def checkgroup(out,g):
    s=g[-1];rows=sorted((Entry(p,z,mix) for z in g for p,mix in scaled(out,z)),key=lambda x:x.rl)
    N=len(rows);degrees=list(range(N-1,-1,-1));tests=skips=equal=0;swaps=[]
    if len(g)==1 and s>=45:
        Tb=350*s*s*D*D//Pow[s]+1
        Tm=20*s*s*D*D//Pow[s]+1
        for i,a in enumerate(rows):
            for j in range(i+1,N):
                b=rows[j]
                if b.rl-a.rh>Tb:
                    skips+=N-j;break
                T=Tm if a.mixed and b.mixed else Tb
                if b.rl-a.rh>T:skips+=1;continue
                if a.exact==b.exact and a.rh<b.rl:
                    # equal means order follows rank (proved for sufficiently large s)
                    equal+=1;continue
                f,e=certified(a.p,b.p)
                if not abs(f)>e:
                    print("UNDECIDED",s,a.p,b.p, f,e,flush=True);return False
                tests+=1
                if f<0:
                    degrees[i]-=1;degrees[j]+=1;swaps.append((i,j,a.p,b.p))
    else:
        for i,a in enumerate(rows):
            for j in range(i+1,N):
                b=rows[j]
                # mean-gap sufficient condition from source Eq (3)
                if (b.ml-a.mh)*D*D > max(a.ch,b.ch)*D*D+2*a.ch*b.ch*(a.n+b.n)*D:
                    skips+=1;continue
                f,e=certified(a.p,b.p)
                if not abs(f)>e:
                    print("UNDECIDED",s,a.p,b.p,f,e,flush=True);return False
                tests+=1
                if f<0:
                    degrees[i]-=1;degrees[j]+=1;swaps.append((i,j,a.p,b.p))
    ok=sorted(degrees)==list(range(N))
    print("scale",s,"rows",N,"direct",tests,"equal",equal,"skips",skips,"inversions",len(swaps),"transitive",ok,flush=True)
    if not ok:
        print("first inversions",swaps[:20],flush=True);return False
    if swaps: print("first swaps",swaps[:3],flush=True)
    assert tests+equal+skips==N*(N-1)//2
    return True

from multiprocessing import get_context
from fractions import Fraction as F
s0=34;bl=F("1.255421");cg=F(5,4);Dm=F(9,4);lam=bl**s0;t=F(s0,1)/lam
x=(1-2*cg/lam-4*cg*cg*t)/(2*cg);G=(1-1/lam)*x-2*t
assert G>0
B=(2+4*cg*Dm/s0)*cg/G;L=(1+B*t)/(1-t)
assert L<F(3,2) and (B+L)*cg+1<20
assert F(s0+1,s0)<bl
rank_tol={s:20*s*s*D*D//Pow[s]+1 for s in range(s0,LIMIT+1)}
out=generate(51);rows=sorted((Entry(p,z,mix) for z in range(8,52) for p,mix in scaled(out,z)),key=lambda x:(x.rl,x.p,x.s,x.mixed))
N=len(rows)
print('pooled rows',N,flush=True)
def shard(span):
 i0,i1=span;tests=skips=0;swaps=[]
 for i in range(i0,i1):
  a=rows[i]
  # Universal suffix skip: K_b-K_a<=51, C_b<=5 and n_b<=51.
  # All following rank lower bounds monotone.
  suffix_gap=(51+5)*D+2*a.ch*5*(a.n+51)
  for j in range(i+1,N):
   b=rows[j]
   if b.rl-a.rh>suffix_gap:
    skips+=N-j;break
   if (b.ml-a.mh)*D*D > max(a.ch,b.ch)*D*D+2*a.ch*b.ch*(a.n+b.n)*D:
    skips+=1;continue
   if a.mixed and b.mixed and a.s==b.s and a.s>=s0 and b.rl-a.rh>rank_tol[a.s]:
    skips+=1;continue
   f,e=certified(a.p,b.p)
   assert abs(f)>e,(i,j,a.p,b.p,f,e)
   tests+=1
   if f<0:swaps.append((i,j))
 return i0,i1,tests,skips,swaps
if __name__=='__main__':
 spans=[(i,min(i+256,N)) for i in range(0,N,256)]
 tests=skips=0;edges=set()
 with get_context('fork').Pool(2) as pp:
  for i0,i1,a,b,c in pp.imap_unordered(shard,spans):
   print('SHARD',i0,i1,a,b,c,flush=True)
   assert a+b==sum(N-1-i for i in range(i0,i1))
   tests+=a;skips+=b
   for pair in c:
    assert pair not in edges
    edges.add(pair)
 assert tests+skips==N*(N-1)//2
 def arrow(i,j):
  assert i!=j
  return (i,j) not in edges if i<j else (j,i) in edges
 cycles=set()
 for i,j in edges:
  # backward j->i. A cycle containing it must have i->u and u->j.
  for u in range(N):
   if u==i or u==j:continue
   if arrow(i,u) and arrow(u,j):cycles.add(tuple(sorted((i,j,u))))
 profiles={frozenset(rows[i].p for i in cycle) for cycle in cycles}
 print('POOL',N,'direct',tests,'skips',skips,'inversions',len(edges),'cyclic triangles',len(cycles),flush=True)
 for cycle in sorted(cycles):
  print('TRIANGLE',tuple(rows[i].p for i in cycle),flush=True)
 def profile(w):
  return tuple((len(w[:j])+6*w[:j].count('1'),j) for j in range(1,len(w)+1) if w[:j]==w[-j:])
 expected=set()
 for c in (1,2):
  A='1'+'0'*4+'1'+'0'*c+'1'+'0'*4
  B='1'+'0'*(14+c)+'1'+'0'
  C='1'+'0'*(22+c)
  pa,pb,pc=map(profile,(A,B,C));expected.add(frozenset((pa,pb,pc)))
  for p,q in ((pa,pb),(pb,pc),(pc,pa)):
   f,e=certified(p,q);assert f>e
 assert profiles==expected,(profiles,expected)
 assert len(cycles)==2
 print('PASS exact two cyclic profile triangles only',flush=True)

