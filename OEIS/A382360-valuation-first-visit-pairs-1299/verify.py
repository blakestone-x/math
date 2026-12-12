def val(x):return (x&-x).bit_length()-1

def queue_run(N):
 c=[0]*128;k=0;c[0]=1
 yield 1,k
 for _ in range(1,N):
  opts=[k+1]+([k-1]if k else [])
  k=min(opts,key=lambda j:(2*c[j]+1)*(1<<j))
  x=(2*c[k]+1)*(1<<k);c[k]+=1
  yield x,k

used={1};literal=[1]
for _ in range(1999):
 k=val(literal[-1]);x=1
 while x in used or abs(val(x)-k)!=1:x+=1
 literal.append(x);used.add(x)
assert literal==[x for x,k in queue_run(2000)]
print('PASS literal least-unused rule versus independent queue model:2000 terms')
published=[1,2,5,6,27,28,87,88,371,372,1303,1304,5717,5718,27099,27100,100637,100638,429041,429042,1676037,1676038]
h={};pending={};N=2000000;triples=0
for i,(x,k) in enumerate(queue_run(N),1):
 if i in pending:
  assert x==pending.pop(i);triples+=1
 if x==1<<k:
  assert k not in h and (k==0 or k-1 in h)
  h[k]=i
  if k%2==0:
   pending[i+1]=2*x;pending[i+2]=3*x;pending[i+3]=5*x//2 if k else 6
  else:
   assert i==h[k-1]+1
  if k and k%2==0:assert i-h[k-1]>=3
assert not pending
assert [h[k]for k in range(len(h))]==published
print('PASS queue replay:',N,'steps;',len(h),'first visits;',triples,'prescribed successors')
print('PASS canonical A382360 prefix exponents0..21:',published)
print('PASS all observed pairs/triples/fourth terms; infinite theorem follows from first-visit toggle, not finite replay.')
