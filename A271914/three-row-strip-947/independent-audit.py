from itertools import combinations
from functools import lru_cache
def forbidden(N,W=3):
 f=[[[] for k in range(1<<W)] for i in range(N)]
 P=[(x,y) for x in range(N) for y in range(W)]
 for A,B,C in combinations(P,3):
  if (A[0]-C[0])*(B[1]-C[1])==(B[0]-C[0])*(A[1]-C[1]):continue
  ds=[(a-c)**2+(b-d)**2 for (a,b),(c,d) in combinations((A,B,C),2)]
  if len(set(ds))==3:continue
  i=C[0];z=sum(1<<(W*x+y) for x,y in (A,B,C));q=(z>>(W*i))%(1<<W);p=z%(1<<(W*i))
  for j in range(1<<W):
   if j&q==q:f[i][j].append(p)
 return f
def brute(N,W=3):
 F=forbidden(N,W);best=0
 def go(i,s,k):
  nonlocal best
  if i==N:best=max(k,best);return
  if k+W*(N-i)<=best:return
  for j,fs in enumerate(F[i]):
   if all(s&x!=x for x in fs):go(i+1,s|(j<<(W*i)),k+j.bit_count())
 go(0,0,0);return best
def minimal(N,long):
 M=[0,1,2,3,4,6];F=forbidden(N); out=[]
 def go(i,A,s,k):
  if i==N:
   if long or k==2:out.append(A)
   return
  for j in M:
   b=k+j.bit_count()-1
   end=i+1==N and not long
   if end:
    if b!=2:continue
   elif b < (1 if (i+1)%2==0 else 0) or b > (2 if (i+1)%2==0 else 1):continue
   if all(s&x!=x for x in F[i][j]):go(i+1,A+(j,),s|(j<<(3*i)),b)
 go(0,(),0,0);return out
from collections import deque
def isl(P):
 (x,u),(y,v),(z,w)=P
 if (x-z)*(v-w)==(y-z)*(u-w):return False
 d=[(a-c)**2+(b-d)**2 for (a,b),(c,d) in combinations(P,2)]
 return len(set(d))<3
def make(span):
 col=span+1
 P=[(i,j) for i in range(col) for j in range(3)]
 F=[sum(1<<(3*x+y) for x,y in t) for t in combinations(P,3) if t[-1][0]==span and isl(t)]
 ext=1<<(3*span);notF=[[] for i in range(8)]
 for a in F:
  D,E=a%ext,a//ext
  for v in range(8):
   if v&E==E:notF[v].append(D)
 seen={0};Q=deque([0]);adj={}
 while Q:
  x=Q.popleft(); L=[]
  for v in range(8):
   if any(x&a==a for a in notF[v]):continue
   b=(x+v*ext)>>3
   L.append((b,v.bit_count()-1))
   if b not in seen:seen.add(b);Q.append(b)
  adj[x]=L
 return adj

A=make(3); assert len(A)==106
f={0:0};V={}
for n in range(1,13):
 g={}
 for a,x in f.items():
  for b,d in A[a]:g[b]=max(g.get(b,-1000),x+d)
 f=g;V[n]=g
 assert max(f.values())<=2
 if n in (5,7,9,11):
  assert all((b>>6) in (3,6) for b,v in g.items() if v==2)
assert V[8]==V[12]
print("106 reachable local states; normalized recurrence repeats 8 to 12; odd endpoints adjacent-double")

for n in [1,2,3,4,5,7]:
 print('brute',n,brute(n),flush=True)
for n in range(9,20,2):
 L=minimal(n,False); assert not L,(n,L[:1])
 print('odd minimal shell',n,len(L),flush=True)
L=minimal(19,True)
for A in L:
 u=A[0]; assert u in (3,6);v=7^u
 assert all(q==v for q in A[1:14])
print('19-column prefix',len(L), 'minimum initial opposite run', min(next((i-1 for i,x in enumerate(A[1:],1) if x!=7^A[0]),18) for A in L))
