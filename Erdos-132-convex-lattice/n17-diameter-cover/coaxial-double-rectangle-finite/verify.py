#!/usr/bin/env python3
import sympy as s,itertools,collections
u,v=s.symbols("u v")
P=lambda x:s.Poly(x,u,v,domain=s.QQ)
A,B=P(1+u*u),P(1+v*v)
C,D=P(1-u*u),P(2*u)
E,G=P(1-v*v),P(2*v)
L=[];M=[]
for i,j,e in itertools.product((-1,1),repeat=3):
 L.append(j*E*A-i*C*B)
 M.append(-2*i*j*C*E-2*e*D*G)
charts={}
for i,j in itertools.combinations(range(8),2):
 n,t=M[j]-M[i],2*(L[i]-L[j])
 if not t:continue
 g=n.gcd(t)
 n,t=n.exquo(g),t.exquo(g)
 lc=t.LC();n,t=n.mul_ground(1/lc),t.monic()
 charts.setdefault((n,t),[]).append((i,j))
assert len(charts)==17
print("rational shift charts",len(charts))
wall={P(u+v).monic(),P(u*v-1).monic(),P(u*v+1).monic()}
tot_pairs=tot_bound=height=curves=0
generic=collections.Counter()
chart_data=[]
cache={}
def facts(p):
 if p.total_degree()==0:return []
 p=p.monic()
 if p not in cache: cache[p]=[f.monic() for f,e in p.factor_list()[1]]
 return cache[p]
for k,((n,t),ij) in enumerate(charts.items(),1):
 if not n:
  print(k,"shift0",ij)
  continue
 nonzero=set(facts(u*v*(u-v)*(1-u*u)*(1-v*v)*(1+u*u)*(1+v*v)*n*t))
 old=[4*C*C*t*t*B*B,4*D*D*t*t*B*B,4*E*E*t*t*A*A,4*G*G*t*t*A*A]
 cross=[(2*A*B*t*t+A*B*n*n+2*n*t*l+t*t*m)*A*B for l,m in zip(L,M)]
 z=list(dict.fromkeys(old+cross))
 rows=collections.defaultdict(list)
 for i,j in itertools.combinations(range(len(z)),2):
  for f in facts(z[i]-z[j]):
   if f not in nonzero:rows[f].append((i,j))
 hull=[]
 for f,edges in rows.items():
  if len(edges)<len(z)-7:continue
  P0=list(range(len(z)))
  def find(w):
   while P0[w]!=w:w=P0[w]
   return w
  for i,j in edges:P0[find(i)]=find(j)
  c=len({find(i)for i in range(len(z))})
  if c<=7:hull.append((f.as_expr(),c))
 assert len(z)>7 and all(P(f).monic() in wall for f,c in hull)
 live=sorted(set(rows)-wall,key=lambda f:s.default_sort_key(f.as_expr()))
 T=list(itertools.combinations([f.total_degree() for f in live],2))
 tot_pairs+=len(T)
 tot_bound+=sum(a*b for a,b in T)
 height=max(height,max((a*b for a,b in T),default=0))
 curves+=len(hull)
 generic[len(z)]+=1
 chart_data.append((n,t,live))
 print(k,ij,'generic',len(z),'factors',len(rows),'wall curves',hull,
       'physical-superset intersections',len(T))
assert generic=={10:4,11:12} and curves==42
assert (tot_pairs,tot_bound,height)==(13156,880024,196)
print("cached",len(cache),"generic",sorted(generic.items()),"wall curves",curves)
print("intersection clauses",tot_pairs,"Bezout sum",tot_bound,"largest degree product",height)
