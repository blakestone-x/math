from itertools import combinations
from sympy import Poly,QQ
from verify_six_circle_rectangle_seven_chord_a1_family import q,D,V,W,O,N,excluded,norm,eq
P=Poly(q*q-2*q-1,q,domain=QQ)
assert P.count_roots()==2
assert all(P.gcd(Poly(g,q,domain=QQ)).degree()==0 for g in excluded)
assert all(P.gcd(Poly(q*q+2*q+4-o,q,domain=QQ)).degree()==0 for o in O)
assert eq(D*(norm(V)-N),3*P.as_expr())
assert eq(norm(W),O[5]/D) and eq(O[0]/D,1)
# Consequently C=(0,0),V,W share exactly the same eight squared colours
# at either real root of P, since all C-anchor edges already have radius 1.
print('both real roots q=1±sqrt(2) admit center plus V,W with shared new N')
