from itertools import product
from collections import Counter
from random import Random
def work(d):
 n=1<<d;mask=n-1;I=sum((1<<i)<<(i*d) for i in range(d))
 def rows(a):return [(a>>(i*d))&mask for i in range(d)]
 def mm(a,b):
  rs=rows(b);out=0
  for i,v in enumerate(rows(a)):
   x=0
   while v:
    bit=v&-v;x^=rs[bit.bit_length()-1];v^=bit
   out|=x<<(i*d)
  return out
 def rk(a):
  rs=rows(a);r=0
  for j in range(d):
   k=next((k for k in range(r,d) if rs[k]>>j&1),None)
   if k is None:continue
   rs[r],rs[k]=rs[k],rs[r]
   for k in range(r+1,d):
    if rs[k]>>j&1:rs[k]^=rs[r]
   r+=1
  return r
 gl=[a for a in range(1<<(d*d)) if rk(a)==d];Gset=set(gl)
 invs=[a for a in gl if mm(a,a)==I];idx={v:i for i,v in enumerate(invs)};size=len(invs);ii=idx[I]
 commute=[0]*size;mul={};ann=[0]*size
 for i,a in enumerate(invs):
  for j,b in enumerate(invs):
   c=mm(a,b)
   if c==mm(b,a):commute[i]|=1<<j;mul[i,j]=idx[c]
   if mm(a^I,b^I)==0:ann[i]|=1<<j
 strong=[b for b in gl if (b^I) in Gset];comp=[]
 for a in invs:
  z=0
  for i,b in enumerate(strong):
   if (a^b) in Gset:z|=1<<i
  comp.append(z)
 allmask=(1<<size)-1
 def bits(v):
  while v:
   b=v&-v;yield b.bit_length()-1;v^=b
 seen={1<<ii};todo=[1<<ii];cnt=Counter();non=[]
 while todo:
  S=todo.pop();cs=allmask;bs=(1<<len(strong))-1;aa=True
  for i in bits(S):cs&=commute[i];bs&=comp[i];aa&=(ann[i]&S)==S
  ok=bool(bs);cnt[S.bit_count(),aa,ok]+=1
  if not ok and not aa:non.append(S)
  for j in bits(cs&~S):
   S1=S
   for i in bits(S):S1|=1<<mul[i,j]
   if S1 not in seen:seen.add(S1);todo.append(S1)
 print('d',d,'gl',len(gl),'involutions',size,'groups',len(seen),'strong linear',len(strong),'table',sorted(cnt.items()))
 def act(a,x):return sum(((v&x).bit_count()&1)<<i for i,v in enumerate(rows(a)))
 dfs_calls=Counter()
 for S in non:
  al=[[act(invs[i],x) for x in range(n)]for i in bits(S)];f=[-1]*n;used=[0]*(1+len(al));calls=0
  def dfs(t):
   nonlocal calls;calls+=1
   if t==n:return True
   opts=None;best=None
   for x in range(n):
    if f[x]>=0:continue
    a=[]
    for y in range(n):
     z=[y]+[v[x]^y for v in al]
     if all(not(used[j]>>w&1)for j,w in enumerate(z)):a.append((y,z))
    if not a:return False
    if opts is None or len(a)<len(opts):opts=a;best=x
   for y,z in opts:
    f[best]=y
    for j,w in enumerate(z):used[j]^=1<<w
    if dfs(t+1):return True
    for j,w in enumerate(z):used[j]^=1<<w
    f[best]=-1
   return False
  f[0]=0;used=[1]*len(used)
  assert not dfs(1);dfs_calls[calls]+=1
 if non:print('nonlinear exact negatives',len(non),'DFS calls distribution',dict(dfs_calls))
for d in range(1,5):work(d)
R=Random(20261231)
def apply(cols,x):
 y=0
 while x:
  b=x&-x;y^=cols[b.bit_length()-1];x^=b
 return y
def rank(cols,n):
 basis={}
 for x in cols:
  while x:
   i=x.bit_length()-1
   if i in basis:x^=basis[i]
   else:basis[i]=x;break
 return len(basis)
P=[1,3,5,15];inv=[next(x for x in range(16) if apply(P,x)==1<<i)for i in range(4)];B=[11,6,2,1];Bg=[apply(inv,apply(B,apply(P,1<<i)))for i in range(4)]
checks=0
for r in range(2,9):
 n=1<<r;C=[Bg[i%4]<<(i//4*4) for i in range(n)]
 assert rank(C,n)==n
 for a in range(n):assert rank([C[i]^(1<<(i^a))for i in range(n)],n)==n;checks+=1
unitri=[[1,2|(v&1),4|((v>>1)&3)] for v in range(8)]
gl3=[list(z) for z in product(range(8),repeat=3)if rank(z,3)==3];tests=0
for _ in range(20):
 P=R.choice(gl3);Pinv=[next(x for x in range(8)if apply(P,x)==1<<i)for i in range(3)]
 for T in unitri:
  C=[apply(P,apply(T,apply(Pinv,1<<i)))for i in range(3)]
  for a in range(4):
   D=[]
   for j in range(3):
    for i in range(4):
     b=Bg[i]<<(4*j);z=0
     for k in range(3):
      if C[j]>>k&1:z^=1<<(4*k+(i^a))
     D.append(b^z)
   assert rank(D,12)==12;tests+=1
print(dict(regular_group_basis=Bg,regular_rank2_to8_tests=checks,tensor_conjugated_tests=tests))
