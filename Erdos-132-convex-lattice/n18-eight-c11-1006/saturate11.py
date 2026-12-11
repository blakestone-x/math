from sympy import QQ, symbols, Poly, CRootOf
from itertools import combinations,product
x=symbols('x');f=Poly(x**5+x**4-4*x**3-3*x*x+3*x+1,x)
K=QQ.algebraic_field((f,CRootOf(f,4))); t=K.unit;z=K.zero;o=K.one
# algebraic root t=2cos(2pi/11), largest real root
V=[(o,z),(z,o)]
for k in range(2,11):
 a,b=V[-1];V.append((-b,a+t*b))
def norm(v):a,b=v;return a*a+t*a*b+b*b
def sub(a,b):return a[0]-b[0],a[1]-b[1]
def dist(a,b):return norm(sub(a,b))
D=set(dist(V[0],v) for v in V[1:]);assert len(D)==5 and o not in D
assert all(norm(v)==o for v in V)
a,b=V[-1];assert (-b,a+t*b)==V[0]
candidates=set();tries=0
for i,j,k in combinations(range(9),3):
 a,b,c=V[i],V[j],V[k];u=sub(b,a);v=sub(c,a)
 u=(2*u[0]+t*u[1],t*u[0]+2*u[1]);v=(2*v[0]+t*v[1],t*v[0]+2*v[1]);det=u[0]*v[1]-u[1]*v[0];assert det
 inv=o/det
 for r,s,q in product(D,repeat=3):
  h=r-s;l=r-q;p=((h*v[1]-l*u[1])*inv,(u[0]*l-v[0]*h)*inv);tries+=1
  if dist(p,a)==r:candidates.add(p)
 print('triple',i,j,k,'candidates',len(candidates),flush=True)
assert candidates==set(V)
allowed=[]
for p in candidates:
 if p in V:continue
 new={dist(p,a) for a in V}-D
 if len(new)<=3:allowed.append(p)
print('trials',tries,'candidate count',len(candidates),'extensions',len(allowed))
for p in allowed:print([K.to_sympy(a) for a in p])
assert allowed==[]
print('Only possible three-new-distance extension is center, treated separately.')
