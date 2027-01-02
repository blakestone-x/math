from itertools import product,combinations,permutations
from collections import Counter
import sympy as sp
q=3
pts=list(product(range(q),repeat=2))
def add(x,y):return tuple((a+b)%q for a,b in zip(x,y))
lines=set()
for a in pts:
 for b in pts[1:]:
  lines.add(frozenset(add(a,tuple(t*c%q for c in b))for t in range(q)))
assert len(lines)==12
counts=Counter()
for n in range(1,10):
 for S in combinations(pts,n):
  S=frozenset(S);counts['line' if any(L<=S for L in lines)else str(n)]+=1
assert counts=={'1':9,'2':36,'3':72,'4':54,'line':340},counts
print('All 511 supports exact:',counts)
# All affine maps, directly verify line-free orbit counts.
G=[]
for a,b,c,d in product(range(q),repeat=4):
 if (a*d-b*c)%q:
  for u,v in pts:
   G.append({(x,y):((a*x+b*y+u)%q,(c*x+d*y+v)%q) for x,y in pts})
assert len(G)==432
for S,n in [({(0,0)},1),({(0,0),(0,1)},2),({(0,0),(0,1),(1,0)},3),({(0,0),(0,1),(1,0),(1,1)},4)]:
 orb={frozenset(g[z]for z in S)for g in G}
 assert len(orb)==counts[str(n)]
 print('Affine orbit size',n,len(orb))
w=(-1+sp.sqrt(3)*sp.I)/2
z=sp.symbols('z',real=True)
def simp(a):return a.applyfunc(sp.simplify)
def A(q,b):
 a=sp.zeros(3)
 for k in range(3):a[(2*q-k)%3,k]=w**((2*b*(q-k))%3)
 return simp(a)
As={s:A(*s)/3 for s in pts}
assert all(simp((3*a)**2)==sp.eye(3) for a in As.values())
# Direct partial transpose of each Bell projector and exact block-coordinate recovery.
for a,b in pts:
 P=sp.zeros(9)
 for r,s in pts:
  P[3*r+(s+a)%3,3*s+(r+a)%3]=w**(b*(r-s)%3)/3
 # t block index order |k+t/2,t/2-k>.
 for t in range(3):
  idx=[3*((k+2*t)%3)+((2*t-k)%3) for k in range(3)]
  assert simp(P.extract(idx,idx))==As[(a,b)]
print('All 27 direct partial-transpose blocks exact PASS')
assert simp(sum(As.values(),sp.zeros(3)))==sp.eye(3)
def block(S):return simp(sum((As[s]for s in S),sp.zeros(3)))
O=[[(0,0),(0,1),(1,0)],[(0,2),(2,0),(2,2)],[(1,1),(1,2),(2,1)]]
B=[block(s)for s in O]
p=z**3-z**2+sp.Rational(1,9)
for b in B:
 assert sp.expand(b.charpoly().as_expr().subs(b.charpoly().gen,z)-p)==0
assert simp(B[0]*B[1]-B[1]*B[0])==sp.zeros(3)
for a,b in [(sp.Rational(-3,10),sp.Rational(-29,100)),(sp.Rational(44,100),sp.Rational(45,100)),(sp.Rational(84,100),sp.Rational(85,100))]:
 assert p.subs(z,a)*p.subs(z,b)<0
print('Triangle orbit matrices, commutator, characteristic polynomials, root signs exact PASS')
O=[[(0,0),(0,1),(1,0),(1,1)],[(0,2),(1,2),(2,0),(2,1)],[(2,2)]]
C=[block(s)for s in O]
a=(1-sp.sqrt(3))/3;b=sp.Rational(2,3);c=(1+sp.sqrt(3))/3
x=2-sp.sqrt(3);mu=2-2*sp.sqrt(3)/3
assert simp(C[0]*C[2]-C[2]*C[0])==sp.zeros(3)
assert sp.expand(C[0].charpoly().as_expr().subs(C[0].charpoly().gen,z)-(z-a)*(z-b)*(z-c))==0
v=sp.Matrix([1,-sp.conjugate(w),0])
assert simp(C[0]*v-b*v)==sp.zeros(3,1)
assert simp(C[2]*v+v/3)==sp.zeros(3,1)
assert sp.simplify(a+c*x)==0 and sp.simplify(b*(1+x)-mu)==0 and sp.simplify(c+a*x-mu)==0
w2=x;w3=sp.sqrt(3)-1
assert sp.simplify(w2+w3)==1 and sp.simplify(w2*b+w3*a)==0
assert sp.simplify(w2*b+w3*c-mu)==0
print('Cap exact commuting/eigen/dual identities PASS')
