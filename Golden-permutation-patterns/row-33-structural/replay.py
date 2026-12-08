#!/usr/bin/env python3
"""Replay the row-33 bounded two-deletion certificate."""
from argparse import ArgumentParser
from pathlib import Path
from shutil import which
from subprocess import check_call,check_output
from tempfile import TemporaryDirectory
from geometry import geometry
from parent import N,PROFILE,SCORE,breadth,candidate

HERE=Path(__file__).resolve().parent
GAP=20
UPPER_LINEAR=6_273_222_620
UPPER_EXTRA=6_544_200_435
UPPER_FOUR=6_555_685_052
BUDGET=2_200_000

def get(name):return (HERE/name).read_text()

def data():
    prefix=get('challenger-prefix.txt')
    a,b=prefix.split('|')
    vals=tuple(map(int,b.split()))
    P=(1,)+PROFILE+(0,)
    assert len(P)==34 and len(vals)==23
    increments=tuple(v-P[j+1] for j,v in enumerate(vals))
    assert min(increments)>=0
    exact_prefix=SCORE+sum(increments)
    assert a.strip()==f'cut=0 gap={GAP} exact=0 lower={exact_prefix}'
    return vals,increments,exact_prefix,prefix

def lower(d,inc):
    P=(1,)+PROFILE+(0,)
    assert 0<=d<len(inc)
    prefix=SCORE+sum(inc[:d+1])
    lower=prefix+sum(max(P[j]-P[j+1],0) for j in range(d+1,N+1))
    return prefix,lower

def compile_cxx(target,source,build):
    compiler=which('g++') or which('clang++')
    if not compiler:raise RuntimeError('A C++20 compiler is required')
    exe=build/target
    check_call([compiler,'-O3','-march=native','-std=c++20','-o',str(exe),str(HERE/source)])
    return str(exe)

def check_static(build,lin,extra):
    exe=compile_cxx('static','static-shadow.cpp',build)
    for opt,name,expected,target in (([],'linear',lin,UPPER_LINEAR),
        (['circular-extra'],'circular-extra',extra,UPPER_EXTRA)):
        result=check_output([exe,*opt],text=True,timeout=90)
        assert result==get(f'{name}-static.txt')
        rows=[tuple(map(int,line.split())) for line in result.splitlines()]
        assert len(rows)==len(expected) and {(c,g) for c,g,*_ in rows}==expected
        for c,g,b,count,removed,upper in rows:
            assert b==breadth(candidate(c,g),bool(opt))
            assert 0<=removed<=1<<N and upper==SCORE+(1<<N)-removed
        assert max(row[-1] for row in rows)==target
    print(f'Static bounds replayed: linear {UPPER_LINEAR:,}, extra {UPPER_EXTRA:,}.',flush=True)
    four={(c,g) for c in range(N) for g in range(N+1) if breadth(candidate(c,g),True)==4}
    assert len(four)==198 and not four&(lin|extra)
    exe=compile_cxx('wide-static','static-range.cpp',build)
    text=' '.join([str(SCORE)]*N)+'\n'+''.join(f'{c} {g}\n' for c,g in sorted(four))
    result=check_output([exe,'32',str(BUDGET)],input=text,text=True,timeout=90)
    assert result==get('breadth4-static.txt')
    rows=[tuple(map(int,line.split())) for line in result.splitlines()]
    assert len(rows)==198 and {(c,g) for c,g,*_ in rows}==four
    for c,g,e,b,avail,used,removed,u in rows:
        assert e==(c+g)%N and b==4 and 0<=used<=avail and 0<=removed<=1<<N
        assert u==SCORE+(1<<N)-removed
    assert max(row[-1] for row in rows)==UPPER_FOUR
    literal=compile_cxx('literal-three','literal-three.cpp',build)
    assert check_output([literal],text=True,timeout=60)==(
        '660 candidate seams of circular breadth at least 5: all 5456 linear three-deletion patterns distinct.\n')
    print(f'Breadth-four bounds replayed (max {UPPER_FOUR:,}); literal three-deletion checks on 660 other seams passed.',flush=True)

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Run without Python optimization')
    ap=ArgumentParser()
    ap.add_argument('mode',nargs='?',choices=('geometry','static','prefix'),default='static')
    ap.add_argument('--scratch',type=Path,default=HERE.parent)
    ap.add_argument('--timeout',type=int,default=540)
    cfg=ap.parse_args()
    lin,extra=geometry()
    if cfg.mode=='geometry':raise SystemExit
    vals,inc,last,archive=data()
    with TemporaryDirectory() as build:
        check_static(Path(build),lin,extra)
        lin_depth=next(d for d in range(len(inc)) if lower(d,inc)[1]>UPPER_LINEAR)
        circ_depth=next(d for d in range(len(inc)) if lower(d,inc)[1]>UPPER_EXTRA)
        three_depth=next(d for d in range(len(inc)) if lower(d,inc)[1]>UPPER_FOUR)
        assert (lin_depth,circ_depth,three_depth)==(19,22,22)
        assert lower(22,inc)==(6_530_930_229,6_558_943_708)
        for text,d in (('linear two-deletion',lin_depth),('circular two-deletion',circ_depth),('circular three-deletion',three_depth)):
            p,l=lower(d,inc)
            print(f'{text}: old depth {d}, exact prefix lower {p:,}, with tail {l:,}.',flush=True)
        if cfg.mode=='prefix':
            exe=compile_cxx('challenger','challenger.cpp',Path(build))
            with TemporaryDirectory(dir=cfg.scratch) as scratch:
                raw=check_output([exe,str(GAP),str(len(vals)-1),scratch],text=True,timeout=cfg.timeout)
            assert raw==archive
            print('Memory-bounded challenger prefix exactly reproduced.',flush=True)
        else:
            print('The prefix here is an archived numerical input; use prefix to regenerate it.',flush=True)
        print('Every maximizing circle has circular breadth at least 5.')
        print('Every seam of every maximizing circle has all 528 two-deletion and 5456 three-deletion patterns.')
