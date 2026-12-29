from math import gcd
from functools import cmp_to_key
from itertools import combinations
def T(v):x,y=v;return -y,x-y
def neg(v):return -v[0],-v[1]
def mul(v,k):return v[0]*k,v[1]*k
def primitive(v):g=gcd(*v);return v[0]//g,v[1]//g
def Q(v):x,y=v;return x*x-x*y+y*y
def sign(v):x,y=v;return -x*y*(x-y)
def orbit(v):return [v,T(v),T(T(v)),neg(v),neg(T(v)),neg(T(T(v)))]
def det(a,b):return a[0]*b[1]-a[1]*b[0]
def half(v):return int(v[1]<0 or (v[1]==0 and v[0]<0))
def cmp(a,b):return half(a)-half(b) or -det(a,b)
def canonical(v):return neg(v) if half(v) else v
def polygon(edges):
 e=sorted(edges,key=cmp_to_key(cmp));V=[];x=y=0
 for a,b in e:V.append((x,y));x+=a;y+=b
 assert (x,y)==(0,0)
 return e,V,sum(det(V[j],V[(j+1)%len(V)]) for j in range(len(V)))
def zonotope_area2(segments):
 return 2*sum(abs(det(a,b)) for a,b in combinations(segments,2))
cases=edges=halfplanes=bm=0
for f in [[],[(2,0),(7,1),(-1,0),(-8,-1)],[(2,0),(1,1),(-1,2),(-2,-1),(0,-2)]]:
 banned={v for u in f for v in orbit(primitive(u))}
 seen=set();packages=[]
 for x in range(-20,21):
  for y in range(-20,21):
   v=(x,y)
   if gcd(x,y)!=1 or v in seen or v in banned:continue
   O=orbit(v);seen.update(O)
   assert len(set(O))==6 and all(Q(u)==Q(v) for u in O)
   assert sum(u[0] for u in O[:3])==sum(u[1] for u in O[:3])==0
   assert all(sign(u)==sign(v) for u in O[:3])
   if sign(v)<0:v=neg(v)
   O=orbit(v)
   assert all(sign(u)>=0 for u in O[:3]) and all(sign(u)<=0 for u in O[3:])
   packages.extend([(9*Q(v),O[:3]),(49*Q(v),[mul(u,2) for u in O[3:]])])
 packages.sort(key=lambda x:x[0])
 for m in range(1,61):
  E=[u for _,p in packages[:m] for u in p]+f
  e,V,A=polygon(E);n=len(e)
  assert A>0 and len({primitive(u) for u in e})==n and not any(neg(u) in e for u in e)
  for i,u in enumerate(e):
   for j,v in enumerate(V):
    q=det(u,(v[0]-V[i][0],v[1]-V[i][1]))
    assert q==0 if j in [i,(i+1)%n] else q>0
    halfplanes+=1
  groups={}
  for u in e:groups.setdefault(canonical(primitive(u)),[]).append(gcd(*u))
  assert all(len(g)<=2 and (len(g)==1 or len(set(g))==2) for g in groups.values())
  Z=zonotope_area2(list(groups));W=zonotope_area2([v for v,g in groups.items() if len(g)==2])
  D=zonotope_area2([mul(v,sum(g)) for v,g in groups.items()])
  # independently verify finite BM squared version using exact twice areas
  a=D-Z-4*W
  assert a>=0 and a*a>=16*Z*W and D<=6*A
  bm+=1
  # integer shear
  for k in range(n*(n-1)+1):
   if len({(x+k*y)**2+y*y for x,y in e})==n:break
  else:assert False
  cases+=1;edges+=n
print(cases,edges,halfplanes,bm)
