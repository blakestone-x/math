from hashlib import sha256
from fractions import Fraction as F
from math import factorial
c6=lambda x:sum((-1)**j*x**(2*j)/factorial(2*j) for j in range(4))
D=F('1.115')
assert c6(F('.322'))>(D+1)/(2*D) and c6(F('.458'))>1/D
assert F('6.928')**2<48 and F('6.928')*F('.322')+2*F('.458')>F(22,7)
assert F('.131')**2+F('1.732')*F('.131')>D*D-1
assert F(16,15)>8*F('.131') and D+3*F('.131')<F('1.732')
print("retained nine and strictly past six minimum steps: exact")
for u,B in ((1,10),(2,9)):
 assert 22-u-B-3==8
 for M in (9,10):
  C=22-M-u-(B-1)
  assert C==12-M and C in (2,3)
  # Cap far edges by right-endpoint degrees; reflect if the pin is far left.
  cap=sum(min(2,max(0,b-6)+(b-C+1>=6)) for b in range(7,B))
  need=2*(M-u)-10
  if M==9: assert cap==(5 if B==10 else 3)
  else: assert cap<=2*(B-7)
  assert cap<need
 print("one pin far-path roster",u,B)
for u,expected in [(1,[565,252,2]),(2,[26,1,0])]:
 names=[];d=[0]*6
 for left in range(u+1):
  right=u-left
  shape=f"{left+1}11111{right+1}"
  group=[];v=1
  for w in map(int,shape):
   group.append(tuple(range(v,v+w)));v+=w
  common=v
  sib=group[0][:-1]+group[-1][1:]
  assert len(sib)==u
  for mask in range(1,512):
   S=[j for j in range(7) if mask>>j&1];O=mask>>7
   J=len(S)+O.bit_count()
   if not S or (u==1 and (O==3 or J>7)) or (u==2 and (O or J>6)):continue
   if any(set(range(j,j+4))<=set(S) for j in range(4)):continue
   oR=((O&1)<<1)|(O>>1)
   fs=''.join(str(j+1) for j in S);rs=''.join(str(7-j) for j in S[::-1])
   ss=','.join(map(str,sib)); sr=','.join(str(8+u-j) for j in sib)
   for mark in range(256):
    if J+mark.bit_count()<11+u or J>11-u:continue
    mr=sum(1<<(5-j) for j in range(6) if mark>>j&1)|(mark&192)
    name=f'{shape}:{fs}:{O}:{mark}:{ss}'
    if name>f'{shape[::-1]}:{rs}:{oR}:{mr}:{sr}':continue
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
    assert all(not G[j] for j in sib)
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
    for j in sib:Fset.discard(roots[j])
    d[1+len(Fset)]+=1;names.append(name)
 assert d[1:4]==expected and len(names)==sum(expected)==len(set(names))
 print("terminal roster",u,len(names),*d[1:4])
 print("ordered names SHA-256",sha256(('\n'.join(names)+'\n').encode()).hexdigest())
