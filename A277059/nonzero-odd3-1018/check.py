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
 m=(b+1)//4
 if m==1:return 4
 ds=[1,1]
 for j in range(m-1):
  ds.append(2*m+1+j)
  if j<m-2:ds.append(j+2)
 q=0
 for d in ds:q=q*b+d
 k=(b-1)*q+2*m
 num=(b**(2*m-2)-1)*(b*b+1);den=2*(b*b-1)
 assert num%den==0
 assert k==num//den+m+b**(2*m-1)
 return k

def path(b,r):
 h=(b-1)//2;t=r//2;sg=1 if r%2 else -1;p=[t]
 for j in range(1,h+1):p.extend([(t+sg*j)%b,(t-sg*j)%b])
 return p

def matching(p,deleted):
 pairs=[];run=[]
 for x in p+[None]:
  if x is None or x in deleted:
   if len(run)%2:return None
   pairs.extend(zip(run[::2],run[1::2]));run=[]
  else:run.append(x)
 return pairs

for b in range(7,200,4):
 h=(b-1)//2
 for r,deleted,total in [(1,{0,1,b-1},b),(2,{0,1,2},b+2)]:
  M=matching(path(b,r),deleted)
  assert M is not None and len(M)==h-1 and all(x+y==total for x,y in M)
 for r in range(4,b-1):
  p=path(b,r);assert len(set(p))==b
  edges={tuple(sorted((x,y))) for x,y in zip(p,p[1:])}
  assert edges=={tuple(sorted((x,(r-x)%b))) for x in range(b) if x!=(r-x)%b}|{tuple(sorted((x,(r-1-x)%b))) for x in range(b) if x!=(r-1-x)%b}
  M=matching(p,{0,1,r-2,r-1,r})
  assert (M is not None)==(r%2==0)
  if M is not None:
   assert all(x+y in (r-1,r+b) for x,y in M)
   assert sum(x+y==r-1 for x,y in M)==r//2-2
   assert sum(x+y==r+b for x,y in M)==h-r//2
print('special and five-deletion matchings: bases7..199 step4 PASS')
for b in range(3,200,4):
 k=candidate(b);m=(b+1)//4
 assert set(range(1,b))<=eventual(k,b)
 for N in (2*m+2,2*m+3):assert set(range(1,b))<=set(digits(k*((b**N-1)//(b-1)),b))
print('closed formula and literal product constructions: bases3..199 step4 PASS')
for b in (3,7,11):
 k=candidate(b);goal=set(range(1,b))
 assert min(j for j in range(1,k+1) if goal<=eventual(j,b))==k
 print('direct exhaustive minimum',b,k,'PASS')
print('ALL CHECKS PASSED')
