"""Exact finite residual rank-separation certificate for p=q^14.
Profile superset generation and Laurent residual method adapted from
S. Riis, appendices/arithmetic/cubic.py (public companion, 2026).
Theorems justifying rank skips are developed separately; this script tests finite pair signs and rank-induced tournament transitivity.
Requires Python 3 and NumPy. Do not infer infinite-order claims from this script.
"""
from functools import lru_cache
from math import isqrt
import sys, time
assert __debug__
k=14
LIMIT=279
START=45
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

# Reduced mean-difference interval check, all scales 180..2099.
# q root interval from base, E=2^384, D=2^192.
import numpy as np,time
from fractions import Fraction as F
Q=1<<40
NMAX=239
b=F(288623,250000)
# floor q^e * D lower and ceil q^e * D upper, exact.
ql=[D];qh=[D];lop=hip=ep=1
for e in range(1,NMAX+1):
 lop*=lo;hip*=hi;ep*=E
 ql.append(D*lop//ep);qh.append((D*hip+ep-1)//ep)
# pool all small realizable means, with superset possible.
TMAX=75
assert b**(TMAX+1)>140*(NMAX+12)
out=generate(TMAX); means={}; reps={}
for w,rr in enumerate(out):
 for p in rr:
  a=coord(p)
  reps.setdefault(a,[]).append(p)
  if a not in means:
   ml=sum(Pow[t] for t,j in p);mh=ml+len(p)
   means[a]=(w,ml,mh)
for e in (1,14):
 a=tuple(-x for x in basis[e]);means[a]=(0,-Pow[e]-1,-Pow[e])
coords=list(means); vals=[means[a] for a in coords]; M=len(vals)
arr=np.array([ml*Q//D for w,ml,mh in vals],dtype=np.int64)
assert all((mh*Q+D-1)//D-ml*Q//D<=2 for w,ml,mh in vals)
print("pool",M, "profiles",sum(map(len,out)),flush=True)
# Sparse exact candidate difference windows. Every true near-rank V has
# |V-h|<2, both representative weights<=T_h, and V!=h exactly.
# Each raw coarse value differs by <=2 grid units from true QV.
HMAX=260
Ts={}
for h in range(-HMAX,HMAX+1,13):
 t=0
 while b**(t+1)<=140*(abs(h)+12):t+=1
 assert t<=TMAX
 Ts[h]=max(60,t)
weights=np.array([w for w,l,u in vals])
Carray=np.array(coords,dtype=np.int64)
sortix=np.argsort(arr)
rawblocks=[];pairblocks=[];npre=0;ninteger=0
for h,ct in Ts.items():
 ix=sortix[weights[sortix]<=ct];a=arr[ix]
 L=np.searchsorted(a,a-(h+2)*Q-4,side='left')
 R=np.searchsorted(a,a-(h-2)*Q+4,side='right')
 counts=R-L;N=int(counts.sum())
 if not N:continue
 I=ix[np.repeat(np.arange(len(ix)),counts)]
 J=ix[np.repeat(L,counts)+np.arange(N)-np.repeat(np.cumsum(counts)-counts,counts)]
 npre+=N
 same=(Carray[I,0]-Carray[J,0]==h)&np.all(Carray[I,1:]==Carray[J,1:],axis=1)
 ninteger+=int(same.sum())
 I=I[~same];J=J[~same]
 raw=arr[I]-arr[J];o=np.argsort(raw)
 rawblocks.append(raw[o]);pairblocks.append((I*M+J)[o])
vsorted=np.concatenate(rawblocks) if rawblocks else np.empty(0,dtype=np.int64)
order=np.concatenate(pairblocks) if pairblocks else np.empty(0,dtype=np.int64)
assert np.all(vsorted[:-1]<=vsorted[1:])
print("sparse pair windows",npre,"integer exclusions",ninteger,"remaining",len(order),flush=True)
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

from functools import lru_cache
@lru_cache(maxsize=100000)
def next_mixed(p,w):
    """Return all superset mixed profile successors of p at full weight w."""
    result=[]
    t,h=p[-1] if p else (0,0)
    if t>=w:return ()
    if not p:
        for o in range(1,(w-1)//k+1):
            result.append(((w,w-(k-1)*o),))
        return tuple(result)
    if 2*t<=w:
        left=w-2*t
        for o in range(left//k+1):
            n=2*h+left-(k-1)*o
            if n<w<k*n:result.append(p+((w,n),))
        return tuple(result)
    d=w-t
    if d<k+1:return ()
    r,y=divmod(w,d)
    if r<2 or w<=2*d:return ()
    S=tuple(pair for pair in p if pair[0]<d)
    Lb=tuple(pair for pair in p if pair[0]>=d)
    sd=dict(S)
    if y and y not in sd:return ()
    u=sd[y] if y else 0
    end=S[-1] if S else (0,0)
    for o in range(1,(d-1)//k+1):
        L=d-(k-1)*o
        if not contained(end,(d,L)):continue
        if Lb!=tuple((y+j*d,u+j*L) for j in range(1,r)):continue
        result.append(p+((w,u+r*L),))
    return tuple(result)

visits=0;cut=0;trivial=0;resolved=0;bad=[];badpairs=[]
def ceildiv(a,b):return -((-a)//b)
def feasible_scale(h,delta,d,s0):
    if not delta:return s0
    Dlt=delta//(k-1);maxo=(d-1)//k
    for s in range(s0,NMAX+1):
        r,y=divmod(s,d)
        if h<(r+1)*delta-(k-1)*maxo:break
        j=(h-r*delta)//(k-1)
        if abs(j)>y//k:continue
        for oA in range(1,maxo-Dlt+1):
            oB=oA+Dlt
            al=max(0,oA-(d-y)//k);ah=min(oA,y//k)
            bl=max(0,oB-(d-y)//k);bh=min(oB,y//k)
            if max(al,bl-j)<=min(ah,bh-j):return s
    return None
def prefix_profile_possible(h,delta,d,s0,tl,th,i,j):
    if not delta:return True
    # Alternative high pure/mixed cancellation may use a negative constant,
    # so do not impose border membership for such representations.
    if coords[i] not in reps or coords[j] not in reps:return True
    wi,mi,Mi=vals[i];wj,mj,Mj=vals[j]
    s=s0
    while s<=NMAX:
        s=feasible_scale(h,delta,d,s)
        if s is None:return False
        eps=3*s*qh[s-d]+20*s*s*qh[s]
        if Mi-mj < tl-eps or mi-Mj > th+eps:return False
        r,y=divmod(s,d)
        if y>Ts[h]:return True
        if y==0:
            if h==r*delta:return True
        else:
            # i is B, j is A, so residual length A minus B = h-r*delta.
            la={ell for p in reps[coords[j]] if (p[-1][0] if p else 0)<=Ts[h] for w,ell in p if w==y}
            lb={ell for p in reps[coords[i]] if (p[-1][0] if p else 0)<=Ts[h] for w,ell in p if w==y}
            if any(x-z==h-r*delta for x in la for z in lb):return True
        s+=1
    return False
def visit(h,delta,d,s0,tl,th,eps):
 # target tl..th and tolerance eps in D units.
 global visits,cut,trivial,resolved
 L=((tl-eps)*Q)//D-3;R=ceildiv((th+eps)*Q,D)+3
 left=int(np.searchsorted(vsorted,L,side='left'));right=int(np.searchsorted(vsorted,R,side='right'))
 for jj in range(left,right):
  visits+=1
  p=int(order[jj]);i,j=divmod(p,M)
  wi,mi,Mi=vals[i];wj,mj,Mj=vals[j]
  if max(wi,wj)>Ts[h]:cut+=1;continue
  C=tuple(x-y for x,y in zip(coords[i],coords[j]))
  if C==((h,)+(0,)*(k-1)):
   # V=h nonzero impossible by distinguished inner conjugate bound; h=0,V=0 equal means.
   trivial+=1;continue
  if Mi-mj < tl-eps or mi-Mj > th+eps:
   resolved+=1;continue
  if delta and not prefix_profile_possible(h,delta,d,s0,tl,th,i,j):
   resolved+=1;continue
  bad.append((h,delta,d,s0,C,wi,wj));badpairs.append((h,delta,d,s0,tl,th,i,j))
  if len(bad)<20:print("UNRESOLVED",bad[-1],flush=True)
cnt=0
for h in range(-HMAX,HMAX+1,13):
 s0=max(200,14*(abs(h)//13+1)+1)
 if s0>NMAX:continue
 eps=4*s0*qh[s0//2]+20*s0*s0*qh[s0]
 visit(h,0,0,s0,h*D,h*D,eps);cnt+=1
print('uncorrected',cnt,'visits',visits,'bad',len(bad),flush=True)
# Uniform large-period exclusion from the exact residual candidate pool.
# True distance to h is at least (minimum coarse distance minus 2)/Q.
mingrid=None
for h in Ts:
 t=int(np.searchsorted(vsorted,h*Q))
 for z in (t-1,t):
  if 0<=z<len(vsorted):
   g=abs(int(vsorted[z])-h*Q)
   mingrid=g if mingrid is None else min(mingrid,g)
gapnum=max(0,mingrid-2) if mingrid is not None else Q
dmax=(NMAX-15)//2
dcut=dmax+1
if gapnum:
 for d in range(29,dmax+1):
  smin=2*d+15
  bnd=ceildiv(d*qh[d]*D,D-qh[d])+3*smin*qh[smin-d]+20*smin*smin*qh[smin]
  if bnd*Q<gapnum*D:
   assert (d+1)*hi<d*E and (smin+2)*hi<smin*E
   dcut=d;break
print("uniform coarse gap",gapnum,"over",Q,"large-d cutoff",dcut,"of",dmax,flush=True)
# Exact small-d targets; omitted d>=dcut rigorously excluded by the bound.
targets=0
for d in range(29,dcut):
 maxo=(d-1)//14
 for delta in range(13,13*(maxo-1)+1,13):
  l=(delta*ql[d]*D)//(D-ql[d]);u=ceildiv(delta*qh[d]*D,D-qh[d])
  sbase=max(200,2*d+15)
  hmin=(sbase//d+1)*delta-13*maxo
  hs=np.arange(max(-HMAX,ceildiv(hmin,13)*13),HMAX+1,13,dtype=np.int64)
  if len(hs)==0:continue
  ss=np.maximum(sbase,14*(abs(hs)//13+1)+1)
  ok=(ss<=NMAX)&(hs>=(ss//d+1)*delta-13*maxo)
  hs=hs[ok];ss=ss[ok]
  if len(hs)==0:continue
  # Vectorize coarse search for most targets. Exact eps in D units.
  epss=[3*int(t)*qh[int(t)-d]+20*int(t)*int(t)*qh[int(t)] for t in ss]
  epsq=np.array([ceildiv(e*Q,D) for e in epss],dtype=np.int64)
  ls=hs*Q-ceildiv(u*Q,D)-epsq-3
  rs=hs*Q-(l*Q//D)+epsq+3
  left=np.searchsorted(vsorted,ls,side='left');right=np.searchsorted(vsorted,rs,side='right')
  targets+=len(hs)
  for z in np.flatnonzero(left<right):
   h=int(hs[z]);s0=feasible_scale(h,delta,d,int(ss[z]))
   if s0 is None:continue
   eps=3*s0*qh[s0-d]+20*s0*s0*qh[s0]
   visit(h,delta,d,s0,h*D-u,h*D-l,eps)
 if d%100==0:print('d',d,'targets',targets,'visits',visits,'bad',len(bad),flush=True)
print('corrected targets',targets,'visits',visits,'weight cuts',cut,'integer exclusions',trivial,'exact interval exclusions',resolved,'bad',len(bad),flush=True)
# Zero-run versus mixed exclusion by X near target 13(y-1)-2β^14.
# M_prop < s, so weight≤floor log_b NMAX.
T2=0
while b**(T2+1)<=NMAX:T2+=1
pv=[v for v in vals if v[0]<=T2]   # negatives included harmlessly
runbad=[]
for y in range(1,NMAX//14+1):
 s0=max(200,14*y+1)
 if s0>NMAX:continue
 targetlo=13*(y-1)*D-2*(Pow[14]+1);targethi=13*(y-1)*D-2*Pow[14]
 eps=802*s0*s0*qh[s0]
 for w,l,u in pv:
  if l<=targethi+eps and u>=targetlo-eps:
   runbad.append((y,s0,w,l,u))
   if len(runbad)<20:print("RUN UNKNOWN",runbad[-1],flush=True)
print("run targets",NMAX//14,"pool",len(pv),"bad",len(runbad),flush=True)
assert not runbad
print("LOOSE RESIDUAL COMPLETE, targeted extension follows")

# Targeted exact terminal-pair extension for the remaining near-rank residuals.
# This is a complete superset of possible ordinary representations after
# stripping shared mixed weights above T_h. Negative-constant representations
# conservatively reported unresolved.
todo=set()
for h,delta,d,s0,tl,th,i,j in badpairs:
 wi,mi,Mi=vals[i];wj,mj,Mj=vals[j]
 for s in range(s0,NMAX+1):
  eps=(3*s*qh[s-d] if delta else 4*s*qh[s//2])+20*s*s*qh[s]
  if Mi-mj<tl-eps or mi-Mj>th+eps:break
  if delta and feasible_scale(h,delta,d,s)!=s:continue
  todo.add((s,h,delta,d,i,j))
print('targeted tasks',len(todo),flush=True)
# Group residual targets by terminal pair/period data, so common prefix
# extension is generated once for every target scale in that group.
groups={}
for s,h,delta,d,i,j in todo:groups.setdefault((h,delta,d,i,j),set()).add(s)
print('targeted groups',len(groups),'tasks',len(todo),flush=True)
stats={'terminalpairs':0,'states':0,'finalpairs':0,'near':0,'strict':0,'unresolved':0}
def wlast(p):return p[-1][0] if p else 0
def nlast(p):return p[-1][1] if p else 0
def run_group(h,delta,d,i,j,S):
 if coords[i] not in reps or coords[j] not in reps:
  print('NEGATIVE REPRESENTATION UNRESOLVED',h,delta,d,coords[i],coords[j],flush=True);stats['unresolved']+=1;return
 ct=Ts[h];visited=set();smax=max(S)
 maxproper=max((s-d if delta else (s-1 if abs(h)<=(k-1)*((s-k-1)//2//k) else (s+k)//2)) for s in S)
 S=sorted(S);Sset=set(S)
 def finish(A,B,w):
  if nlast(A)-nlast(B)!=h:return
  da=w-wlast(A[:-1]);db=w-wlast(B[:-1]);de=(nlast(A)-nlast(A[:-1]))-(nlast(B)-nlast(B[:-1]))
  if delta:
   if da!=d or db!=d or de!=delta:return
  elif not (2*min(da,db)>=w-k or (da==db and de==0)):return
  stats['finalpairs']+=1
  ea=Entry(A,w,True);eb=Entry(B,w,True);T=20*w*w*D*D//Pow[w]+1
  if max(eb.rl-ea.rh,ea.rl-eb.rh)>T:return
  stats['near']+=1
  f,e=certified(A,B)
  if abs(f)>e and ((ea.rh<eb.rl and f>0) or (eb.rh<ea.rl and f<0)):
   stats['strict']+=1;return
  stats['unresolved']+=1
  print('TARGETED NEAR UNRESOLVED',w,h,A,B,f,e,flush=True)
 def dfs(A,B):
  key=(A,B)
  if key in visited:return
  visited.add(key);stats['states']+=1
  ta,tb=wlast(A),wlast(B);na,nb=nlast(A),nlast(B)
  if h<na-(nb+smax-tb) or h>na+smax-ta-nb:return
  lo=max(ct+1,ta+1,tb+1)
  for w in sorted(set(range(lo,min(maxproper,smax-1)+1)).union(s for s in S if s>=lo)):
   AA=next_mixed(A,w);BB=next_mixed(B,w)
   if not AA or not BB:continue
   for a in AA:
    for b0 in BB:
     if w in Sset:finish(a,b0,w)
     if w<=maxproper and w<smax:dfs(a,b0)
 for A in reps[coords[j]]:
  if wlast(A)>ct:continue
  for B in reps[coords[i]]:
   if wlast(B)>ct:continue
   stats['terminalpairs']+=1;dfs(A,B)
for z,(key,S) in enumerate(sorted(groups.items())):
 run_group(*key,S)
 if z%10==0:print('targeted progress',z,stats,flush=True)
assert not stats['unresolved'],stats
print('PASS grouped targeted exact rank extension',stats,flush=True)

