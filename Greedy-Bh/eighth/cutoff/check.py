"""Reduce a fresh run to the exceptional rows and check all three cutoffs.

Without inputs, audit the proposed values and witnesses only.
This faster mode cannot certify coverage of the gaps.
"""
import sys
from collections import Counter
from itertools import islice
from allorders import HERE, EXCEPT, RAYS, eighth, decreases
from orders import weights, ROWS, poly, require
from audit import collision, witness
from derive import EXTRA, MODELS, slope


def table(file,skip=0):
    return [tuple(map(int,s.split())) for s in file.read_text().splitlines()[skip:]]


def predicted(h):
    return poly(h,ROWS[h%600][1:],4050000)


def tail_sign(h):
    return h%30 in {0,4,10,14,20} or h%300 in EXTRA


def summarize(raw,counts):
    """Rows are ordered by batch. Every h from 96 to 14999 must occur once."""
    seen = set()
    sums = [0]*5
    print('first model orders shifts shared unresolved individual local point_tests')
    for first,label,n,rules,shared,bad in counts:
        rows = list(islice(raw,n))
        require(len(rows)==n and first==rows[0][0])
        for h,x,y,nodes,local,fallback in rows:
            require(h not in seen and x==eighth(h) and y==predicted(h))
            require(MODELS[slope(h)]==label and 0<=local<=nodes and fallback>=0)
            seen.add(h)
        record = [shared,bad]+[sum(r[j] for r in rows) for j in (3,4,5)]
        print(first,label,n,rules,*record)
        sums = [x+y for x,y in zip(sums,record)]
    require(next(raw,None) is None and sorted(seen)==list(range(96,15000)))
    print('total',len(seen),'orders, shared through point_tests:',*sums)


def audit():
    initial = table(HERE.parent/'terms.txt')
    require([r[0] for r in initial]==list(range(1,96)))
    require(all(eighth(h)==w[-1] for h,*w in initial))
    aux = table(HERE/'witnesses.txt',1)
    special = dict(aux)
    require(len(aux)==len(special)==754 and min(special)>=96 and max(special)<15000)
    exc,sign_errors,collisions = [],[],[]
    for h in range(1,15000):
        x,y = eighth(h),predicted(h)
        if x!=y:
            exc.append(h)
        d = x-eighth(h+1)
        require(d!=0 and (d>0)==decreases(h),h)
        if decreases(h)!=tail_sign(h):
            sign_errors.append(h)
        if h<96:
            continue
        w = weights(h)
        require(w[-1]<x and h*w[-1]//x==2)
        require(all(collision(h,w,x,m) is None for m in (1,2)),h)
        if h<=145 and any(collision(h,w,y,m) for m in (1,2)):
            collisions.append(h)
        t = special[h] if h in special else witness(h,w)
        require(w[-1]<t<x and collision(h,w,t,1) is None and collision(h,w,t,2),h,t)

    require(sorted(EXCEPT)==exc and len(exc)==1735 and max(exc)==4123)
    require(all(h<=600 or h-600 in EXCEPT for h in exc))
    lengths = Counter(h%600 for h in exc)
    print('exceptions per residue and number of residues:',
          sorted(Counter(lengths[r] for r in range(600)).items()))
    require(len(sign_errors)==112 and max(sign_errors)==3208)
    require(all(tail_sign(h) for h in sign_errors))
    for h in range(15000,15600):
        require(tail_sign(h)==decreases(h))
    for d,starts in RAYS.items():
        print('decrease progressions, step',d,'starts',*starts)
    print('96..145 inadmissible targets:',*collisions)
    print('14904 admissible values and two-copy witnesses verified,',len(aux),'special witnesses')
    print('1735 value exceptions, 112 sign exceptions, no ties')
    for h in (94,95,145,146,3208,3209,4123,4124,14999,15000):
        print(h,'value',eighth(h),'formula',predicted(h),'drop',eighth(h)-eighth(h+1))


if __name__=='__main__':
    if len(sys.argv)==3:
        from pathlib import Path
        summarize(iter(table(Path(sys.argv[1]))),table(Path(sys.argv[2])))
    elif len(sys.argv)!=1:
        sys.exit('usage: python3 -B check.py [raw batches]')
    audit()
