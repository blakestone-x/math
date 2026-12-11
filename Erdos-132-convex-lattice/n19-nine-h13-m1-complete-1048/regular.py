from itertools import product
p=1009
# Quadratic extension represented a+b*u, u^2=11 (nonsquare).
nu=next(a for a in range(2,p) if pow(a,(p-1)//2,p)==p-1)
def add(x,y):return ((x[0]+y[0])%p,(x[1]+y[1])%p)
def neg(x):return (-x[0]%p,-x[1]%p)
def sub(x,y):return add(x,neg(y))
def mul(x,y):return ((x[0]*y[0]+nu*x[1]*y[1])%p,(x[0]*y[1]+x[1]*y[0])%p)
def sc(x,a):return (x[0]*a%p,x[1]*a%p)
def sqrt(a):
 for x in range(p):
  if x*x%p==a:return (x,0)
 for y in range(p):
  if nu*y*y%p==a:return (0,y)
 assert False
root=next(x for x in range(2,p) if pow(x,9,p)==1 and pow(x,3,p)!=1)
z=[pow(root,k,p) for k in range(9)];cs=[(z[k]+z[-k])%p for k in range(5)];old={(2-c)%p for c in cs[1:]};D={(x,0) for x in old};one=(1,0);zero=(0,0)
rs=set()
for c,d in product(cs,old):
 delta=(c*c-4*(1-d))%p;s=sqrt(delta)
 for sg in (s,neg(s)):rs.add(sc(add((c,0),sg),pow(2,-1,p)))
print('field',p,'nonsquare',nu,'root',root,'old',sorted(old),'radiusroots',len(rs),flush=True)
V=[((q,0),(z[-i],0)) for i,q in enumerate(z)]
def dist(v,w):return mul(sub(v[0],w[0]),sub(v[1],w[1]))
P=set((sc(r,z[a]),sc(r,z[-a])) for r in rs for a in range(9));P.difference_update(V);P.add((zero,zero));P=sorted(P)
ns=[frozenset(dist(v,w) for w in V)-D for v in P];P=[v for v,N in zip(P,ns) if len(N)<=4];ns=[frozenset(dist(v,w) for w in V)-D for v in P]
print('candidatepoints',len(P),'newsizes', {k:sum(len(N)==k for N in ns) for k in range(5)},flush=True)

# A unique diameter parent must be the fixed polygon vertex of the radial reflection.
DD=dist(V[0],V[4]);targets=[0,4,5]
sets=[[i for i,v in enumerate(P)if dist(v,V[j])==DD and sc(v[0],pow(z[j],-1,p))==sc(v[1],pow(z[-j],-1,p))]for j in targets]
assert list(map(len,sets))==[2,2,2]
valid=[];trials=0
for a,b,c in product(*sets):
 trials+=1
 if len({a,b,c})<3:continue
 nn=ns[a]|ns[b]|ns[c]|({dist(P[a],P[b]),dist(P[a],P[c]),dist(P[b],P[c])}-D)
 if len(nn)<=4:valid.append((a,b,c))
assert trials==8 and not valid
assert len(rs)==34 and len(P)==298 and nu==11 and root==337
import json
json.dump(dict(radii=sorted(rs),nu=nu),open('regular-roots.json','w'))
print('PASS regular C9: two candidate residues per unique parent, eight triples, zero compatible; exact reflection restriction.')
