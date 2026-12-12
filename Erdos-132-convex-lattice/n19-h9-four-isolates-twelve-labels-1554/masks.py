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

table=Counter();masks=set();left=set()
for d,m,j in rows:
 if not {'15','48'}<=m:continue
 missing=''.join(sorted(M-m))
 A=[]
 for v in (4,5):
  for g,n,z in options(d,m,j,v):
   if g=='04152637' and n=='0305141625':
    A.append(z)
 if A:
  z=min(A)
  sides=[z[k:k+2]for k in (0,2,4)]
  assert all(pair in '01 12 23 34 45 56 67 07'.split()for pair in sides)
  masks.add(sum(1<<(7 if pair=='07'else int(pair[0]))for pair in sides))
  table[0]+=1
 elif missing in {'1728','1737','2628','2637'}:
  kept='0134568'
  norm=lambda X: {''.join(str(kept.index(i))for i in e)for e in X if set(e)<=set(kept)}
  assert norm(d)=={'03','04','15','26'} and norm(m)=={'02','05','14','36'}
  assert norm(j)=={'23','45'}
  assert ('17'in m)!=('26'in m)
  assert m-{'03','06','15','48'}<={'17','26','28','37'}
  table[1]+=1
 else:left.add((missing,j))
assert masks=={131,161,11,176,22,26,52,56,112}
assert left=={(q,j) for q in ('0317','0326','0628','0637') for j in J}
print('mode 0 masks',*sorted(masks))
print('labels by mode',table[0],table[1],'remaining',len(left))
