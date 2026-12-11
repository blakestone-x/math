# Python >=3.8; standard library only.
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
 m=(b-1)//4;q=0
 for j in range(m):
  q=q*b+2*m+1+j
  if j<m-1:q=q*b+j+1
 k=(b-1)*q+2*m
 num=(b**(2*m)-1)*(b*b+1)
 assert num%(2*(b*b-1))==0
 assert k==num//(2*(b*b-1))+m
 return k

checks=0
for b in range(3,26,2):
 for k in range(1,500):
  N=len(digits(k,b))+3
  assert eventual(k,b)==set(digits(k*((b**N-1)//(b-1)),b))
  checks+=1
print('literal eventual product checks',checks,'PASS')
for b in range(5,202,2):
 h=(b-1)//2
 for r in range(2,b-1):
  t=r//2;sg=1 if r%2 else -1;path=[t]
  for j in range(1,h+1):path.extend([(t+sg*j)%b,(t-sg*j)%b])
  assert len(set(path))==b
  edges={tuple(sorted((x,y))) for x,y in zip(path,path[1:])}
  assert edges=={tuple(sorted((x,(r-x)%b))) for x in range(b) if x!=(r-x)%b}|{tuple(sorted((x,(r-1-x)%b))) for x in range(b) if x!=(r-1-x)%b}
  M=[];run=[];ok=True
  for x in path+[None]:
   if x is None or x in {0,r-1,r}:
    if len(run)%2:ok=False
    M.extend(zip(run[::2],run[1::2]));run=[]
   else:run.append(x)
  assert ok==(r%2==0)
  if ok:
   assert all(x+y in (r-1,r+b) for x,y in M)
   assert sum(x+y==r-1 for x,y in M)==t-1
   assert sum(x+y==r+b for x,y in M)==h-t
print('all odd bases5..201 deletion/path/pair-count lemmas PASS')
for b in range(5,202,4):
 k=candidate(b);m=(b-1)//4
 assert set(range(1,b))<=eventual(k,b)
 for N in (2*m+1,2*m+2):assert set(range(1,b))<=set(digits(k*((b**N-1)//(b-1)),b))
print('b=1 mod4 constructions and formula bases5..201 PASS')
for b in (5,9,13):
 k=candidate(b);goal=set(range(1,b))
 assert min(j for j in range(1,k+1) if goal<=eventual(j,b))==k
 print('direct exhaustive minimum',b,k,'PASS')
print('ALL CHECKS PASSED; b=3 mod4 only length obstruction claimed')
