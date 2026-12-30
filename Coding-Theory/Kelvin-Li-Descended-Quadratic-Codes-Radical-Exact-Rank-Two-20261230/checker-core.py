import itertools, math
def gf(p,e,poly):
 q=p**e
 def digits(x,n=e):
  return [(x//p**i)%p for i in range(n)]
 def pack(a): return sum((v%p)*p**i for i,v in enumerate(a))
 def add(x,y): return pack(a+b for a,b in zip(digits(x),digits(y)))
 def mul(x,y):
  a,b=digits(x),digits(y); c=[0]*(2*e-1)
  for i in range(e):
   for j in range(e):c[i+j]=(c[i+j]+a[i]*b[j])%p
  for i in range(2*e-2,e-1,-1):
   for j in range(e):c[i-e+j]=(c[i-e+j]-c[i]*poly[j])%p
  return pack(c[:e])
 def powr(x,n):
  y=1
  while n:
   if n&1:y=mul(y,x)
   x=mul(x,x);n//=2
  return y
 return q,add,mul,powr
def rref_subspaces(p,d):
 pp=[p**i for i in range(d)]
 mask=p**d
 if p==2:
  def add(a,b):return a^b
 else:
  digs=[[(i//pp[j])%p for j in range(d)] for i in range(mask)]
  sums=[[sum(((a[j]+b[j])%p)*pp[j] for j in range(d)) for b in digs] for a in digs]
  def add(a,b):return sums[a][b]
 for t in range(d+1):
  for piv in itertools.combinations(range(d),t):
   rec=[(i,j) for i,k in enumerate(piv) for j in range(k+1,d) if j not in piv]
   for vals in itertools.product(range(p),repeat=len(rec)):
    rows=[pp[k] for k in piv]
    for (i,j),v in zip(rec,vals):rows[i]+=v*pp[j]
    span=[0]
    for row in rows:
     old=span[:];v=row
     for _ in range(1,p):
      span.extend(add(x,v) for x in old);v=add(v,row)
    yield t,span
def counts(p,e,poly,m,k,kind,prime=False):
 q,add,mul,powr=gf(p,e,poly)
 if kind=='anis' and k==2:
  if p==2:
   c=next(a for a in range(1,q) if all(add(add(mul(x,x),x),a) for x in range(q)))
  else:
   c=next(a for a in range(1,q) if a not in {mul(x,x) for x in range(q)})
 else:c=0
 def Q(x):
  if k==1:return mul(x[0],x[0])
  if kind=='split':return mul(x[0],x[1])
  if p==2:return add(add(mul(x[0],x[0]),mul(x[0],x[1])),mul(c,mul(x[1],x[1])))
  return add(mul(x[0],x[0]),mul(p-1,mul(c,mul(x[1],x[1]))))
 dim=e*(m+1+prime); size=p**dim
 Ns=[n for n in range(1,p) if (p-1)%n==0 and math.gcd(n,(q-1)//(p-1))==1]
 w={n:[0]*size for n in Ns}
 for x in itertools.product(range(q),repeat=m):
  if not prime and not any(x):continue
  for h in range(1,q):
   # sign irrelevant by linear coordinate isomorphism
   v=[mul(h,Q(x))]+[mul(h,a) for a in x]+([h] if prime else [])
   ix=sum(z*q**i for i,z in enumerate(v))
   for N in Ns:
    if powr(h,(q-1)//N)==1:w[N][ix]+=1
 M=[0]*(dim+1); checks=0
 for s,H in rref_subspaces(p,dim):
  z=sum(w[1][i] for i in H);M[s]=max(M[s],z);checks+=1
  for N in Ns:assert z==N*sum(w[N][i] for i in H)
 if not prime and kind=='anis':
  D=e*(m-k)
  for s,z in enumerate(M):
   j=min(D,s);t=s-j
   assert z==p**j*(p**t-p**max(0,t-e*k)-p**max(0,t-e)+q)-(q-1),(p,e,m,k,s,z)
 return M,checks,len(Ns)
fixtures=[(2,2,[1,1],1,1,'anis',False),(2,2,[1,1],2,1,'anis',False),(2,2,[1,1],2,2,'anis',False),(2,2,[1,1],2,2,'split',False),(2,2,[1,1],3,2,'split',False),(2,2,[1,1],1,1,'anis',True),(2,2,[1,1],2,1,'anis',True),(2,2,[1,1],2,2,'anis',True),(2,3,[1,1,0],1,1,'anis',False),(3,2,[1,0],1,1,'anis',False),(3,3,[1,2,0],1,1,'anis',False),(3,1,[0],2,2,'anis',False),(3,1,[0],3,2,'split',False)]
out={}; total=0;scale=0
for f in fixtures:
 M,n,c=counts(*f);out[(f[0],f[1],f[3],f[4],f[5],f[6])]=M;total+=n;scale+=n*c
 print(f[:2],f[3:],n,c,M,flush=True)
for p,e,m,k,kind,prime in out:
 if m==k:continue
 base=(p,e,k,k,kind,prime)
 if base not in out:continue
 D=e*(m-k);Mb=out[base]
 for s,z in enumerate(out[(p,e,m,k,kind,prime)]):
  if prime:
   assert z==max(p**j*Mb[s-j] for j in range(max(0,s-len(Mb)+1),min(D,s)+1))
  else:
   j=min(s,D);q=p**e
   assert z+q-1==p**j*(Mb[s-j]+q-1)
print('TOTAL fixtures',len(fixtures),'subspaces',total,'scaling comparisons',scale,flush=True)
