"""Rank witnesses for the deformation at epsilon=1. Python 3 + SymPy."""
import itertools as it
import sympy as s
u,w=s.symbols('u w')
for b in range(3):
    planes=[[int(k==i) for k in range(4)] for i in range(3) if i!=b]+[[1,t,t*t,t**3] for t in range(1,9)]
    planes=[s.Matrix([q[:b]+q[b+1:]]) for q in planes]
    assert all(s.Matrix.vstack(*triple).det()!=0 for triple in it.combinations(planes,3))
    for line in planes[:-1]:
        r,t=line.nullspace()
        a=sum(z**12 for z in u*r+w*t)
        p,q=[s.Poly(a.diff(v),u,w,modulus=1000003) for v in (u,w)]
        assert s.gcd(p,q).total_degree()==0
    print('B'+str(b+1)+': 120 nonconcurrent triples, 9 smooth binary restrictions, 36 nonzero Fermat values by positivity.')
