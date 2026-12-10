from itertools import permutations
from collections import Counter
import sys
seen={}
for l in sys.stdin:
 if l.startswith('SET '):
  _,d,*ids=l.split();w=tuple(''.join(str((int(x)>>(10-2*j))&3) for j in range(6)) for x in ids)
  v=min(tuple(sorted(''.join(p[int(a)] for a in (s if r==0 else s[::-1])) for s in w)) for p in permutations('0123') for r in (0,1))
  seen.setdefault(v,[]).append(int(d))
for v,ds in sorted(seen.items()):
 assert len(ds)==2 and ds[0]==ds[1]
 print('ORBIT',ds[0],*v)
print('orbit histogram',sorted(Counter(d[0] for d in seen.values()).items()),file=sys.stderr)
