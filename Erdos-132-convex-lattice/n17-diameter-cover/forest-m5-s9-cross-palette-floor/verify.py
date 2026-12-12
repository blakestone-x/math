
from collections import Counter
Z={(0,0),(1,0),(2,1),(3,2),(4,3)}
V=[(i,j) for i in range(5) for j in range(4) if (i,j) not in Z];C=(0,0,1,2,3)
edges=set()
for i in range(5):
 for j in range(3):
  a,b=(i,j),(i,j+1)
  if a not in Z and b not in Z:edges.add((b,a) if j<C[i] else (a,b))
for i in range(4):
 for j in range(4):
  a,b=(i,j),(i+1,j)
  if a not in Z and b not in Z:edges.add((a,b) if j<=C[i] else (b,a))
R0=[((i,j),(k,l),(i,l),(k,j)) for i in range(5) for k in range(i+1,5) for j in range(4) for l in range(j+1,4)]
rem=set(V);done=set(Z);order=[]
while rem:
 opts=[x for x in rem if not any(b==x and a not in done for a,b in edges)]
 def key(x):
  ss=done|{x}
  return (sum(set(z)<=ss and x in z for z in R0),sum(x in z for z in R0),tuple(-j for j in x))
 x=max(opts,key=key);rem.remove(x);done.add(x);order.append(x)
idx={x:i+1 for i,x in enumerate(order)};idx.update((q,0) for q in Z)
LL=[[] for _ in range(16)]
for z in R0:
 ri=tuple(idx[x] for x in z);LL[max(ri)].append(ri)
pre=[[]]+[sorted(idx[a] for a,b in edges if b==x) for x in order]
vec=[0]*16
C=[]
def solve(d,used):
 if d==16:
  C.append(tuple(vec))
  return
 q=max((vec[i] for i in pre[d]),default=0)
 for k in range(q+1,5):
  vec[d]=k
  for a,b,c,e in LL[d]:
   if min(vec[a],vec[b])>=min(vec[c],vec[e]) and max(vec[a],vec[b])>=max(vec[c],vec[e]):break
  else:solve(d+1,used|(1<<k))
solve(1,0)


def the_matrix(row):
 return tuple(tuple(row[idx[(i,j)]] for j in range(4)) for i in range(5))
M=[the_matrix(x) for x in C]
assert len(M)==14 and len(set(M))==14
assert all({i for r in a for i in r}=={0,1,2,3,4} for a in M)
S=[]
for k,a in enumerate(M):
 assert a[0][1:]==(2,3,4) and a[1][1:]==(1,2,3)
 assert a[2][2:]==(1,2) and a[3][3]==1
 assert a[2][0] in (1,2) and a[3][0] in (2,3) and a[4][1] in (2,3)
 assert sorted({a[i][j] for i in range(2,5) for j in range(1,4)})[:3]==[0,1,2]
 if all(a[i+1][j]==a[j+1][i] for i in range(3) for j in range(i+1,3)):S.append(k)
 else:assert a[4][0]==4
assert S==[0,1,2,3]
print('minimal cross profiles',len(M),'first-triangle symmetry rejects',S)
def compress(z):
 L={a:i for i,a in enumerate(sorted(set(z)))}
 return tuple(L[a] for a in z)
P=[]
for k,a in enumerate(M):
 for l,b in enumerate(M):
  if k in S or l in S:continue
  if compress([a[5-j][5-i] for i in range(2,5) for j in range(1,4)])==compress([b[i][j] for i in range(2,5) for j in range(1,4)]):
   P.append((k,l))
assert len(P)==20
assert [k for k,l in P if k==l]==[4,5,8,9,10,13]
print('minimal ordered seam-profile pairs after the first-triangle cut',len(P))
print('self pairs after reflection is enforced',[k for k,l in P if k==l])
from fractions import Fraction as F
from math import isqrt
from itertools import product
from collections import Counter

GRID=1<<48
def I(n):return F(n),F(n)
def add(a,b):return a[0]+b[0],a[1]+b[1]
def neg(a):return -a[1],-a[0]
def sub(a,b):return add(a,neg(b))
def mul(a,b):
 x=[c*d for c in a for d in b];return min(x),max(x)
def scale(a,k):return mul(a,I(k))
def sq(a):
 x=a[0]*a[0];y=a[1]*a[1]
 return (F(0) if a[0]<=0<=a[1] else min(x,y)),max(x,y)
def recip(a):
 assert a[0]>0
 return F(1)/a[1],F(1)/a[0]
def rt(a):
 if a[1]<0:return None
 def flsqrt(x):
  q=x*GRID**2
  return isqrt(q.numerator//q.denominator)
 u=flsqrt(max(F(0),a[0]));v=flsqrt(a[1])
 return F(u,GRID),F(v+(F(v,GRID)**2<a[1]),GRID)
def eq(x,y):
 return max(x[0],y[0])<=min(x[1],y[1])
def grow(x,y):return x[0]<y[1]
def test(s,pr,qr,tr):
 if qr==0:
  b2=recip(scale(sub(I(1),s),2));c2=sub(b2,scale(s,2));rq=b2
 else:
  c2=recip(scale(add(I(1),s),2));b2=add(c2,scale(s,2));rq=c2
 b=rt(b2);c=rt(c2)
 if b is None or c is None:return 'positive palette'
 t=(b,c)[tr]
 a2=add(b2,scale(mul(s,t),2));d2=sub(c2,scale(mul(s,b),2))
 if not all(grow(x,y) for x,y in zip((I(0),d2,c2,b2,a2),(d2,c2,b2,a2,I(1)))):
  return 'strict squared palette'
 rp=(a2,b2)[pr];rr=d2
 yp,yq,yr=scale(b,F(1,2)),I(F(1,2)),scale(t,F(1,2))
 xp,xq,xr,xa=rt(sub(rp,sq(yp))),rt(sub(rq,sq(yq))),rt(sub(rr,sq(yr))),rt(sub(I(1),sq(s)))
 if None in (xp,xq,xr,xa):return 'real coordinate'
 if not all(grow(x,y) for x,y in zip((I(0),xr,xq,xp),(xr,xq,xp,xa))):
  return 'strict angular order'
 vals=[
  (add(sq(sub(xp,xa)),sq(sub(yp,s))),d2),
  (add(sq(sub(xr,xa)),sq(sub(yr,s))),b2),
  (add(sq(sub(xp,xr)),sq(add(yp,yr))),I(1)),
  (add(sq(sub(xp,xq)),sq(add(yp,yq))),a2)
 ]
 for j,(xx,yy) in enumerate(vals):
  if not eq(xx,yy):return 'metric equality '+str(j)
 return None

total=0;maxdepth=0
for case in product(range(2),repeat=3):
 if case[:2]==(1,1):continue # exact trigonometric certificate in text
 todo=[(F(0),F(1,2),0)];T=Counter();D=0
 while todo:
  a,b,j=todo.pop();D=max(D,j)
  k=test((a,b),*case)
  if k is not None:T[k]+=1;continue
  assert j<20,(case,a,b)
  h=(a+b)/2
  todo.extend(((a,h,j+1),(h,b,j+1)))
 total+=sum(T.values());maxdepth=max(maxdepth,D)
 print(case,'terminal leaves',sum(T.values()),'depth',D,'gates',sorted(T.items()))
assert total==36 and maxdepth==5
print('interval leaves and maximum depth',total,maxdepth)
