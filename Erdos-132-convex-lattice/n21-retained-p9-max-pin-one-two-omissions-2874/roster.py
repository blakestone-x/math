from fractions import Fraction as F
from math import factorial
from hashlib import sha256
c6=lambda x:sum((-1)**j*x**(2*j)/factorial(2*j) for j in range(4))
D=F('1.115')
assert c6(F('.322'))>(D+1)/(2*D) and c6(F('.458'))>1/D
assert F('6.928')**2<48 and F('6.928')*F('.322')+2*F('.458')>F(22,7)
assert F('.131')**2+F('1.732')*F('.131')>D*D-1
assert D+3*F('.131')<F('1.732') and F('1.732')**2<3
assert F(1,169)+F('1.732')/13>F('1.0673')**2-1
assert (2**23)*F('1.572')**13<factorial(13)
print("retained nine scale and support-normal guards: exact")
def compositions(n,k,p=()):
 if k==0:
  if n==0:yield p
 else:
  for x in range(1,n-k+2):yield from compositions(n-x,k-1,p+(x,))
for u,i,expected in [(1,4,[46,4,0]),(2,3,[119,76,5])]:
 names=[];d=[0]*6
 assert u+i==5
 for lens in compositions(7+u,7):
  groups=[];v=1
  for m in lens:groups.append(tuple(range(v,v+m)));v+=m
  common=v;word=''.join(map(str,lens))
  for mask in range(1,512):
   S=[j for j in range(7) if mask>>j&1];O=mask>>7
   if len(S)+O.bit_count()!=7 or any(set(range(k,k+4))<=set(S) for k in range(4)):continue
   oR=((O&1)<<1)|(O>>1)
   a=''.join(str(q+1) for q in S);b=''.join(str(7-q) for q in S[::-1])
   name=f'{word}:{a}:{O}:255:'
   if name>f'{word[::-1]}:{b}:{oR}:255:':continue
   G=[[] for j in range(common+1)]
   def edge(a,b,p):
    G[a].append((b,p));G[b].append((a,p))
   for j in range(6):edge(groups[j][-1],groups[j+1][0],1)
   for j in S:
    if lens[j]==1:edge(groups[j][0],common,0)
   root=[0]*(common+1);sig=[0]*(common+1);fix=set()
   for x in range(1,common+1):
    if root[x]:continue
    root[x]=x;queue=[x]
    for a in queue:
     for b,p in G[a]:
      y=sig[a]^p
      if not root[b]:root[b]=x;sig[b]=y;queue.append(b)
      elif sig[b]!=y:fix.add(x)
   reps=set(root[1:])-fix
   rem=[j for j in S if lens[j]>1]
   while rem:
    removed=False
    for j in rem:
     rs=[root[v] for v in groups[j]]
     for a in rs:
      if a in reps and a!=root[common] and rs.count(a)==1 and \
         all(j==k or all(root[v]!=a for v in groups[k]) for k in rem):
       reps.remove(a);rem.remove(j);removed=True;break
     if removed:break
    if not removed:break
   d[1+len(reps)]+=1;names.append(name)
 assert d[1:4]==expected and len(names)==sum(expected)==len(set(names))
 print("u i rows and degrees",u,i,len(names),*expected)
 print("ordered names SHA-256",sha256(('\n'.join(names)+'\n').encode()).hexdigest())
