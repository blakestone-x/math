from hashlib import sha256
from math import factorial
from fractions import Fraction as F
c6=lambda x:sum(F((-1)**j)*x**(2*j)/factorial(2*j) for j in range(4))
D=F('1.092')
assert c6(F('.291'))>(D+1)/(2*D) and c6(F('.413'))>1/D
assert 8*F('.291')+2*F('.413')>F(22,7)
assert F('.105')**2+F('1.732')*F('.105')>D*D-1
assert D+3*F('.105')<F('1.732')
assert F('1.732')/13+F(1,169)>F('1.0673')**2-1
assert F('.032')<1/(26*D) and F(1)/(2*F('1.0673'))<F('.469')
assert (2**23)*F('1.572')**13<factorial(13)
names=[]; counts=[0]*8; per={}
for split in range(7,-1,-1):
 groups=[]; v=1
 for k in range(8):
  groups.append(tuple(range(v,v+1+(k==split))));v=groups[-1][-1]+1
 shape=''.join(str(len(g)) for g in groups)
 for selected in range(1,1024):
  S=[k for k in range(8) if selected>>k&1]; O=selected>>8
  J=len(S)+O.bit_count()
  if not S or not 6<=J<=7 or any(set(range(k,k+4))<=set(S) for k in range(5)):continue
  pv=''.join(str(k+1) for k in S); prv=''.join(str(8-k) for k in S[::-1])
  for marks in range(512):
   if marks.bit_count()+J<15:continue
   mr=sum(1<<(6-k) for k in range(7) if marks>>k&1)|((marks&128)<<1)|((marks&256)>>1)
   nm=f'{shape}:{pv}:{O}:{marks}:'
   if nm>f'{shape[::-1]}:{prv}:{O}:{mr}:':continue
   G=[[] for _ in range(11)]
   def edge(a,b,w):
    G[a].append((b,w));G[b].append((a,w))
   for k in range(7):
    if marks>>k&1:edge(groups[k][-1],groups[k+1][0],1)
   for k in S:
    if k!=split:edge(groups[k][0],10,0)
   root=[0]*11;sig=[0]*11;fix=set()
   for i in range(1,11):
    if root[i]:continue
    root[i]=i;P=[i]
    for a in P:
     for b,w in G[a]:
      h=sig[a]^w
      if not root[b]:root[b]=i;sig[b]=h;P.append(b)
      elif sig[b]!=h:fix.add(i)
   def forced(k):
    a,b=groups[k][-1],groups[k+1][0]
    return (root[a]==root[b] and sig[a]!=sig[b]) or (root[a] in fix and root[b] in fix)
   if any(not(marks>>k&1) and forced(k) for k in range(7)):continue
   reps=set(root[1:])-fix
   if split in S:
    a,b=groups[split]
    for q in (a,b):
     if root[q] in reps and root[q]!=root[10] and root[a]!=root[b]:
      reps.remove(root[q]);break
   counts[1+len(reps)]+=1
   per[split+1]=per.get(split+1,0)+1
   names.append(nm)
assert len(names)==2063 and len(set(names))==2063 and counts[1:4]==[1435,601,27]
assert all(j>=5 for j in per)
print("retained P10 scale and outward arithmetic guards: exact")
print("three-pin original rosters by split",sorted(per.items()))
print("rosters",len(names),"dimensions",*counts[1:4])
print("ordered names SHA-256",sha256(('\n'.join(names)+'\n').encode()).hexdigest())
