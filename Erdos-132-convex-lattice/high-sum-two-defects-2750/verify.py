#!/usr/bin/env python3
"""Exact arithmetic and pairing diagnostics; the exhaustive role proof is in theorem.md."""
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement, product
from math import isqrt

def field(*x):
    return tuple(map(F, x+(0,)*(4-len(x))))

def add(a,b): return tuple(x+y for x,y in zip(a,b))
def scale(a,b): return tuple(F(b)*x for x in a)
def sub(a,b): return add(a,scale(b,-1))
def mul(a,b):
    out=[F(0)]*4
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            out[i^j]+=x*y*(3 if i&j&1 else 1)*(11 if i&j&2 else 1)
    return tuple(out)

G=10**14
roots={0:(F(1),F(1))}
for j,r in enumerate((3,11,33),1):
    x=isqrt(r*G*G)
    assert x*x<r*G*G<(x+1)*(x+1)
    roots[j]=(F(x,G),F(x+1,G))

def positive(v):
    return sum(a*roots[j][a<0] for j,a in enumerate(v))>0

def squared(a,b):
    x,y=(sub(u,v) for u,v in zip(a,b))
    return scale(add(mul(x,x),mul(y,y)),F(1,3))

K=field(0,-1,1)
rt3=field(0,1)
Q=[(field(x),field(0,y)) for x,y in
   [(1,0),(F(1,2),F(1,2)),(F(-1,2),F(1,2)),(-1,0),
    (F(-1,2),F(-1,2)),(F(1,2),F(-1,2))]]
Q += [(scale(mul(K,rt3),F(-1,4)),scale(K,F(-1,4))),
      (field(0),scale(K,F(1,2))),
      (scale(mul(K,rt3),F(1,4)),scale(K,F(-1,4)))]
all_d={p:squared(Q[p[0]],Q[p[1]]) for p in combinations(range(9),2)}
D2=field(F(4,3)); one=field(1); d2=scale(mul(K,K),F(1,4))
assert positive(sub(D2,one)) and positive(sub(one,d2))
assert {p for p,x in all_d.items() if x==D2}=={(0,3),(1,4),(2,5)}
ordinary=[{0,1},{4,5},{2,3}]
units={(i,j) for i,j in combinations(range(6),2) if (j-i)%2==0}
units |= {(i,j) for j,X in enumerate(ordinary,6) for i in X}
assert {p for p,x in all_d.items() if x==one}==units
cross={p for p,x in all_d.items() if x==d2}
assert cross=={(6,7),(6,8),(7,8)}
for p,x in all_d.items():
    assert positive(x)
    if p not in cross and x not in (one,D2): assert positive(sub(d2,x))
owners={b:[] for b in [(0,3),(1,4),(2,5)]}
for i,j in cross:
    refs=[b for b in owners if ((b[0] in ordinary[i-6] and b[1] in ordinary[j-6]) or
                               (b[1] in ordinary[i-6] and b[0] in ordinary[j-6]))]
    assert len(refs)==1
    owners[refs[0]].append((i,j))
assert owners[(0,3)]==[(6,8)] and owners[(1,4)]==[(6,7)] and owners[(2,5)]==[(7,8)]
print("exact planar control: 36 positive pairs, 3 diameters, 12 units, 3 tied third-rank pairs")
print("bare buckets and distinct actual pairs:",sorted(owners.items()))

# For local two-vacancy rosters, independently vary existence of each named
# single and whether its two names refer to the same physical site.
worst={}; states=0; matchings=0; erased=0
for select in product((-1,0,1),repeat=2):
    for presence in product((0,1),repeat=4):
      for merge in product((0,1),repeat=2):
        sides=[]
        for a in range(2):
          choices=[]
          for j,s in enumerate(select):
            if s==a:
                choices.append(("double",j))
            elif presence[2*a+j]:
                choices.append(("single",a,0 if merge[a] else j))
          sides.append(tuple(dict.fromkeys(choices)))
        assert set(sides[0]).isdisjoint(sides[1])
        pairs=list(product(*sides));states+=1
        for mask in range(1<<len(pairs)):
            E=[p for j,p in enumerate(pairs) if mask>>j&1]
            if (len({a for a,b in E})<len(E) or len({b for a,b in E})<len(E)):
                continue
            matchings+=1
            worst[select]=max(worst.get(select,0),len(E))
            assert len(E)<=2
            if -1 not in select:
                for z in sum(sides,()):
                    if z[0]!="single":continue
                    B=[p for p in E if z not in p];erased+=1
                    assert len(B)<=1
assert len(worst)==9 and set(worst.values())=={2}
print("two-vacancy roster masks / matchings / erased-site scans:",states,matchings,erased)

