#!/usr/bin/env python3
"""Authenticate the adaptive no-square arithmetic plan and extract only its four selected slices."""
import json
from hashlib import sha256
from pathlib import Path
import sys

PLAN="4974d84c57e9272d9046a094d81c889fbfb0ec8307ce210e3c0c777ec5db9c87"
ROWS="429a0e5f1429a51367c729bf549fdaea7a7d6ab11534e6dc5721d506f427d6b6"
CORES="75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084"
PACKS=(0,77,155,233)
BLOCKS=(0,1,2,3,364,365,366,367,368,746,747,748,749,1139,1140,1141,1142,1143)
SELECT=((0,384),(24213,24523),(47562,47910),(71274,71389))
LEGACY_SYMBOLIC="38f498598a2b3b7619d751a4cd9f771f1bb418780cc93ca94204bb119ac6ee91"
LEGACY_WITNESS="bda3f7e2325cf4de823a38032ff1f20279972eda2c33916375d0594e5a1fd202"

def sha(b):
    return sha256(b).hexdigest()

def pin(p,h):
    x=p.read_bytes()
    assert sha(x)==h,(str(p),h,sha(x))
    return x

def get_plan(path):
    d=json.loads(pin(path,PLAN))
    assert d["schema"]==1 and d["scope"]==[94149,93149,542493561]
    B=d["blocks"]; P=d["packs"]
    assert len(B)==1519 and len(P)==311
    for j,(k,a,b,n,ac,post,mx,nc,rh,ch) in enumerate(B):
        assert j==k and b-a==n<=96 and 0<=ac<=n and 0<=post<=400000 and mx<=54264
        if j:
            assert B[j-1][2]==a
    assert B[0][1]==0 and B[-1][2]==94149
    for p,(k,s,t,a,b,n,ac,post,mx,nc,rh,ch) in enumerate(P):
        assert p==k and 1<=t-s<=8 and a==B[s][1] and b==B[t-1][2] and b-a==n<=384 and post<=2200000
        if p:
            assert P[p-1][2]==s and P[p-1][4]==a
        assert [sum(x[i] for x in B[s:t]) for i in (3,4,5)]==[n,ac,post]
    assert P[0][1]==0 and P[-1][2]==len(B)
    assert tuple((P[p][3],P[p][4]) for p in PACKS)==SELECT
    assert tuple(j for p in PACKS for j in range(P[p][1],P[p][2]))==BLOCKS
    return B,P

