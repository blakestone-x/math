"""Exact algebraic checks for the A202062 proof audit (Python 3, SymPy 1.14).

Audited manuscript: https://github.com/blakestone-x/math/tree/f71c9c8db7908b6d348fa1bafada609549d35b9f/201-avoiding-ascent-sequences
Target: https://lefttosolve.com/p/arxiv-2109.09928
Verifies critical-value and kernel-swap identities in Q(z). This does not
verify the entire counting proof or constitute a Lean formalization.
"""
from sympy import QQ
from sympy.polys.fields import field
from sympy.polys.rings import ring

F, z = field("z", QQ)
R, u = ring("u", F)
t = 1-z
c = 4*z*z/t
A = -2*c+(t*t-z)**2/t**2
B = c*c+2*(t*t-z)*c*z/t**2
C = (c*z/t)**2
W = u**3+u*u*A+u*B+C
qs = [F.zero,c,c/z]
D = R.one
for q in qs:
    D *= (u-q)**2
N = u*D
j1 = j2 = F.zero
for q in qs:
    w = q**3+A*q*q+B*q+C
    v = 3*q*q+2*A*q+B
    N += D.exquo(u-q)*(2*v)+D.exquo((u-q)**2)*(4*w)
    j1 += 2*v
    j2 += 2*q*v+4*w
E = B-5*j1
H = C-4*A*j1-7*j2
assert W*(N.diff(u)*D-N*D.diff(u))**2 == D*(N**3+A*N**2*D+E*N*D**2+H*D**3)
assert N.gcd(D) == 1

S, x, y = ring("x,y", F)
def hom(f, p, q):
    return sum((p**i*q**(7-i)*a for (i,),a in f.terms()),S.zero)
def jat(p, q):
    return hom(N,q*c,q-p*t),hom(D,q*c,q-p*t)
n, d = jat(x,S.one)
m, e = jat(y,x*(t+z*y))
K = z*z*x*y*y+(1-t*x)*(t-z*x)*y-t*x*(1-t*x)
assert not (n*e-m*d).rem(K)
print("Exact critical-value cubic, no base points, and swap invariance: PASS")
