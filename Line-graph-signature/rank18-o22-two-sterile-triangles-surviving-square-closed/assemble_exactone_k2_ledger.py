#!/usr/bin/env python3
"""Assemble the gap-free 2,048-block exact-one k2 witness ledger, read-only."""
from hashlib import sha256
import json
import re
import sys
from pathlib import Path
from freeze_exactone_k2_packs193_255_witness import sha,pin,interval

PLAN="a007930a702fb7eb9c1cbb6122076a1807452c1517e6dddfae22b0cd29121b2f"
CORES="75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084"
ROWS="7c101ea94c8d11f9d5814bb8e9aa7c77669afb060c7d982c7ffe08e77b9b94e0"
K2ROWS="5dad895090a7ec7df73e8ad3faef1c5534d6a9a77c7523f708f17ab174fd4db4"
def blocks(packs):
    return {8*p+j for p in packs for j in range(8)}
SOURCES={
 "pilot":("exactone-k2-witness4-final.txt","0375f0978a3839292c44ff6df7e9f42d152044068bce4da6577deddff6362c09",blocks((0,64,128,192))),
 "packs1-63":("exactone-k2-packs1-63-witness-final.txt","419953688a568139434b17fa0dab2e996396e5366a95cb20b1ecf62a418c101f",blocks(range(1,64))),
 "packs65-191":("exactone-k2-packs65-191-witness-final.txt","3560fc1f431a6aa5a3416802990860781637d23e6159983acaf5ef21836e4a65",blocks(p for p in range(65,192) if p!=128)),
 "packs193-255":("exactone-k2-packs193-255-witness-final.txt","2f9d57f76d59b5ed0f6696ffca036a7d4344bb5ff2e09c6baa63b745e09dd208",blocks(range(193,256))),
}

def parse_plan(path):
    p=json.loads(pin(path,PLAN))
    assert p["schema"]==1 and p["counts"]==[141607,138574,340969631]
    B=p["blocks"]; P=p["packs"]
    assert len(B)==2048 and len(P)==256
    for j,(k,a,e,n,ac,sq,m,mx,c,rh,ch) in enumerate(B):
        assert k==j and (a,e)==interval(j) and e-a==n and sq==n*9724 and mx<=9724
        if j:
            assert B[j-1][2]==a
    assert B[0][1]==0 and B[-1][2]==141607
    for p,(k,a,e,n,ac,sq,m,mx,c,rh,ch) in enumerate(P):
        assert k==p and a==B[p*8][1] and e==B[p*8+7][2]
        assert [sum(t[i] for t in B[p*8:p*8+8]) for i in (3,4,5,6)]==[n,ac,sq,m]
    return B,P

def original_bytes(plan,core,rows):
    cores={}
    for l in pin(core,CORES).splitlines(keepends=True):
        if l.startswith(b"g4 core "):
            g=int(l.split()[2]);assert g==len(cores);cores[g]=l
    assert len(cores)==5646
    h=sha256();k2=sha256()
    row_id=j=k2idx=0
    k2active=k2post=0
    stash=[]
    with rows.open("rb") as f:
        for l in f:
            h.update(l)
            if not l.startswith(b"row "):
                continue
            i,ordinal,g,T,q,k,s,p=map(int,l.split()[1:])
            assert i==row_id and q==1 and k in (0,1,2) and 0<=p<=s==(12376,11011,9724)[k]
            row_id+=1
            if k!=2:
                continue
            assert j<2048
            exact=plan[j]
            assert exact[1]<=k2idx<exact[2]
            k2.update(l)
            k2idx+=1;k2active+=p>0;k2post+=p
            stash.append((l,g,s,p))
            if k2idx==exact[2]:
                g=sorted({t[1] for t in stash})
                u=tuple(exact[3:])
                assert u==(len(stash),sum(t[3]>0 for t in stash),sum(t[2] for t in stash),
                           sum(t[3] for t in stash),max(t[3] for t in stash),len(g),
                           sha(b"".join(t[0] for t in stash)),sha(b"".join(cores[x] for x in g)))
                stash=[];j+=1
    assert (j,row_id,k2idx,k2active,k2post)==(2048,270896,141607,138574,340969631)
    assert not stash and h.hexdigest()==ROWS and k2.hexdigest()==K2ROWS

