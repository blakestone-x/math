from itertools import permutations,combinations
from functools import lru_cache

def polyadd(a,b):
 c=[0]*max(len(a),len(b))
 for i,x in enumerate(a):c[i]+=x
 for i,x in enumerate(b):c[i]+=x
 while len(c)>1 and c[-1]==0:c.pop()
 return tuple(c)
def polyn(a):return tuple(-x for x in a)
def polymul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 while len(c)>1 and c[-1]==0:c.pop()
 return tuple(c)
def tpow(n,c=1):return (0,)*n+(c,)
def coeff(p,i):return p[i] if i<len(p) else 0

def partitions(n,m=1):
 if n==0:yield ()
 for k in range(m,n+1):
  for t in partitions(n-k,k):yield (k,)+t
def cycles(part):
 p=[];j=0
 for k in part:p.extend(list(range(j+1,j+k))+[j]);j+=k
 return tuple(p)
def perm_mask(m,p):
 return sum(1<<p[i] for i in range(len(p)) if m>>i&1)
def gf2rank(vs):
 B={}
 for v in vs:
  while v:
   p=v.bit_length()-1
   if p in B:v^=B[p]
   else:B[p]=v;break
 return len(B)
def audit(name,n,rank,pers):
 E=(1<<n)-1
 R=[rank(i) for i in range(1<<n)]
 flats=[i for i in range(1<<n) if all((i>>j&1) or R[i|1<<j]>R[i] for j in range(n))]
 flats.sort(key=lambda x:(R[x],x)); checks=0
 for p in pers:
  fix=[i for i in flats if perm_mask(i,p)==i]
  @lru_cache(None)
  def interval(F,G):return tuple(x for x in fix if F&x==F and x&G==x)
  @lru_cache(None)
  def mu(F,G):
   if F==G:return 1
   return -sum(mu(F,H) for H in interval(F,G) if H!=G)
  @lru_cache(None)
  def chi(F,G):
   c=(0,)
   for X in interval(F,G):c=polyadd(c,tpow(R[G]-R[X],mu(F,X)))
   return c
  @lru_cache(None)
  def P(F,G):
   if F==G:return (1,)
   d=R[G]-R[F];v=(0,)
   for X in interval(F,G):
    if X!=F:v=polyadd(v,polymul(chi(F,X),P(X,G)))
   # t^d P(t^-1)-P(t) = v; high coefficients determine P.
   return tuple(coeff(v,d-i) for i in range((d-1)//2+1))
  @lru_cache(None)
  def Qhat(F,G):
   if F==G:return (1,)
   s=(0,)
   for X in interval(F,G):
    if X!=F:s=polyadd(s,polymul(P(F,X),Qhat(X,G)))
   return polyn(s)
  Y=(0,)
  for X in fix:Y=polyadd(Y,polymul(Qhat(0,X),tpow(5-R[X],-mu(X,E))))
  assert all(coeff(Y,i)==coeff(Y,5-i) for i in range(6)),(name,p,Y)
  points=[x for x in fix if R[x]==1];lines=[x for x in fix if R[x]==2];hyp=[x for x in fix if R[x]==4]
  kernel_trace=sum(sum(x&H==x for x in lines)-sum(x&H==x for x in points) for H in hyp)-(len(lines)-len(points))
  assert coeff(Y,2)-coeff(Y,1)==kernel_trace,(name,p,Y,kernel_trace)
  checks+=1
 print(name,len(flats),checks)
 return checks
s=0
for n in [5,6,7]:
 s+=audit('U5,'+str(n),n,lambda m:min(5,m.bit_count()),[cycles(t) for t in partitions(n)])
for V in [(1,2,4,8,16,3,12),(1,2,4,8,16,3,7),(1,2,4,8,16,3,5,6)]:
 n=len(V);R=[gf2rank(V[i] for i in range(n) if m>>i&1) for m in range(1<<n)]
 # test every automorphism; check basis set invariance only, enough.
 bases={m for m in range(1<<n) if m.bit_count()==5 and R[m]==5}
 pers=[p for p in permutations(range(n)) if all(perm_mask(m,p) in bases for m in bases)]
 s+=audit('GF2'+str(V),n,lambda m:R[m],pers)
print('PASS',s)
