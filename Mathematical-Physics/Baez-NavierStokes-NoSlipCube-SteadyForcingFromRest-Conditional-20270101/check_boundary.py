#!/usr/bin/env python3
"""Exact regression checks for the boundary, control and cutoff papers.
Requires Python 3 and SymPy 1.14.0. Run without -O. No network access.
These identities, finite examples and transcript checks are not PDE proofs.
"""
from fractions import Fraction as F
from itertools import product
from pathlib import Path
from random import Random
import re
import sympy as S

if not __debug__:
    raise RuntimeError('Run without optimization to enable assertions')
here = Path(__file__).resolve().parent
rng = Random(20270101)

# [K] Dyadic shell exponents. The tails must be strictly summable.
q, a, delta = F(7, 4), F(1, 4), F(1, 8)
assert F(3, 2) < F(3, 2)+delta < q < 2
assert q-F(3, 2)==a
assert (q-2, q-F(5, 2), F(3, 2)+delta-q)==(-a, -3*a, -delta)
assert F(3, 32)<delta  # p'=32 in the shell pairing
lam, t, s = S.symbols('lam t s', positive=True)
assert S.integrate(lam*S.exp(-2*lam*t), (t,0,S.oo))==S.Rational(1,2)
# Schur bounds for the part with 0<t<s. The first one starts at t=0.
assert S.simplify(S.integrate(S.sqrt(lam/s)*S.exp(-s*lam),(s,0,S.oo))-S.sqrt(S.pi))==0
assert S.simplify(S.integrate(S.sqrt(lam/s)*S.exp(-s*lam),(t,0,s))-S.sqrt(s*lam)*S.exp(-s*lam))==0
# The pointwise-in-time derivative on the primitive has the correct sign.
P=S.Function('P')
assert S.simplify(S.diff(S.exp(-lam*(t-s))*P(s),s)-S.exp(-lam*(t-s))*
    (S.diff(P(s),s)+lam*P(s)))==0

# A finite hierarchy with arbitrary dependent sample values at the leaves.
def patch(depth):
    if depth:
        entries=[patch(depth-1) for _ in range(8)]
        m,x,e,z=(sum(col,F())/8 for col in zip(*entries))
    else:
        m=z=F()
        x=F(rng.randrange(-12,13),rng.randrange(1,5))
        e=x*x
    own=(1-m)*F(rng.randrange(0,9),8)
    m+=own
    z+=own*x*x
    assert 0<=m<=1 and z<=4*(e-x*x/(1+m))<=4*e
    return m,x,e,z
for _ in range(200):
    patch(3)
print('K: pressure, dual summation and spectral margins passed. 200 octrees passed.')

# [K] The asymmetric vorticity reflection and the radial forcing identity.
x,y,z = S.symbols('x y z', real=True)
R=S.diag(1,1,-1)
b=S.Matrix(S.symbols('u v w'))
c=S.Matrix(S.symbols('i j k'))
assert (R*b).cross(R*c)==-R*(b.cross(c))
r2=x*x+y*y
f=S.Function('f')(r2,z)
swirl=S.Matrix([-y*f,x*f,0])
conv=swirl.jacobian([x,y,z])*swirl
assert S.simplify(conv+S.Matrix([x*f*f,y*f*f,0]))==S.zeros(3,1)
axis_vorticity=S.diff(swirl[1],x)-S.diff(swirl[0],y)
assert axis_vorticity!=0
print('K: reflection parity and centrifugal stress passed symbolically away from the axis.')

# [F] Dimensional exponents of the integrated cost and holding force.
p=S.symbols('p',real=True)
b=(1-2*p)/6
assert S.simplify(S.Rational(4,3)+3*b-(S.Rational(11,6)-p))==0
assert S.simplify(1+2*b-(S.Rational(4,3)-2*p/3))==0
assert S.simplify(S.Rational(2,3)+2*b-(1-2*p/3))==0
# Squared force contributes rho^6 nu^-4, measure contributes rho^-5 nu.
assert (2*3-3-2,2*(-2)+1)==(1,-3)
assert -1+F(3,4)==-F(1,4)
assert F(3,2)-4==-F(5,2)
seq=[F(3,2)]
for _ in range(4):
    seq.append(max(F(),F(3,2)*seq[-1]-1))
