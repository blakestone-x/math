#!/usr/bin/env python3
"""Independent byte-preserving implementation of the frozen arithmetic k=2 plan."""
from hashlib import sha256
import json
from pathlib import Path
import sys

PLAN="a007930a702fb7eb9c1cbb6122076a1807452c1517e6dddfae22b0cd29121b2f"
CORES="75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084"
COUNTS="7c101ea94c8d11f9d5814bb8e9aa7c77669afb060c7d982c7ffe08e77b9b94e0"
K2ROWS="5dad895090a7ec7df73e8ad3faef1c5534d6a9a77c7523f708f17ab174fd4db4"
PACKS=tuple(p for p in range(65,192) if p!=128)
BLOCKS=tuple(8*p+j for p in PACKS for j in range(8))
K2TYPES=141607

def sha(b):
    return sha256(b).hexdigest()

def pin(p,h):
    b=p.read_bytes();assert sha(b)==h,(str(p),h,sha(b))
    return b

def interval(j):
    return j*K2TYPES//2048,(j+1)*K2TYPES//2048

def get_plan(path):
    d=json.loads(pin(path,PLAN))
    assert d["schema"]==1 and d["counts"]==[141607,138574,340969631]
    B=d["blocks"];P=d["packs"]
    assert len(B)==2048 and len(P)==256
    for j,(k,a,b,n,ac,sq,m,mx,nc,hr,hc) in enumerate(B):
        assert j==k and (a,b)==interval(j) and b-a==n and sq==9724*n and mx<=9724
    for p,(k,a,b,n,ac,sq,m,mx,nc,hr,hc) in enumerate(P):
        assert k==p and a==B[8*p][1] and b==B[8*p+7][2] and n==b-a
        assert [sum(t[i] for t in B[p*8:p*8+8]) for i in (3,4,5,6)]==[n,ac,sq,m]
    return B,P

def main(corepath,countpath,plan,out):
    B,P=get_plan(plan)
    cores={}
    for l in pin(corepath,CORES).splitlines(keepends=True):
        if l.startswith(b"g4 core "):
            i=int(l.split()[2]);assert i==len(cores);cores[i]=l
    assert len(cores)==5646
    ordinals={i for p in PACKS for i in range(P[p][1],P[p][2])}
    assert ordinals==set(range(35954,70803))|set(range(71356,106205)) and len(ordinals)==69698
    symbolic=sha256();selected=sha256()
    keep={}
    counts=[0]*3
    all_types=active=post=0
    with countpath.open("rb") as f:
        for l in f:
            symbolic.update(l)
            if not l.startswith(b"row "):continue
            r=tuple(map(int,l.split()[1:]))
            i,o,g,T,q,k,s,p=r
            assert i==all_types and g in cores and q==1 and 0<=k<=2 and 0<=p<=s==(12376,11011,9724)[k]
            all_types+=1
            if k==2:
                i0=counts[2]
                selected.update(l)
                active+=p>0
                post+=p
                if i0 in ordinals: keep[i0]=(l,r)
            counts[k]+=1
    assert all_types==270896 and counts==[8412,120877,141607]
    assert (active,post)==(138574,340969631) and symbolic.hexdigest()==COUNTS and selected.hexdigest()==K2ROWS
    assert set(keep)==ordinals and list(keep)==sorted(keep)
    out.mkdir(exist_ok=False)
    def verify(a,b,exact):
        z=[keep[k] for k in range(a,b)]
        gs=sorted({r[2] for _,r in z})
        r=b"".join(l for l,_ in z)
        c=b"".join(cores[g] for g in gs)
        got=[len(z),sum(u[7]>0 for _,u in z),sum(u[6] for _,u in z),sum(u[7] for _,u in z),
            max(u[7] for _,u in z),len(gs),sha(r),sha(c)]
        assert got==exact
        return r,c
    totals=[]
    print("k2 fixed packs 65..191 excluding 128: neither center in the square exterior; no pilot packs, fan3 or other k-strata")
    print("full k2 row stream SHA",K2ROWS)
    for p in PACKS:
        j,a,b,n,ac,sq,m,mx,nc,rh,ch=P[p]
        assert p==j and n<=554 and ac<=553 and m<=2160221 and mx<=9724 and nc<=31
        for q in range(8*p,8*p+8):
            k,u,v,R,A,S,M,T,C,hr,hc=B[q]
            assert k==q and R<=70 and A<=70 and M<=459784 and T<=9724 and C<=12
            verify(u,v,B[q][3:])
            print("logical",q,u,v,0,R,A,S,M,T,C,hr,hc)
        r,c=verify(a,b,P[p][3:])
        (out/f"pack-{p}-rows.txt").write_bytes(r)
        (out/f"pack-{p}-cores.txt").write_bytes(c)
        print("pack",p,8*p,8*p+8,0,n,ac,sq,m,mx,nc,rh,ch)
        totals.append((n,ac,sq,m,nc))
    t=tuple(map(sum,zip(*totals)))
    assert t==(69698,68336,677743352,174086430,2567)
    print("preflight-total rows active square postpent core-incidences",*t)

if __name__=="__main__":
    assert __debug__ and len(sys.argv)==5, "usage: freeze_exactone_k2_packs65_191.py core-catalogue exactone-symbolic-count k2-plan.json fresh-inputs"
    main(*map(Path,sys.argv[1:]))
