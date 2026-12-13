"""Supplementary checks: python3 -IB verify.py | cmp - replay.txt"""
from fractions import Fraction as Q
from itertools import combinations as comb
def f(x):return Q(str(x))
p=Q(355,113)
a=f(.242)
c=f(.9707)
K=f(.88)
D=f(1.98)
L=f(1.868)
r=f(.868)
W=f(.917)
assert p/13<a and 1-a*a/2>c and 2*c*c-1>K
assert 2*(2*c*c-1)**2-1>f(.56)
assert 2-9*a*a/4>L and 2-a*a/4>D
assert (4*c*c+4*c+1)/2>f(4.32)
g0=f(.925)
assert f(1.24)*4<8*(g0+c)*(g0+K)
g=g0-f(.03)**2
assert g>f(.924) and g/2>f(.46)
assert f(2.07)*p*p/(6*13)<f(.263)
assert f(2.07)*f(.03)<f(.063)
assert 6/(2+2*K)<f(1.60)
assert D/f(1.048)>f(1.88)
def coshi(x):return 1-x*x/2+x**4/24
def sinlo(x):return x-x**3/6
assert coshi(f(.35))<f(.94)
assert f(.063)/f(1.752)<sinlo(f(.05))
assert sinlo(f(.8))+f(.8)**5/120<f(.75)
assert (f(2.53)*a)**2<3*(2-a*a/3)**2
assert f(2.263)/f(1.924)<f(1.2)
assert g*D**2/4>f(.85)
assert f(2.53)+f(2.07)*Q(3,4)<f(4.09)
assert f(1.53)*a/f(.934)<f(.41)
assert c*(2*c-f(1.6))>(4-f(.16))*f(.03)
assert 16/(1+r+2*c)<5 and 50*f(.03)<2*r*r
assert 1-f(.30)/(1+r+2*K)>W
assert W*(1+c)*(4*c*c-1)>5 and 2*(1+r)*L**2>12
assert (4*c*c+2*c-1)/2>f(2.34)
assert f(3.88)*(1+r+f(1.12))+f(2.34)*(1+W+2*r*f(.56))>18
assert 2+1/c<f(4.32)
assert 4*K*(1+c)>4
print("strict rational guards pass")

def gaps(n,h):
    if h==1:
        if n>=3:yield(n,)
    else:
        for k in range(3,n-3*(h-1)+1):
            for tail in gaps(n-k,h-1):yield(k,)+tail
tot=middle=ordpair=0
for H in range(13,30,2):
 for h in range(4,H//3+1):
  for w in gaps(H,h):
    tot+=1
    T={sum(w[:i]) for i in range(h)}
    A=set(range(H))-T
    e=w.count(3)
    assert all(sum((j+k)%H in A for j in A)==H-2*h+w.count(k) for k in [1,3,5])
    def sh(S,u):return {(t+u)%H for t in S}
    assert T <= sh(A,-1)&sh(A,1)
    # All possible regular doubles and middle endpoints when d<B
    X=sh(T,-3)&sh(T,3)
    assert X <= sh(A,-1)&sh(A,1)
    P=sh(T,-2)&sh(T,2)
    assert P<=A and len(P)==w.count(4)
    middle+=len(P)
    Y=sh(P,1)|sh(P,-1)
    assert not Y&T
    assert not (X|Y)&(sh(T,2)|sh(T,-2))
    assert not (X|Y)&sh(X|Y,1)
    Z=(X|Y)&sh(X|Y,-3)
    assert Z<=X&sh(X,-3)&T&sh(T,-3)
    assert not Z&Y and not sh(Z,3)&Y
    assert len(Z)<=e
    ordpair+=len(Z)
    assert sum((j+v)%H in A for j in T for v in (-4,4))==2*(h-w.count(4))
    assert all((j in T)+((j+2)%H in T)<=1 for j in range(H))
    # The independent-set certificates use distinct interior pairs.
    starts=T&sh(T,-3)
    assert len(sh(starts,1)|sh(starts,2))==2*e
assert ordpair>0 and middle>0
print('gap words',tot,'middle supports',middle,'possible rL pairs',ordpair)