# Whole component cycles: the unordered selected-junction pair can be named
# by its unique shared component, although one junction can be named twice.
words=roles=shared=0
for k in range(3,8):
    for bits in product((-1,0,1),repeat=k):
        words+=1
        supp={}
        for j,b in enumerate(bits):
            if b<0:continue
            h=(j+1)%k
            supp[j]={(j,b),(h,b^(h==0))}
        seen={}; usage={}
        for j,h in combinations(supp,2):
            comps={c for c,a in supp[j]} & {c for c,a in supp[h]}
            assert len(comps)<=1
            if not comps:continue
            c,=comps
            a,=(a for b,a in supp[j] if b==c)
            b,=(a for q,a in supp[h] if q==c)
            if a==b:continue
            assert (j,h) not in seen
            seen[j,h]=c
            usage.setdefault(j,set()).add(h)
            usage.setdefault(h,set()).add(j)
        roles+=len(seen)
        shared+=sum(len(v)==2 for v in usage.values())
assert words==3267 and shared>0
print("cyclic words / cross-double roles / shared junctions:",words,roles,shared)

# Rational scalar checks for the guarded π/5 step, the pin scale, and
# both-low extreme cancellation. The both-low sign is strict for D>1.
sinlow=F(3,30)-(F(22,7)/30)**3/6
coslow=1-(F(22,7)/5)**2/2
assert 4*sinlow*coslow>F(1,4) and coslow>F(3,4)
assert F(28,3)**2>F(16**2,3)
for D in (F(10001,10000),F(21,20),F(23,20)):
    p=D*D-1
    for S in (F(0),F(1,4),F(1,2),F(3,4),F(1)):
        assert (D-1)*S<p
print("high-sum scalar guards: strict π/5, pin cone, both-low mated flank")

# Numerical checks of the proven matrix strata only, not proofs that the
# geometric flags/refunds exist. Entries are (debit, R, q, q-nu, I, refund).
types=("empty","leg","switch","arm","hidden","pin","simultaneous")
single=(2,3,3,3,3,1,0)
for x,v in zip(types,single):
    assert v<=4
    assert (x,"simultaneous") in tuple(combinations_with_replacement(types,2))
row=[
 ((2+2,1,0,0,0,0),),                               # empty empty
 ((5,1,0,0,1,0),(5,1,1,0,0,0)),                    # empty leg
 ((4,1,0,0,0,0),(5,2,0,0,0,0)),                    # empty switch
 ((5,1,1,1,0,0),),                                 # empty arm
 ((4,1,0,0,0,0),(5,1,1,0,0,0)),                    # empty hidden
 ((3,1,0,0,0,0),),                                 # empty pin
 ((6,1,1,0,1,0),(6,2,0,0,1,0),(6,1,0,0,1,1)),      # leg leg
 ((6,2,0,0,1,0),(5,1,1,0,0,0),(5,1,0,0,1,0),
  (5,1,0,0,0,1)),                                  # leg switch
 ((6,1,1,1,0,0),),                                 # leg arm
 ((4,1,0,0,0,0),(6,1,1,0,1,0),(5,1,1,0,0,0),
  (5,2,0,0,0,0),(5,1,0,0,0,1)),                    # leg hidden
 ((4,1,0,0,0,0),),                                 # leg pin
 ((4,1,0,0,0,0),(5,2,0,0,0,0),(6,3,0,0,0,0)),     # switch switch
 ((6,1,1,1,0,0),),                                 # switch arm
 ((4,1,0,0,0,0),(5,1,1,0,0,0),(6,2,1,0,0,0),
  (5,2,0,0,0,0)),                                  # switch hidden
 ((4,1,0,0,0,0),),                                 # switch pin
 ((7,1,2,1,0,0),),                                 # arm arm
 ((6,1,1,1,0,0),),                                 # arm hidden
 ((4,1,0,0,0,0),),                                 # arm pin
 ((4,1,0,0,0,0),(5,1,1,0,0,0),(6,1,2,0,0,0)),     # hidden hidden
 ((4,1,0,0,0,0),),                                 # hidden pin
 ((3,1,0,0,0,0),),                                 # pin pin
]
keys=list(combinations_with_replacement(types[:-1],2))
assert len(row)==len(keys)==21
for (a,b),opts in zip(keys,row):
    for d,R,q,g,I,r in opts:
        assert 0<=g<=q and d<=3+R+q+g+I+r,(a,b,d,R,q,g,I,r)
print("defect matrix:",len(types),"single types;",len(keys)+len(types),
      "unordered double types;",sum(map(len,row)),"nontrivial numerical strata")
print("PASS analytic gate diagnostics (not an enumeration of planar sets)")
