#!/usr/bin/env python3
"""Replay the exact maximizing insertion at fixed parent cut 0."""
from pathlib import Path
from shutil import which
from subprocess import check_call,check_output
from sys import executable
from tempfile import TemporaryDirectory
HERE=Path(__file__).resolve().parent
TARGET=774_645_161

def run():
    if not __debug__:
        raise RuntimeError("Run the verifier without Python optimization")
    compiler=which("g++") or which("clang++")
    if not compiler:
        raise RuntimeError("C++20 compiler missing")
    i=check_output([executable,"-B",str(HERE/"all-input.py"),"--cuts","0"],text=True)
    assert {tuple(map(int,line.split()[:2])) for line in i.splitlines()}=={(0,g) for g in range(30)}
    with TemporaryDirectory() as tmp:
        d=Path(tmp)
        frozen=HERE.parent/"row-30-two-deletion"
        for name,source in (("score",HERE/"score_compact.cpp"),("split",HERE/"split.cpp")):
            check_call([compiler,"-O3","-march=native","-std=c++20","-o",str(d/name),str(source)])
        scored=check_output([str(d/"score"),"0","18"],text=True)
        assert scored==(HERE/"challenger-0-18.txt").read_text()
        a,b=scored.split("|")
        assert tuple(map(int,a.split()))==(0,18,TARGET)
        assert sum(map(int,b.split()))==TARGET
        got=check_output([str(d/"split"),"0",str(TARGET),"16"],input=i,text=True)
    assert got==(HERE/"cut-0-bounds.txt").read_text()
    parsed=[tuple(map(int,line.split())) for line in got.splitlines()]
    assert len(parsed)==30 and {(c,g) for c,g,*r in parsed}=={(0,g) for g in range(30)}
    residual=[(c,g) for c,g,k,upper,*r in parsed if upper>=TARGET]
    assert residual==[(0,18)]
    assert max(u for c,g,k,u,*r in parsed if g!=18)==774_038_793
    print("row 30, fixed parent cut 0: unique winning slot 18, score",TARGET)

if __name__=="__main__":
    run()
