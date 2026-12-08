
from itertools import combinations,product
from sympy import QQ
from sympy.polys.rings import ring
forms=[
 ((0,0),(1,0),(0,1),(1,1),(2,1),(3,1)),
 ((0,0),(0,1),(1,1),(2,1),(1,2),(2,2)),
 ((1,0),(0,1),(1,1),(2,1),(3,1),(2,2))]
def diffs(B):
 P=set()
 for (a,b),(c,d) in combinations(B,2):
  i,j=c-a,d-b
  P.add(max((i,j),(-i,-j)))
 return sorted(P)
def precompute(B,x,y,T,N=None):
 if N is None:
  W=lambda i,j:x**i*y**j
 else:
  a,b=N
  W=lambda i,j:x**(a+i)*y**(b+j)
 D=[2*T-W(i,j)-W(-i,-j) for i,j in diffs(B)]
 A=[(W(i,j),W(-i,-j)) for i,j in B]
 (p,pb),(u,ub),(v,vb),*rest=A
 a,b=ub-pb,u-p
 c,d=vb-pb,v-p
 Q=a*d-b*c;Q2=Q*Q
 assert Q
 return T,D,rest,p,pb,a,b,c,d,Q,Q2
def numerators(inp,ij):
 T,D,rest,p,pb,a,b,c,d,Q,Q2=inp
 i,j,k=ij
 e,f=D[i]-D[j],D[i]-D[k]
 P=d*e-b*f;R=a*f-c*e
 return P,R

from collections import Counter
from sys import argv
def td(f):return max((sum(a) for a in f),default=0)
def keys(f):return tuple(sorted(f.items()))
def reverse(f):
 a,b=f.degrees()
 return f.ring.from_dict({(a-i,b-j):v for (i,j),v in f.items()}).monic()
def curves(B):
 F,x,y=ring('t,u',QQ)
 span=(max(i for i,j in B)-min(i for i,j in B),max(j for i,j in B)-min(j for i,j in B))
 inp=precompute(B,x,y,x**span[0]*y**span[1],span)
 T,D,rest,p,pb,a,b,c,d,Q,Q2=inp
 DD=[d*Q2 for d in D]
 bad=[x,y,Q]+D+[v-w for v,w in combinations(D,2)]
 Pcache={}
 def allowed(f):
  kk=keys(f)
  if kk not in Pcache:Pcache[kk]=all(g.rem(f) for g in bad)
  return Pcache[kk]
 def fac(f):
  assert f
  e=min(i for i,j in f);d=min(j for i,j in f)
  if e or d:f=f.quo(x**e*y**d)
  return [h.monic() for h,n in f.factor_list()[1]]
 C={};pairs=Counter();stats=Counter()
 for i,j,k in product(range(8),repeat=3):
  P,R=numerators(inp,(i,j,k))
  PR=P*R
  unit=PR-Q2
  if not(P or R) or not unit:stats['unit/central formal']+=1;continue
  U=T*(Q2+PR)
  G=U-Q*(P*pb+R*p)-DD[i]
  V=[[U-Q*(P*Pb+R*Pa)-e for e in DD] for Pa,Pb in rest]
  if G:fs=fac(G)
  else:
   gg=[rr for rr in V if all(rr)]
   assert gg
   g0=min(gg,key=lambda L:sum(td(a) for a in L))
   fs=list({keys(f):f for g in g0 for f in fac(g)}.values())
  for f in fs:
   if not allowed(f) or not unit.rem(f):continue
   h=reverse(f)
   if f!=h:
    pairs[td(f)*td(h)]+=1;continue
   V1=[rr for rr in V if all(a.rem(f) for a in rr)]
   if V1:
    L=min(V1,key=lambda w:sum(td(a) for a in w))
    pairs[td(f)*sum(td(a) for a in L)]+=1
   else:
    C.setdefault(keys(f),[f,set()])[1].add((i,j,k))
   stats['allowed']+=1
  stats['pins']+=1
  if j==7 and k==7:print('progress',i,dict(stats),len(C),flush=True)
 bound=sum(a*b for a,b in pairs.items())
 assert not C and bound==[1173738,1152331,1287302][forms.index(B)]
 print("FINAL",B,"continuous curves",len(C),"complex intersection bound",bound,flush=True)
for k in (list(map(int,argv[1:])) or range(3)):curves(forms[k])
