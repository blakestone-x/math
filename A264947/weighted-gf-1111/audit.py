"""Independent exact residue reconstruction; Python 3 standard library."""
from fractions import Fraction as Q
from itertools import combinations,product
from math import factorial,prod

def mul(f,g):
    h=[Q(0)]*(len(f)+len(g)-1)
    for i,a in enumerate(f):
        for j,b in enumerate(g):
            h[i+j]+=a*b
    return h
def evalp(f,z):
    a=Q(0)
    for b in reversed(f): a=a*z+b
    return a
def E(l,j):
    return sum(prod(c) for c in combinations(l,j))
R=[]
for l,v in [((1,2,5,-8),0),((1,3,7,-11),3)]:
    e=[Q(1),Q(v),-E(l,2),Q(E(l,3),2),Q(-E(l,4),3)]
    f=[Q(0)]*51
    for n in range(51):
        f[n]=(e[n] if n<5 else 0)+sum((i-1)*e[i]*f[n-i] for i in range(2,min(4,n)+1))
    amp=[evalp(e,Q(1,q))/prod(1-Q(w,q) for w in l if w!=q) for q in l]
    assert sum(amp)==Q(4,3) and all(amp)
    for n in range(1,51):
        assert f[n]==sum(a*q**n for a,q in zip(amp,l))
    exps=[r for r in product(range(5),repeat=4) if sum(r)==4]
    y=[prod(q**i for q,i in zip(l,r)) for r in exps]
    a=[Q(24,prod(factorial(i) for i in r))*prod(q**i for q,i in zip(amp,r)) for r in exps]
    assert len(set(y))==len(y)==35 and all(a)
    D=[1]
    for q in y: D=mul(D,[1,-q])
    N=[Q(-175,81)*q for q in D]
    for q,b in zip(y,a):
        Di=[1]
        for w in y:
            if w!=q: Di=mul(Di,[1,-w])
        assert mul(Di,[1,-q])==D
        for j,v in enumerate(Di): N[j]+=b*v
        assert b*evalp(Di,Q(1,q))!=0
    c=E(l,4)
    assert N[35]==Q(175,81)*c**35
    assert all(sum(D[i]*f[n-i]**4 for i in range(min(35,n)+1))==(N[n] if n<36 else 0)
               for n in range(51))
    print(l,': all 35 poles simple and uncanceled; exact rational numerator and first 51 coefficients agree')
