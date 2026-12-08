#!/usr/bin/env python3
"""Replay row-30 two-deletion proof; requires Python 3 and a C++20 compiler."""
from collections import Counter
from itertools import combinations
from pathlib import Path
from shutil import which
from subprocess import check_call, check_output
from sys import executable
from tempfile import TemporaryDirectory
from candidates import N, breadth, perm
from shadow import small_audit

HERE=Path(__file__).resolve().parent
TARGET=762_762_753
TARGET_PROFILE=(1,2,6,24,120,720,5040,40270,344276,2442312,11113015,32213569,
                65190191,100187283,123805087,127280618,110999415,82999820,
                53493279,29751668,14248583,5844340,2034951,593727,142505,
                27405,4060,435,30,1)

def literal_two_deletions(q):
    n=len(q)
    pats=set()
    for a,b in combinations(range(1,n+1),2):
        pats.add(tuple(x-(a<x)-(b<x) for x in q if x!=a and x!=b))
    return len(pats)

def run():
    if not __debug__:
        raise RuntimeError("Run this verifier without Python optimization")
    p=[(c,g,perm(c,g)) for c in range(N) for g in range(N+1)]
    assert len(p)==len({q for c,g,q in p})==870
    bad={(c,g) for c,g,q in p if breadth(q)<4}
    assert len(bad)==172 and breadth(perm(0,0))==6
    # Independent literal check of the linear breadth classification at n=30.
    for c,g,q in p:
        assert (literal_two_deletions(q)==435)==((c,g) not in bad)
    print("literal two-deletion classifications",len(p))
    small_audit()
    compiler=which("g++") or which("clang++")
    if not compiler:
        raise RuntimeError("A C++20 compiler (g++ or clang++) is required")
    with TemporaryDirectory() as d:
        d=Path(d)
        for name in ("score","certify_bad"):
            check_call([compiler,"-O3","-std=c++20","-o",str(d/name),
                        str(HERE/(name+".cpp"))])
            check_call([str(d/name),"audit"])
        scored=check_output([str(d/"score"),"0","0"],text=True)
        head,sep,counts=scored.partition("|")
        assert sep and tuple(map(int,head.split()))==(0,0,TARGET)
        assert tuple(map(int,counts.split()))==TARGET_PROFILE
        assert sum(TARGET_PROFILE)==TARGET
        print("verified challenger score",TARGET,flush=True)
        inp=check_output([executable,"-B",str(HERE/"bad-input.py")],text=True)
        inputs={}
        for row in inp.splitlines():
            c,g,s,*cap=map(int,row.split())
            assert (c,g) not in inputs and len(cap)==30
            inputs[c,g]=(s,cap)
        assert inputs.keys()==bad
        new=check_output([str(d/"certify_bad"),str(TARGET),"12"],input=inp,text=True)
    assert new==(HERE/"exclusions.txt").read_text()
    seen=set()
    layers=Counter()
    worst=0
    for row in new.splitlines():
        c,g,k,u,partial,tail,retired=map(int,row.split())
        assert (c,g) in bad and (c,g) not in seen
        assert -1<=k<=10 and retired==1 and u<TARGET
        s,cap=inputs[c,g]
        assert tail==sum(cap[k+1:]) and u==s+partial+tail
        seen.add((c,g))
        layers[k]+=1
        worst=max(worst,u)
    assert seen==bad and worst==762_757_381
    assert layers=={-1:84,6:4,7:4,8:12,9:28,10:40}
    print("all bad candidates excluded",len(seen),"by last layer",dict(sorted(layers.items())))
    print("largest admissible upper bound",worst,"strict margin",TARGET-worst)
    print("winner-independent row 30 theorem: T(30,28)=435")

if __name__=="__main__":
    run()
