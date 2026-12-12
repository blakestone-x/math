from itertools import combinations
from collections import Counter
D={'04','05','16','27','38'}
M={'03','06','15','17','26','28','37','48'}
J=[('12','23','34','56'),('23','34','56','67'),('34','56','67','78')]

def refl(P):
 return {''.join(sorted(str(-int(i)%9)for i in pair))for pair in P}
assert refl(D)==D and refl(M)==M and all(tuple(sorted(refl(j)))in J for j in J)
hits=Counter()
for omitted in ({'03','17'},{'03','26'},{'06','28'},{'06','37'}):
 for j in J:
  m=M-omitted
  if '03' in m:m,j=refl(m),refl(j)
  assert {'34','56'}<=set(j)
  a,=set(j)&{'12','67'}
  b,=set(j)&{'23','78'}
  k,=m&{'17','26'}
  assert m=={'06','15','28','37','48',k}
  hits[k,a,b]+=1
for key,v in sorted(hits.items()):print('mark and choices',*key,'labels',v)
assert len(hits)==6 and set(hits.values())=={2}
