from itertools import combinations
from collections import Counter
D={'04','05','16','27','38'}
M={'03','06','15','17','26','28','37','48'}
J=[('12','23','34','56'),('23','34','56','67'),('34','56','67','78')]
def names(d,m,j):
 return ''.join(sorted(d)),''.join(sorted(m)),''.join(sorted(j))
def options(d,m,j,v):
 for t in range(8):
  for o in (-1,1):
   norm=lambda X:[''.join(sorted(str(((int(i)-(int(i)>v))*o+t)%8)for i in e))for e in X if str(v)not in e]
   yield names(norm(d),norm(m),norm(j))
rows=[(D,M-set(m),j)for m in combinations(sorted(M),2) for j in J]

table=Counter()
for d,m,j in rows:
 P=[]
 for v in (4,5):
  for g,n,z in options(d,m,j,v):
   ss=[z[i:i+2]for i in (0,2,4)]
   if g!='04152637' or not all(e in '01 12 23 34 45 56 67 07'.split() for e in ss):continue
   N=['030514162527','030514162536','051416252736','030514162736']
   if n in N:P.append((N.index(n)+1,z))
 assert bool(P)==(not {'15','48'}<=m)
 table[min(P) if P else None]+=1
for i in range(1,5):
 masks={sum(1<<(7 if z[k:k+2]=='07' else int(z[k])) for k in (0,2,4))
        for key in table if key and key[0]==i for z in [key[1]]}
 n=sum(v for key,v in table.items()if key and key[0]==i)
 print('mode',i,'labels',n,'masks',*sorted(masks))
 assert masks==[{161,11,97,176,56},{131,161,11,22},{7,67},{133,13,208,28,52}][i-1]
assert table[None]==45
print('remaining',table[None])