def main(core_path,row_path,plan_path,prior_symbolic,prior_witness,out):
    B,P=get_plan(plan_path)
    cores={}
    for line in pin(core_path,CORES).splitlines(keepends=True):
        if line.startswith(b"g4 core "):
            g=int(line.split()[2]);assert g==len(cores);cores[g]=line
    assert len(cores)==5646
    chosen={i for a,b in SELECT for i in range(a,b)}
    assert len(chosen)==1157
    keep={}
    previous=-1;previous_g=-1;active=post=0
    for idx,line in enumerate(pin(row_path,ROWS).splitlines(keepends=True)):
        w=line.split();assert len(w)==7 and w[0]==b"row"
        i,o,g,T,clean,pe=map(int,w[1:])
        assert idx==i and previous<o<622497 and previous_g<=g<5646
        assert T.bit_count()==2 and 0<T<2**18 and 0<=clean<=7 and 0<=pe<=54264
        previous=o;previous_g=g;active+=pe>0;post+=pe
        if i in chosen:
            keep[i]=(line,(i,o,g,T,clean,pe))
    assert idx+1==94149 and set(keep)==chosen and (active,post)==(93149,542493561)
    first,first_values=keep[0]
    assert first==b"row 0 0 0 9 3 54\n" and first_values==(0,0,0,9,3,54)
    sy=pin(prior_symbolic,LEGACY_SYMBOLIC)
    wi=pin(prior_witness,LEGACY_WITNESS)
    us=[t for l in sy.splitlines() if (t:=l.split())[:2]==[b"stratum",b"index"] and int(t[2]) in chosen]
    wx={int(t[2]) for l in wi.splitlines() if (t:=l.split())[:2]==[b"pilot",b"type"]}
    assert len(us)==1 and b" ".join(us[0])==b"stratum index 0 global ordinal 0 core 0 centers 9 square 54264 penta 54 old-hex 46 pure-hex 0 admitted 8"
    assert {r[1] for _,r in keep.values()}&wx=={0}
    w=[l for l in wi.splitlines() if l.startswith(b"pilot type 0 ")]
    assert w==[b"pilot type 0 square 54264 penta 54 old-hex 46 pure-hex 0 admitted 8 digest 7a68fd9f3c4eb7"]
    out.mkdir(exist_ok=False)
    def measure(z):
        gid=sorted({r[2] for _,r in z})
        rs=b"".join(l for l,_ in z)
        cs=b"".join(cores[k] for k in gid)
        v=[len(z),sum(r[5]>0 for _,r in z),sum(r[5] for _,r in z),max(r[5] for _,r in z),
           len(gid),sha(rs),sha(cs)]
        return v,rs,cs
    print("No surviving square, four adaptive packs; ordinal 0 reused read-only; remaining rows freshly projected.")
    print("row stream SHA",ROWS)
    print("legacy row bytes sha",sha(first))
    print("legacy row 0 global 0 core 0 T 9 clean-pentagons 3 post-pentagon 54 old 46 pure 0 direct 8 witnessed-by-prior")
    print("legacy counts source SHA",LEGACY_SYMBOLIC)
    print("legacy witness source SHA",LEGACY_WITNESS)
    acc=[];original=[]
    for p in PACKS:
        pid,start,stop,a,b,n,active,post,m,c,rh,ch=P[p]
        assert pid==p and n<=384 and active<=383 and post<=1955235 and m<=54264 and c<=30
        for j in range(start,stop):
            jid,x,y,t,ac,pe,mx,nc,qh,gh=B[j]
            assert jid==j and t<=96 and ac<=96 and pe<=397973 and mx<=54264 and nc<=13
            z=[keep[i] for i in range(x,y)]
            v,_,_=measure(z)
            assert v==B[j][3:]
            now=[k for k in z if k[1][0]!=0]
            vn,_,_=measure(now)
            assert vn[0]==t-(j==0) and vn[1]==ac-(j==0) and vn[2]==pe-(54 if j==0 else 0)
            assert vn[3:5]==[mx,nc] and vn[6]==gh
            print("original-logical",j,x,y,0,t,ac,t*54264,pe,mx,nc,qh,gh)
            print("logical",j,x,y,int(j==0),vn[0],vn[1],vn[0]*54264,*vn[2:])
        z=[keep[i] for i in range(a,b)]
        v,_,_=measure(z);assert v==P[p][5:]
        now=[k for k in z if k[1][0]!=0]
        vn,r,cbytes=measure(now)
        assert vn[0]==n-(p==0) and vn[1]==active-(p==0) and vn[2]==post-(54 if p==0 else 0)
        assert vn[3:5]==[m,c] and vn[6]==ch
        (out/f"pack-{p}-rows.txt").write_bytes(r)
        (out/f"pack-{p}-cores.txt").write_bytes(cbytes)
        print("original-pack",p,start,stop,0,n,active,n*54264,post,m,c,rh,ch)
        print("pack",p,start,stop,int(p==0),vn[0],vn[1],vn[0]*54264,*vn[2:])
        acc.append((vn[0],vn[1],vn[0]*54264,vn[2],vn[4]))
        original.append((n,active,n*54264,post,c))
    t=tuple(map(sum,zip(*acc)))
    old=tuple(map(sum,zip(*original)))
    assert t==(1156,1148,62729184,6472698,52) and old==(1157,1149,62783448,6472752,52)
    print("preflight-new rows active raw postpent core-incidences",*t)
    print("preflight-original rows active raw postpent core-incidences",*old)

if __name__=="__main__":
    assert __debug__ and len(sys.argv)==7,"usage: freeze_nosquare_hex4.py CORE_CATALOGUE NOSQUARE_ROWS ADAPTIVE_PLAN LEGACY_SYMBOLIC LEGACY_WITNESS fresh-inputs"
    main(*map(Path,sys.argv[1:]))
