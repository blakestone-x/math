#!/usr/bin/env python3
"""Exact arithmetic checks for affine random reshuffling bias coefficients.
Requires Python 3 and SymPy. No simulation or floating-point arithmetic.
"""
import itertools as it
from math import factorial
import sympy as s
from random import Random

g=s.symbols('g')
rng=Random(47031)
Nfixture=Nperm=Ncoef=0

def coefficients(A,b):
    global Nfixture,Nperm,Ncoef
    n=len(A);d=A[0].rows;I=s.eye(d)
    # Literal per-order polynomial recurrence, retaining all degrees.
    Ps=[s.zeros(d) for _ in range(n+1)]
    Bs=[s.zeros(d,1) for _ in range(n+1)]
    for perm in it.permutations(range(n)):
        P=[I]; B=[s.zeros(d,1)]
        for i in perm:
            P=[(P[j] if j<len(P) else s.zeros(d)) -
               (A[i]*P[j-1] if j>=1 else s.zeros(d))
               for j in range(len(P)+1)]
            B=[(B[j] if j<len(B) else s.zeros(d,1)) -
               (A[i]*B[j-1] if j>=1 else s.zeros(d,1)) -
               (b[i] if j==1 else s.zeros(d,1))
               for j in range(len(B)+1)]
        for j in range(n+1):
            Ps[j]+=P[j]; Bs[j]+=B[j]
        Nperm+=1
    Ps=[a/factorial(n) for a in Ps]
    Bs=[a/factorial(n) for a in Bs]
    # Separately evaluate distinct ordered-index expressions.
    p=[I]; c=[s.zeros(d,1)]
    for r in range(1,n+1):
        pr=s.zeros(d);br=s.zeros(d,1)
        for tup in it.permutations(range(n),r):
            q=I
            for i in tup[1:]: q=A[i]*q
            pr+=q*A[tup[0]]
            br+=q*b[tup[0]]
        p.append(pr/factorial(r));c.append(br/factorial(r))
        assert Ps[r]==(-1)**r*p[r]
        assert Bs[r]==(-1)**r*c[r]
        Ncoef+=2
    S=p[1];u=S.inv()*c[2]
    v=S.inv()*(p[2]*u-(c[3] if n>=3 else s.zeros(d,1)))
    # Independent literal polynomial inverse at zero (cancel common g).
    D=sum((-Ps[j]*g**(j-1) for j in range(1,n+1)),s.zeros(d))
    E=sum((Bs[j]*g**(j-1) for j in range(1,n+1)),s.zeros(d,1))
    m=(D.inv()*E).applyfunc(s.cancel)
    for i in range(d):
        assert m[i].subs(g,0)==0
        assert s.diff(m[i],g).subs(g,0)==u[i]
        assert s.diff(m[i],g,2).subs(g,0)/2==v[i]
        Ncoef+=3
    Nfixture+=1

# Vary n, dimensions, noncommuting positive symmetric-part matrices.
for n in range(2,7):
    for t in range(2):
        A=[];b=[]
        for i in range(n):
            a=s.Matrix([[rng.randrange(3,8),rng.randrange(-2,3)],
                        [rng.randrange(-2,3),rng.randrange(3,8)]])
            A.append(a)
            if i<n-1:b.append(s.Matrix([rng.randrange(-3,4),rng.randrange(-3,4)]))
        b.append(-sum(b,s.zeros(2,1)))
        coefficients(A,b)
# Scalar counterexample, exact two branches.
a=[1,2];b=[1,-1]
def scalar_mean(a,b,seg=False):
    P=[1-g*i+g*g*i*i if seg else 1-g*i for i in a]
    Q=[-g*j+g*g*i*j if seg else -g*j for i,j in zip(a,b)]
    B=s.S(0)
    for i in range(len(a)):
        E=[s.S(1)]
        for j in range(len(a)):
            if j==i: continue
            D=P[j]-1
            E=[s.expand((E[r] if r<len(E) else 0)+(D*E[r-1] if r else 0)) for r in range(len(E)+1)]
        B+=Q[i]*sum(E[r]/(r+1) for r in range(len(E)))
    return s.cancel(B/(1-s.prod(P)))
m=scalar_mean(a,b)
assert s.cancel(m-g/(2*(3-2*g)))==0
assert s.cancel(2*m-m.subs(g,2*g)+2*g*g/((3-2*g)*(3-4*g)))==0
assert s.limit((3*m-3*m.subs(g,2*g)+m.subs(g,3*g))/g**3,g,0)==s.Rational(4,9)
for k in range(1,9):
    m=scalar_mean([1]*k+[2]*k,[1]*k+[-1]*k)
    assert s.limit(m/g,g,0)==s.Rational(1,6)
    assert s.limit((m-g/6)/g**2,g,0)==s.Rational(7-3*k,36)
m=scalar_mean(a,b,True)
assert s.limit(m/g,g,0)==-s.Rational(1,6)
assert s.limit((m+g/6)/g**2,g,0)==-s.Rational(8,9)
assert s.limit((2*m-m.subs(g,2*g))/g**2,g,0)==s.Rational(16,9)
print(f"PASS matrix fixtures={Nfixture}, literal permutations={Nperm}, coefficient/derivative checks={Ncoef}; scalar SGD counterexample and three-scale; 8 repeated-family fixtures; scalar SEG extension.")