def parse_receipt(b,j,B):
    t=b.decode().splitlines()
    assert len(t)==7 and all(l.startswith("literal type ") and l.endswith("raw 54264") for l in t[:2])
    def m(i,r):
        match=re.fullmatch(r,t[i]); assert match is not None,t[i]
        return tuple(map(int,match.groups()))
    jj,a,e,rows,zero,act,rebuild,nc=m(2,r"block (\d+) ordinals (\d+) (\d+) rows (\d+) zero rows (\d+) active expansions (\d+) all rebuilds (\d+) cores (\d+)")
    square,post,literal,old,pure,direct,ad,per=m(3,r"post-square (\d+) post-pentagon (\d+) literal geometric masks (\d+) old-hex (\d+) pure-hex (\d+) direct (\d+) direct active (\d+) max-direct (\d+)")
    w=re.fullmatch(r"witnessed (\d+) DSU (\d+) greedy trials (\d+) greedy steps (\d+) fallback (\d+) exact nodes (\d+) witness digest ([a-f0-9]+)",t[4])
    raw,dp=m(6,r"literal raw (\d+) DP calls (\d+) row digest [a-f0-9]+ verdict digest [a-f0-9]+")
    assert w is not None
    witnessed,dsu,trials,steps,fallback,nodes=map(int,w.groups()[:-1])
    bj,ba,be,brows,bactive,bsq,bpost,bmax,bcore,_,_=B[j]
    assert bj==j
    assert (jj,a,e,rows,act,square,post,nc)==(j,ba,be,brows,bactive,bsq,bpost,bcore)
    assert rebuild==rows and zero==rows-act and post==literal==old+pure+direct and direct==witnessed
    assert per<=bmax and ad<=act and dsu>=ad and raw==108528 and fallback==nodes==0
    return (rows,act,square,post,old,pure,direct,ad,dsu,raw,nc),w.group(7)

def main(plan,core,rows,out,selectors):
    assert __debug__
    dirs={k:Path(v) for k,v in (s.split("=",1) for s in selectors)}
    assert set(dirs)==set(SOURCES) and len(dirs)==len(selectors)==4
    B,P=parse_plan(plan)
    original_bytes(B,core,rows)
    results={}
    for label,(name,h,expected) in SOURCES.items():
        root=dirs[label]
        summary=pin(root/name,h)
        seen=set()
        for line in summary.decode().splitlines():
            t=line.split()
            if t[0]!="block":continue
            j=int(t[1]); assert j in expected and j not in seen and j not in results
            v=dict(zip(t[2::2],t[3::2],strict=True))
            w=pin(root/"receipts-final"/f"block{j}-witness-final.txt",v["receipt"])
            g,digest=parse_receipt(w,j,B)
            assert digest==v["witness-fold"]
            assert [g[i] for i in (0,1,3,4,5,6,7,8,9,10)]==[
                   int(v[k]) for k in ("rows","active","geometry","old","pure","direct","direct-active","DSU","raw","cores")]
            seen.add(j)
            results[j]=(g,label,v["receipt"])
        assert seen==expected
    assert sorted(results)==list(range(2048))
    out.mkdir(exist_ok=False)
    columns="rows active square postpent old pure direct direct_types DSU raw core-incidences"
    report=["Exact-one k2 gap-free proof ledger; 256 packs, 2048 logical blocks; earlier witnesses never rerun.",
            f"plan_sha {PLAN}",f"k2_rows_sha {K2ROWS}"]
    for label,(f,h,scope) in SOURCES.items():
        report.append(f"proof-source {label} {len(scope)} {f} {h}")
    report.append("pack begin end "+columns)
    packs=[]
    for p in range(256):
        c=tuple(map(sum,zip(*(results[j][0] for j in range(p*8,p*8+8)))))
        assert c[:4]==tuple(P[p][3:7])
        packs.append(c)
        report.append(" ".join(map(str,(p,*P[p][1:3],*c))))
    total=tuple(map(sum,zip(*packs)))
    assert total[:10]==(141607,138574,1376986468,340969631,288185102,10027417,42757112,132798,142187,222265344)
    report.append("total "+" ".join(map(str,total)))
    report.append("Exact original k2 ordinal domain [0,141607): every row/core archive and every witness receipt SHA read and reconciled.")
    def emit(n,l):
        raw=("\n".join(l)+"\n").encode();assert len(raw)<=35000
        (out/n).write_bytes(raw)
        return f"{sha(raw)}  {n}"
    index=[]
    for a in range(0,2048,128):
        lines=["block begin end "+columns+" proof-source receipt-sha256"]
        for j in range(a,a+128):
            g,label,h=results[j]
            lines.append(" ".join(map(str,(j,*B[j][1:3],*g,label,h))))
        index.append(emit(f"k2-ledger-blocks-{a:04d}-{a+127:04d}.txt",lines))
    # Two small ordered pack-summary shards, retaining authentic source lines once.
    marker=report.index("pack begin end "+columns)+1+128
    index.append(emit("k2-ledger-summary-packs000-127.txt",report[:marker]))
    index.append(emit("k2-ledger-summary-packs128-255.txt",report[marker:]))
    (out/"K2-LEDGER-SHA.txt").write_text("\n".join(index)+"\n")
    print(*index,sep="\n")
    print("complete k2",*total)

if __name__=="__main__":
    assert len(sys.argv)==9,"usage: assemble_exactone_k2_ledger.py PLAN CORES COUNTS OUT pilot=DIR packs1-63=DIR packs65-191=DIR packs193-255=DIR"
    main(*map(Path,sys.argv[1:5]),sys.argv[5:])
