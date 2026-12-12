"""Read the 1506 --residual stream, Python 3 with assertions enabled."""
import ast,hashlib,sys
from collections import Counter
data=sys.stdin.buffer.read()
assert hashlib.sha256(data).hexdigest()=='bf3808da3f87729f8ee6ca842b7228b7ddf5df3fb4d192c587d6481b65562b6d'
rows=[ast.literal_eval(s)for s in data.decode().splitlines()]
assert len(set(rows))==len(rows)==408
modes=[(4,13,15),(4,13,24),(4,13,35),(4,15,35),(4,24,35),(13,15,35)]
expected=[{25:82,11:26},{25:26},{25:72,11:22},{25:46,26:22,11:22},{26:22},{26:46,19:22}]
counts=[Counter()for t in modes]
for V,G,M,gaps in rows:
 C=[i for i in range(9)if i not in V]
 assert len(C)==6 and {2,5}<=set(gaps) and len(gaps)==3
 def centers(edges):
  return {(C.index(i),C.index(j))for i,j in edges if i in C and j in C}
 def flip(pairs):
  return {tuple(sorted(((2-i)%6,(2-j)%6)))for i,j in pairs}
 assert centers(G)==flip(centers(G))=={(0,2),(0,3),(1,4),(2,5)}
 def encode(pairs):
  return tuple(sorted(10*i+j for i,j in pairs))
 marks=centers(M)
 t,g=min((encode(marks),gaps),(encode(flip(marks)),tuple(sorted((1-i)%6 for i in gaps))))
 mask=sum(1<<i for i in range(6)if i not in g)
 counts[modes.index(t)][mask]+=1
for i,d in enumerate(expected):
 assert counts[i]==d
 print('mode',i,'mask:rows',*(str(k)+':'+str(d[k])for k in sorted(d)))
