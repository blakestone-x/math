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

def target(b):
 m=b//2;s=0
 for d in [1,0]+list(range(2,m)):s=b*s+d
 k=(b-1)*(s+1)
 assert k==(b-2)*b**(m-1)+b**(m-2)+(b**m-1)//(b-1)+m-1
 return k

# Actual multiplication independently verifies the eventual digit mechanism.
checks=0
for b in range(2,25):
 for k in range(1,1500):
  L=len(digits(k,b))+3
  for N in (L,L+1):
   assert eventual(k,b)==set(digits(k*((b**N-1)//(b-1)),b))
   checks+=1
print('eventual digit formula vs literal products:',checks,'PASS')

# Audit path order and perfect matchings without assuming the theorem's classification.
for b in range(6,202,2):
 m=b//2
 for r in range(1,b-1):
  t=r//2;sig=1 if r%2 else -1
  path=[t]
  for j in range(1,m):path.extend([(t+sig*j)%b,(t-sig*j)%b])
  path.append((t+sig*m)%b)
  assert len(set(path))==b
  edges={tuple(sorted((x,y))) for x,y in zip(path,path[1:])}
  assert edges=={tuple(sorted((x,(r-x)%b))) for x in range(b) if x!=(r-x)%b}|{tuple(sorted((x,(r-1-x)%b))) for x in range(b) if x!=(r-1-x)%b}
  def matching(removed):
   # A direct path-component matching algorithm.
   pairs=[];run=[]
   for x in path+[None]:
    if x is None or x in removed:
     if len(run)%2:return None
     pairs.extend(zip(run[::2],run[1::2]));run=[]
    else:run.append(x)
   return pairs
  M=matching({r-1,r})
  assert (M is not None)==(r==1)
  if M is not None:assert all(x+y==b+1 for x,y in M)
  if r>=3:
   M=matching({0,1,r-1,r})
   assert (M is not None)==bool(r%2)
   if M is not None:
    assert all((x+y)%b==r for x,y in M)
    assert sum(x+y==r+b for x,y in M)==(b-r-1)//2
print('matching path and both deletion lemmas: all even bases6..200 PASS')

# Independent exact minimization by digit-mask dynamic programming.
# For nonmultiples, retain least q for each mask/borrow at each fixed length.
def best_nonmultiple(b,maxlen):
 best=None
 for r in range(1,b-1):
  states={(0,0):0};power=1
  for length in range(1,maxlen+1):
   nxt={}
   for (mask,e),q in states.items():
    for d in range(b):
     t=r-d-e;ee=int(t<0);tt=t%b
     key=(mask|1<<d|1<<tt,ee);qq=q+d*power
     if qq<nxt.get(key,10**200):nxt[key]=qq
     if d and key[0]|1<<r|1<<(r-ee)==(1<<b)-1:
      k=(b-1)*qq+r
      if best is None or k<best:best=k
   states=nxt;power*=b
 return best
for b in range(6,19,2):
 k=target(b)
 assert eventual(k,b)==set(range(b))
 competitor=best_nonmultiple(b,b//2)
 assert competitor is None or competitor>k
 print('base',b,'target',k,'least nonmultiple with q length<=b/2',competitor,'PASS')
for b,ans in [(2,2),(4,7),(6,195),(8,3724),(10,92115)]:
 assert min(k for k in range(1,ans+1) if eventual(k,b)==set(range(b)))==ans
print('direct exhaustive minima bases2,4,6,8,10 PASS')
for b in range(6,202,2):
 k=target(b);m=b//2
 for N in (m+1,m+2):assert set(digits(k*((b**N-1)//(b-1)),b))==set(range(b))
print('constructions and closed formula: all even bases6..200 PASS')
print('ALL CHECKS PASSED; odd bases not claimed')
