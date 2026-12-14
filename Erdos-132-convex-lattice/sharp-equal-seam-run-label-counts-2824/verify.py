"""Exact algebra and lag-index controls for the equal-seam run theorem."""
from math import gcd
from sympy import symbols, Rational as F, cancel

x, p, t, T, u = symbols("x p t T u")
count = 0


def check(lhs, rhs):
    global count
    assert cancel(lhs - rhs) == 0
    count += 1


# Squared original chord ratios from the turn recurrence.
C = x/2 - 1
z0, z1 = 1, C
for value in (x, (1-x)**2, x*(2-x)**2, (1-3*x+x*x)**2):
    z0, z1 = z1, 2*C*z1 - z0
    check(1-z1, (1-C)*value)
check(x*(2-x)**2-1, (x-1)*(1-3*x+x**2))
check((x*(2-x)**2).diff(x), (2-x)*(2-3*x))
assert 1 - 3*F(2, 5) + F(2, 5)**2 < 0
assert F(2, 5)**2 - 4*F(2, 5) + 2 > 0

H = (1-3*x+x**2)/(1-x)
check((1-x)**2-H-(1-H)**2/(4-x),
      x**2*(2-x)*(x**2-4*x+2)/((4-x)*(1-x)**2))
P = T-2*t+(2*t**2-1-(1+t**2)*T**2/2)*p+(2*t-t**2*T)*p**2+(1-t**2)*p**3/2
U = (1-p*p-2*p*t)/(1+p*p)
V = (1-p*p-2*p*T)/(1+p*p)
check(U**2-V-(1-V)**2*(1+t*t)/4, 2*p*P/(1+p*p)**2)
check(-1+2*t**2+4*t*p+3*p**2/2 - P.diff(p),
      (1+t**2)*T**2/2 + 2*t**2*T*p + 3*t**2*p**2/2)
xt = 4*t*t/(1+t*t)
check(V.subs({p:t,T:(3*t-t**3)/(1-3*t*t)}), H.subs(x,xt))
check(U.subs(p,t), 1-xt)
assert F(2,5)/(4-F(2,5)) == F(1,9)
assert -1+F(15,2)*F(1,9) < 0
assert F(1,5)*(2-F(1,5))**2 == F(81,125)
assert F(81,125) > F(11,20)+F(9,20)**2/F(18,5)
assert (2-F(1,5))/(1-F(1,5)) == F(9,4)
assert F(9,4)**2/5 == F(81,80) < F(11,20)**2*F(18,5)
check((1-u)**2+u*((1-u)**2+u*(4-x))-u*u*(4-x), (1+u)*(1-u)**2)

# Exact adjacent-pair example.
v = u**2+u
Q = u**3-3*u+1
check((1-u)**2-u**2*(4-v), (1+u)*Q)
check((1-v)**2-u**2-u*v, (1+u)*Q)
assert Q.subs(u,F(1,3)) > 0 > Q.subs(u,F(7,20))
assert v.subs(u,F(7,20)) < 1
print("exact symbolic identities:", count)

# For the sharp regular constructions, generate actual chord types and
# check that the lower list uses available lags, even at the endpoints.
sizes = []
for s in range(3, 1003):
    m = (s+1)//2
    b = m+1
    n = 2*b+1
    assert gcd(n,b) == 1
    assert s+2 == n-(2 if s%2 else 1)

    def chord(k):
        j = k*b % n
        return min(j, n-j)

    A = set(range(1, s+2))
    I = set(range(1, s))
    M = set(range(0, s+1))
    assert {k for k in A if chord(k) == b} == {1}
    assert chord(3) == b-1
    assert {1,3} <= A and {1} <= I and {0,1,3} <= M
    assert (3 in I) == (s >= 4)
    assert set(range(2,2*m,2)) <= A & I & M
    lower = 1 + 3*(m-1) + 5 - int(s==3)
    # Subtract the certain overlap of original lag 3 and mixed lag 1.
    upper = sum(len({chord(k) for k in S}) for S in (A,I,M))-1
    assert upper == lower == (8 if s==3 else 3*b)
    sizes.append(lower)
print("odd and even regular constructions, s=3..1002:", len(sizes))
print("label totals for s=2..12:", [4]+sizes[:10])
