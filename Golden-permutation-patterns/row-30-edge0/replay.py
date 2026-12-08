#!/usr/bin/env python3
"""Replay exact edge-0 rotation optimum and exact fixed cut-25 optimum."""
from pathlib import Path
from shutil import which
from subprocess import check_call,check_output
from sys import executable,argv
from tempfile import TemporaryDirectory
from translation import N,perm
from candidates import pat
HERE=Path(__file__).resolve().parent
WIN=781_538_861
SECOND=781_190_123

def scores(d):
    rows={}
    for c,g,t in ((25,4,WIN),(18,11,SECOND)):
        a=check_output([str(d/"score"),str(c),str(g)],text=True)
        assert a==(HERE/f"score-{c}-{g}.txt").read_text()
        head,v=a.split("|")
        assert tuple(map(int,head.split()))==(c,g,t)
        profile=tuple(map(int,v.split()))
        assert len(profile)==30 and sum(profile)==t
        rows[c,g]=profile
    return rows

def edge(d, profiles):
    check_call([str(d/"cyclic"),"audit"])
    a=check_output([str(d/"cyclic"),"0","774645161","18"],text=True)
    assert a==(HERE/"edge-0-cyclic.txt").read_text()
    prefix={}; cyc=q=perm(0,0)
    for line in a.splitlines():
        head,tail=line.split("|")
        i,v,k,s,r,u=map(int,head.split())
        assert i not in prefix and cyc[i]==v and k==18 and s+r==u
        prefix[i]=tuple(map(int,tail.split()))
        assert len(prefix[i])==k and sum(prefix[i])==s
    assert prefix.keys()==set(range(30))
    assert prefix[26]==profiles[25,4][:18] and prefix[19]==profiles[18,11][:18]
    a=check_output([executable,"-B",str(HERE/"whole-shadow.py"),"0","6"],text=True)
    assert a==(HERE/"edge-0-shadowed.txt").read_text()
    residual=[]
    seen=set()
    for line in a.splitlines():
        i,v,k,s,r,u,loss,upper,events=map(int,line.split())
        assert i not in seen and cyc[i]==v and u==s+r and upper==u-loss
        seen.add(i)
        if i not in {26,19}: residual.append(upper)
    assert seen==set(range(30))
    assert max(residual)==780_323_377<SECOND<WIN
    persistent=[e for e in range(N)
                if all(pat(perm(0,e),a)==pat(perm(0,e),b)
                       for a,b in (((1,2,5),(3,29,30)),
                                   ((1,2,18),(16,29,30))))]
    assert persistent==[0]
    print("edge-0 optimum",WIN,"runner-up",SECOND,
          "largest upper bound on other 28 seams",max(residual))

def cut(d):
    i=check_output([executable,"-B",str(HERE/"all-input.py"),"--cuts","25"],text=True)
    assert {tuple(map(int,line.split()[:2])) for line in i.splitlines()}=={(25,g) for g in range(30)}
    a=check_output([str(d/"split"),"25","774645161","17"],input=i,text=True)
    assert a==(HERE/"cut-25-bounds.txt").read_text()
    records=[tuple(map(int,line.split())) for line in a.splitlines()]
    assert len(records)==30 and {(c,g) for c,g,*r in records}=={(25,g) for g in range(30)}
    ub=max(upper for c,g,k,upper,*r in records if g!=4)
    assert ub==780_357_380<WIN
    print("cut-25 optimum",WIN,"largest other-slot upper bound",ub)

def run():
    if not __debug__:
        raise RuntimeError("Run without Python optimization")
    mode=argv[1] if len(argv)>1 else "all"
    if mode not in {"all","edge","cut"}:
        raise SystemExit("usage: replay.py [all|edge|cut]")
    compiler=which("g++") or which("clang++")
    if not compiler:
        raise RuntimeError("C++20 compiler missing")
    with TemporaryDirectory() as tmp:
        d=Path(tmp)
        frozen=HERE.parent/"row-30-two-deletion"
        files=[("score",HERE.parent/"row-30-circular"/"score_compact.cpp")]
        if mode in {"all","edge"}: files.append(("cyclic",HERE/"cyclic.cpp"))
        if mode in {"all","cut"}: files.append(("split",HERE/"split.cpp"))
        for name,src in files:
            check_call([compiler,"-O3","-march=native","-std=c++20","-o",str(d/name),str(src)])
        prof=scores(d)
        print("two exact full profiles verified",flush=True)
        if mode in {"all","edge"}: edge(d,prof)
        if mode in {"all","cut"}: cut(d)

if __name__=="__main__":run()
