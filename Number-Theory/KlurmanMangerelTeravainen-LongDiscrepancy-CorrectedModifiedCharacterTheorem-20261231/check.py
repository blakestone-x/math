from itertools import product
from sympy import Poly, symbols, GF, expand
t,z=symbols('t z')
def polys(q,n):
    for a in product(range(q),repeat=n):
        yield Poly.from_list([1]+list(a),t,modulus=q)
def chi(G,P,q):
    R=G.rem(P)
    if R.is_zero:return 0
    k=(q**P.degree()-1)//2
    v=Poly(1,t,modulus=q)
    while k:
        if k&1:v=(v*R).rem(P)
        R=(R*R).rem(P); k//=2
    assert v.degree()==0
    a=int(v.TC())%q
    assert a in (1,q-1)
    return 1 if a==1 else -1
def modify(G,Ps,labels,q):
    val=1
    for P,a in zip(Ps,labels):
        while G.rem(P).is_zero:
            G=G.exquo(P);val*=a
    for P in Ps:val*=chi(G,P,q)
    return val
q=3
P=Poly(t,t,modulus=q)
seq=[sum(modify(G,[P],[1],q) for G in polys(q,n)) for n in range(8)]
assert seq==[1]*8
print('F3 odd conductor t, +1: degree sums',seq,'cumulative',list(range(1,9)))
P2=Poly(t*t+1,t,modulus=3)
assert P2.is_irreducible
Ps=[P,P2]
L=[sum(chi(G,P,q)*chi(G,P2,q) for G in polys(q,n)) for n in range(5)]
assert L[3:]==[0,0]
print('F3 conductor t(t²+1), both labels -1: L coefficients',L[:3])
seq=[sum(modify(G,Ps,[-1,-1],q) for G in polys(q,n)) for n in range(8)]
A=[];s=0
for n,a in enumerate(seq):
    s+=a;A.append(s)
assert A==[L[n%4] if n%4<3 else 0 for n in range(8)]
print('degree sums',seq,'cumulative',A,'period 4 verified')
for d in [1,2,4,8,16]:
    P=Poly(t**d-2,t,modulus=5)
    assert P.is_irreducible
    print('F5 prime degree',d,':',P.as_expr())
p=Poly((1-z)*(1+z)*(1+z**2)*(1+z**4)*(1+z**8),z)
assert p.as_expr()==1-z**16
assert p.gcd(p.diff()).degree()==0
print('all-negative conductors degrees 1,2,4,8, extra odd pole factor -> 1-z^16 simple')
print('PASS')
