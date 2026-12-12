from itertools import combinations,product
from collections import Counter
from sympy import QQ,Poly,symbols
from sympy.polys.rings import ring
RR,t=ring('t',QQ); one=RR.one; z=RR.zero
E=1+3*t*t
def rot(P):
 x,y=P
 return ((x-3*y)/2,(x+y)/2)
def orbit(P):
 L=[P]
 for k in range(5):L.append(rot(L[-1]))
 assert rot(L[-1])==P
 return L
V=orbit((E,z))+orbit((1-3*t*t,2*t))
assert len(V)==12 and len(set((str(x),str(y))for x,y in V))==12
def norm(P):x,y=P;return x*x+3*y*y
def dist(a,b):return norm((a[0]-b[0],a[1]-b[1]))
N=[norm(v)for v in V];assert all(v==E*E for v in N)
L=list(dict.fromkeys(str(dist(a,b))for a,b in combinations(V,2)));D=[RR.from_expr(s) for s in L]; assert len(D)==9
full=V
def examine(holes):
 V=[P for j,P in enumerate(full)if j not in holes]
 assert len(V)==10 and set(map(str,(dist(a,b)for a,b in combinations(V,2))))==set(map(str,D))
 A,B,C=V[:3]
 a,b=2*(B[0]-A[0]),6*(B[1]-A[1])
 c,d=2*(C[0]-A[0]),6*(C[1]-A[1]); den=a*d-b*c
 assert den
 bad=[E,den,*D,*[x-y for x,y in combinations(D,2)]]
 allow=full+[(z,z)];reflected=orbit((1-3*t*t,-2*t));stats=Counter();out=[]
 def strip(p,fs):
  for f in fs:
   while p and p.degree()>0:
    g=p.gcd(f)
    if g.degree()==0:break
    p=p.exquo(g)
  return p
 for idx,(i,j,k) in enumerate(product(range(9),repeat=3)):
  l,m,n=D[i],D[j],D[k]
  U=l-m; W=l-n # base anchors all lie on a single common circle
  X=U*d-b*W; Y=a*W-U*c
  if any(X==v[0]*den and Y==v[1]*den for v in allow):
   stats['covered identity']+=1;continue
  G=strip(norm((X-A[0]*den,Y-A[1]*den))-l*den*den,bad)
  if G and G.degree()==0:
   stats['initial impossible']+=1;continue
  for P in V[3:]:
   K=norm((X-P[0]*den,Y-P[1]*den))
   F=one
   for h in D:
    F*=K-h*den*den
    if G:F=F%G
   G=strip(G.gcd(F) if G else F,bad)
   if G and G.degree()==0:break
  if G and G.degree()>0:
   for x,y in allow:
    G=strip(G,[(X-x*den).gcd(Y-y*den)])
  if G and G.degree()==0:
   stats['covered other']+=1;continue
  if G:
   g=Poly(G.as_expr(),symbols('t'),domain=QQ)
   if g.count_roots(QQ(0),QQ(1,6))==0:
    stats['outside']+=1;continue
   ids=[i for i,(x,y) in enumerate(reflected) if X==x*den and Y==y*den]
   if not ids:
    Q=norm((X,Y))-E*E*den*den
    assert Q%G==0,(holes,idx,G,Q)
    ids=[-1]
   assert len(ids)==1,(idx,G)
   out.append((idx,ids[0],str(G.monic())))
  else:
   raise AssertionError(('generic extra',idx))
 assert sum(stats.values())+len(out)==729
 print('holes',holes,'STATS',dict(sorted(stats.items())),'reflected rows',[(i,j)for i,j,F in out],flush=True)
 assert stats=={'covered identity':19,'covered other':447,'initial impossible':257}
 assert len(out)==6 and {j for i,j,F in out}==set(range(6))
for hs in [(6,6+i)for i in (1,2,3)]+[(0,6+i)for i in range(6)]:
 examine(hs)
print('PASS: every additional point on the common circle or at its center.')
