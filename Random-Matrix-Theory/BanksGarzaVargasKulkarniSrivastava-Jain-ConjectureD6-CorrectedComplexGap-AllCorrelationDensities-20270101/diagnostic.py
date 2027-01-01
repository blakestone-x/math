"""Exact algebra diagnostics, not a proof of the probability bounds."""
from itertools import product
import sympy as s
z,lam,w=s.symbols('z lam w')
count=0
for n in range(2,6):
    A=s.Matrix(n,n,lambda i,j:(i+2)*(j+1)+(i==j)*(i+3))
    p=A.charpoly(lam).as_expr()
    for i,j in product(range(n), repeat=2):
        B=A.copy(); B[i,j]+=z
        P=s.Poly((lam*s.eye(n)-B).det(method='domain-ge'),z)
        assert P.degree()<=1
        assert s.expand(P.nth(0)-p)==0
        q=P.nth(1)
        if q:
            assert s.Poly(q,lam).degree()<=n-1
            F=s.Poly(s.expand(p.subs(lam,lam+w)*q-p*q.subs(lam,lam+w)),lam)
            assert F.degree()<=2*n-2 and not F.is_zero
        count+=1
a,b,c,d=s.symbols('a b c d')
P=(lam*s.eye(2)-s.Matrix([[a,b],[c,d]])).det()
assert s.expand(s.discriminant(P,lam)-((a-d)**2+4*b*c))==0
print("PASS",count,"exact single-entry characteristic/valence tests; 2x2 discriminant identity")
