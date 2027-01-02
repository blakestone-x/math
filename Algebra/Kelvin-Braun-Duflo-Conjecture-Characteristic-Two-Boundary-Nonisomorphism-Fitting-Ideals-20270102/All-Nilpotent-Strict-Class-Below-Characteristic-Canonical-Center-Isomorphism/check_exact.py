#!/usr/bin/env python3
"""Exact PBW diagnostic for two Taylor reductions of a free class-four example.
Central specialization c0=e0=1,d0=0, p=5,7. Not a proof substitute.
"""
from functools import lru_cache
from collections import Counter

checks=Counter()
# x,y,z,a,b, with [x,y]=z, [x,z]=a, [y,z]=b,
# [x,a]=1 and [y,b]=1, all other designated brackets zero.
B={(0,1):(2,), (0,2):(3,), (1,2):(4,), (0,3):(), (1,4):()}

def test(p,powers):
    def add(out,w,c):
        v=(out.get(w,0)+c)%p
        if v: out[w]=v
        elif w in out: del out[w]
    @lru_cache(None)
    def normal(w):
        for i in range(len(w)-1):
            if w[i]>w[i+1]:
                a,b=w[i:i+2]
                out=dict(normal(w[:i]+(b,a)+w[i+2:]))
                if (b,a) in B:
                    term=w[:i]+B[b,a]+w[i+2:]
                    for q,c in normal(term): add(out,q,-c)
                return tuple(out.items())
        c=1; rest=[]
        for i in range(5):
            q,r=divmod(w.count(i),p)
            c=c*pow(powers[i],q,p)%p
            rest += [i]*r
        return ((tuple(rest),c),) if c else ()
    def poly(*xs):
        out={}
        for w,c in xs:
            for q,d in normal(w): add(out,q,c*d)
        return out
    def plus(A,B,sgn=1):
        out=dict(A)
        for w,c in B.items(): add(out,w,sgn*c)
        return out
    def scale(A,c): return plus({},A,c)
    def mul(A,B):
        out={}
        for u,a in A.items():
            for v,b in B.items():
                for w,c in normal(u+v): add(out,w,a*b*c)
        return out
    def power(A,n):
        out=poly(((),1))
        while n:
            if n%2: out=mul(out,A)
            n//=2
            if n: A=mul(A,A)
        return out
    def comm(A,B): return plus(mul(A,B),mul(B,A),-1)
    def assert_eq(A,B,label):
        assert A==B,(p,powers,label,A,B)
        checks[label]+=1
    one=poly(((),1));x,y,z,a,b=[poly(((j,),1)) for j in range(5)]
    def theta(x,y,u):
        # Class four; use four Taylor terms (D^4=0 on Lie generators).
        D=u;f={}
        fact=1
        for j in range(4):
            if j: fact=fact*j%p
            f=plus(f,scale(mul(power(y,j),D),(-1)**j*pow(fact,-1,p)))
            D=comm(x,D)
        assert_eq(D,{},'nilpotent_D4')
        return f
    def inverse(x,y,u):
        D=u;f={}
        fact=1
        for j in range(4):
            if j: fact=fact*j%p
            f=plus(f,scale(mul(power(y,j),theta(x,y,D)),pow(fact,-1,p)))
            D=comm(x,D)
        return f
    assert_eq(comm(x,a),one,'first_weyl_pair')
    Y=theta(x,a,y);Z=theta(x,a,z);Bb=theta(x,a,b)
    assert_eq(Y,plus(plus(y,mul(a,z),-1),scale(power(a,3),pow(3,-1,p))),'theta_formula')
    assert_eq(Z,plus(z,scale(power(a,2),-pow(2,-1,p))),'theta_formula')
    assert_eq(Bb,b,'theta_formula')
    for u,v in [(y,Y),(z,Z),(b,Bb)]:
        assert_eq(comm(x,v),{},'first_pair_commutation')
        assert_eq(comm(a,v),{},'first_pair_commutation')
        assert_eq(inverse(x,a,u),u,'taylor_inverse')
    assert_eq(comm(Y,Z),b,'residual_bracket')
    assert_eq(comm(Y,b),one,'second_weyl_pair')
    assert_eq(comm(Z,b),{},'residual_bracket')
    xp,yp,zp,ap,bp=powers
    assert_eq(power(Y,p),poly(((),yp-ap*zp+ap**3*pow(3,-1,p))),'first_p_power')
    assert_eq(power(Z,p),poly(((),zp-ap**2*pow(2,-1,p))),'first_p_power')
    W=theta(Y,b,Z)
    assert_eq(W,plus(plus(z,scale(power(a,2),-pow(2,-1,p))),scale(power(b,2),-pow(2,-1,p))),'second_theta_formula')
    for u in [x,y,z,a,b]: assert_eq(comm(W,u),{},'global_centrality')
    assert_eq(inverse(Y,b,Z),Z,'taylor_inverse')
    assert_eq(power(W,p),poly(((),zp-(ap**2+bp**2)*pow(2,-1,p))),'second_p_power')
    checks['fixtures']+=1

for p in [5,7]:
    for powers in [(0,0,0,0,0),(1,1,1,1,1),(2%p,3%p,4%p,1,2%p)]:
        test(p,powers)
print(dict(sorted(checks.items())))
print("PASS: class-four two successive matched Taylor reductions")
