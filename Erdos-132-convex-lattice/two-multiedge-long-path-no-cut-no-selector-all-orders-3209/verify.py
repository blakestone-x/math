#!/usr/bin/env python3
"""Exact supplementary diagnostics for the no-cut two-multiedge theorem."""
from fractions import Fraction as F
from itertools import product

assert F(4,3) < F(7,6)**2
assert F(4,3) < 2
assert 1+F(1,3) == 2*(1-F(1,3))  # actual d^2 > 1-p
assert F(1,3) < F(4,9)
assert 1-F(2,3)*F(1,3) == F(7,9)
assert F(7,6) < F(7,5)
assert F(7,6)*F(1,6) < 1
assert F(433,500)**2 < F(3,4)
assert F(18,25)**2 < F(7,9)-F(1,4)
assert F(7,3)/(4*(1+F(433,500))*(F(433,500)+F(18,25))) < F(1,5)
assert (1-F(2,3))/(1+F(2,3)) == F(1,5)
assert F(7,6)<F(100,81)
assert F(81,100)*F(1,6)<F(17,100)
assert F(117,100)**2-F(81,100)<1
assert F(7,6)/2<F(3,5)
assert 1-F(7,6)**2/4>F(16,25)
assert F(6,5)*F(117,100)-2*F(9,10)*F(4,5)<0
assert 2*F(1,6)<F(2,3)
assert F(7,4)**2>3
assert F(1,6)*(1+F(7,4))<1
assert 3-F(7,4)>F(1,3)
print("Exact D, delta, adjacent-pivot, common-support and hidden scalar gates PASS")

finite = []
for j,b,u,i in product(range(5),range(4),range(4),range(4)):
    if j-2-b-u-i < 1: continue
    assert b+2*u+i+6-2*j<=0
    if i: assert (j,b,u,i)==(4,0,0,1)
    finite.append((j,b,u,i,b+2*u+i+6-2*j))
assert finite == [(3,0,0,0,0),(4,0,0,0,-2),(4,0,0,1,-1),(4,0,1,0,0),(4,1,0,0,-1)]
print("Original ledger/third-rank rows:", finite)

cases, smallest = 0, []
for R,S in product(range(7,43),range(3,25)):
    for parityL,parityS in product(range(2),repeat=2):
        def walk(n,parity):
            i=j=0
            out=[(i,j)]
            for k in range(n-2):
                if (k+parity)%2==0: i+=1
                else: j+=1
                out.append((i,j))
            return i+1,j+1,out
        l1,l2,L=walk(R,parityL)
        s1,s2,J=walk(S,parityS)
        cells=[(i,l1+s1+j) for i,j in L]+[(l1+i,l1+s1+l2+j) for i,j in J]
        size=R+S
        least=min(min(v-u,size-(v-u)) for u,v in cells)
        assert least>=4
        if (R,S)==(7,3): smallest.append((parityL,parityS,least))
        # Restoring a true leaf between the consecutive extreme mates
        # of one pivot cannot shorten either directed extreme span.
        for seq in (L,J):
            for (u,v),(x,y) in zip(seq,seq[1:]):
                assert (x-u,y-v) in ((1,0),(0,1))
        cases+=1
print("Literal two-row order:", cases, "orientation pairs, all diameter spans >=4")
print("Smallest 7+3 configurations:", smallest)

pin_checks=0
for R in range(7,51):
    A=set(range(R))
    def has_edge(rest):
        return any(z+1 in rest for z in rest)
    def closed(i):
        return {i-1,i,i+1}&A
    for i in range(R):
        assert has_edge(A-closed(i))  # sole retained center or hidden leaf at i
        assert has_edge(A-{i})
        if i+1<R:
            assert has_edge(A-(closed(i)|closed(i+1)))
        pin_checks+=1
print("Closed-neighborhood pin cap:", pin_checks, "retained/hidden center and edge index checks")
