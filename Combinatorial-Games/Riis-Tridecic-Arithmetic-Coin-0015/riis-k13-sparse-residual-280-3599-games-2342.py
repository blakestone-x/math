"""Exact finite residual rank-separation certificate for p=q^13.
Profile superset generation and Laurent residual method adapted from
S. Riis, appendices/arithmetic/cubic.py (public companion, 2026).
Theorems justifying rank skips are developed separately; this script tests finite pair signs and rank-induced tournament transitivity.
Requires Python 3 and NumPy. Do not infer infinite-order claims from this script.
"""
from functools import lru_cache
from math import isqrt
import sys, time
assert __debug__
k=13
LIMIT=89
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
NMAX=3599
b=F(581559,500000)
# floor q^e * D lower and ceil q^e * D upper, exact.
ql=[D];qh=[D];lop=hip=ep=1
for e in range(1,NMAX+1):
 lop*=lo;hip*=hi;ep*=E
 ql.append(D*lop//ep);qh.append((D*hip+ep-1)//ep)
# pool all small realizable means, with superset possible.
TMAX=87
assert b**(TMAX+1)>110*(NMAX+11)
out=generate(TMAX); means={}; reps={}
for w,rr in enumerate(out):
 for p in rr:
  a=coord(p)
  reps.setdefault(a,[]).append(p)
  if a not in means:
   ml=sum(Pow[t] for t,j in p);mh=ml+len(p)
   means[a]=(w,ml,mh)
for e in (1,13):
 a=tuple(-x for x in basis[e]);means[a]=(0,-Pow[e]-1,-Pow[e])
coords=list(means); vals=[means[a] for a in coords]; M=len(vals)
arr=np.array([ml*Q//D for w,ml,mh in vals],dtype=np.int64)
assert all((mh*Q+D-1)//D-ml*Q//D<=2 for w,ml,mh in vals)
print("pool",M, "profiles",sum(map(len,out)),flush=True)
# Sparse exact candidate difference windows. Every true near-rank V has
# |V-h|<2, both representative weights<=T_h, and V!=h exactly.
# Each raw coarse value differs by <=2 grid units from true QV.
HMAX=3312
Ts={}
for h in range(-HMAX,HMAX+1,12):
 t=0
 while b**(t+1)<=110*(abs(h)+11):t+=1
 assert t<=TMAX
 Ts[h]=max(55,t)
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
visits=0;cut=0;trivial=0;resolved=0;bad=[]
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
  bad.append((h,delta,d,s0,C,wi,wj))
  if len(bad)<20:print("UNRESOLVED",bad[-1],flush=True)
cnt=0
for h in range(-HMAX,HMAX+1,12):
 s0=max(280,13*(abs(h)//12+1)+1)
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
dmax=(NMAX-14)//2
dcut=dmax+1
if gapnum:
 for d in range(27,dmax+1):
  smin=2*d+14
  bnd=ceildiv(d*qh[d]*D,D-qh[d])+3*smin*qh[smin-d]+20*smin*smin*qh[smin]
  if bnd*Q<gapnum*D:
   assert (d+1)*hi<d*E and (smin+2)*hi<smin*E
   dcut=d;break
print("uniform coarse gap",gapnum,"over",Q,"large-d cutoff",dcut,"of",dmax,flush=True)
# Exact small-d targets; omitted d>=dcut rigorously excluded by the bound.
targets=0
for d in range(27,dcut):
 maxo=(d-1)//13
 for delta in range(12,12*(maxo-1)+1,12):
  l=(delta*ql[d]*D)//(D-ql[d]);u=ceildiv(delta*qh[d]*D,D-qh[d])
  sbase=max(280,2*d+14)
  hmin=(sbase//d+1)*delta-12*maxo
  hs=np.arange(max(-HMAX,ceildiv(hmin,12)*12),HMAX+1,12,dtype=np.int64)
  if len(hs)==0:continue
  ss=np.maximum(sbase,13*(abs(hs)//12+1)+1)
  ok=(ss<=NMAX)&(hs>=(ss//d+1)*delta-12*maxo)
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
# Zero-run versus mixed exclusion by X near target 12(y-1)-2β^13.
# M_prop < s, so weight≤floor log_b NMAX.
T2=0
while b**(T2+1)<=NMAX:T2+=1
pv=[v for v in vals if v[0]<=T2]   # negatives included harmlessly
runbad=[]
for y in range(1,NMAX//13+1):
 s0=max(280,13*y+1)
 if s0>NMAX:continue
 targetlo=12*(y-1)*D-2*(Pow[13]+1);targethi=12*(y-1)*D-2*Pow[13]
 eps=702*s0*s0*qh[s0]
 for w,l,u in pv:
  if l<=targethi+eps and u>=targetlo-eps:
   runbad.append((y,s0,w,l,u))
   if len(runbad)<20:print("RUN UNKNOWN",runbad[-1],flush=True)
print("run targets",NMAX//13,"pool",len(pv),"bad",len(runbad),flush=True)
assert not bad and not runbad
print("PASS k13 sparse cutoff exact residual 280..3599")

