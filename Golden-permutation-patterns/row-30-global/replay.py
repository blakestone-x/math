#!/usr/bin/env python3
"""Row-30 global certificate checker and exact replay."""
from argparse import ArgumentParser
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from itertools import combinations,permutations
from pathlib import Path
from math import comb
from shutil import which
from subprocess import check_call,check_output
from sys import executable
from tempfile import TemporaryDirectory
from translation import N,perm,tails,parent_score_table,cubes
from shadow import patterns

HERE=Path(__file__).resolve().parent
FROZEN=HERE.parent/"row-30-two-deletion"
WIN=781_538_861
# Passes begun before the strongest challenger was scored used a lower
# incumbent; their upper bounds are still valid against the final one.
LOW=774_645_161
LEGACY={0:(LOW,16),7:(LOW,17),18:(LOW,17),25:(LOW,17)}
EXACT={(25,4):WIN,(18,11):781_190_123}
SCORES="score-{}-{}.txt"

def config(c):
    return LEGACY.get(c,(WIN,17))

def translation_audit():
    pairs=0
    for n in range(2,7):
        for q in permutations(range(1,n+1)):
            caps,*_=tails(q,3)
            old=patterns(tuple(x for x in q if x!=n))
            child=patterns(q)
            for j,z in enumerate(caps):
                other=old[j+1] if j+1<len(old) else set()
                assert len(child[j+1]-other)<=z
                pairs+=1
    print("literal translation-plus-swap bound comparisons",pairs,flush=True)

def exact_from_file(c,g):
    s=(HERE/SCORES.format(c,g)).read_text()
    first,sep,second=s.partition("|")
    a,b,score=map(int,first.split())
    h=tuple(map(int,second.split()))
    assert sep and (a,b)==(c,g) and score==EXACT[c,g]
    assert len(h)==N+1 and sum(h)==score
    return s

def inspect():
    assert N==29
    universe={(c,g) for c in range(N) for g in range(N+1)}
    assert len(universe)==len({perm(c,g) for c,g in universe})==870
    assert Counter((c+g)%N for c,g in universe)=={e:30 for e in range(N)}
    inputs={}
    score_table=parent_score_table()
    raw=check_output([executable,"-B",str(HERE/"all-input.py")],text=True)
    for row in raw.splitlines():
        c,g,s,*u=map(int,row.split())
        assert (c,g) not in inputs and len(u)==N+1 and s==score_table[c]
        inputs[c,g]=(s,u)
    assert inputs.keys()==universe
    seen=set()
    largest=0
    largest_address=None
    largest_depth=0
    left_open=[]
    for c in range(N):
        threshold,max_k=config(c)
        for line in (HERE/"bounds"/f"cut-{c}.txt").read_text().splitlines():
            d,g,k,u,partial,tail,exact=map(int,line.split())
            pair=(d,g)
            assert d==c and pair in universe and pair not in seen
            assert -1<=k<=max_k and exact==int(k==N)
            assert k==max_k or u<threshold
            s,cap=inputs[pair]
            assert tail==sum(cap[k+1:]) and 0<=partial<=sum(cap[:k+1])
            assert u==s+partial+tail
            if u>=WIN:
                left_open.append(pair)
                assert pair in EXACT and EXACT[pair]<=u
            else:
                if u>largest:
                    largest=u
                    largest_address=pair
            largest_depth=max(largest_depth,k)
            seen.add(pair)
    assert seen==universe and set(left_open)==EXACT.keys()
    for c,g in EXACT: exact_from_file(c,g)
    tied=[pair for pair,v in EXACT.items() if v==WIN]
    assert tied==[(25,4)] and all(v<=WIN for v in EXACT.values())
    upper_on_others=max(largest,*(v for pair,v in EXACT.items() if pair!=(25,4)))
    print(f"checked certificate: 870 candidates, maximum depth {largest_depth}")
    print(f"largest strict bound {largest} at {largest_address}; other-score cap {upper_on_others}",flush=True)
    return raw

def critical_cross_check(raw,tmp,compiler):
    # Independent inclusion-exclusion instead of a decision diagram on
    # the four pair-swap shadows at the tight cut21/slot22 comparison.
    q=perm(21,22)
    events,shift=cubes(q,19)
    assert not shift and len(events)==4
    rejected=0
    for i in range(1,len(events)+1):
        for selected in combinations(sorted(events),i):
            one=zero=0
            for a,b in selected: one|=a; zero|=b
            if one&zero: continue
            free=N-(one|zero).bit_count()
            first=max(0,12-one.bit_count())
            rejected+=(-1)**(i+1)*sum(comb(free,j) for j in range(first,free+1))
    assert rejected==66_525_388
    tail=sum(comb(N,k) for k in range(12,N+1))-rejected
    assert tail==399_228_678
    alt=tmp/"byte-batched"
    check_call([compiler,"-O3","-march=native","-std=c++20","-o",str(alt),
                str(FROZEN/"certify_bad.cpp")])
    one="".join(line+"\n" for line in raw.splitlines() if line.split()[:2]==["21","22"])
    got=tuple(map(int,check_output([str(alt),str(WIN),"11"],input=one,text=True).split()))
    assert got==(21,22,11,781_527_011,9_456_762,tail,1)
    print("independent inclusion-exclusion and byte-batched cut21/slot22 check passed",flush=True)

def main():
    if not __debug__:
        raise RuntimeError("Run without Python optimization")
    ap=ArgumentParser()
    ap.add_argument("--replay",action="store_true",help="recompute all bounds and both exact scores")
    ap.add_argument("--cuts",type=int,nargs="+",help="replay only these cuts; still inspect all saved records")
    ap.add_argument("--audit",action="store_true",help="run both literal small-case audits and independent tight-bound check")
    ap.add_argument("--jobs",type=int,choices=(1,2),default=1)
    args=ap.parse_args()
    raw=inspect()
    if not (args.replay or args.cuts or args.audit):
        print("saved-certificate check only, not a fresh score replay")
        return
    compiler=which("g++") or which("clang++")
    if not compiler: raise RuntimeError("C++20 compiler missing")
    with TemporaryDirectory() as d:
        tmp=Path(d)
        for name,src in (("split",HERE/"split.cpp"),("score",HERE.parent/"row-30-circular"/"score_compact.cpp")):
            check_call([compiler,"-O3","-march=native","-std=c++20","-o",str(tmp/name),str(src)])
        if args.audit:
            check_call([str(tmp/"split"),"audit"])
            translation_audit()
            critical_cross_check(raw,tmp,compiler)
        if args.replay:
            for c,g in EXACT:
                actual=check_output([str(tmp/"score"),str(c),str(g)],text=True)
                assert actual==exact_from_file(c,g)
                print(f"exact profile replayed: ({c},{g}) = {EXACT[c,g]}",flush=True)
        cuts=args.cuts if args.cuts is not None else range(N) if args.replay else ()
        assert all(0<=c<N for c in cuts)
        def recalc(c):
            t,k=config(c)
            actual=check_output([str(tmp/"split"),str(c),str(t),str(k)],input=raw,text=True)
            assert actual==(HERE/"bounds"/f"cut-{c}.txt").read_text(),c
            print(f"cut {c:2d}: all values replayed",flush=True)
        with ThreadPoolExecutor(max_workers=args.jobs) as pool:
            for _ in pool.map(recalc,cuts): pass

if __name__=="__main__":
    main()
