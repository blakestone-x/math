"""Pipe the 1503 --residual stream to this checker, with assertions on."""
import ast,hashlib,sys
from itertools import combinations
from collections import Counter
data=sys.stdin.buffer.read()
assert hashlib.sha256(data).hexdigest()=='407cf818d206ecb968b6d98e3e430b7cff93e481f7d2ac9193cb3d570a1b402c'
rows=[ast.literal_eval(s)for s in data.decode().splitlines()]
assert len(rows)==len(set(rows))==594
H=range(9);ct=Counter()
for row in rows:
 V,G,M,gap=row
 C=[i for i in H if i not in V]
 S={v:{u for u in H if tuple(sorted((v,u)))in G}for v in H}
 Z={v for v in V if not S[v]}
 marks={(C.index(i),C.index(j))for i,j in M if i in C and j in C}
 assert all(not S[i]&S[k] for i,k in G)
 assert all(len(S[i]&S[k])<2 for i,k in combinations(H,2))
 assert all(any(i<c<k for c in C) and any(c<i or c>k for c in C)for i,k in G)
 assert len([v for v in Z if not any(v in e for e in M)])<=1
 M0=[(i,k)for i,k in combinations(H,2)if (k-i)in(1,8)and S[i]==S[k]and len(S[i])==1]
 if len(M)==7:
  assert len(M0)<=2 and len(set(i for pair in M0 for i in pair))==2*len(M0)
  assert len(M0)<2 or len(Z)<=1
  for i,k in M0:
   assert next(iter(S[i])) in C
   assert not all(any((v-w)%9 in (1,8)for w in Z)for v in (i,k))
  ct[7,len(M0)]+=1
 else:
  assert len(M)==8 and not M0
  assert all(any(v in e and set(e)&set(C)for e in M)for v in Z)
  cm=tuple(sorted(10*a+b for a,b in marks))
  cm2=tuple(sorted(10*min((2-a)%6,(2-b)%6)+max((2-a)%6,(2-b)%6)for a,b in marks))
  mm=min(cm,cm2)
  assert mm in ((4,13,15),(4,13,35),(4,15,35),(13,15,35))
  ct[8,mm]+=1
 if {2,5}<=set(gap):
  ct['left',len(M)]+=1
  if '--residual' in sys.argv:print(row)
if '--residual' not in sys.argv:
 print('e7 candidate sizes',*(ct[7,k]for k in range(3)))
 print('e8 modes',*(ct[8,k]for k in ((4,13,15),(4,13,35),(4,15,35),(13,15,35))))
 print('both pivots vacant e7 e8',ct['left',7],ct['left',8])