assert seq==[F(3,2),F(5,4),F(7,8),F(5,16),F()]
gamma=F(19,40)
assert gamma<F(1,2)
assert F(9,10)*(2*gamma-1)+F(1,10)*(F(8,5)-1)==F(3,200)
assert F(1,200)<F(1,60)
assert F(-1,4)+F(1,8)*F(1,4)+F(1,16)<-F(1,8)
# Control identity before applying the solenoidal projection.
w = S.Matrix(S.symbols('w1:4'))
v = S.Matrix(S.symbols('v1:4'))
h = S.Matrix(S.symbols('h1:4'))
def outer(a,b):
    return a*b.T
U=w+v
B=U-h
assert S.simplify(outer(U,U)-outer(B,B)-outer(h,U)-outer(B,h))==S.zeros(3)
assert S.simplify(S.diff((1-s)*S.exp(-lam*s),s)+lam*(1-s)*S.exp(-lam*s)+S.exp(-lam*s))==0
print('F: both control scales, energy decay, mixed norms, stress and stopping identities passed.')

# Every simulated placement of bad cells, with a force placed after the choice.
count=0
for n in range(2,9):
    for bad in product((0,1),repeat=n):
        X=[F(rng.randrange(1,12),6)*bad[i] for i in range(n)]
        k=lambda i,j: F(1,(1+abs(i-j))**4)
        loads=[sum(k(i,j)*X[j] for j in range(n)) for i in range(n)]
        col=max(sum(k(i,j) for i in range(n)) for j in range(n))
        for parity in range(3):
            hits=[i for i in range(n) if i%3!=parity]
            g=[int(i in hits and not bad[i] and loads[i]<=1) for i in range(n)]
            assert len(hits)<=sum(bad)+col*sum(X)+sum(g)
            count+=1
print('F: tested',count,'configurations with force chosen after the history.')

# [G] Prefix variation, dyadic area costs and the small-ball exponent.
def variation(a):
    return abs(a[-1])+sum(abs(x-y) for x,y in zip(a,a[1:]))
count=0
for a in product(range(-2,3),repeat=5):
    for b in [(1,2,2,3,4),(6,4,4,3,1),(-2,1,5,-4,-4)]:
        c=[u*v for u,v in zip(a,b)]
        assert variation(c)<=2*variation(a)*variation(b)
        v=[rng.randrange(-5,6) for _ in a]
        pref=[sum(v[:i+1]) for i in range(len(v))]
        assert sum(u*t for u,t in zip(c,v))==c[-1]*pref[-1]+sum(
            (c[i]-c[i+1])*pref[i] for i in range(len(c)-1))
        assert abs(sum(u*t for u,t in zip(c,v)))<=variation(c)*max(map(abs,pref))
        count+=1
assert 2+5*(1+2)==17
assert F(1,8)*F(21,20)**17 < F(1,2)
for n in range(1,1025):
    sizes=[1<<j for j in range(n.bit_length())]
    assert sum(sizes)<2*n
    assert [k for i in sizes for k in range(i,min(2*i,n+1))]==list(range(1,n+1))
print('G: tested',count,'weighted lists and 1024 cutoff covers. The dyadic tail is geometric.')

# Readback is not a rerun. The exact Lean commands are in VERIFICATION.md.
logs=(here/'boundary-lean-run.txt').read_text(encoding='utf8')
reports=re.findall(r"^'([^']+)' depends on axioms: \[propext, Classical.choice, Quot.sound\]$",logs,re.M)
assert logs.count('Exit 0')==3 and len(reports)==18
for stem in ['StressBoxes','ControlCost','CutoffEvents']:
    src=(here/(stem+'.lean')).read_text(encoding='utf8')
    printed=[stem+'.'+x for x in re.findall(r'^#print axioms (\S+)',src,re.M)]
    assert printed==[x for x in reports if x.startswith(stem+'.')]
print('18 theorem names match three successful Lean transcripts.')
print('Scope: symbolic and finite checks and log consistency. Rerun Lean separately.')
