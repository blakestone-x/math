"""Nine active vertices, two adjacent leaf pairs: seven-mark test. Run python3 verify.py."""
from itertools import combinations
from collections import Counter
def crosses(e,f):
 if set(e)&set(f):return True
 a,b,c,d=sorted(e+f)
 return e in {(a,c),(b,d)}
B=tuple(range(9))
def extensions(G,rest):
 yield G
 for t,e in enumerate(rest):
  yield from extensions(G|{e},[f for f in rest[t+1:]if crosses(e,f)])

def possible(e,f,G,need):
 if crosses(e,f):return True
 a,b,c,d=sorted(e+f)
 return len({(a,c),(b,d)}&G)>=need
obstructions=Counter()
for G in extensions(set(),list(combinations(B,2))):
 S={u:{v for v in B if tuple(sorted((u,v)))in G}for u in B}
 if any(not S[u] for u in B):continue
 k0=sum(len(S[u])==1 and S[u]==S[(u+1)%9] for u in B)
 if k0<2:continue
 cand=[e for e in combinations(B,2)if e not in G and all(possible(e,f,G,2)for f in G)]
 obstructions[k0,len(cand)]+=1
 assert len(cand)<=6
print("all active, at least two candidate leaf sides:",sum(obstructions.values()))
print("((candidate leaf sides, candidate marks), graphs):")
print(sorted(obstructions.items()))
