#!/usr/bin/env python3
"""Authenticate original inputs, establish legacy identity independently, and pack the authorized remainder."""
import json,re,sys
from hashlib import sha256
from pathlib import Path
PLAN="4974d84c57e9272d9046a094d81c889fbfb0ec8307ce210e3c0c777ec5db9c87"
ROWS="429a0e5f1429a51367c729bf549fdaea7a7d6ab11534e6dc5721d506f427d6b6"
CORES="75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084"
LEGACY_SYMBOLIC="38f498598a2b3b7619d751a4cd9f771f1bb418780cc93ca94204bb119ac6ee91"
LEGACY_WITNESS="bda3f7e2325cf4de823a38032ff1f20279972eda2c33916375d0594e5a1fd202"
LEGACY_SCOPE="4157735c8883de99faffa5bebe07f26933c59795d735c4d9ac28213e8766025f"
NEW_ROWS="7ce452774e1d20a4119b71ab462e2a95cd58d48d412a0a9417676f50a277c403"
PACKS=tuple(range(234,311))
BLOCKS=tuple(range(1144,1519))
I,J=71389,94149

def sha(b):
    return sha256(b).hexdigest()

def pin(p,h):
    x=p.read_bytes()
    assert sha(x)==h,(str(p),h,sha(x))
    return x

