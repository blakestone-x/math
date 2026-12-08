#!/usr/bin/env python3
"""Portable row-31 certificate; default rechecks all geometry/static bounds."""
from argparse import ArgumentParser
from collections import Counter
from itertools import combinations
from pathlib import Path
from shutil import which
from subprocess import check_call,check_output
from tempfile import TemporaryDirectory
from parent import N,PARENT,PROFILE,SCORE,PAIRS,breadth,candidate,circular_deletion_pattern

HERE=Path(__file__).resolve().parent
TARGET=1_594_754_276
LINEAR_PREFIX=1_488_159_906
CIRCULAR_PREFIX=1_586_103_883
LINEAR_DEPTH=18
CIRCULAR_DEPTH=21
BAD_MAX=1_482_680_309
CIRCULAR_MAX=1_583_270_197

def cycle(x):
    x=tuple(x)
    i=x.index(min(x))
    return x[i:]+x[:i]

def structural_edges(b):
    # n(new) = 31. The translated old overlap has labels 1..28.
    src=[x for x in PARENT if 1<=x<=29 and x!=b]
    dst=[x-2 for x in PARENT if 3<=x<=30 and x!=b+2]
    assert cycle(v for v in src if v!=29)==cycle(dst)
    z=src.index(29)
    wants=(src[z-1],src[(z+1)%len(src)])
    actual=set()
    for e in range(N):
        q=[x-2 for x in candidate(0,e) if x>=3 and x!=b+2]
        z=q.index(29)
        if (q[z-1],q[(z+1)%len(q)])==wants:
            actual.add(e)
    return actual,tuple(x+2 for x in wants)

def exact_two_deletions(q):
    return len({tuple(x-(a<x)-(b<x) for x in q if x!=a and x!=b)
                for a,b in combinations(range(1,len(q)+1),2)})

def ledger():
    for b,(a,d),w,nbr in zip((3,16),PAIRS,({23},{22,23}),((18,10),(5,10))):
        assert structural_edges(b)==(w,nbr)
        direct={e for e in range(N)
            if circular_deletion_pattern(candidate(0,e),a)==circular_deletion_pattern(candidate(0,e),d)}
        assert direct==w
    cand={(c,g):candidate(c,g) for c in range(N) for g in range(N+1)}
    assert len(cand)==len(set(cand.values()))==930
    assert Counter((c+g)%N for c,g in cand)=={e:N+1 for e in range(N)}
    by_edge={}
    for e in range(N):
        circle=candidate(0,e)
        for h in range(N+1):
            w=circle[h:]+circle[:h]
            assert w not in by_edge
            by_edge[w]=(e,h)
    assert len(by_edge)==930 and by_edge.keys()==set(cand.values())
    assert all(by_edge[q][0]==(c+g)%N for (c,g),q in cand.items())
    lin=set();circ=set()
    for (c,g),q in cand.items():
        if breadth(q)<4:
            lin.add((c,g))
        if breadth(q,True)<4:
            circ.add((c,g))
        assert (exact_two_deletions(q)==465)==((c,g) not in lin)
    assert len(lin)==178 and len(circ)==186 and lin<=circ
    assert breadth(cand[0,23],True)==6
    print("930 literal two-deletion classifications; 178 linear failures and eight extra circular failures",flush=True)
    print("only edge 23 preserves both tracked circular equalities",flush=True)
    return lin,circ

def archived_challenger():
    s=(HERE/"challenger-0-23.txt").read_text()
    a,b=s.split("|")
    assert a.strip()==f"cut=0 gap=23 exact=1 lower={TARGET}"
    h=tuple(map(int,b.split()))
    assert len(h)==31 and sum(h)==TARGET and h[-3]==465
    linear=SCORE+sum(h[j]-PROFILE[j] for j in range(LINEAR_DEPTH+1))
    circular=SCORE+sum(h[j]-PROFILE[j] for j in range(CIRCULAR_DEPTH+1))
    assert linear==LINEAR_PREFIX>BAD_MAX
    assert circular==CIRCULAR_PREFIX>CIRCULAR_MAX>BAD_MAX
    return s,h

def main():
    if not __debug__:
        raise RuntimeError("Run without Python optimization")
    ap=ArgumentParser()
    ap.add_argument("mode",nargs="?",choices=("static","linear-prefix","prefix","exact"),default="static")
    ap.add_argument("--stream",action="store_true",help="use temporary files for parent ID arrays")
    cfg=ap.parse_args()
    lin,circ=ledger()
    s,h=archived_challenger()
    compiler=which("g++") or which("clang++")
    if not compiler: raise RuntimeError("C++20 compiler required")
    with TemporaryDirectory() as tmp:
        d=Path(tmp)
        def cc(b,fn):
            check_call([compiler,"-O3","-std=c++20","-march=native","-o",str(d/b),str(HERE/fn)])
        cc("shadow","static-shadow.cpp")
        for mode,kind,wanted in ([], "linear",lin),(["circular-extra"],"circular-extra",circ-lin):
            printed=check_output([str(d/"shadow"),*mode],text=True)
            assert printed==(HERE/f"{kind}-static.txt").read_text()
            rows=[tuple(map(int,line.split())) for line in printed.splitlines()]
            assert len(rows)==len(wanted) and {(c,g) for c,g,*_ in rows}==wanted
            assert all(k==breadth(candidate(c,g),bool(mode)) and
                       0<=bad<=(1<<N) and u==SCORE+(1<<N)-bad
                       for c,g,k,_events,bad,u in rows)
            assert max(x[-1] for x in rows)==(CIRCULAR_MAX if mode else BAD_MAX)
        print("Both static shadow bounds replayed. Worst linear upper:",BAD_MAX,
              "worst extra circular upper:",CIRCULAR_MAX,flush=True)
        if cfg.mode=="static":
            print("Stored challenger profile checked, NOT recomputed (use prefix or exact).")
            return
        cc("challenge","challenger-stream.cpp" if cfg.stream else "challenger.cpp")
        cmd=[str(d/"challenge"),"23"]
        if cfg.mode!="exact":
            depth,lower=(CIRCULAR_DEPTH,CIRCULAR_PREFIX) if cfg.mode=="prefix" else (LINEAR_DEPTH,LINEAR_PREFIX)
            cmd.append(str(depth))
        got=check_output(cmd,text=True)
        if cfg.mode=="exact":
            assert got==s
        else:
            aa,bb=got.split("|")
            assert aa.strip()==f"cut=0 gap=23 exact=0 lower={lower}"
            assert tuple(map(int,bb.split()))==h[:depth+1]
        print("Winner-independent row-31 two-deletion theorem: T(31,29)=465",flush=True)
        if cfg.mode!="linear-prefix":
            print("Every maximizing row-31 circle has circular breadth at least four",flush=True)

if __name__=="__main__":
    main()
