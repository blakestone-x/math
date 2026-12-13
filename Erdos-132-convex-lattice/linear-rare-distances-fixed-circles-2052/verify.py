"""Local multiscale diagnostics. Squared distances, angles via rational unit
vectors, all radial scales rational. No geometric search is used in the proof.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, permutations
from math import comb, factorial, isqrt, prod

def joining(order):
    # Vertices 0,1,...,k. Edge j joins j-1 to j. Read the path explicitly.
    k = len(order)
    stage = {edge:i+1 for i,edge in enumerate(order)}
    return {(i,j):max(stage[h] for h in range(i+1,j+1))
            for i,j in combinations(range(1,k+1),2)}

def join_tests():
    hits = ties = 0
    for k in range(1,9):
        C = 2*k+2
        target = prod(1+C*j for j in range(k))
        assert target <= k**(2*k)
        for order in permutations(range(1,k+1)):
            counts = Counter(joining(order).values())
            M = sorted(counts[i] for i in range(1,k+1))
            assert sum(M)==comb(k,2)
            assert all(sum(M[:j]) <= comb(j,2) for j in range(1,k+1))
            observed = prod(1+C*m for m in M)
            assert observed<=target
            hits+=1
            ties+=observed==target
    assert hits==sum(factorial(i) for i in range(1,9))
    print('path insertion orders:',hits,'extremizers of product:',ties)

def rot(x,y):
    return x[0]*y[0]-x[1]*y[1],x[0]*y[1]+x[1]*y[0]

def turn(p,q,d):
    w = F(p*p+q*q-d*d,2*p*q)
    t = 1-w*w
    v = F(isqrt(t.numerator),isqrt(t.denominator))
    assert v>0 and v*v==t
    return w,v

def power(u,i):
    out=(1,0)
    for _ in range(i):
        out=rot(out,u)
    return out

def examples():
    # p=145, q=159, chord 34. A 2-generator grid has many pairs at 34:
    # both the same-shell and the mixed turn have rational coordinates.
    a,b=turn(145,145,34),turn(145,159,34)
    for I,J in [(3,4),(4,4),(5,4),(4,5)]:
        grid={rot(power(a,i),power(b,j)) for i in range(I) for j in range(J)}
        assert len(grid)==I*J
        base=[(r,r*x,r*y) for r in [145,159] for x,y in sorted(grid)]
        for h in range(3):
            for center in [False,True]:
                pts=base+[(r,r,0) for r in range(1,h+1)]
                if center:
                    pts.append((0,0,0))
                yield pts
    for radii in [[1],[1,2,3],[1,4,16,64],[5,6,30,31,70],[1,1+F(1,20),9,19]]:
        yield [(r,r*x,r*y) for r in radii
               for x,y in [(0,1),(1,0),(-1,0),(0,-1)]]+[(0,0,0)]

def dist(P,Q):
    return (P[1]-Q[1])**2+(P[2]-Q[2])**2

def audit(pts):
    n=len(pts)
    assert n==len(set(pts))
    R=[0]+sorted(set(p[0] for p in pts if p[0]))
    k=len(R)-1
    order=sorted(range(1,k+1),key=lambda j:R[j]-R[j-1])
    cut=joining(order)
    idx={r:i for i,r in enumerate(R)}
    gaps=[R[j]-R[j-1] for j in order]
    s=[sum(gaps[:i]) for i in range(k+1)]
    b=[2*u for u in s]
    a=[0]+[max(b[i-1],F(2,3)*gaps[i-1]) for i in range(1,k+1)]
    cells=defaultdict(list)
    neigh=[defaultdict(list) for _ in pts]
    for u,v in combinations(range(n),2):
        d=dist(pts[u],pts[v])
        assert d>0
        cells[d].append((u,v))
        neigh[u][d].append(v)
        neigh[v][d].append(u)
    vals=sorted(cells)
    sig=defaultdict(set)
    richgood=doubles=0
    for i in range(1,k+1):
        for d in vals:
            if not b[i-1]**2 < d <= a[i]**2:
                continue
            witness=False
            for u,P in enumerate(pts):
                sides=defaultdict(list)
                p,x,y=P
                for v in neigh[u].get(d,()):
                    q,X,Y=pts[v]
                    assert 4*min(p,q)**2 >= 9*d
                    cross=x*Y-y*X
                    assert cross!=0
                    sides[cross>0].append(v)
                for vs in sides.values():
                    assert len(vs)==len({pts[v][0] for v in vs})
                    for v,w in combinations(vs,2):
                        y1,y2=sorted((pts[v][0],pts[w][0]))
                        z=dist(pts[v],pts[w])
                        j=cut[idx[y1],idx[y2]]
                        assert j<i and z < b[j]**2 and z<d
                        assert 7*z<=16*(y2-y1)**2
                        sig[p,y1,y2,z].add(d)
                        witness=True
                        doubles+=1
            if len(cells[d])>n:
                richgood+=1
                assert witness
    assert all(len(v)<=2 for v in sig.values())
    def B(x):
        return 1+max(sum(len(v) for d,v in row.items() if d<=x) for row in neigh)
    tests=0
    cutoffs=sorted(set([0]+[x*x for x in a+b]+vals[::max(len(vals)//9,1)]+[vals[-1]]))
    counts=Counter(cut.values())
    for t in cutoffs:
        q=sum(len(cells[d])<=n for d in vals if d<=t)
        U=1
        pool=0
        for i in range(1,k+1):
            T=U+2*q+(4*k+4)*pool
            A=B(min(t,a[i]**2))
            assert A<=T
            U=B(min(t,b[i]**2))
            assert U<=81*A
            L=sum(d<=min(t,b[i]**2) for d in vals)
            assert 2*L<=2*q+U-1
            pool+=counts[i]*L
            assert U+2*q+(4*k+4)*pool<=82*(1+(2*k+2)*counts[i])*T
            tests+=1
        assert U==B(t)
    return tests,richgood,doubles

if __name__=='__main__':
    join_tests()
    checks=[audit(pts) for pts in examples()]
    steps,rich,doubles=map(sum,zip(*checks))
    assert rich>0 and doubles>0
    print('sets:',len(checks),'local recurrence steps:',steps)
    print('nonrare gap-interval labels:',rich,'same-side pairs:',doubles)
    print('scale, cutoff, short signature and potential checks: PASS')