def main(core_path,row_path,plan_path,prior_symbolic,prior_witness,scope,out):
    plan=json.loads(pin(plan_path,PLAN))
    assert plan["schema"]==1 and plan["scope"]==[94149,93149,542493561]
    B,P=plan["blocks"],plan["packs"]
    assert len(B)==1519 and len(P)==311 and [P[234][3],P[310][4]]==[I,J]
    assert tuple(j for p in PACKS for j in range(P[p][1],P[p][2]))==BLOCKS
    for j in BLOCKS:
        k,a,b,n,ac,m,mx,c,_,_=B[j]
        assert j==k and b-a==n<=96 and 0<=ac<=n and 0<=m<=399989 and mx<=54264 and c<=12
        if j>BLOCKS[0]:
            assert B[j-1][2]==a
    assert B[1144][1]==I and B[1518][2]==J
    for p in PACKS:
        k,s,t,a,b,n,ac,m,mx,c,_,_=P[p]
        assert k==p and 1<=t-s<=8 and a==B[s][1] and b==B[t-1][2] and b-a==n<=384
        assert ac<=381 and m<=2198467 and mx<=54264 and c<=29
        assert [sum(x[i] for x in B[s:t]) for i in (3,4,5)]==[n,ac,m]

    cores={}
    for l in pin(core_path,CORES).splitlines(keepends=True):
        if l.startswith(b"g4 core "):
            g=int(l.split()[2]);assert g==len(cores);cores[g]=l
    assert len(cores)==5646
    rr=[]; lines=pin(row_path,ROWS).splitlines(keepends=True)
    byord={}
    for i,l in enumerate(lines):
        w=l.split();assert len(w)==7 and w[0]==b"row"
        row=tuple(map(int,w[1:]));j,o,g,T,cl,pe=row
        assert i==j and 0<=o<622497 and 0<=g<5646 and 0<T<(1<<18) and T.bit_count()==2
        assert 0<=cl<=7 and 0<=pe<=54264
        if i:
            assert rr[-1][1]<o and rr[-1][2]<=g
        byord[o]=row
        rr.append(row)
    assert len(rr)==len(byord)==94149 and sum(r[-1]>0 for r in rr)==93149 and sum(r[-1] for r in rr)==542493561
    sym={}; wit={}
    for l in pin(prior_symbolic,LEGACY_SYMBOLIC).splitlines():
        if not l.startswith(b"stratum index "):continue
        m=re.fullmatch(rb"stratum index (\d+) global ordinal (\d+) core (\d+) centers (\d+) square (\d+) penta (\d+) old-hex (\d+) pure-hex (\d+) admitted (\d+)",l)
        assert m,l
        i,o,g,T,raw,pe,old,pure,direct=map(int,m.groups())
        assert i not in sym and byord[o]==rr[i] and rr[i][:4]==(i,o,g,T)
        assert raw==54264 and pe==rr[i][-1]==old+pure+direct
        sym[i]=(pe,old,pure,direct)
    nlit=0
    for l in pin(prior_witness,LEGACY_WITNESS).splitlines():
        if not l.startswith(b"pilot type "):continue
        m=re.fullmatch(rb"pilot type (\d+) square (\d+) penta (\d+) old-hex (\d+) pure-hex (\d+) admitted (\d+) digest ([0-9a-f]+)",l)
        assert m,l
        nlit+=1
        o,raw,pe,old,pure,direct=map(int,m.groups()[:-1])
        if o not in byord:continue
        i=byord[o][0]
        assert i not in wit and raw==54264 and pe==rr[i][-1]==old+pure+direct
        wit[i]=(pe,old,pure,direct)
    assert len(sym)==64 and nlit==32 and set(wit)=={0,21718,50137,58649,87096,90584}
    assert set(sym)&set(wit)=={0} and sym[0]==wit[0]
    all_known=sym|wit
    omit={i:all_known[i] for i in sorted(all_known) if I<=i<J}
    assert len(omit)==17 and set(omit)&set(wit)=={87096,90584}
    legacy_text="".join(" ".join(map(str,(i,rr[i][1],*v,i in wit)))+"\n" for i,v in omit.items()).encode()
    assert legacy_text==pin(scope,LEGACY_SCOPE)
    assert sha(b"".join(lines[i] for i in range(I,J) if i not in omit))==NEW_ROWS
    out.mkdir(exist_ok=False)
    (out/"legacy.txt").write_bytes(legacy_text)
    def measure(ids):
        gid=sorted({rr[i][2] for i in ids})
        rs=b"".join(lines[i] for i in ids);cs=b"".join(cores[g] for g in gid)
        mx=max(rr[i][-1] for i in ids)
        return (len(ids),sum(rr[i][-1]>0 for i in ids),sum(rr[i][-1] for i in ids),mx,len(gid),sha(rs),sha(cs)),rs,cs
    def gate(v):
        n,act,m,mx,c,h,g=v
        return (n,act,n*54264,m,mx,c,h,g)
    bp=[];pp=[];t=[];oo=[]
    print("no-square adaptive projected count-only packs 234..310 blocks 1144..1518 rows 71389..94148")
    print("input SHA",CORES,ROWS,PLAN,LEGACY_SYMBOLIC,LEGACY_WITNESS,LEGACY_SCOPE,NEW_ROWS)
    for i,(pe,old,pure,direct) in omit.items():
        print("legacy",i,rr[i][1],rr[i][2],rr[i][3],rr[i][4],pe,old,pure,direct,int(i in wit),sha(lines[i]))
    for p in PACKS:
        _,s,e,a,b,*spec=P[p]
        for j in range(s,e):
            _,l,r,*bspec=B[j]
            orig,*_=measure(range(l,r))
            assert orig==tuple(bspec)
            keep=[i for i in range(l,r) if i not in omit]
            v,*_=measure(keep)
            ex=r-l-len(keep)
            assert v[1]==orig[1]-ex and v[2]==orig[2]-sum(omit[i][0] for i in range(l,r) if i in omit)
            print("original-logical",j,l,r,0,*gate(orig))
            print("logical",j,l,r,ex,*gate(v))
            bp.append((j,*gate(v)[:-2]))
        orig,*_=measure(range(a,b))
        assert orig==tuple(spec)
        keep=[i for i in range(a,b) if i not in omit]
        v,rb,cb=measure(keep)
        ex=b-a-len(keep)
        assert v[1]==orig[1]-ex and v[2]==orig[2]-sum(omit[i][0] for i in range(a,b) if i in omit)
        print("original-pack",p,s,e,0,*gate(orig))
        print("pack",p,s,e,ex,*gate(v))
        (out/f"pack-{p}-rows.txt").write_bytes(rb)
        (out/f"pack-{p}-cores.txt").write_bytes(cb)
        t.append((v[0],v[1],v[2],v[4]));oo.append((orig[0],orig[1],orig[2],orig[4]))
        pp.append((p,s,e,*gate(v)[:-2]))
    orig=tuple(map(sum,zip(*oo))); new=tuple(map(sum,zip(*t)))
    assert orig==(22760,22445,135375778,1040) and new==(22743,22428,135301273,1040)
    def tbl(ty,name,vals):
        return f"constexpr array<{ty},{len(vals)}> {name}{{{{\n"+"".join(" {"+",".join(map(str,v))+"},\n" for v in vals)+"}};\n"
    header=(tbl("Block","blocks",bp)+tbl("Pack","packs",pp)+f"constexpr array<int,{len(omit)}> legacy{{"+",".join(map(str,omit))+"};\n").encode()
    (out/"nosquare-budget.hpp").write_bytes(header)
    print("generated header SHA",sha(header))
    print("preflight-original rows active postpent core-incidences",*orig)
    print("preflight-new rows active postpent core-incidences",*new)

if __name__=="__main__":
    assert __debug__ and len(sys.argv)==8,"usage: freezer CORE ROWS PLAN SYMBOLIC WITNESS LEGACY-SCOPE fresh-inputs"
    main(*map(Path,sys.argv[1:]))
