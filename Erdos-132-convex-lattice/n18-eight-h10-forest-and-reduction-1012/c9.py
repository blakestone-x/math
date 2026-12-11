from itertools import combinations
from collections import Counter
from pathlib import Path
import json
E=list(combinations(range(9),2));I={e:i for i,e in enumerate(combinations(range(10),2))}
J={e:i for i,e in enumerate(E)}
lookup={tuple(w):int(k) for k,w in json.loads(Path('c9-lookup.json').read_text()).items()}
def canon(w):
 d={v:i+1 for i,v in enumerate(sorted(set(w)))}
 return min(tuple(d[w[J[tuple(sorted(((z+s*a)%9,(z+s*b)%9)))]]]for a,b in E)for z in range(9)for s in (-1,1))
R=json.loads(Path('retries.json').read_text())
c=Counter(); pending={}
for name,r in R.items():
 U=r['r']['U'];f=set(tuple(e)for e in U);deg=Counter(v for e in f for v in e)
 while (leaves:=[v for v in deg if deg[v]==1]):
  e=next(e for e in f if leaves[0] in e);f.remove(e)
  for v in e:deg[v]-=1
 if len(f)!=9:continue
 T=sorted({v for e in f for v in e});assert len(T)==9 and all(deg[v]==2 for v in T)
 for w in r['labels']:
  u=[w[I[T[i],T[j]]]for i,j in E]
  if all(len({r for (i,j),r in zip(E,u)if min(j-i,9+i-j)==t})==1 for t in (1,2,3,4)):
   k='regular'
  else:k=lookup[canon(u)]
  c[k]+=1
  if k in (134,293,343,344):pending.setdefault(k,[]).append((name,T,w))
print(sorted(c.items(),key=lambda x:str(x[0])),sum(c.values()))
Path('c9-pending.json').write_text(json.dumps(pending))
assert c=={133:8,134:13,204:4,276:2,287:2,290:2,291:3,293:5,328:1,335:2,341:3,342:6,343:1,416:2,57:2,'regular':46}
assert {k:len(v)for k,v in pending.items()}=={134:13,293:5,343:1}
