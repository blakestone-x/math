from buch import parts,prod
import random
def shiftpart(p,d):
 if len(p)>len(d):return None
 q=tuple(a-b for a,b in zip(p+(0,)*(len(d)-len(p)),d))
 if min(q)<0 or any(a<b for a,b in zip(q,q[1:])):return None
 return tuple(a for a in q if a)
def check_pair(l,m,k):
 delta=tuple(range(k-1,-1,-1));D=sum(delta); ds=tuple(x+k-1 for x in delta)
 ll=shiftpart(l,delta);mm=shiftpart(m,delta)
 P=prod(l,m)
 assert all(len(nu)>k or sum(nu)<=sum(l)+sum(m)+D for nu in P)
 A={nu:v for nu,v in P.items() if len(nu)<=k and sum(nu)==sum(l)+sum(m)+D}
 if None in (ll,mm): B={}
 else:
  B={tuple(x+y for x,y in zip(nu+(0,)*(k-len(nu)),ds)):v for nu,v in prod(ll,mm).items() if sum(nu)==sum(ll)+sum(mm) and len(nu)<=k}
 assert A==B,(l,m,k,A,B)
 return len(A)
if __name__=='__main__':
 checks=matches=0
 for k,N in [(2,12),(3,15),(4,16),(5,16)]:
  for n in range(N+1):
   for i in range(n//2+1):
    for l in parts(i):
     if len(l)>k:continue
     for m in parts(n-i):
      if len(m)>k:continue
      checks+=1;matches+=check_pair(l,m,k)
  print(k,N,checks,matches,flush=True)
 # Positive shifted inputs; all use the unrestricted Buch enumerator.
 rng=random.Random(13)
 for k,iters in [(4,40),(5,10)]:
  delta=tuple(range(k-1,-1,-1))
  for i in range(iters):
   a=rng.choice(parts(rng.randrange(4)));b=rng.choice(parts(rng.randrange(4)))
   l=tuple(x+y for x,y in zip(a+(0,)*(k-len(a)),delta));m=tuple(x+y for x,y in zip(b+(0,)*(k-len(b)),delta))
   l=tuple(x for x in l if x);m=tuple(x for x in m if x)
   checks+=1;matches+=check_pair(l,m,k)
  print('shifted',k,checks,matches,flush=True)
