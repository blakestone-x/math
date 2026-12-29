import numpy as np,itertools,collections
def field(p,k):
 q=p**k
 if k==1:
  A=np.array([[(a+b)%p for b in range(q)] for a in range(q)])
  M=np.array([[(a*b)%p for b in range(q)] for a in range(q)])
 elif p==2:
  mod=(7 if k==2 else 11)
  def mul(a,b):
   c=0
   while b:
    if b&1:c^=a
    b>>=1;a<<=1
    if a&q:a^=mod
   return c
  A=np.array([[a^b for b in range(q)] for a in range(q)])
  M=np.array([[mul(a,b) for b in range(q)] for a in range(q)])
 else:
  def add(a,b):return (a%p+b%p)%p+p*((a//p+b//p)%p)
  def mul(a,b):
   x,y=a%p,a//p;z,u=b%p,b//p
   return (x*z-y*u)%p+p*((x*u+y*z)%p)
  A=np.array([[add(a,b) for b in range(q)] for a in range(q)])
  M=np.array([[mul(a,b) for b in range(q)] for a in range(q)])
 return q,A,M,np.argmax(A==0,axis=1),np.argmax(M==1,axis=1)
EXPECTED={
 4:{2:{(12,3):1},3:{},5:{(10,2):1}},
 5:{2:{(12,3):1},3:{},5:{(10,2):1}},
 7:{2:{},3:{(24,8):2},4:{(8,2):1,(24,6):2},7:{(21,3):1}},
 8:{2:{(56,7):1},3:{(18,2):1},7:{},9:{(18,2):1}},
 9:{2:{},3:{(36,4):1},4:{},5:{(60,12):2}},
 11:{2:{},3:{},5:{(60,12):2},6:{},11:{(55,5):1}},
}
def run(p,k):
 q,A,M,neg,inv=field(p,k);perms=set()
 for a,b,c,d in itertools.product(range(q),repeat=4):
  if A[M[a,d],neg[M[b,c]]]!=1:continue
  L=[]
  for z in range(q):
   den=A[M[c,z],d];L.append(q if den==0 else M[A[M[a,z],b],inv[den]])
  L.append(q if c==0 else M[a,inv[c]]);perms.add(tuple(L))
 G=sorted(perms);N=len(G);idx={g:i for i,g in enumerate(G)};e=idx[tuple(range(q+1))]
 assert N==q*(q*q-1)//(1 if p==2 else 2)
 tab=np.array([[idx[tuple(g[x] for x in h)] for h in G] for g in G],dtype=np.int32)
 inverse=np.argmax(tab==e,axis=1);ord=[]
 for x in range(N):
  y=x;i=1
  while y!=e:y=tab[y,x];i+=1
  ord.append(i)
 def closure(H,g):
  S=np.union1d(H,np.array([g]))
  while True:
   T=np.unique(tab[S[:,None],S])
   if len(T)==len(S):return tuple(T.tolist())
   S=T
 pending=set(range(N));result=[]
 while pending:
  x=min(pending);X=set(tab[tab[:,x],inverse].tolist());pending-=X
  C=tuple(np.flatnonzero(tab[:,x]==tab[x,:]).tolist())
  if x==e:continue
  mask=np.zeros(N,dtype=np.int32);mask[list(X)]=1
  seen={C};work=[C];sizes=collections.Counter();hits=collections.Counter()
  while work:
   H=work.pop();sizes[len(H)]+=1;ha=np.array(H,dtype=np.int32)
   counts=mask[tab[:,ha]].sum(axis=1)
   if len(H)<N and np.all(counts==counts[0]):hits[(len(H),int(counts[0]))]+=1
   if len(H)==N:continue
   left=set(range(N))-set(H)
   while left:
    g=min(left);Z=closure(ha,g)
    if Z not in seen:seen.add(Z);work.append(Z)
    left.difference_update(tab[g,ha].tolist())
  assert dict(hits)==EXPECTED[q][ord[x]]
  assert all(sizes[size]==count for (size,r),count in hits.items())
  result.append((ord[x],len(X),dict(sorted(sizes.items())),dict(sorted(hits.items()))))
 print('q',q,'group',N,'classes',sorted(result,key=lambda z:z[0]),flush=True)
for p,k in [(2,2),(5,1),(7,1),(2,3),(3,2),(11,1)]:run(p,k)
