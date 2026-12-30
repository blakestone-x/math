#!/usr/bin/env python3
"""Synthetic factorial-period conjugacy diagnostic, not a proof of undecidability."""
from collections import Counter, defaultdict
from math import factorial,gcd
from itertools import product
from random import Random
from sympy import Matrix
from sympy.matrices.normalforms import hermite_normal_form
from sympy.ntheory.modular import solve_congruence
R=Random(314159)
times={1:0,2:0,3:None,4:2,5:1,6:None,7:20}
def period(k):
    t=times.get(k)
    return None if t is None else factorial(k+t+2)
def clean(x):return {i:z for i,z in x.items() if z}
def add(*xs):
    c=Counter()
    for x in xs:c.update(x)
    return clean(c)
def neg(x):return {i:-z for i,z in x.items()}
def shift(v,s):return {i+s:z for i,z in v.items()}
def shiftc(z,s):return {(i+s,k):v for (i,k),v in z.items()}
def B(v,w):
    return {(i,j-i):a*b for i,a in v.items() for j,b in w.items() if i<j and a*b}
def wedge(v,w):return add(B(v,w),neg(B(w,v)))
def reducec(z,choose=None):
    a=Counter()
    for (i,k),b in z.items():
        m=period(k) if choose is None else choose(k)
        a[i if m is None else i%m,k]+=b
    return clean(a)
def mul(g,h):
    v,z,s=g;w,y,t=h;W=shift(w,s)
    return (add(v,W),add(z,shiftc(y,s),B(v,W)),s+t)
def inverse(g):
    v,z,s=g
    return (shift(neg(v),-s),shiftc(add(neg(z),B(v,v)),-s),-s)
def norm(g):
    v,z,s=g
    return v,reducec(z),s
def collect(w):
    g=({}, {},0)
    for c in w:
        g=mul(g,({0:1 if c=='a' else -1},{},0) if c in 'aA' else ({},{},1 if c=='t' else -1))
    return g
def invw(w):return w.swapcase()[::-1]
def bydist(z):
    out=defaultdict(dict)
    for (i,k),b in z.items():
        if b:out[k][i]=b
    return out
def laurdiv(b,s):
    if not b:return {}
    if s<0:b=shift(neg(b),-s);s=-s
    u=Counter()
    for i in range(min(b),max(b)+1):
        u[i]=b.get(i,0)+u[i-s]
    if add(clean(u),neg(shift(clean(u),s)))!=b:return None
    return clean(u)
def central_quotient_ok(d,s):
    groups=bydist(d)
    for k,C in groups.items():
        # A delayed finite period must be divisible by |s|.
        h=times.get(k)
        m=period(k) if h is not None and h<=abs(s) else None
        mod=gcd(m,abs(s)) if m else abs(s)
        F=Counter()
        for i,b in C.items():F[i%mod]+=b
        if clean(F):return False
    return True
def integer_solve(w,d):
    D=max((k for (i,k) in d),default=0)
    U=range(min(w)-D,max(w)+D+1)
    cols=[wedge({i:1},w) for i in U]
    sym=set(d)
    for A in cols:sym.update(A)
    ranges=defaultdict(list)
    for i,k in sym:ranges[k].append(i)
    mods={}
    for k,I in ranges.items():
        delta=max(I)-min(I)
        h=times.get(k)
        mods[k]=period(k) if h is not None and h<=delta else None
    Rcols=[reducec(z,mods.get) for z in cols];dd=reducec(d,mods.get)
    keys=set(dd)
    for z in Rcols:keys.update(z)
    if not keys:return True
    keys=sorted(keys)
    M=Matrix([[z.get(i,0) for z in Rcols] for i in keys])
    b=Matrix([dd.get(i,0) for i in keys])
    return hermite_normal_form(M)==hermite_normal_form(Matrix.hstack(M,b))
def rotate_vec(v,r,m=None):
    a=Counter()
    for i,z in v.items():a[i+r if m is None else (i+r)%m]+=z
    return clean(a)
