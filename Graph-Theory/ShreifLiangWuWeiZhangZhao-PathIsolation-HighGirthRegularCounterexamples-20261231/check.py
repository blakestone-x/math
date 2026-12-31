"""Exact diagnostics for the count inequalities and finite involutions.

These checks supplement the self-contained proof. In particular they are not
a finite search for the infinite counterexample families.
"""
from fractions import Fraction
from itertools import product

def ball(d,r):
    return 1 + d*sum((d-1)**j for j in range(r))

def tree(d,k):
    h,b=divmod(k-2,2)
    return 2*sum((d-1)**j for j in range(h+1)) if b else ball(d,h)

def bound(d,r,k):
    a=Fraction(d-2)+Fraction(2,tree(d,k))
    return a/(d*(d-1)**r+ball(d,r)*a)

count=0
for d,r,k in product(range(3,10),range(5),range(2,51)):
    base=Fraction(d-2,d*(d-1)**r+ball(d,r)*(d-2))
    assert bound(d,r,k)>base
    assert tree(d,k+1)>tree(d,k)
    if d==3 and r==1:
        M=tree(d,k)
        assert bound(d,r,k)==Fraction(M+2,10*M+8)
        if k>=16: assert bound(d,r,k)>Fraction(2,k+4)
        if k>=26: assert bound(d,r,k)>Fraction(3,k+4)
    count += 1
print(f"PASS {count} exact degree/radius/path parameter tests")

def words(d,g):
    W=[()]
    for w in W:
        if len(w)<g:
            W.extend(w+(i,) for i in range(d) if not w or w[-1]!=i)
    return W

count2=0
for d,g in [(3,3),(3,5),(3,8),(4,5)]:
    W=words(d,g)
    inds={w:j for j,w in enumerate(W)}
    P=[]
    for i in range(d):
        si=[]
        for w in W:
            if w and w[-1]==i:q=w[:-1]
            elif len(w)<g:q=w+(i,)
            else:q=w
            si.append(inds[q])
        assert len(set(si))==len(W)
        assert all(si[si[j]]==j for j in range(len(W)))
        P.append(si)
    assert len(set(si[0] for si in P))==d
    for w in W:
        j=0
        for i in w:j=P[i][j]
        assert W[j]==w
        count2+=1
    print(f"d={d}, g={g}: {len(W)} reduced words; distinct involutions and all prefix actions exact")
print(f"PASS {count2} exact reduced-word action diagnostics")
