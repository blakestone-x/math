from sympy import Poly, QQ, Symbol, CRootOf
from itertools import product, combinations
x=Symbol('x')
poly=Poly(x**6-6*x**4+9*x*x-3,x)
assert poly.is_irreducible
K=QQ.algebraic_field((poly,CRootOf(poly,5)))
L=K.unit; one=K.one; zero=K.zero
t=L**4-4*L*L+2
w=1-t*t/4
assert t**3-3*t+1==zero
def sub(a,b):return tuple(r-s for r,s in zip(a,b))
def scaled(c,a):return tuple(c*r for r in a)
def dot(a,b):return a[0]*b[0]+w*a[1]*b[1]
def norm(a):return dot(a,a)
V=[(one,zero),(t/2,one)]
for i in range(2,9):V.append(sub(scaled(t,V[-1]),V[-2]))
assert all(norm(a)==one for a in V)
assert norm(sub(V[0],V[4]))==L**2
P=(1-L,zero)
old={norm(sub(a,b)) for a,b in combinations(V+[P],2)}
assert len(old)==8 and zero not in old
a,b,c=V[:3]
A=2*(b[0]-a[0]); B=2*w*(b[1]-a[1]); C=2*(c[0]-a[0]); D=2*w*(c[1]-a[1]); det=A*D-B*C
assert det!=0
consistent=set(); extension=set()
for u,v,z in product(old,repeat=3):
    e=norm(b)-norm(a)+u-v; f=norm(c)-norm(a)+u-z
    Q=((D*e-B*f)/det,(A*f-C*e)/det)
    if norm(sub(Q,a))!=u:continue
    consistent.add(Q)
    if Q in V or Q==P:continue
    if all(norm(sub(Q,r)) in old for r in V+[P]):extension.add(Q)
assert set(V[3:]+[P]) <= consistent and not set(V[:3]) & consistent
assert len(consistent)==15 and len(extension)==0
print('PASS 8 squared lengths, 512 ordered radius assignments, 15 anchor-consistent positions (7 existing nonanchors), 0 further sites')
