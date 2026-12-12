"""Exact repeated-factor Eulerian obstruction. SymPy 1.14.0."""
from math import comb, factorial
from fractions import Fraction as F

import sympy as S

x, t = S.symbols("x t")
A = [[1]]
for n in range(1, 11):
    prev = A[-1]+[0]
    row = [0]+[j*prev[j]+(n+1-j)*prev[j-1] for j in range(1,n+1)]
    for j in range(1,n+1):
        assert row[j] == sum((-1)**r * comb(n+1,r) * (j-r)**n for r in range(j+1))
    assert sum(row) == factorial(n)
    A.append(row)


def quotient(n, t):
    return [sum((factorial(n)//factorial(k)) * comb(n-1,k-1) * t**(n-k) * A[k][j]
                for k in range(j,n+1)) for j in range(1,n+1)]


def rem(a,b):
    a = a[:]
    while len(a) >= len(b):
        c = a[-1]/b[-1]
        j = len(a)-len(b)
        for i,v in enumerate(b):
            a[i+j] -= c*v
        while a and not a[-1]:
            a.pop()
    return a


c = quotient(10,22)
assert c[::-1] == [1, 2993, 2609960, 1060705592, 232948979594,
                   28907801801594, 1997073082841552, 71491039549396160,
                   1129696964562669053, 5332808558907927901]
assert min(c) > 0 and c[0] > sum(c[1:])
print("constant minus other coefficients:", c[0]-sum(c[1:]))
chain = [list(map(F,c)), [F(j*c[j]) for j in range(1,len(c))]]
while len(chain[-1]) > 1:
    r = rem(chain[-2],chain[-1])
    assert r
    chain.append([-v/abs(r[-1]) for v in r])
assert [len(h)-1 for h in chain] == list(range(9,-1,-1))


def value(h,u):
    if u == "-inf":
        return (-1)**(len(h)-1)*h[-1]
    if u == "+inf":
        return h[-1]
    return sum(v*u**i for i,v in enumerate(h))


for u,want,v in [("-inf","-+-+-+--+-",8), (-1,"++++++++--",1),
                 (0,"++++++++--",1), ("+inf","+++++++---",1)]:
    vals = [value(h,u) for h in chain]
    assert all(vals)
    signs = "".join("+" if z > 0 else "-" for z in vals)
    var = sum(a != b for a,b in zip(signs,signs[1:]))
    assert (signs,var) == (want,v)
    print("Sturm",u,signs,"variations",var)

for n in range(3,10):
    q = S.Poly.from_list(quotient(n,t)[::-1], gens=x)
    assert q.LC() == 1
    disc = S.Poly(q.discriminant(),t,domain=S.ZZ)
    content,d = disc.primitive()
    assert content > 0 and d.degree() == (n-1)*(n-2)
    bad = [i for i in range(d.degree()+1) if d.nth(i)<=0]
    print("degree",n,"disc degree",d.degree(),"nonpositive indices",bad)
    assert bad == ([54] if n==9 else [])
    if n == 9:
        u,v,w = map(d.nth,(55,54,53))
        assert (u,v,w) == (83318833561600000,-5564195788892160000,
                           389465222115042304000)
        assert v*v < 4*u*w
print("PASS repeated-factor subfamily through n=9, failure at n=10 t=22")
