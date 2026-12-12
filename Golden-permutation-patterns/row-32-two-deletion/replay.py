#!/usr/bin/env python3
"""Row-32 exact insertion-edge classification and bounded two-deletion proof."""
from argparse import ArgumentParser
from collections import Counter
from itertools import combinations
from pathlib import Path
from shutil import which
from subprocess import check_call,check_output
from tempfile import TemporaryDirectory
from parent import N, PARENT, SCORE, PROFILE, PAIRS, candidate, breadth, circular_deletion_pattern

HERE=Path(__file__).resolve().parent
CHALLENGER=3_253_746_652
LINEAR_K=18
CIRCULAR_K=20
LINEAR_PREFIX=2_955_482_761
CIRCULAR_PREFIX=3_177_972_782
LINEAR_LOWER=3_093_121_654
CIRCULAR_LOWER=3_222_071_855
LINEAR_UPPER=3_046_938_228
CIRCULAR_UPPER=3_209_392_657

def cycle(x):
    x=tuple(x)
    j=x.index(min(x))
    return x[j:]+x[:j]

def edges(b):
    s=[v for v in PARENT if v<=N-1 and v!=b]
    d=[v-2 for v in PARENT if v>=3 and v!=b+2]
    assert cycle(v for v in s if v!=N-1)==cycle(d)
    j=s.index(N-1)
    gap=(s[j-1],s[(j+1)%len(s)])
    actual=set()
    for e in range(N):
        t=[v-2 for v in candidate(0,e) if v>=3 and v!=b+2]
        j=t.index(N-1)
        if (t[j-1],t[(j+1)%len(t)])==gap:actual.add(e)
    return actual,tuple(v+2 for v in gap)

def geometry():
    cands={(c,g):candidate(c,g) for c in range(N) for g in range(N+1)}
    assert N==31 and len(cands)==len(set(cands.values()))==992
    circle_addr={}
    for e in range(N):
        q=candidate(0,e)
        for h in range(N+1):
            z=q[h:]+q[:h]
            assert z not in circle_addr
            circle_addr[z]=e
    assert circle_addr.keys()==set(cands.values())
    assert all(circle_addr[q]==(c+g)%N for (c,g),q in cands.items())
    assert Counter(circle_addr.values())==dict.fromkeys(range(N),N+1)
    for b,(A,B) in zip((3,16),PAIRS):
        literal={e for e in range(N) if circular_deletion_pattern(candidate(0,e),A)
                   ==circular_deletion_pattern(candidate(0,e),B)}
        assert literal=={12} and edges(b)==({12},(19,11))
    assert breadth(candidate(0,12),True)==7
    lin=set();circ=set()
    for (c,g),q in cands.items():
        if breadth(q)<4:lin.add((c,g))
        if breadth(q,True)<4:circ.add((c,g))
        literal={tuple(v-(a<v)-(b<v) for v in q if v!=a and v!=b)
                 for a,b in combinations(range(1,N+2),2)}
        assert (len(literal)==496)==((c,g) not in lin)
    assert len(lin)==184 and len(circ)==192 and lin<=circ
    print("992 addresses independently mapped and literal two-deletions checked; 184+8 failure split")
    print("only edge 12 (19|11) preserves either tracked equality",flush=True)
    return lin,circ-lin

def challenger():
    data=(HERE/"challenger-0-12.txt").read_text()
    a,b=data.split("|")
    h=tuple(map(int,b.split()))
    assert a.strip()==f"cut=0 gap=12 exact=1 lower={CHALLENGER}"
    assert len(h)==N+1 and sum(h)==CHALLENGER and h[-3]==496
    # P_0=1 for the empty core and P_{32}=0 in a 31-letter parent.
    P=(1,)+PROFILE+(0,)
    for d,p,s,t in ((LINEAR_K,LINEAR_PREFIX,LINEAR_LOWER,LINEAR_UPPER),
                    (CIRCULAR_K,CIRCULAR_PREFIX,CIRCULAR_LOWER,CIRCULAR_UPPER)):
        assert p==SCORE+sum(h[j]-P[j+1] for j in range(d+1))
        assert s==p+sum(max(P[j]-P[j+1],0) for j in range(d+1,N+1))
        assert s>t
    return data,h

def main():
    if not __debug__:raise RuntimeError("Run this verifier without Python optimization")
    ap=ArgumentParser()
    ap.add_argument("mode",nargs="?",choices=("static","linear-prefix","prefix","exact"),default="static")
    ap.add_argument("--scratch",type=Path,default=HERE.parent,
                    help="parent directory on a disk-backed filesystem with at least 2.6 GB free")
    ap.add_argument("--timeout",type=int,default=420,help="wall-clock seconds for the single scorer")
    cfg=ap.parse_args()
    lin,extra=geometry()
    data,h=challenger()
    cc=which("g++") or which("clang++")
    if not cc:raise RuntimeError("C++20 compiler required")
    with TemporaryDirectory() as d:
        build=Path(d)
        def compile(name,src):
            check_call([cc,"-O3","-march=native","-std=c++20","-o",str(build/name),str(HERE/src)])
        compile("static","static-shadow.cpp")
        for option,name,expected,worst in (([],"linear",lin,LINEAR_UPPER),
                 (["circular-extra"],"circular-extra",extra,CIRCULAR_UPPER)):
            got=check_output([str(build/"static"),*option],text=True)
            assert got==(HERE/f"{name}-static.txt").read_text()
            rows=[tuple(map(int,line.split())) for line in got.splitlines()]
            assert len(rows)==len(expected) and {(c,g) for c,g,*r in rows}==expected
            assert all(b==breadth(candidate(c,g),bool(option)) and
                       0<=d<=2**N and u==SCORE+2**N-d for c,g,b,_events,d,u in rows)
            assert max(row[-1] for row in rows)==worst
        print("Static bounds reproduced:",LINEAR_UPPER,CIRCULAR_UPPER,flush=True)
        if cfg.mode=="static":
            print("Stored challenger profile arithmetic only; use prefix or exact for recomputation.")
            return
        depth=LINEAR_K if cfg.mode=="linear-prefix" else CIRCULAR_K if cfg.mode=="prefix" else N
        low=LINEAR_PREFIX if cfg.mode=="linear-prefix" else CIRCULAR_PREFIX
        compile("challenger","challenger.cpp")
        with TemporaryDirectory(dir=cfg.scratch) as temp:
            got=check_output([str(build/"challenger"),"12",str(depth),temp],
                             text=True,timeout=cfg.timeout)
        if cfg.mode=="exact":
            assert got==data
        else:
            a,b=got.split("|")
            assert a.strip()==f"cut=0 gap=12 exact=0 lower={low}"
            assert tuple(map(int,b.split()))==h[:depth+1]
        print("Winner-independent row-32 theorem: T(32,30)=496.")
        if cfg.mode!="linear-prefix":
            print("Every maximizing row-32 circle has circular breadth at least four.")

if __name__=="__main__":
    main()
