import sys,time
from itertools import combinations,product
from multiprocessing import Pool
import json,hashlib
from pathlib import Path
import argparse
from functools import lru_cache
from math import isqrt
import numpy as np
from scipy.optimize import minimize
from fractions import Fraction as Fr
from itertools import permutations
from math import comb
F=10**6
PI_LO=Fr("3.141592653589")
def rs(k):
    v=PI_LO*Fr(k,10)*F*F
    return isqrt(v.numerator//v.denominator)
def pocket(k):
    return (rs(1)+(k-1)*rs(2)+rs(k))//2
norm=np.array([[0,-1],[1,0],[0,1],[-1,0]])
def prep(h,word):
    ang=np.arange(h)*2*np.pi/h
    D=np.c_[np.cos(ang),np.sin(ang)]
    T=np.c_[-np.sin(ang),np.cos(ang)]
    V=[]
    for i in range(h):
      j=(i+1)%h
      M=np.zeros((2,h))
      M[:,[i,j]]=np.linalg.inv(D[[i,j]])
      V.append(M)
    V=np.array(V)
    L=np.array([T[i]@(V[i]-V[i-1]) for i in range(h)])
    assert np.max(np.abs(L-L.T))<1e-10
    normalnum=[3*h//4,0,h//4,h//2]
    BLO=np.c_[np.kron(np.eye(N),L),np.zeros((N*h,4))]
    q=0; pairs=[];rows=[]
    dim=N*h+4
    for i,z in enumerate(word):
      k=int(z>0)
      for j in range(k+1): pairs.append((i,(q+j)%4))
      q=(q+k)%4
    for i,j in pairs:
      X=np.zeros(dim);X[h*N+j]=1;X[h*i+normalnum[j]]=-1;rows.append(X)
    base=np.r_[np.array(rows),BLO]
    return L,V,base,pairs
def hull(a):
    a=sorted(set(map(tuple,a)))
    if len(a)<3:return a
    def cr(u,v,w):return (v[0]-u[0])*(w[1]-u[1])-(v[1]-u[1])*(w[0]-u[0])
    h=[]
    for x in a:
       while len(h)>1 and cr(h[-2],h[-1],x)<=0:h.pop()
       h.append(x)
    lo=len(h)
    for x in a[-2::-1]:
       while len(h)>lo and cr(h[-2],h[-1],x)<=0:h.pop()
       h.append(x)
    return h[:-1]

N=9
R0=356824
assert Fr(R0,F)**2*Fr("3.141592653590")<Fr(2,5)
THRESH=4230000
pairlist=list(combinations(range(N),2))
pairnum={e:i for i,e in enumerate(pairlist)}
words=[]
NBR=N-1
dihedral=[tuple((d*i+t)%NBR for i in range(NBR)) for d,t in product((1,-1),range(NBR))]
for P in combinations(range(1,NBR),3):
    w=(2,)+tuple(int(i in P) for i in range(1,NBR))
    words.append(min(tuple(w[j] for j in v) for v in dihedral))
words=tuple(sorted(set(words)))
@lru_cache(None)
def arc_t(P):
    if len(P)==2:return (frozenset({tuple(sorted(P))}),)
    return tuple(a|b|{tuple(sorted((P[0],P[-1])))}
        for j in range(1,len(P)-1) for a in arc_t(P[:j+1]) for b in arc_t(P[j:]))
def inner_patterns():
    for m in range(3,N):
      for S in combinations(range(NBR),m):
        A=tuple(tuple(i%NBR for i in range(a,b+1)) for a,b in zip(S,S[1:]+(S[0]+NBR,)))
        rays=frozenset((i,NBR) for i in S)
        for q in product(*(arc_t(P) for P in A)):
             yield rays.union(*q)
Gs=tuple(inner_patterns())
letters=tuple(sum(1<<pairnum[e] for e in es) for es in Gs)
assert len(set(letters))==len(letters)==1287
def mask_ps(word):
    return tuple(tuple(pairnum[tuple(sorted((p[i],p[j])))] for i,j in pairlist)
          for z in dihedral if tuple(word[i] for i in z)==word for p in [z+(NBR,)])
def normmask(mask,ps):
    a=[j for j in range(len(pairlist)) if (mask>>j)&1]
    return min(sum(1<<p[j] for j in a) for p in ps)
def intcert(B,pairs,word):
    SS=[abs(sum(a[0]*b[1]-a[1]*b[0] for a,b in zip(A,A[1:]+A[:1]))) for A in B]
    xs=((0,-1),(1,0),(0,1),(-1,0))
    W=[max(a*u+b*v for i,j in pairs if j==s for a,b in B[i]) for s,(u,v) in enumerate(xs)]
    bonus=0
    for i,s in pairs:
        if word[i]==2:
            u,v=xs[s]; DD=W[s]-max(a*u+b*v for a,b in B[i])
            assert DD>=0
            bonus+=(DD*R0)//F
    val=sum(isqrt((max(1,t)*s)//5) for t,s in zip(word+(1,),SS))-sum(W)+rs(1)+bonus
    comp=0
    for z,(i,j) in enumerate(pairlist):
       if all((a[0]-b[0])**2+(a[1]-b[1])**2<=F*F for a,b in product(B[i],B[j])):
          comp|=1<<z
    return val,comp
def opt(es,h,word,data):
    L,V,base,pairs=data
    d=N*h+4
    rows=[]
    for i,j in es:
      for k in range(h):
        X=np.zeros(d);X[h*i+k]=-1;X[h*j+(k+h//2)%h]=-1;rows.append(X)
    C=np.r_[base,np.array(rows)]
    off=np.r_[np.zeros(len(base)),np.repeat(np.cos(np.pi/h),len(rows))]
    def fa(p):
        ss=p[:N*h].reshape(N,h);lens=ss@L.T
        return np.maximum(1.e-10,(ss*lens).sum(1)/2),lens
    wg=np.array([max(1,r)/10 for r in word+(1,)])
    co=np.r_[np.zeros(N*h),np.ones(4)];nn=(3*h//4,0,h//4,h//2)
    for i,s in pairs:
       if word[i]==2:
          co[N*h+s]-=R0/F;co[i*h+nn[s]]+=R0/F
    def ff(p):
        a,_=fa(p)
        return co@p-2*np.sqrt(wg*a).sum()
    def df(p):
        a,v=fa(p);r=co.copy()
        r[:N*h]-=(np.sqrt(wg/a)[:,None]*v).reshape(-1)
        return r
    p=np.full(d,.45);bo=[(.45,.45) if j in (0,h//4) else (None,None) for j in range(d)]
    z=minimize(ff,p,jac=df,bounds=bo,constraints=[{'type':'ineq','fun':lambda p:C@p+off,'jac':lambda p:C}],method="SLSQP",
               options={'maxiter':180,'ftol':2e-8})
    if not np.all(np.isfinite(z.x)):return -1,0,None
    pts=np.einsum("ih,kvh->ikv",z.x[:N*h].reshape(N,h),V)
    val=-z.fun
    sc=min(.99996,(THRESH/F-rs(1)/F+.00011)/val) if val>0 else 1
    B=[hull(A) for A in np.rint(pts*sc*F).astype(int).tolist()]
    score,mask=intcert(B,pairs,word)
    return score,mask,B
def solve(args):
    wi,mode=args;word=words[wi]
    hs=[8,12,16,20,24] if mode else [8,12,16]
    data={h:prep(h,word) for h in hs};ps=mask_ps(word)
    rem=[i for i,m in enumerate(letters) if normmask(m,ps)==m]
    start=time.time();total=len(rem);fails=[];ct=0;pool=[];vmin=10**9
    while rem:
        i=rem[-1];vals=[];ee=tuple(sorted(Gs[i]))
        for h in hs:
            v,M,B=opt(ee,h,word,data[h]);vals.append(v)
            if v>=THRESH and (letters[i]&M)==letters[i]:
                rem=[j for j in rem if letters[j]&M!=letters[j]]
                pool.append(B);vmin=min(vmin,v);break
        else:
            rem.pop();fails.append((i,max(vals)))
        ct+=1
        if ct%300==0:print("QQPROG",wi,ct,len(rem),len(fails),round(time.time()-start,1),flush=True)
    print("QQDONE",wi,"".join(map(str,word)),total,len(fails),ct,len(pool),vmin,round(time.time()-start,1),
          json.dumps(fails,separators=(',',':')),flush=True)
    return wi,word,total,fails,pool

if __name__=="__main__":
    p=argparse.ArgumentParser(description="Optional numerical body proposal search for the weighted octagon")
    p.add_argument("out",type=Path)
    p.add_argument("--words",default=",".join(map(str,range(len(words)))))
    p.add_argument("--workers",type=int,default=4)
    p.add_argument("--coarse",action="store_true")
    a=p.parse_args()
    sequence=tuple(map(int,a.words.split(",")))
    assert sequence and all(0<=i<len(words) for i in sequence)
    a.out.mkdir(parents=True,exist_ok=True)
    with Pool(min(a.workers,len(sequence))) as pool:
        for wi,w,n,f,B in pool.imap_unordered(solve,[(i,int(not a.coarse)) for i in sequence]):
            if f:
                print("uncovered:",wi,f,flush=True)
                continue
            data=["".join(map(str,w))]+[json.dumps(b,separators=(",",":")) for b in B]
            pack="";j=0
            def write(p,k):
                target=a.out/f"word-{wi:02d}-{k:02d}.txt"
                target.write_bytes(p.encode("ascii"))
            for line in data:
                if len(pack)+len(line)+1>200000:
                    write(pack,j);j+=1;pack=""
                pack+=line+"\n"
            if pack:write(pack,j)
