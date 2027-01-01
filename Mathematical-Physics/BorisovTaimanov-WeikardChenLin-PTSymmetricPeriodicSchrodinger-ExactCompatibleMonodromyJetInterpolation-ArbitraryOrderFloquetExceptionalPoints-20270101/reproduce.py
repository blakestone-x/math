import sympy as s
import itertools
w=s.symbols("w", real=True)
i=s.I
I=s.eye(2)
D=s.diag(1,i); S=s.diag(1,-1)
def conj(M): return M.applyfunc(s.conjugate)
def reduce(M,n): return M.applyfunc(lambda x:s.expand(x).series(w,0,n).removeO().expand())
def assertzero(M): assert all(s.expand(x)==0 for x in M), M
E=s.Matrix([[0,1],[0,0]]);F=E.T
# Explicit trace target and physical involution; exact formal polynomials.
count=0
for a,k,slope in itertools.product([s.Integer(-2),s.Integer(2),s.Rational(3,5)],[1,2,3,7],[-3,2]):
    d=a+slope*w**k
    C=s.Matrix([[d/2,i],[i*(1-d*d/4),d/2]])
    G=D*C*D.inv()
    assert s.expand(C.det())==1
    assertzero(S*conj(G)*S*G-I)
    assert s.expand(s.trace(G)-d)==0
    assert G[0,1]!=0
    count+=1
print("PASS exact trace/physical-involution targets:",count)
# Truncated two-chain logarithm. Degree N=m, exponential stops at square.
count=0
for m in range(2,11):
 for p in range(1,m//2+1):
  for mu,b in itertools.product([-1,1],[-2,3]):
   n=m+1
   X=i*(w**p*E+b*w**(m-p)*F)
   C=reduce(mu*(I+X+X*X/2),n)
   assertzero(reduce(conj(C)*C-I,n))
   assert s.expand(s.trace(C)-2*mu+mu*b*w**m)==0
   V=C-mu*I
   assert s.expand(V.det()).coeff(w,m)==b
   assert min(min(s.Poly(v,w).monoms())[0] for v in V if v!=0)==p
   count+=1
print("PASS exact two-chain trace/determinant/entry orders:",count)
# Fixed-row construction on local real factor, including nilpotent entries.
count=0
for r,t in itertools.product([0,1,2+i],[-1,3*i,w+i]):
 B=s.Matrix([[1,r+w],[0,1]])*s.Matrix([[1,0],[t+w,1]])
 g=conj(B).inv()*B
 g=g.applyfunc(s.expand)
 assertzero(conj(g)*g-I)
 # Start from arbitrary constant basis of fixed vectors, obtained by averaging.
 g0=g.subs(w,0)
 rows=[(v+conj(v)*g0)/2 for v in [s.Matrix([[1,0]]),s.Matrix([[0,1]]),s.Matrix([[i,0]]),s.Matrix([[0,i]])]]
 for a,b in itertools.combinations(rows,2):
  if s.simplify(s.Matrix.vstack(a,b).det())!=0:
   break
 else: raise RuntimeError("fixed rows span failure")
 B0=s.Matrix.vstack((a+conj(a)*g)/2,(b+conj(b)*g)/2).applyfunc(s.expand)
 assertzero(conj(B0)*g-B0)
 det=s.simplify(B0.det())
 assert s.simplify(det-conj(s.Matrix([[det]]))[0])==0
 B1=s.diag(1/det,1)*B0
 assert all(s.simplify(x)==0 for x in conj(B1)*g-B1)
 assert s.simplify(B1.det())==1
 count+=1
print("PASS exact fixed-row Hilbert-90 tests:",count)
