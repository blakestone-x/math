"""Exact algebraic identities and rational guards for the later-rank proof."""
from fractions import Fraction as F
from sympy import symbols, expand

c, C, r, q = symbols("c C r q")
x = 2*c*c-1
P = 2*(c-C)
f = lambda s: 1+s*s+2*c*s
L2 = 2+2*C
B2 = 1+r*r+2*C*r
J = 1+q*q+2*C*q
M = 2*r*r*(1+c)
K = 2+2*(16*c**5-20*c**3+5*c)
BC = r*r+q*q+2*c*r*q

r_rule = {C:(r*r+2*c*r-1)/2}
c_rule = {C:4*c*c*c-3*c}
def in_r(s): return expand(s.subs(r_rule))
def in_c(s): return expand(s.subs(c_rule))
assert in_c(f(x)-L2-4*c*(1-c)**2*(1+c)) == 0
assert in_r(B2-M-(1-r)**2*(1+r)) == 0
assert in_r(P-(1-r)*(1+r+2*c)) == 0
assert in_r(J-BC-(1-r*r)*(1-q)) == 0
assert in_r(f(r*r)-B2-r*(1-r)**2*(1+r)) == 0
assert in_c(B2-K-P*(2*x-r)-(f(r)-L2)) == 0
# The relation f(q)=B2 gives J=B2-qP, hence the two remaining identities.
J_rewritten = B2-q*P
assert in_r(J_rewritten-r*r*L2-P*(r*r-q)-(1-r)**2*(1+r)) == 0
assert in_r(M-J_rewritten-(1-r)*(q*(1+r+2*c)-(1-r)*(1+r))) == 0
print("Eight exact identities PASS")
assert 1+F(59,100)**2+2*F(9,10)*F(59,100) < 2+2*F(216,1000)
assert 1+F(59,100)**2+2*F(216,1000)*F(59,100) > 1+F(1,4)**2+2*F(1,4)
assert F(1,4)*(1+F(59,100)+2*F(9,10)) > 1-F(59,100)**2
assert (1+F(59,100))**2 > 2
print("Four rational guards PASS")
