#!/usr/bin/env python3
"""Replay the eight additional row-30 circular-breadth exclusions."""
from pathlib import Path
from shutil import which
from subprocess import check_call,check_output
from sys import executable
from tempfile import TemporaryDirectory
from translation import N,perm
from candidates import breadth
HERE=Path(__file__).resolve().parent
TARGET=774_645_161
WANTED={(10,29),(11,28),(11,29),(12,0),(12,1),(13,0),(22,29),(23,0)}

def run():
    if not __debug__:
        raise RuntimeError("Run the verifier without Python optimization")
    circular_bad={(c,g) for c in range(N) for g in range(N+1)
                  if breadth(perm(c,g),True)<4}
    linear_bad={(c,g) for c in range(N) for g in range(N+1)
                if breadth(perm(c,g))<4}
    assert len(circular_bad)==180 and len(linear_bad)==172
    assert circular_bad-linear_bad==WANTED
    i=check_output([executable,"-B",str(HERE/"circular-extra.py")],text=True)
    assert {tuple(map(int,line.split()[:2])) for line in i.splitlines()}==WANTED
    compiler=which("g++") or which("clang++")
    if not compiler:
        raise RuntimeError("C++20 compiler missing")
    with TemporaryDirectory() as tmp:
        d=Path(tmp)
        frozen=HERE.parent/"row-30-two-deletion"
        for name,source in (("score",HERE/"score_compact.cpp"),("batch",HERE/"batch.cpp"),
                            ("split",HERE/"split.cpp")):
            check_call([compiler,"-O3","-march=native","-std=c++20","-o",str(d/name),str(source)])
        expected=(HERE/"challenger-0-18.txt").read_text()
        actual=check_output([str(d/"score"),"0","18"],text=True)
        assert actual==expected
        a,b=actual.split("|")
        assert tuple(map(int,a.split()))==(0,18,TARGET)
        assert sum(map(int,b.split()))==TARGET
        printed=(HERE/"circular-exclusions.txt").read_text()
        for name in ("batch","split"):
            got="".join(check_output([str(d/name),str(c),str(TARGET),"16"],input=i,text=True)
                        for c in sorted({c for c,g in WANTED}))
            assert got==printed
            print(name,"agreed on all eight upper bounds",flush=True)
    parsed=[tuple(map(int,line.split())) for line in printed.splitlines()]
    assert len(parsed)==8 and {(c,g) for c,g,*r in parsed}==WANTED
    assert all(k<=14 and upper<TARGET for c,g,k,upper,*r in parsed)
    assert max(r[3] for r in parsed)==767_512_528
    print("row-30 maximizing circle has circular breadth at least four")

if __name__=="__main__":
    run()
