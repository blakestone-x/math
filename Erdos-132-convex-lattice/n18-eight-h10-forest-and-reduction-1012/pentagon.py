from itertools import combinations,product
from collections import Counter
from sympy import Poly,symbols,QQ,sqrt
g=symbols('g');phi=(1+sqrt(5))/2;K=QQ.algebraic_field(sqrt(5))
P=lambda f:Poly(f,g,domain=K)
one=P(1);zero=P(0);t=P(g);c=P(phi/2);q=one-c*c
C=[one,c];S=[zero,one]
for i in range(2,10):
 C.append(2*c*C[-1]-C[-2]);S.append(2*c*S[-1]-S[-2])
V=[(t**(i%2)*C[i],t**(i%2)*S[i])for i in range(10)]
def norm(X,Y):return X*X+q*Y*Y
def d(a,b):return norm(a[0]-b[0],a[1]-b[1])
N=list(map(lambda xy:norm(*xy),V))
D=list(dict.fromkeys(d(V[i],V[j])for i,j in combinations(range(10),2)));assert len(D)==7
stats=Counter();survivors=[];generic=[]
def strip(F,Q):
 if not F:return F
 if not Q:return one
 while True:
  d=F.gcd(Q)
  if d.degree()==0:return F
  F=F.exquo(d)
lo,hi=QQ(1),QQ(5,4)
for ai,bi,ci in [(0,2,4),(0,2,6)]:
 a,b=V[ai]; c,e=V[bi]; f,z=V[ci]
 A,B,C,E=2*(c-a),2*q*(e-b),2*(f-a),2*q*(z-b)
 Delta=A*E-B*C;assert Delta
 anchor=(ai,bi,ci)
 for ix in [None,*product(range(7),repeat=3)]:
  L,M,R=(D[i]for i in ix) if ix is not None else (zero,zero,zero)
  U=N[bi]-N[ai]+L-M;W=N[ci]-N[ai]+L-R
  X=U*E-B*W;Y=A*W-U*C
  if not X and not Y:
   stats["center"]+=1;continue
  H=norm(X-a*Delta,Y-b*Delta)-L*Delta**2 if ix is not None else zero
  H=strip(H,Delta)
  # real existing sites are not additional vertices; strip their factors.
  existing=[(X-f*Delta).gcd(Y-z*Delta)for f,z in V]
  if any(not e for e in existing):
   stats['identical existing']+=1
   continue
  if H and H.degree()==0:
   stats['initial constant']+=1;continue
  dist=[norm(X-f*Delta,Y-z*Delta)for f,z in V]
  for special in ([None,*[i for i in range(10)if i not in anchor]] if ix is not None else [ai]):
   G=H
   for j in range(10):
    if j==special or (ix is not None and j in anchor):continue
    F=one
    for v in D:
     z=dist[j]-v*Delta**2
     F=F*z if not G else (F*z).rem(G)
    if special is not None:F=F*(dist[j]-dist[special])
    G=G.gcd(F)
    if G and not G.degree():break
   if not G:
    generic.append((anchor,ix,special,X.as_expr(),Y.as_expr(),Delta.as_expr()));continue
   for e in existing:G=strip(G,e)
   G=strip(G,Delta*(t-one))
   G=strip(G,X.gcd(Y))
   if G.degree()>0:survivors.append((anchor,ix,special,G.as_expr()))
   else:stats['constant']+=1
 print(anchor,stats,'generic',len(generic),'survivors',len(survivors),flush=True)
assert not generic
seen=set()
for anchor,ix,special,F in survivors:
 if F in seen:continue
 seen.add(F)
 G=Poly((F*F.xreplace({sqrt(5):-sqrt(5)})).expand(),g,domain=QQ)
 assert G and G.count_roots(lo,hi)==0,(anchor,ix,special,F)
print('PASS: every possible extra site is the common center; at most eleven total.',len(survivors),len(seen))
