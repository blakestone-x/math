#!/usr/bin/env python3
"""Join two authenticated historical logs to the original no-square row stream, excluding six old witnesses."""
from pathlib import Path
from hashlib import sha256
import re,sys
CORE_SHA="75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084"
ROWS_SHA="429a0e5f1429a51367c729bf549fdaea7a7d6ab11534e6dc5721d506f427d6b6"
SYMBOLIC_SHA="38f498598a2b3b7619d751a4cd9f771f1bb418780cc93ca94204bb119ac6ee91"
WITNESS_SHA="bda3f7e2325cf4de823a38032ff1f20279972eda2c33916375d0594e5a1fd202"
TARGET_SHA="fecd77f14df590db5138a1d31ffb362e5d6076edeb787a57d7de6ca16336eeda"
EXCLUDED_SHA="80b83b42b56bcd05191ba27da12dee0e0ebe75e5549122e87e1fd576ae4250ca"
EXCLUDED=(0,21718,50137,58649,87096,90584)
CUTS=((0,21),(21,42),(42,63))
TOTALS=(378342,362221,3039,13082)
OFFSET=0xcbf29ce484222325

def sha(x):return sha256(x).hexdigest()
def pin(p,h):
    b=p.read_bytes();assert sha(b)==h,(str(p),sha(b),h)
    return b
def fnv(d,seq):
    for x in seq:
        assert 0<=x<2**64
        for _ in range(8):
            d=((d^(x&255))*0x100000001b3)&((1<<64)-1);x>>=8
    return d
def text(v):
    return " ".join(map(str,v))+"\n"

def main(core_path,rows_path,old_symbolic,old_literal,target_file,exclude_file,out):
    cores={}
    for l in pin(core_path,CORE_SHA).splitlines(keepends=True):
        if l.startswith(b"g4 core "):
            g=int(l.split()[2]);assert g==len(cores);cores[g]=l
    assert len(cores)==5646
    G={};R=[];prev=-1;previous_core=-1
    for i,l in enumerate(pin(rows_path,ROWS_SHA).splitlines()):
        w=l.split();assert len(w)==7 and w[0]==b"row"
        row=tuple(map(int,w[1:]));a,o,g,T,c,p=row
        assert a==i and prev<o<622497 and previous_core<=g<5646 and 0<T<(1<<18) and T.bit_count()==2 and 0<=c<=7 and 0<=p<=54264
        assert o not in G;G[o]=row;R.append(row);prev=o;previous_core=g
    assert len(R)==len(G)==94149 and sum(r[-1]>0 for r in R)==93149 and sum(r[-1] for r in R)==542493561
    sym={};lit={};lc=0
    for l in pin(old_symbolic,SYMBOLIC_SHA).splitlines():
        if not l.startswith(b"stratum index "):continue
        m=re.fullmatch(rb"stratum index (\d+) global ordinal (\d+) core (\d+) centers (\d+) square (\d+) penta (\d+) old-hex (\d+) pure-hex (\d+) admitted (\d+)",l)
        assert m
        i,o,g,T,raw,p,old,pure,direct=map(int,m.groups())
        assert i not in sym and G[o]==R[i] and R[i][:4]==(i,o,g,T)
        assert raw==54264 and p==R[i][-1]==old+pure+direct
        sym[i]=(p,old,pure,direct)
    for l in pin(old_literal,WITNESS_SHA).splitlines():
        if not l.startswith(b"pilot type "):continue
        m=re.fullmatch(rb"pilot type (\d+) square (\d+) penta (\d+) old-hex (\d+) pure-hex (\d+) admitted (\d+) digest ([0-9a-f]+)",l)
        assert m;lc+=1
        o,raw,p,old,pure,direct=map(int,m.groups()[:-1])
        if o not in G:continue
        i=G[o][0]
        assert i not in lit and raw==54264 and p==R[i][-1]==old+pure+direct
        lit[i]=(p,old,pure,direct)
    assert len(sym)==64 and lc==32 and tuple(sorted(lit))==EXCLUDED
    assert sym[0]==lit[0] and set(sym)&set(lit)=={0}
    ids=sorted(set(sym)-set(lit))
    assert len(ids)==63
    assert "".join(text((i,R[i][1],*sym[i],False)) for i in ids).encode()==pin(target_file,TARGET_SHA)
    assert "".join(text((i,R[i][1],*lit[i])) for i in EXCLUDED).encode()==pin(exclude_file,EXCLUDED_SHA)
    assert tuple(map(sum,zip(*(sym[i] for i in ids))))==TOTALS
    assert max(sym[i][3] for i in ids)==1654 and all(sym[i][0]>0 and sym[i][3]>0 for i in ids)
    out.mkdir(exist_ok=False)
    print("legacy-63 inputs sourced from historical numeric counts only; no old verdict folds")
    print("input SHA",CORE_SHA,ROWS_SHA,SYMBOLIC_SHA,WITNESS_SHA,TARGET_SHA,EXCLUDED_SHA)
    for i in EXCLUDED:print("excluded",i,R[i][1],*lit[i],"prior-witness-read-only")
    budgets=[]
    for k,(a,b) in enumerate(CUTS):
        group=ids[a:b]
        g=sorted({R[i][2] for i in group})
        cbytes=b"".join(cores[j] for j in g)
        x=[(*R[i],*sym[i][1:]) for i in group]
        rows="".join("legacy "+text(r) for r in x).encode()
        (out/f"literal-{k}-input.txt").write_bytes(rows)
        (out/f"literal-{k}-cores.txt").write_bytes(cbytes)
        counts=[len(x),sum(r[5]>0 for r in x),*map(sum,zip(*(r[5:] for r in x))),sum(r[-1]>0 for r in x),
                max(r[-1] for r in x),max(r[5] for r in x),len(g)]
        d=fnv(OFFSET,(v for r in x for v in r))
        assert counts[0]==21 and counts[1]==21 and counts[2]<=148372 and counts[5]<=6306 and counts[7]<=1654
        budgets.append((k,a,b,*counts,d))
        print("block",k,a,b,*counts,f"{d:x}",sha(rows),sha(cbytes))
        for r in x:print("historical-numeric",*r)
    print("global 63 rows 63 active 63 direct-active vertex-types post old pure direct",*TOTALS)
    fields=[f"constexpr array<int,{len(ids)}> allowedRows{{"+",".join(map(str,ids))+"};\n",
            "constexpr array<Budget,3> exactBlocks{{\n"]
    for z in budgets:
        fields.append(" {"+",".join(map(str,z[:-1]))+f",0x{z[-1]:x}ULL"+ "},\n")
    fields.append("}};\n")
    h="".join(fields).encode()
    (out/"legacy63-budget.hpp").write_bytes(h)
    print("generated header SHA",sha(h))
if __name__=="__main__":
    assert __debug__ and len(sys.argv)==8,"usage: freezer CORES NOSQUARE_ROWS SYMBOLIC_LOG LITERAL_LOG LEGACY63 LEGACY6 FRESH_INPUTS"
    main(*map(Path,sys.argv[1:]))
