"""Finite rational checks of the perturbed Derrida–Retaux recursions.
Run with python3 window-identities.py. No external dependencies.
No convergence claim follows from checking finitely many generations.
"""
from fractions import Fraction as Q
from collections import defaultdict
from math import comb

def conv(f,g):
    h=defaultdict(int)
    for k,u in f.items():
        for b,v in g.items(): h[k+b]+=u*v
    return h

def power(f,r):
    h={0:Q(1)}
    for _ in range(r): h=conv(f,h)
    return h

def add(f,g,c=1):
    for b,v in g.items(): f[b]+=c*v

def step(f,m):
    h=defaultdict(int)
    for j,v in power(f,m).items(): h[max(0,j-1)]+=v
    return h

def tilt(f,m):
    return {k:m**k*v for k,v in f.items()}

def moment(f,r):
    return sum(x**r*v for x,v in f.items())

def trial(m,weights,sign,N,steps):
    a=m-1
    star={k:Q(v,sum(weights.values())) for k,v in weights.items()}
    pc=1/(1+sum((a*k-1)*m**k*v for k,v in star.items()))
    p=pc*(1+Q(sign,N*N))
    assert 0<p<1
    def mix(t): return {0:1-t,**{k:t*w for k,w in star.items()}}
    f,c,P=mix(p),mix(pc),Q(1)
    d_pred=None
    entries=0
    for j in range(steps+1):
        F,C=tilt(f,m),tilt(c,m)
        g,gc=sum(F.values()),sum(C.values())
        Delta=a*moment(F,1)-g
        assert Delta==sign*P/N**2
        d=defaultdict(int)
        for k in f:
            for i in range(k): d[i]+=sign*m**i*(f[k]-c[k])
        assert min(d.values())>=0
        assert a*sum(d.values())==sign*(g-gc)
        assert a*a*sum((k+1)*v for k,v in d.items())==sign*Delta
        assert sum((m*(k+1)**2-k*k)*v for k,v in d.items())==sign*(moment(F,2)-moment(C,2))
        if d_pred is not None:
            assert all(d[k]==d_pred[k] for k in set(d)|set(d_pred))
        if j==steps: break
        B=defaultdict(int)
        for s in range(m): add(B,conv(power(F,s),power(C,m-1-s)),Q(1,m))
        d_pred=defaultdict(int,{k-1:v for k,v in conv(B,d).items() if k})
        f1,c1=step(f,m),step(c,m)
        F1=tilt(f1,m)
        assert moment(F1,2)==g**a*moment(F,2)-(g**m+a*f[0]**m)/(a*m)+g**(m-2)*Delta**2/a
        B0={k:a*N*N*v for k,v in F.items() if k}
        B1=defaultdict(int)
        for r in range(1,m+1):
            coeff=comb(m,r)*f[0]**(m-r)/(m*(a*N)**(r-1))
            for k,v in power(B0,r).items():
                if k>=2: B1[k-1]+=coeff*v/N**(r-1)
        assert all(B1.get(k,0)==a*N*N*v for k,v in F1.items() if k)
        entries+=len(B1)
        f,c,P=f1,c1,P*g**a
    return entries

if __name__=='__main__':
    cases=[(2,{2:1},5),(2,{1:13,3:4,7:1},4),(3,{1:1,2:1},3),(4,{1:4,3:1},3)]
    print(sum(trial(m,w,s,11,n) for m,w,n in cases for s in [-1,1]),'perturbed positive-site identities passed')
