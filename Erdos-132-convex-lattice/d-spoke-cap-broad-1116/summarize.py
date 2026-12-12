"""Make a compact, exact receipt from multi.py's JSONL stream."""
from collections import Counter,defaultdict
import json,sys
G=defaultdict(Counter)
seen=set()
for row in sys.stdin:
    i,d,U,one,joint,n,removed=json.loads(row)
    A=Counter(a for e in U for a in e)
    g=len(A),max(A.values())
    assert g[1]==d and len(U)==6 and 8<=g[0]<=12 and i not in seen
    assert 0<=joint<one<=8 and 0<=removed<=n
    seen.add(i)
    V=G[g]
    V.update(lower_caps=1,masks_cut=removed,fewer_masks=int(removed>0),emptied=int(removed==n and n>0))
stats=[dict(active=a,max_degree=d,**G[a,d]) for a,d in sorted(G)]
S=sum(G.values(),Counter())
assert S==dict(lower_caps=1908,masks_cut=5440322,fewer_masks=1873,emptied=99)
print(json.dumps(dict(groups=stats,totals=dict(S)),indent=2))