def center_case(z,y,ell):
    Z,Y=bydist(z),bydist(y); constraints=[];large=[]
    for k in Z.keys()|Y.keys():
        a,b=Z.get(k,{}),Y.get(k,{})
        h=times.get(k)
        m=period(k) if h is not None and h<=4*ell else None
        if m is not None and m<=4*ell:
            a,b=rotate_vec(a,0,m),rotate_vec(b,0,m)
            if not a and not b:continue
            if bool(a)!=bool(b):return False
            R=[r for r in range(m) if rotate_vec(a,r,m)==b]
            if not R:return False
            d=m
            for r in R:d=gcd(d,r-R[0])
            constraints.append((R[0]%d,d))
        else:
            if not a and not b:continue
            if bool(a)!=bool(b):return False
            i=next(iter(a));rr={j-i for j in b if rotate_vec(a,j-i)==b}
            if len(rr)!=1:return False
            large.append(rr.pop())
    if large:
        r=large[0];return all(s==r for s in large) and all(r%d==a for a,d in constraints)
    return not constraints or solve_congruence(*constraints) is not None
def cp(g,h,ell):
    v,z,s=g;w,y,t=h
    if s!=t:return False
    if s:
        for r in range(abs(s)):
            u=laurdiv(add(w,neg(shift(v,r))),s)
            if u is None:continue
            d=add(y,neg(shiftc(z,r)),B(w,shift(u,s)),neg(B(u,shift(v,r))))
            if central_quotient_ok(d,s):return True
        return False
    if bool(v)!=bool(w):return False
    if not v:return center_case(z,y,ell)
    r=min(w)-min(v)
    if shift(v,r)!=w:return False
    return integer_solve(w,add(y,neg(shiftc(z,r))))
def word(n):return ''.join(R.choice('aAtT') for _ in range(n))
checks=Counter()
for _ in range(500):
    g=word(R.randrange(1,28));k=word(R.randrange(1,22));h=k+g+invw(k)
    a,b=collect(g),collect(h)
    assert cp(a,b,len(g)+len(h))
    checks['constructed conjugacies']+=1
    assert norm(a)==norm(mul(inverse(collect(k)),mul(b,collect(k))))
    checks['normal form check']+=1
# Finite-support wedge extreme bound, using ACTUAL reduced maximal distance.
for _ in range(1500):
    w={i:R.choice([1,-1,2]) for i in R.sample(range(-8,9),R.randrange(1,6))}
    u={i:R.choice([1,-1,2]) for i in R.sample(range(-18,19),R.randrange(1,7))}
    d=reducec(wedge(u,w));D=max((k for i,k in d),default=0)
    assert min(u)>=min(w)-D and max(u)<=max(w)+D
    checks['extreme support bounds']+=1
# Exact central-shift cross-check against direct matching for small/large finite periods
# plus infinite orbits. Use candidate residues, actual moduli and CRT as independent criterion.
def central_oracle(Z,Y):
    A,Bb=bydist(reducec(Z)),bydist(reducec(Y))
    modconds=[];exact=[]
    for k in A.keys()|Bb.keys():
        a,b=A.get(k,{}),Bb.get(k,{})
        if not a and not b:continue
        if bool(a)!=bool(b):return False
        m=period(k);i=next(iter(a));R0=[]
        for j in b:
            r=j-i
            if rotate_vec(a,r,m)==b:R0.append(r)
        if not R0:return False
        if m is None:
            assert len(R0)==1;exact.extend(R0)
        else:
            d=m
            for r in R0:d=gcd(d,r-R0[0])
            modconds.append((R0[0]%d,d))
    if exact:return all(r==exact[0] for r in exact) and all(exact[0]%d==a for a,d in modconds)
    return not modconds or solve_congruence(*modconds) is not None
for _ in range(1500):
    def z():
        a=Counter()
        for __ in range(R.randrange(0,7)):a[R.randrange(-15,16),R.randrange(1,8)]+=R.choice([-2,-1,1,2])
        return clean(a)
    A=z();B=shiftc(A,R.randrange(-30,31)) if R.random()<.5 else z()
    assert center_case(A,B,64)==central_oracle(A,B)
    checks['central congruence comparisons']+=1
# Positive direct central conjugacies exercise central-only case.
for _ in range(120):
    z={(R.randrange(-8,9),R.randrange(1,8)):R.choice([-1,1]) for __ in range(5)}
    h=shiftc(z,R.randrange(-12,13))
    assert cp(({},z,0),({},h,0),64)
    checks['central conjugacy positives']+=1
print(dict(checks));print('all exact CP diagnostics passed')
