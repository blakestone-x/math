#!/usr/bin/env python3
"""Exact finite arithmetic diagnostics for the divisor branch criterion.
No sample is a substitute for the general Kummer, ramification or genus proof.
"""
from fractions import Fraction
from itertools import product
from math import gcd,lcm,prod
from random import Random
from collections import Counter
import json

def subgroup(rows,m,width):
    H={tuple([0]*width)}
    for r in rows:
        cyclic={tuple((j*x)%m for x in r) for j in range(m)}
        H={tuple((a+b)%m for a,b in zip(u,v)) for u in H for v in cyclic}
    return H

def pvaluation(n,p):
    if not n: raise ValueError("nonzero valuation required")
    j=0
    while n%p==0:
        n//=p;j+=1
    return j

def evaluate(d,orders,p=0):
    """orders[i] is complete integer divisor column of a_i, including infinity."""
    h=len(d);s=len(orders[0]) if h else 0
    assert all(len(a)==s and sum(a)==0 for a in orders)
    bs=[pvaluation(x,p) if p else 0 for x in d]
    ms=[x//p**b if p else x for x,b in zip(d,bs)]
    m=lcm(*ms) if ms else 1
    cols=[tuple((m//mi*x)%m for x in a) for mi,a in zip(ms,orders)]
    rows=list(zip(*cols)) if cols else []
    H=subgroup(cols,m,s)
    G=subgroup(rows,m,h)
    D=len(H); assert len(G)==D
    es=[m//gcd(m,*r) for r in rows]
    assert all(len(subgroup([r],m,h))==e for r,e in zip(rows,es))
    assert all(sum(r[i] for r in rows)%m==0 for i in range(h)) if rows else True
    gen=1+Fraction(D,2)*(-2+sum((1-Fraction(1,e) for e in es),Fraction(0)))
    assert gen.denominator==1 and gen>=0
    ram=[e for e in es if e>1]; q=len(ram)
    passing=q in (0,2) or (q==3 and ram==[2,2,2])
    assert (gen==0)==passing
    assert q!=1
    if q==0: assert D==1
    if q==2: assert ram==[D,D]
    if q==3 and passing: assert D==4
    assert prod(ms)%D==0
    count=prod(ms)//D
    c=0
    if p:
        c=max([max(0,b-min(pvaluation(abs(x),p) for x in a if x)) for b,a in zip(bs,orders) if any(a)]+[0])
    pure=p**c if p else 1
    assert prod(d)%(D*pure)==0
    return dict(m=m,D=D,e=es,genus=int(gen),primes=count,pure=pure,degree=D*pure)

examples=[]
for name,d,a,p,expect in [
    ("RP2 elliptic",[2],[[1,1,1,-3]],0,(2,1,1,1)),
    ("Klein four rational",[2,2],[[1,0,-1],[0,1,-1]],0,(4,0,1,1)),
    ("C3 squared elliptic",[3,3],[[1,0,-1],[0,1,-1]],0,(9,1,1,1)),
    ("duplicate radicals",[2,2],[[1,-1],[1,-1]],0,(2,0,2,1)),
    ("pure p-height",[25],[[5,-5]],5,(1,0,1,5)),
    ("mixed tame and pure",[10],[[1,1,1,-3]],5,(2,1,1,5)),
    ("constant roots",[6,9],[[0,0],[0,0]],3,(1,0,2,1)),
    ("empty radical list",[],[],0,(1,0,1,1)),
]:
    r=evaluate(d,a,p)
    assert (r["D"],r["genus"],r["primes"],r["pure"])==expect,(name,r)
    examples.append(dict(name=name,**r))
rng=Random(1702)
N=0;freq=Counter()
# Exhaustive degree-zero divisor residues for two columns and three places
for m in range(1,7):
    for v in product(range(m),repeat=4):
        a=[list(v[:2])+[-sum(v[:2])],list(v[2:])+[-sum(v[2:])]]
        r=evaluate([m,m],a)
        N+=1;freq[r["genus"]]+=1
# Random differently nominal exponents, divisors and characteristics.
R=0
for _ in range(500):
    p=rng.choice([0,2,3,5])
    h=rng.randint(1,3);s=rng.randint(2,5)
    tame=[j for j in range(1,7) if not p or gcd(j,p)==1]
    # Bound the common tame exponent for direct finite enumeration.
    ms=[rng.choice(tame) for _ in range(h)]
    if lcm(*ms)>12: continue
    ds=[m*(p**rng.randint(0,3) if p else 1) for m in ms]
    a=[]
    for i in range(h):
        v=[rng.randint(-8,8) for _ in range(s-1)]
        a.append(v+[-sum(v)])
    r=evaluate(ds,a,p);freq[r["genus"]]+=1;R+=1
print(json.dumps(dict(examples=examples,exhaustive=N,random=R,
    genus_counts=dict(sorted(freq.items())),checks="all exact assertions passed"),indent=2))
