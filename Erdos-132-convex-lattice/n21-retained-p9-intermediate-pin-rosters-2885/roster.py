from hashlib import sha256
from fractions import Fraction as F
from math import factorial
c6=lambda x:sum((-1)**j*x**(2*j)/factorial(2*j) for j in range(4))
D=F('1.115')
assert c6(F('.322'))>(D+1)/(2*D) and c6(F('.458'))>1/D
assert F('6.928')**2<48 and F('6.928')*F('.322')+2*F('.458')>F(22,7)
assert F('.131')**2+F('1.732')*F('.131')>D*D-1
assert F(16,15)>8*F('.131') and D+3*F('.131')<F('1.732')
assert F('1.732')**2<3
assert F(1,169)+F('1.732')/13>F('1.0673')**2-1
assert (2**23)*F('1.572')**13<factorial(13)
print("retained nine scale and support-normal guards: exact")
def compositions(n,k,seq=()):
 if k==0:
  if n==0:yield seq
 else:
  for a in range(1,n-k+2):yield from compositions(n-a,k-1,seq+(a,))
for u,i,expected in ((1,2,[1298,1091,102,0]),(1,3,[389,130,3,0]),(2,2,[957,1258,225,3])):
 names=[];d=[0]*6
 for composition in compositions(7+u,7):
  shape=''.join(map(str,composition))
  group=[];v=1
  for w in map(int,shape):
   group.append(tuple(range(v,v+w)));v+=w
  common=v
  for mask in range(1,512):
   S=[j for j in range(7) if mask>>j&1];O=mask>>7
   J=len(S)+O.bit_count()
   if not S or J>12-u-i:continue
   if any(set(range(j,j+4))<=set(S) for j in range(4)):continue
   oR=((O&1)<<1)|(O>>1)
   fs=''.join(str(j+1) for j in S);rs=''.join(str(7-j) for j in S[::-1])
   for mark in range(256):
    if J+mark.bit_count()<10+u+i:continue
    mr=sum(1<<(5-j) for j in range(6) if mark>>j&1)|(mark&192)
    name=f'{shape}:{fs}:{O}:{mark}:'
    if name>f'{shape[::-1]}:{rs}:{oR}:{mr}:':continue
    G=[[] for _ in range(common+1)]
    def edge(a,b,e):
     G[a].append((b,e));G[b].append((a,e))
    for j in range(6):
     if mark>>j&1:edge(group[j][-1],group[j+1][0],1)
    for j in S:
     if len(group[j])==1:edge(group[j][0],common,0)
    roots=[0]*(common+1);sig=[0]*(common+1);fix=set()
    for x in range(1,common+1):
     if roots[x]:continue
     roots[x]=x;L=[x]
     for a in L:
      for b,e in G[a]:
       c=sig[a]^e
       if not roots[b]:roots[b]=x;sig[b]=c;L.append(b)
       elif sig[b]!=c:fix.add(x)
    def forced(j):
     a,b=group[j][-1],group[j+1][0]
     return (roots[a]==roots[b] and sig[a]!=sig[b]) or (roots[a] in fix and roots[b] in fix)
    if any(not(mark>>j&1) and forced(j) for j in range(6)):continue
    Fset=set(roots[1:])-fix
    R=[j for j in S if len(group[j])>1]
    while R:
     done=False
     for j in R:
      comps=[roots[k] for k in group[j]]
      for c in comps:
       if c in Fset and c!=roots[common] and comps.count(c)==1 and all(k==j or all(roots[q]!=c for q in group[k]) for k in R):
        Fset.remove(c);R.remove(j);done=True;break
      if done:break
     if not done:break
    d[1+len(Fset)]+=1;names.append(name)
 assert d[1:5]==expected and len(names)==sum(expected)==len(set(names))
 print("intermediate original pin roster",u,i,len(names),*d[1:5])
 print("ordered names SHA-256",sha256(('\n'.join(names)+'\n').encode()).hexdigest())
