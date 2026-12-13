#!/usr/bin/env python3
"""Exact integer stress tests on triangular-lattice distances; Python 3.9+."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations
from math import isqrt

def add(x,y):return x[0]+y[0],x[1]+y[1]
def mul(k,x):return k*x[0],k*x[1]
def sub(x,y):return add(x,mul(-1,y))
def q(x):return x[0]**2+x[0]*x[1]+x[1]**2
def d(x,y):return q(sub(x,y))
def dot(x,y):return q(add(x,y))-q(x)-q(y) # twice Euclidean dot
def cross(x,y):return x[0]*y[1]-x[1]*y[0] # 2/sqrt(3) times Euclidean cross
def turn(x):return -x[1],x[0]+x[1] # 60 degrees counterclockwise
def disk(k):
    return {(i,j) for i in range(-k,k+1) for j in range(-k,k+1)
            if abs(i+j)<=k}
unit=sorted(disk(1)-{(0,0)})

def pins():
    tests=bad=multi=0
    for size in range(1,5):
      for extra in combinations(((20,3),turn((20,3)),(-20,-3),(7,-12),(-19,5)),size):
        S=sorted(disk(1).union(extra))
        far={y:max(d(y,x) for x in S) for y in S}
        if size==1:
            t=extra[0]
            assert far[0,0]==q(t) and far[t]>q(t)
            assert all(add((0,0),w) in S for w in unit)
            bad+=1 # full low center at distance d from a defect
        ranks=sorted({d(y,x) for y,x in combinations(S,2)},reverse=True)
        for g,D in enumerate(ranks):
            high={x:{y for y in S if d(x,y)==D and far[y]>D} for x in S}
            low={x:{y for y in S if d(x,y)==D and far[y]<=D} for x in S}
            assert max(map(len,high.values()))<=3*g+1
            for n in range(1,len(S)+1):
              for P in combinations(S,n):
                one=set();many=set()
                for z in P:
                    many |= one&low[z]
                    one |= low[z]
                for z in P:
                    assert len(low[z]&many)<=2
                multi+=len(many)
                assert sum(len(low[z]) for z in P)<=len(one)+2*n
                tests+=1
    assert multi>0
    return tests,bad,multi

def charged_groups():
    starts=probes=nonterminal=deep=multilevel=0
    for k in (1,2,3,4):
      z=(10**20,10**20)
      for centers in (((0,0),z),((0,0),z,turn(z))):
        S={add(x,y) for x in centers for y in disk(k)}
        full={x for x in S if all(add(x,w) in S for w in unit)}
        assert len(full)==len(centers)*len(disk(k-1))
        ranks=sorted({d(x,y) for x,y in combinations(S,2)},reverse=True)
        for g,Q in enumerate(ranks):
            if Q<q(z)//2:break
            assert 2304*g*g*(F(ranks[0]-Q,Q)+F(g,isqrt(Q)))<1
            pairs={(x,y) for x in full for y in full if d(x,y)==Q}
            assert not pairs or g>0
            groups=defaultdict(list)
            for Y,Z in pairs:
                w=max(unit,key=lambda w:dot(w,sub(Y,Z)))
                O=Y;t=0
                while O in full:
                    O=add(O,w)
                    t+=1
                assert 1<=t<=g
                groups[O,w].append((Y,Z,t))
                starts+=1
                deep+=t>1
            near=set()
            for (O,w),G in groups.items():
                # All directions lie within pi/6 of -w. Compare by
                # exact tangent order, then use a wider terminal interval
                # than 6*sqrt(E), still narrower than 1/(2g).
                def slope(v):
                    v=sub(v[1],v[0])
                    return F(cross(v,w),-dot(v,w))
                x,y,_=max(G,key=slope)
                top=sub(y,x)
                keys=defaultdict(list)
                for Y,Z,t in G:
                    v=sub(Z,Y)
                    assert dot(v,top)>0 and cross(v,top)>=0
                    if 3*(4*g*cross(v,top))**2>dot(v,top)**2:
                        nonterminal+=1
                        continue
                    near.add((Y,Z))
                    label=dot(sub(Y,Z),w)
                    keys[label].append((t,Y,Z))
                charges={}
                for label,items in keys.items():
                    t,Y,Z=max(items)
                    for s in range(1,t+1):
                        level=label*s+s*s
                        assert level>0 and level not in charges
                        assert d(add(Y,mul(s,w)),Z)==Q+level in ranks[:g]
                        charges[level]=(label,s)
                    assert len(items)<=2*t
                assert len(charges)<=g
                assert sum(map(len,keys.values()))<=2*g
                multilevel+=len(charges)>1
                probes+=1
            assert all((y,z) in near or (z,y) in near for y,z in pairs)
    assert min(starts,probes,nonterminal,deep,multilevel)>0
    return starts,probes,nonterminal,deep,multilevel

if __name__=='__main__':
    if not __debug__:raise RuntimeError("assertions required")
    print("pin tests / old full-low counterexamples / repeated low targets:",pins())
    print("full starts / groups / far orientations / deep / multi-level:",charged_groups())
    print("Independent integer incidence probes: PASS")
