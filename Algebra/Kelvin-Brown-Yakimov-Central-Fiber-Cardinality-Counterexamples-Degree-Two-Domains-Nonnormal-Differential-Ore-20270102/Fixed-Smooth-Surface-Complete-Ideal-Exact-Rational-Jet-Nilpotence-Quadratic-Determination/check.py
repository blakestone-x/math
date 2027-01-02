#!/usr/bin/env python3
"""Exact integer checks for the monomial attainment family, not the universal proof."""
from itertools import product
from collections import Counter
import json

def prune(points):
    result = []
    lowest = None
    for a,b in sorted(set(points)):
        if lowest is None or b < lowest:
            result.append((a,b))
            lowest = b
    return tuple(result)

def mul(A,B):
    return prune((a+c,b+d) for a,b in A for c,d in B)

def power(A,n):
    R=((0,0),)
    for _ in range(n):
        R=mul(R,A)
    return R

def ideal_product(groups,degrees):
    R=((0,0),)
    for A,n in zip(groups,degrees):
        R=mul(R,power(A,n))
    return R

def M(n):
    return tuple((i,n-i) for i in range(n+1))

def K(q):
    return prune([(q,0)]+[(a,q+1-a) for a in range(q)])

def ceildiv(a,b):
    return -(-a//b)

def v(pt,q):
    a,b=pt
    return a+b if q==1 else (q+1)*a+q*b

def thresholds(groups,degrees,q):
    valuations=(1,) if q==1 else (1,q)
    return {w:sum(n*min(v(p,w) for p in A) for A,n in zip(groups,degrees))
            for w in valuations}

def valuation_gens(th, add_m):
    """Exact staircase of intersection of all integer half-spaces."""
    def y_min(x):
        return max([0]+[th[w]+int(add_m)*w-x if w==1 else
                         ceildiv(th[w]+int(add_m)*w-(w+1)*x,w)
                         for w in th])
    # if add_m, v_1(m)=1 and v_q(m)=q
    R=[]
    for x in range(max(th.values())+max(th.keys())+1):
        y=y_min(x)
        R.append((x,y))
        if y==0:
            break
    else:
        raise AssertionError('cutoff failed')
    return prune(R)

def survives(pt,A):
    return not any(a<=pt[0] and b<=pt[1] for a,b in A)

def jet(pt,th,w):
    a,b=pt
    e=v(pt,w)-th[w]
    assert e>=0
    if e>=w:
        return None
    z_exp=a if w==1 else -(a+b)
    return (z_exp,e)

def jetmul(a,b,w):
    if a is None or b is None:
        return None
    ze=a[0]+b[0]; ee=a[1]+b[1]
    return (ze,ee) if ee<w else None

counts=Counter()

def test_vector(orders,q):
    h=len(orders)
    assert 1<=q<=max(orders)
    j=next(i for i,r in enumerate(orders) if r>=q)
    groups=[M(r) for r in orders]
    if q>1:
        groups[j]=mul(K(q),M(orders[j]-q))
    for A,r in zip(groups,orders):
        assert len(A)==1+r
        assert min(a+b for a,b in A)==r
    counts["prescribed_order_vector_and_index"]+=1

    for degrees in product(range(3),repeat=h):
        A=ideal_product(groups,degrees)
        B=mul(A,M(1))
        th=thresholds(groups,degrees,q)
        assert valuation_gens(th,False)==A
        assert valuation_gens(th,True)==B
        assert len(A)==1+sum(r*d for r,d in zip(orders,degrees))
        counts["mixed_degree_staircases"]+=1
        for pt in A:
            js=[jet(pt,th,w) for w in th]
            assert any(x is not None for x in js)
            counts["surviving_generator_jet_vectors"]+=1
        # Every minimal monomial has a nonzero jet, and each nonzero
        # Laurent monomial position on either branch identifies its
        # actual exponent uniquely; hence these vectors are independent.
        for w in th:
            images=[jet(pt,th,w) for pt in A]
            live=[v0 for v0 in images if v0 is not None]
            assert len(live)==len(set(live))

    for i in range(h):
        for j0 in range(i,h):
            b_i=[0]*h; b_i[i]=1
            b_j=[0]*h; b_j[j0]=1
            b_ij=[a+b for a,b in zip(b_i,b_j)]
            th_i=thresholds(groups,b_i,q)
            th_j=thresholds(groups,b_j,q)
            th_ij=thresholds(groups,b_ij,q)
            B=mul(ideal_product(groups,b_ij),M(1))
            for p0,p1 in product(groups[i],groups[j0]):
                pt=(p0[0]+p1[0],p0[1]+p1[1])
                vals=[]
                for w in th_ij:
                    val=jetmul(jet(p0,th_i,w),jet(p1,th_j,w),w)
                    assert val==jet(pt,th_ij,w)
                    vals.append(val)
                    counts["exact_pair_jet_multiplications"]+=1
                assert any(x is not None for x in vals)==survives(pt,B)
                counts["pairwise_survival_comparisons"]+=1

    if q>1:
        r=orders[j]
        f=(1,r)
        for d in range(1,q+1):
            b=[0]*h;b[j]=d
            B=mul(power(groups[j],d),M(1))
            pt=(d*f[0],d*f[1])
            assert survives(pt,B)==(d<q)
            th=thresholds(groups,b,q)
            assert any(jet(pt,th,w) is not None for w in th)==(d<q)
            counts["sharp_witness_power_comparisons"]+=1

for h in range(1,4):
    for orders in product(range(1,5),repeat=h):
        for q in range(1,max(orders)+1):
            test_vector(orders,q)
for orders in [(7,),(12,),(1,5,9),(9,3,2,1),(1,1,6,6),(2,4,7,12)]:
    for q in range(1,max(orders)+1):
        test_vector(orders,q)
print(json.dumps(dict(sorted(counts.items())),indent=2,sort_keys=True))
