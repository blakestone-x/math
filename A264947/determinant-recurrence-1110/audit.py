"""Exact checks of the spectral change and rank hypotheses for A264947."""
from itertools import combinations
import sympy as S

# Independently work over Q, using a chart with each line's last
# nonzero coordinate eliminated. Check all pair nodes and both
# finite/infinite conditions for squarefreeness on each P^1.
z=S.Symbol('z')
for b in range(3):
    E=[tuple(int(k==i) for k in range(4)) for i in range(3) if i!=b]
    W=E+[(1,j,j*j,j*j*j) for j in range(1,8)]
    w=[tuple(x for i,x in enumerate(row) if i!=b) for row in W]
    inp=[S.Matrix(v) for v in w]
    G8=S.Matrix([x for i,x in enumerate((1,8,64,512)) if i!=b])
    for A,B,C in combinations(inp+[G8],3):
        assert A.dot(B.cross(C))!=0
    for A,B in combinations(inp,2):
        assert sum(c**12 for c in A.cross(B))>0
    for a in w:
        i=max(k for k in range(3) if a[k])
        j,k=[k for k in range(3) if k!=i]
        q=S.Poly(1+z**12+((a[j]*z+a[k])/S.Integer(a[i]))**12,z,domain=S.QQ)
        assert q.degree()==12 and S.gcd(q,q.diff()).degree()==0
    print(f'donor {b+1}: 120 triples including G8, 36 pair nodes, 9 binary restrictions over Q')

# Change of variables: the three independent roots plus e1.
x,y,z,v=S.symbols('x y z v')
l=[x,y,z,-x-y-z]
e2=-sum(a*b for a,b in combinations(l,2))
e3=S.Rational(1,2)*sum(a*b*c for a,b,c in combinations(l,3))
L=S.prod(l)
e4=-L/3
H=S.prod(l[i]-l[j] for i in range(4) for j in range(i+1,4))
jac=S.Matrix([v,e2,e3,e4]).jacobian([x,y,z,v]).det()
q=S.cancel(jac/H)
assert q.is_Rational and q!=0
print('exact spectral Jacobian divided by root Vandermonde:',q)

# Check the Smirnov partial fractions directly as a polynomial identity
# after multiplying by the transfer denominator and the root Vandermonde.
t=S.Symbol('t')
den=S.prod(1-k*t for k in l)
target=1+v*t+e2*t*t+e3*t**3+e4*t**4
calc=-S.Rational(1,3)*den   # e4/(-3e4), the constant polynomial part
for i,k in enumerate(l):
    C=k**3+v*k*k+e2*k+e3-S.prod(l[j] for j in range(4) if j!=i)/3
    d=S.prod(k-l[j] for j in range(4) if j!=i)
    calc+=C/d*S.prod(1-l[j]*t for j in range(4) if j!=i)
assert S.cancel(calc-target)==0
print('exact Smirnov spectral decomposition: passed')
