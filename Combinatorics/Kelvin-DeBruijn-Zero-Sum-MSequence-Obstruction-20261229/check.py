from itertools import combinations
def words(n):
 L=(1<<n)-1;N=L+1
 out=set(); polys=[]
 for P in range((1<<n)|1,1<<(n+1),2):
  def timesx(a):
   a<<=1
   return a^P if a&N else a
  a=1; powers=[]
  while a not in powers:
   powers.append(a);a=timesx(a)
  if a!=1 or len(powers)!=L:continue
  polys.append(P)
  bits=[a&1 for a in powers]
  assert len({tuple((bits*2)[i:i+n]) for i in range(L)})==L
  starts=[i for i in range(L) if not any((bits*2)[i:i+n-1])]
  assert len(starts)==1
  i=starts[0];s=bits[i:]+bits[:i]+[0]
  assert len({tuple((s*2)[i:i+n]) for i in range(N)})==N
  x=sum(b<<i for i,b in enumerate(s))
  for t in range(N):
   out.add(x)
   x=((x<<1)&((1<<N)-1))|(x>>(N-1))
  assert x==sum(b<<i for i,b in enumerate(s))
 return polys,out
for n in range(2,8):
 p,W=words(n);pairs=0
 for x,y in combinations(W,2):
  pairs+=1
  assert x^y not in W,(n,x,y)
 print(n,len(p),len(W),pairs,p)
