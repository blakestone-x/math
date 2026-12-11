from itertools import product,combinations
p=151;z=next(a for a in range(2,p) if pow(a,15,p)==1 and pow(a,5,p)!=1 and pow(a,3,p)!=1)
V=[(pow(z,i,p),pow(z,-i,p)) for i in range(14)]
def dist(a,b):return (a[0]-b[0])*(a[1]-b[1])%p
D={dist(V[0],v) for v in V[1:]};assert len(D)==7 and 0 not in D and 1 not in D
cand={(0,0)};trials=0
for i,j,k in combinations(range(7),3):
 a,b,c=V[i],V[j],V[k];u=((b[1]-a[1])%p,(b[0]-a[0])%p);v=((c[1]-a[1])%p,(c[0]-a[0])%p);det=(u[0]*v[1]-u[1]*v[0])%p;assert det
 inv=pow(det,-1,p)
 for r,s,q in product(D,repeat=3):
  h=(r-s)%p;l=(r-q)%p;x=(((h*v[1]-l*u[1])*inv)%p,((u[0]*l-v[0]*h)*inv)%p);trials+=1
  if dist(x,a)==r:cand.add(x)
surv={x for x in cand if len({dist(x,v) for v in V}-D-{0})<=2};extras=surv-set(V)
print('p',p,'root15',z,'old',sorted(D),'trials',trials,'candidates',len(cand),'survivors',len(surv),'extras',extras)
assert extras=={(0,0),(pow(z,14,p),pow(z,-14,p))}
print('PASS regular15-minus-one core extends only by center and missing vertex under at most9 distances: maximum16 points.')
