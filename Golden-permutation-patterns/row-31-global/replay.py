#!/usr/bin/env python3
"""Row-31 global bounded certificate and reproducible replayer."""
from argparse import ArgumentParser
from collections import Counter
from pathlib import Path
from shutil import which
from subprocess import check_call,check_output
from sys import executable
from tempfile import TemporaryDirectory

HERE=Path(__file__).resolve().parent
from parent_caps_lib import parents,N,word
WIN=1_594_754_276
EXACT={(0,23):WIN,(12,11):1_592_061_157}
PRUNE13={(13,10):1_592_022_119,(19,4):1_593_042_839}
STAT_MAX=2_200_000

def get(name):
    return HERE.joinpath(name).read_text()

def ints(text):
    return [tuple(map(int,row.split())) for row in text.splitlines()]

def profile(c,g):
    txt=get(f"challenger-{c}-{g}.txt")
    a,b=txt.split("|")
    h=tuple(map(int,b.split()))
    assert a.strip()==f"cut={c} gap={g} exact=1 lower={EXACT[c,g]}"
    assert len(h)==N+1 and sum(h)==EXACT[c,g]
    return txt

def ledger():
    candidates={(c,g):word(c,g) for c in range(N) for g in range(N+1)}
    assert N==30 and len(candidates)==len(set(candidates.values()))==930
    # Cross-check via a separate enumeration of the seams of every child circle.
    edge={}
    for e in range(N):
        x=word(0,e)
        for s in range(N+1):
            y=x[s:]+x[:s]
            assert y not in edge
            edge[y]=e
    assert edge.keys()==set(candidates.values())
    assert all(edge[x]==(c+g)%N for (c,g),x in candidates.items())
    ps=parents()
    stat={}
    for c,g,e,b,n,t,d,u in ints(get("static-bounds.txt")):
        assert (c,g) in candidates and (c,g) not in stat and e==(c+g)%N
        assert 0<=d<=2**N and 0<=t<=n and u==ps[c]+2**N-d
        stat[c,g]=u
    assert stat.keys()==candidates.keys()
    alive={pair for pair,u in stat.items() if u>=WIN}
    assert len(alive)==27 and {edge[candidates[x]] for x in alive}=={12,13,22,23,24}
    caps={}
    for c,g,s,*h in ints(get("tail-input.txt")):
        assert (c,g) in alive and (c,g) not in caps and s==ps[c] and len(h)==N+1
        assert sum(h)+s==stat[c,g]
        caps[c,g]=tuple(h)
    assert caps.keys()==alive
    u12={}
    for c,g,k,u,exact,tail,flag in ints(get("depth12-bounds.txt")):
        p=(c,g)
        assert p in alive and p not in u12 and -1<=k<=12 and flag==0
        assert sum(caps[p][k+1:])==tail and u==ps[c]+exact+tail
        assert 0<=exact<=sum(caps[p][:k+1]) and (k==12 or u<WIN)
        u12[p]=u
    assert u12.keys()==alive
    rem={p for p,u in u12.items() if u>=WIN}
    assert rem==EXACT.keys()|PRUNE13.keys()
    assert all(edge[candidates[p]]==23 for p in rem)
    u13={}
    for c,g,k,u,exact,tail,flag in ints(get("depth13-bounds.txt")):
        p=(c,g)
        assert p in PRUNE13 and p not in u13 and k==13 and flag==0
        assert sum(caps[p][14:])==tail and u==ps[c]+exact+tail
        assert 0<=exact<=sum(caps[p][:14]) and u==PRUNE13[p]<WIN
        u13[p]=u
    assert u13==PRUNE13
    final=stat|u12|u13|EXACT
    assert [(k,u) for k,u in final.items() if u>=WIN]==[((0,23),WIN)]
    v,p=max((u,k) for k,u in final.items() if k!=(0,23))
    assert v==1_594_746_008 and p==(23,19)
    for pair in EXACT:profile(*pair)
    print("930 candidates: 903 static exclusions, 27 bounded to old depth <=12,"
          " two more at old depth 13, two exact profiles")
    print(f"unique global winner: cut 0 slot 23, {WIN:,};"
          f" maximum valid bound on another candidate {v:,}, margin >= {WIN-v:,}",flush=True)
    return ps,alive

def replay(mode,ps,alive):
    compiler=which("g++") or which("clang++")
    if not compiler: raise RuntimeError("C++20 compiler missing")
    with TemporaryDirectory() as d:
        p=Path(d)
        def cc(out,src):
            check_call([compiler,"-O3","-march=native","-std=c++20","-o",str(p/out),str(HERE/src)])
        if mode in ("bounds","all"):
            cc("static","static-range.cpp")
            pin=" ".join(map(str,ps))+"\n"
            args=[str(p/"static"),"30",str(STAT_MAX)]
            assert check_output(args,input=pin,text=True)==get("static-bounds.txt")
            pin+="".join(f"{c} {g}\n" for c,g in sorted(alive))
            assert check_output(args+["layers"],input=pin,text=True)==get("tail-input.txt")
            print("all 930 static bounds and tail caps reproduced",flush=True)
            cc("partial","partial.cpp")
            tail=get("tail-input.txt")
            a="".join(check_output([str(p/"partial"),str(c),str(WIN),"12"],
                                    input=tail,text=True)
                      for c in sorted({c for c,g in alive}))
            assert a==get("depth12-bounds.txt")
            extra="".join(line+"\n" for line in tail.splitlines()
                          if tuple(map(int,line.split()[:2])) in PRUNE13)
            a="".join(check_output([str(p/"partial"),str(c),str(WIN),"13"],
                                    input=extra,text=True)
                      for c in sorted({c for c,g in PRUNE13}))
            assert a==get("depth13-bounds.txt")
            print("all 27 depth<=12 bounds and both depth13 bounds reproduced",flush=True)
        if mode in ("scores","all"):
            cc("exact","exact.cpp")
            for c,g in EXACT:
                assert check_output([str(p/"exact"),str(c),str(g)],text=True)==profile(c,g)
                print(f"exact score replayed: {c}/{g} = {EXACT[c,g]:,}",flush=True)

if __name__=="__main__":
    if not __debug__:raise RuntimeError("Run without Python optimization")
    ap=ArgumentParser()
    ap.add_argument("mode",nargs="?",choices=("ledger","bounds","scores","all"),default="ledger")
    mode=ap.parse_args().mode
    ps,alive=ledger()
    if mode!="ledger":replay(mode,ps,alive)
    else: print("Stored-ledger check only; use bounds or all to regenerate the inequalities.")
