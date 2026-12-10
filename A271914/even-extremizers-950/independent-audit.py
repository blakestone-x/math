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

def even(N,prefix=False):
 M=[0,1,2,3,4,5,6] if N==6 else [0,1,2,3,4,6]
 F=forbidden(N);out=[]
 def go(i,A,s,k):
  if i==N:
   if prefix or k==2:out.append(A)
   return
  for j in M:
   b=k+j.bit_count()-1
   if (i+1)%2 and b != 1:continue
   if not 0<=b<=2:continue
   if not prefix and i+1==N and b!=2:continue
   if all(s&x!=x for x in F[i][j]):go(i+1,A+(j,),s|(j<<(3*i)),b)
 go(0,(),0,0);return out
for N in range(6,20,2):
 L=even(N)
 print(N,len(L),L if N==6 else L[:2],flush=True)
 if N>=8:assert set(L)=={(3,)+(4,)*(N-2)+(3,),(6,)+(1,)*(N-2)+(6,)}
L=even(19,True)
print('even 19-prefix',len(L),L,flush=True)
assert len(L)==4
