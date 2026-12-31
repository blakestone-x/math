def prime(n):
 return n>1 and all(n%d for d in range(2,int(n**.5)+1))
def test(r,s,eps,p):
 e=(s-(r-(r%2) if eps==1 else r+2-(r%2)))//2
 if e<0:return None
 m=s-1; k0=0 if eps==1 else 1
 roots=[(i*s+(eps==1))%p for i in (range(1,r-1) if eps==1 else range(r))]
 if r%2==0: roots.append((-m*pow(2,-1,p))%p)
 assert len(roots)==m-2*e and len(set(roots))==len(roots)
 def q(t):
  z=1
  for a in roots:z=z*(t-a)%p
  return z
 def trim(a):
  while a and not a[-1]:a.pop()
  return a
 def add(a,b):return trim([((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0))%p for i in range(max(len(a),len(b)))])
 def scl(a,c):return trim([v*c%p for v in a])
 def mul(a,b):
  z=[0]*(len(a)+len(b)-1)
  if not a or not b:return []
  for i,v in enumerate(a):
   for j,u in enumerate(b):z[i+j]=(z[i+j]+v*u)%p
  return trim(z)
 def rem(a,b):
  a=a[:]
  while len(a)>=len(b):
   c=a[-1]*pow(b[-1],-1,p)%p
   a=add(a,[0]*(len(a)-len(b))+scl(b,-c))
  return a
 def gcd(a,b):
  while b:a,b=b,rem(a,b)
  return scl(a,pow(a[-1],-1,p)) if a else []
 def divx(a):
  assert not a[0]
  return a[1:]
 # P_j in x, explicit recurrence up to needed k. E_j in w for gcd.
 kmax=k0+e+1
 P=[[1],[0,1]]
 for j in range(1,kmax):P.append(scl(add([0]+scl(P[-1],2*j+1),scl(P[-2],-j)),pow(j+1,-1,p)))
 U=[[1],[0,((2*(m-k0)+1)*pow(m-k0,-1,p))%p]]
 for j in range(1,kmax-k0):
  a=m-k0-j; U.append(scl(add([0]+scl(U[-1],2*a+1),scl(U[-2],-a-1)),pow(a,-1,p)))
 fact=[1]
 for j in range(1,m+1):fact.append(fact[-1]*j%p)
 G={}; Y={}
 for k in range(k0,kmax+1):
  H=mul(P[k],U[k-k0]);H=divx(H) if k0 else H
  assert all(v==0 for v in H[1::2]);H=H[::2]
  c=(-1)**(k-k0)*fact[k]*fact[m-k]*pow(fact[m-k0],-1,p)*q(-k0)*pow(q(-k),-1,p)
  G[k]=scl(H,c);Y[k]=(m*pow(2,-1,p)-k)**2%p
  assert len(G[k])==k-k0+1
 def cert(kend):
  K=list(range(k0,kend+1)); C=[]
  if len(set(Y[k] for k in K))!=len(K):
   assert Y[K[-1]]==Y[K[-2]]
   C=add(G[K[-1]],scl(G[K[-2]],-1))
  else:
   for k in K:
    den=1
    for l in K:
     if k!=l:den=den*(Y[k]-Y[l])%p
    C=add(C,scl(G[k],pow(den,-1,p)))
  assert len(C)==kend-k0+1
  return C
 C=cert(kmax)
 # all relevant normalized Legendre polynomials in w, common gcd
 a,b=[1],[1]; common=[]
 j0=s if eps==1 else s-1
 for j in range(2,(r-1)*s-(eps==-1)+1):
  z=add(scl(([0]+b) if j%2==0 else b,2*j-1),scl(a,-(j-1)**2))
  a,b=b,z
  if j>=j0 and (j-j0)%s==0:common=gcd(common,b)
 if not common:raise AssertionError('zero gcd')
 # remove excluded w=0,1 powers
 for v in (0,1):
  factor=[(-v)%p,1]
  while len(common)>1 and not rem(common,factor):
   # exact polynomial quotient
   z=[0]*(len(common)-1);a=common[:]
   for i in range(len(z)-1,-1,-1):
    z[i]=a[i+1];a[i]=(a[i]-z[i]*factor[0])%p
   assert a[0]==0
   common=trim(z)
 # squarefree radical via gcd with w^(p^2)-w since source w∈Fp².
 def modpow(a,n,m):
  b=[1]
  while n:
   if n&1:b=rem(mul(b,a),m)
   a=rem(mul(a,a),m);n//=2
  return b
 common=gcd(common,add(modpow([0,1],p*p,common),[0,p-1])) if len(common)>1 else [1]
 assert not rem(C,common),(r,s,eps,p,C,common)
 if e>=1:
  # lambda^s=1 means w=(2+lambda+lambda^-1)/4. Test via Chebyshev.
  # recurrence S_0=2,S_1=4w−2, S_i=(4w−2)S_(i−1)−S_(i−2).
  a,b=[2],[p-2,4]
  for j in range(2,s+1):a,b=b,add(mul([p-2,4],b),scl(a,-1))
  restricted=gcd(common,add(b,[p-2]))
  assert not rem(cert(kmax-1),restricted)
 return len(common)-1

N=0; A=0; maxpairs=0
for p in range(7,601):
 if not prime(p):continue
 for eps in (1,-1):
  for r in range(3,p+1):
   if (p-eps)%(2*r):continue
   s=(p-eps)//r
   v=test(r,s,eps,p)
   if v is None:continue
   N+=1; A+=v;maxpairs=max(maxpairs,v)
print('PASS',N,'admissible cases;',A,'distinct inverse-pair parameters; max',maxpairs)

