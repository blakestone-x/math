# Python >=3.8, standard library only.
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

def candidate(b):
 h=(b-1)//2
 if b%4==1:
  m=h//2;lo=[1] if m==1 else [1,0]+list(range(2,m));ds=[]
  for j,L in enumerate(lo):ds.extend([L,2*m+1+j])
  r=2*m
 else:ds=list(range(2,h+1))+[2];r=1
 q=0
 for d in ds:q=q*b+d
 assert len(ds)==h
 k=(b-1)*q+r
 if b%4==3:
  assert k==(2*b-1)*((b**h-1)//(b-1))-b*(b-3)//2
 elif b==5:assert k==34
 else:
  num=(b**(2*m)-1)*(b*b+1);den=2*(b*b-1)
  assert num%den==0
  assert k==num//den+m+(b-1)*(b*b-1)*b**(2*m-3)
 return k

def best_nonmultiple(b,maxlen):
 goal=(1<<b)-1;best=None
 for r in range(1,b-1):
  states={(0,0):0};power=1
  for L in range(1,maxlen+1):
   nxt={}
   for (mask,e),q in states.items():
    for d in range(b):
     t=r-d-e;ee=int(t<0);tt=t%b;qq=q+d*power
     key=(mask|1<<d|1<<tt,ee)
     if qq<nxt.get(key,10**200):nxt[key]=qq
     if d and key[0]|1<<r|1<<(r-ee)==goal:
      k=(b-1)*qq+r
      if best is None or k<best:best=k
   states=nxt;power*=b
 return best

checks=0
for b in range(3,26,2):
 for k in range(1,500):
  N=len(digits(k,b))+3
  assert eventual(k,b)==set(digits(k*((b**N-1)//(b-1)),b));checks+=1
print('literal eventual product checks',checks,'PASS')
for b in range(3,202,2):
 h=(b-1)//2
 for r in range(1,b-1):
  t=r//2;sg=1 if r%2 else -1;p=[t]
  for j in range(1,h+1):p.extend([(t+sg*j)%b,(t-sg*j)%b])
  assert len(set(p))==b
  edges={tuple(sorted((x,y))) for x,y in zip(p,p[1:])}
  assert edges=={tuple(sorted((x,(r-x)%b))) for x in range(b) if x!=(r-x)%b}|{tuple(sorted((x,(r-1-x)%b))) for x in range(b) if x!=(r-1-x)%b}
  M=[];run=[];ok=True
  for x in p+[None]:
   if x is None or x==r:
    if len(run)%2:ok=False
    M.extend(zip(run[::2],run[1::2]));run=[]
   else:run.append(x)
  assert ok==(r%2==0)
  if ok:
   assert all(x+y in (r-1,r+b) for x,y in M)
   assert sum(x+y==r-1 for x,y in M)==t
   assert sum(x+y==r+b for x,y in M)==h-t
print('single-deletion path and pair-count lemmas odd bases3..201 PASS')
for b in range(3,202,2):
 k=candidate(b);h=(b-1)//2
 assert eventual(k,b)==set(range(b))
 for N in (h+2,h+3):assert set(digits(k*((b**N-1)//(b-1)),b))==set(range(b))
print('both formula constructions: all odd bases3..201 PASS')
for b in (3,5,7,9,11,13):
 k=candidate(b)
 assert min(j for j in range(1,k+1) if eventual(j,b)==set(range(b)))==k
 print('direct exhaustive minimum',b,k,'PASS')
for b in range(3,18,2):
 k=candidate(b);got=best_nonmultiple(b,(b-1)//2)
 assert got==k
 print('independent digit-mask minimum',b,k,'PASS')
print('ALL CHECKS PASSED')
