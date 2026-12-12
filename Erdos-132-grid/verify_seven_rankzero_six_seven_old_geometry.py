from collections import Counter
from itertools import combinations,permutations
from sympy import QQ,Poly,Symbol,cyclotomic_poly
from sympy.polys.rings import ring
x=Symbol('x');R,y=ring('y',QQ)
T=[2*R.one,y]
for j in range(2,50):T.append(y*T[-1]-T[-2])
def field(m):
 cyclo=Poly(cyclotomic_poly(m,x),x,domain=QQ)
 h=cyclo.degree()//2
 P=cyclo.nth(h)*R.one+sum(cyclo.nth(h+j)*T[j] for j in range(1,h+1))
 return QQ.algebraic_field((Poly(P.as_expr(x),x,domain=QQ),x))

def geometry(m,Pals):
 K=field(2*m);O,Z=K.one,K.zero;u=K.unit
 S=O-u*u/4
 C=[2*O,u];U=[Z,O]
 for j in range(2,2*m):C.append(u*C[-1]-C[-2]);U.append(u*U[-1]-U[-2])
 D=[2*O-C[2*j] for j in range(1,m//2+1)]
 Pal=[{D[j-1] for j in P} for P in Pals]
 E=set().union(*Pal)
 points={(Z,Z)}
 def orbit(X,Y):
  if X*X+S*Y*Y==O:return
  for j in range(m):
   c=C[2*j]/2;s=U[2*j]
   for y in [Y,-Y]:points.add((X*c-S*y*s,X*s+y*c))
 def screen(X,Y,axis):
  vals=[O+X*X+S*Y*Y-X*C[2*j]-2*S*Y*U[2*j] for j in range(m)]
  counts=Counter(vals)
  if not axis and len(counts)!=m:return
  for P in Pal:
   n=7-sum(counts[d] for d in P)
   if n<=0 or sum(sorted((c for d,c in counts.items() if d not in P),reverse=True)[:8-len(P)])>=n:
    orbit(X,Y);return
 T=[(a,a-b,a-c) for a,b,c in permutations(E,3)]
 for g in range(1,m//3+1):
  for h in range(g,(m-g)//2+1):
   j,k=2*g,2*(g+h)
   a,b=C[j]-2*O,2*S*U[j]
   c,d=C[k]-2*O,2*S*U[k]
   den=a*d-b*c;den2=den*den;assert den
   for e,A,B in T:
    X=A*d-B*b;Y=a*B-c*A
    if (O-e)*den2+X*X+S*Y*Y-2*X*den:continue
    screen(X/den,Y/den,False)
 for k in [0,1]:
  H=set(C[(2*j-k)%(2*m)] for j in range(m)); Rs=set()
  for a,b in combinations(H,2):
   for d,e in permutations(E,2):
    r=(d-e)/(b-a)
    if r in [Z,O,-O] or O+r*r-r*a!=d:continue
    Rs.add(r)
  for r in Rs:screen(r*C[k]/2,r*U[k],True)
 print("POOL",m,len(points),flush=True)
 for P,PS in zip(Pals,Pal):
  prof=[]
  for X,Y in points:
   L=[O+X*X+S*Y*Y-X*C[2*j]-2*S*Y*U[2*j] for j in range(m)]
   gp={}
   for j,v in enumerate(L):
    if v not in PS:gp[v]=gp.get(v,0)|(1<<j)
   old=((1<<m)-1)^sum(gp.values())
   maxnew=8-len(P)
   if old.bit_count()+sum(sorted((a.bit_count() for a in gp.values()),reverse=True)[:maxnew])>=7:prof.append((X,Y,gp))
  Cs=[sum(1<<i for i in range(m) if min(abs(i-j),m-abs(i-j)) in P) for j in range(m)]
  nc,raw,palcap,paircap=0,0,0,0
  def dfs(a,t,used):
   nonlocal nc,raw,palcap,paircap
   if not t:
    nc+=1
    want=[((X,Y),frozenset(v for v,k in gp.items() if used&k)) for X,Y,gp in prof]
    want=[(p,mp) for p,mp in want if len(mp)<=maxnew]
    raw=max(raw,len(want))
    if len(want)<10:return
    extras=set().union(*(mp for p,mp in want))
    for q in combinations(extras,min(len(extras),maxnew)):
     q=set(q);V=[p for p,mp in want if mp<=q]
     palcap=max(palcap,len(V))
     assert len(V)<10, (m,P,used,q)
    return
   while a.bit_count()>=t:
    b=a&-a;a^=b
    dfs(a&Cs[b.bit_length()-1],t-1,used|b)
  dfs((1<<m)-1,7,0)
  print("RESULT",m,P,nc,len(prof),raw,palcap,paircap,flush=True)

from collections import defaultdict
palettes=defaultdict(list)
for row in open('seven-rankzero-palettes.txt'):
 p,m,*P=row.split()
 assert p=='P'
 P=set(map(int,P))
 if len(P) in (6,7):palettes[int(m)].append(P)
assert {m:Counter(map(len,P)) for m,P in palettes.items()}=={12:{6:1},13:{6:1},14:{6:1,7:1},15:{7:1},16:{7:7},17:{7:8},18:{7:3}}
for m,P in palettes.items():geometry(m,P)
