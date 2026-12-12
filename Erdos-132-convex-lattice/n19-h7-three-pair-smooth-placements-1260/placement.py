"""Filter smooth allocations over the complete batch 1249 survivors."""
from itertools import combinations,combinations_with_replacement
from collections import Counter
from functools import lru_cache
from hashlib import sha256
from pathlib import Path
import sys

def parse(txt):
    return tuple(tuple(map(int,t)) for t in txt.split())

@lru_cache(None)
def test(n,C,E):
    V=set(range(n))
    S=[]
    for x in combinations(V,n-4):
        T=set(x)
        if any(i in T and j in T for i,j in E):continue
        if sum(sum(v in e and bool(T.intersection(e)) for e in E)==1 for v in V-T)<3:continue
        S.append(T)
    assert S
    def force(u):
        def opposite(v,a,b):
            return v not in (a,b) and not {a,b}.intersection(C[u]) and ((a<v<b)!=(a<C[u][0]<b))
        possible={v for v in V if not any(opposite(v,a,b) for a,b in E)}
        assert set(C[u])<=possible
        return any(not T & possible for T in S)
    F=tuple(u for u in range(7) if force(u))
    arcs=[i for i in range(7) if C[i][0]!=C[i][1]]
    allT=list(combinations_with_replacement(arcs,12-n))
    survivors=tuple(T for T in allT if all(any(set(C[i]) & set(C[u]) for i in T) for u in F))
    assert survivors
    if n==8:
        assert 0 in F and len(F)>=6 and len(allT)==126
        adjacent=[i for i in arcs if 0 in C[i]]
        assert len(adjacent)==1 and all(adjacent[0] in T for T in survivors)
    else:
        assert len(allT)==84
    return F,len(allT),survivors

raw=Path(sys.argv[1]).read_text()
rows=[line for line in raw.splitlines() if ' | ' in line]
assert len(rows)==6480
assert sha256(''.join(r+'\n' for r in rows).encode()).hexdigest()=='91498d73d00ba41317ad7db3616eaa8fb0d202e79d1fa44c189bb13b7f039969'
summary=Counter()
allocations=Counter()
for line in rows:
    ix,h,e,g,m=line.split(' | ')
    b,t,c=h.split(' ',2)
    n=int(b)
    C,E=parse(c),parse(e)
    key=12-n,len(set(sum(E,())))
    F,total,L=test(n,C,E)
    summary[key,len(F),len(L)]+=1
    allocations[key,'all']+=total
    allocations[key,'kept']+=len(L)
    if '--ledger' in sys.argv:
        print(ix,''.join(map(str,F)),' '.join(''.join(map(str,T)) for T in L))
print('((s,active),forced centers,surviving allocations): labels')
for k,count in sorted(summary.items()):print(k,count)
for key in [(4,8),(3,8),(3,9)]:print(key,allocations[key,'all'],allocations[key,'kept'])
print('total',sum(v for (k,j),v in allocations.items() if j=='all'),sum(v for (k,j),v in allocations.items() if j=='kept'))
