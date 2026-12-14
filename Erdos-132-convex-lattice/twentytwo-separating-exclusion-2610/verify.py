#!/usr/bin/env python3
"""Exact finite arithmetic for the 22-site separating-palette proof."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product
from math import comb

def parts(n, top=None):
    if n == 0:
        yield ()
        return
    if top is None:
        top = n
    for i in range(min(n, top), 0, -1):
        for tail in parts(n-i, i):
            yield (i,) + tail

def pairs(P):
    return sum(comb(p, 2) for p in P)

boards = [P for P in parts(22) if 1 < len(P) < 22]
M = {t: max(pairs(P) for P in boards if P[0] == t) for t in range(2,22)}
expect = {6:51,7:63,8:71,9:78,10:91,11:110,12:111,13:114,14:119,15:126,16:135}
assert {t:M[t] for t in expect} == expect
assert 2+10*23 > comb(22,2)
assert max(M[t] for t in (14,15,16)) < 1+6*23
assert M[13] < 1+5*23
assert M[10] < 1+4*23 and max(M[11],M[12]) < 5*23
assert M[6] < 3*23 and M[7] < 3*23 and M[9] < 4*23
assert [P for P in boards if P[0]==8 and pairs(P)>=2+3*23] == [(8,8,6)]
zmax = tuple(max(pairs(P) for P in boards if P[0]==6 and P.count(6)==z) for z in (1,2,3))
assert zmax==(45,50,51)
assert [P for P in boards if P[0]==6 and pairs(P)-2*P.count(6)>=2*23] == [(6,6,5,5)]
assert F(22,7)<F(9,2)
print("integer part maxima:", *(f"{t}:{M[t]}" for t in expect))
print("unique exceptional profiles: 8,8,6 and 6,6,5,5")
print("fixed six-part counts:", *zmax)

# Exact Q(sqrt(5)), written without division by field elements.
def q(a=0,b=0): return (F(a),F(b))
def add(x,y): return (x[0]+y[0],x[1]+y[1])
def neg(x): return (-x[0],-x[1])
def sub(x,y): return add(x,neg(y))
def mul(x,y): return (x[0]*y[0]+5*x[1]*y[1],x[0]*y[1]+x[1]*y[0])
def sq(x): return mul(x,x)
def half(x): return (x[0]/2,x[1]/2)
S,L=q(1),q(F(3,2),F(1,2))
for name,A,C,opp,expected in [
    ('SSL',S,S,L,[(1,0,1),(1,1,0)]),('SLL',L,L,S,[(0,0,1),(0,1,0)])
]:
    B=half(sub(add(A,C),opp))
    det=sub(mul(A,C),sq(B))
    assert det!=q()
    done=[]
    for ijk in product((0,1),repeat=3):
        a,b,c=[(S,L)[i] for i in ijk]
        r,t=half(sub(add(A,a),b)),half(sub(add(C,a),c))
        X,Y=sub(mul(C,r),mul(B,t)),sub(mul(A,t),mul(B,r))
        mid=mul(B,mul(X,Y))
        lhs=add(add(mul(A,sq(X)),add(mid,mid)),mul(C,sq(Y)))
        if lhs==mul(a,sq(det)):
            done.append(ijk)
    assert done==expected
    print("pentagon",name,"extensions:",*(''.join(map(str,w)) for w in done))

norm=lambda a,b:a*a+a*b+b*b
U={(a,b) for a in range(5) for b in range(5-a)}-{(0,0),(0,4),(4,0)}
for omit in (None,(0,1),(0,2),(1,1)):
    P=U if omit is None else U-{omit}
    f=Counter(norm(x-a,y-b) for (x,y),(a,b) in combinations(P,2))
    assert sorted(f)==[1,3,4,7,9]
assert not any(512+2*a*b*c-8*(a*a+b*b+c*c)==0 for a,b,c in product((7,5,4,1,-1),repeat=3))
print("triangular palette: 4 models and 125 nonzero three-ray determinants")
