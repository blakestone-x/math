# Python >=3.8, standard library; exact integer checks, no web/data dependencies.
from functools import lru_cache

def digits(n,b):
 if not n:return [0]
 d=[]
 while n:d.append(n%b);n//=b
 return d

def eventual(k,b):
 q,r=divmod(k,b-1)
 if r==0:
  if q==1:return {b-1}
  D=set(digits(q-1,b));return D|{b-1-d for d in D}|{b-1}
 if not q:return {r}
 D=set(digits(q,b));e=0
 for d in digits(q,b):
  t=r-d-e;e=int(t<0);D.add(t%b)
 return D|{r,r-e}

checks=0
for b in range(2,25):
 for k in range(1,700):
  N=len(digits(k,b))+3
  assert eventual(k,b)==set(digits(k*((b**N-1)//(b-1)),b))
  checks+=1
print('eventual digit mechanism:',checks,'actual products PASS')
for b in range(4,202,2):
 m=b//2
 for r in range(1,b-1):
  t=r//2;sig=1 if r%2 else -1;path=[t]
  for j in range(1,m):path.extend([(t+sig*j)%b,(t-sig*j)%b])
  path.append((t+sig*m)%b)
  assert len(set(path))==b
  edges={tuple(sorted((x,y))) for x,y in zip(path,path[1:])}
  assert edges=={tuple(sorted((x,(r-x)%b))) for x in range(b) if x!=(r-x)%b}|{tuple(sorted((x,(r-1-x)%b))) for x in range(b) if x!=(r-1-x)%b}
  pairs=[];run=[];ok=True
  for x in path+[None]:
   if x is None or x in {0,r}:
    if len(run)%2:ok=False
    pairs.extend(zip(run[::2],run[1::2]));run=[]
   else:run.append(x)
  assert ok==bool(r%2)
  if ok:
   assert all((x+y)%b==r for x,y in pairs)
   assert sum(x+y==r+b for x,y in pairs)==(b-r-1)//2>0
print('deletion {0,r} lemma: even bases4..200 PASS')

def candidate(b):
 m=b//2;s=0
 for d in range(1,m):s=b*s+d
 k=(b-1)*(s+1)
 assert k==(b**m-1)//(b-1)+m-1
 return k

def best_nonmultiple(b,maxlen):
 best=None;goal=((1<<b)-1)^1
 for r in range(1,b-1):
  states={(0,0):0};power=1
  for length in range(1,maxlen+1):
   nxt={}
   for (mask,e),q in states.items():
    for d in range(b):
     t=r-d-e;ee=int(t<0);tt=t%b
     key=(mask|1<<d|1<<tt,ee);qq=q+d*power
     if qq<nxt.get(key,10**200):nxt[key]=qq
     if d and (key[0]|1<<r|1<<(r-ee))&goal==goal:
      k=(b-1)*qq+r
      if best is None or k<best:best=k
   states=nxt;power*=b
 return best
for b in range(4,19,2):
 k=candidate(b);n=best_nonmultiple(b,b//2-1)
 assert n is None or n>k
 print('base',b,'candidate',k,'nonmultiple minimum within q-length bound',n,'PASS')
for b in (2,4,6,8,10):
 k=candidate(b);goal=set(range(1,b))
 assert min(j for j in range(1,k+1) if goal<=eventual(j,b))==k
print('direct exhaustive minima bases2,4,6,8,10 PASS')
for b in range(2,202,2):
 k=candidate(b);m=b//2
 for N in (m+1,m+2):assert set(range(1,b))<=set(digits(k*((b**N-1)//(b-1)),b))
print('all constructions and equivalent formula: even bases2..200 PASS')
print('ALL CHECKS PASSED; odd bases not claimed')
