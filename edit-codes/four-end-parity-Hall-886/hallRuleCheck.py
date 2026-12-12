from itertools import product,permutations
from functools import lru_cache
from random import Random
@lru_cache(None)
def ed(x,y):
 r=list(range(len(y)+1))
 for i,a in enumerate(x,1):
  s=[i]
  for j,b in enumerate(y,1): s.append(min(r[j]+1,s[-1]+1,r[j-1]+(a!=b)))
  r=s
 return r[-1]
def rule(x,y,a,b):return a==b or (ed(x+a,y)>=ed(x,y)and ed(x,y+b)>=ed(x,y))
def testpair(x,y,A):
 h=sum(a!=b for a,b in zip(x,y));count=0
 if ed(x,y)!=h:return count
 for a,b in product(A,repeat=2):
  assert rule(x,y,a,b)==(ed(x+a,y+b)==h+(a!=b));count+=1
 return count
for A,N in [('01',6),('012',4)]:
 c=0
 for d in range(N+1):
  W=[''.join(v)for v in product(A,repeat=d)];c+=sum(testpair(x,y,A)for x,y in product(W,repeat=2));ed.cache_clear()
 print('exact pair extensions',A,'through',N,':',c)
rng=Random(846);A='0123';cols=0;real=0
for z in range(300):
 n=rng.randrange(3,8);W=['']*n
 for j in range(12):
  B=[rng.randrange(4)for k in range(n)];keys=sorted(set(B));forbid={s:set()for s in keys}
  for i,x in enumerate(W):
   for k,y in enumerate(W):
    if B[i]!=B[k]:
     for a in A:
      if ed(x+a,y)<ed(x,y):forbid[B[i]].add(a)
  good=[]
  for p in permutations(A,len(keys)):
   L=dict(zip(keys,p));v=[x+L[b]for x,b in zip(W,B)]
   actual=all(ed(x,y)==sum(a!=b for a,b in zip(x,y))for i,x in enumerate(v)for y in v[i+1:])
   hall=all(L[s]not in forbid[s]for s in keys);assert actual==hall
   if actual:good.append(v)
   real+=1
  cols+=1
  if not good:break
  W=rng.choice(good)
 ed.cache_clear()
print('whole prescribed-partition phase sets',cols,'literal assignments',real)
