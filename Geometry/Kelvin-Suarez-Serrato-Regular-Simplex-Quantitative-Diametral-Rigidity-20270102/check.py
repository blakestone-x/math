#!/usr/bin/env python3
"""Exact dimension-four simplex boundary-diameter certificate.
Coordinates are probability vectors with Euclidean metric /sqrt(2).
No numerical approximation and no third-party dependencies.
"""
from fractions import Fraction as F
from itertools import combinations
from math import lcm, gcd
from functools import reduce

N=5
X=(1,2,3,4)
Y=(0,2,3,4)
BASE_X=[1]*4+[0]*4
BASE_Y=[0]*4+[1]*4

def q_row(j):
    return [int(i==j) for i in X+Y]

def solve(rows, rhs):
    a=[[F(x) for x in r]+[F(b)] for r,b in zip(rows,rhs)]
    for i in range(8):
        j=next((j for j in range(i,8) if a[j][i]),None)
        if j is None: return None
        a[i],a[j]=a[j],a[i]
        pivot=a[i][i]
        a[i]=[u/pivot for u in a[i]]
        for j in range(8):
            if j != i:
                v=a[j][i]
                if v: a[j]=[u-v*w for u,w in zip(a[j],a[i])]
    return tuple(r[-1] for r in a)

def dot(a,b):
    return sum(u*v for u,v in zip(a,b))

def check(k):
    rows=[[int(i==j) for j in range(8)] for i in range(8)]
    rows += [[a-b for a,b in zip(q_row(j),q_row(k))]
             for j in range(5) if j != k]
    verts=set()
    tries=nonsingular=0
    for inds in combinations(range(12),6):
        tries+=1
        v=solve([BASE_X,BASE_Y]+[rows[i] for i in inds],[1,1]+[0]*6)
        if v is None: continue
        nonsingular+=1
        if all(dot(r,v)>=0 for r in rows):
            verts.add(v)
    equalities=0
    summary={}
    for v in verts:
        den=lcm(*(u.denominator for u in v))
        nums=[int(u*den) for u in v]
        # Least common denominator is canonical; all sums are exact.
        assert gcd(den,reduce(gcd,nums))==1
        x=[0]+nums[:4]
        y=[nums[4],0]+nums[5:]
        a,b=x[k],y[k]
        Q=a+b
        z=[0 if j==k else 3*(x[j]-y[j])+(a if j!=0 else 0)-(b if j!=1 else 0)
           for j in range(5)]
        z2=sum(u*u for u in z)
        assert 4*Q<=5*den
        assert 4*z2<=3*(5*den-4*Q)**2
        if 4*z2==3*(5*den-4*Q)**2:
            equalities+=1
            assert den==4
            assert (x,y) in [([0,4,0,0,0],[1,0,1,1,1]),
                             ([0,1,1,1,1],[4,0,0,0,0])]
        else:
            # L_k <= 1 iff (18h^2-12Q^2-z2) >= 0 and its square
            # is at least 48 Q^2 z2. This certifies a strict gap
            # to the diameter for every nonequality vertex.
            H=18*den*den-12*Q*Q-z2
            assert H>=0 and H*H>=48*Q*Q*z2
        key=(den,Q,z2)
        summary[key]=summary.get(key,0)+1
    assert tries==924
    assert (nonsingular,len(verts),equalities)==((582,28,1) if k<2 else (643,27,2))
    print(k,tries,nonsingular,len(verts),equalities,sorted(summary.items()))

if __name__=="__main__":
    for k in range(5):
        check(k)
    print("All exact vertex inequalities PASS.")
