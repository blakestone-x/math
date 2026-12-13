"""Continue the 1828 census under w(m) >= m."""
from collections import Counter
from pathlib import Path
from runpy import run_path
from sys import argv

source=Path(__file__).resolve().parents[1]/'n19-h9-five-centers-strict-gap-108-labels-1828'/'masks.py'
base=run_path(str(source))

def test(row,V):
    G,A,N,T,D,C,J,M,_,Z,F,h,L,_,E,S,_,possible=row
    assert E
    delta=len(F)-len(h) if F else -1
    def two(i):
        return len(N[i])==2 and all(len(N[t])==1 for t in N[i])
    # The inactive vertex must be a double if used by a pivot.
    v0=int(any(len(N[i])==1 or (two(i) and N[i]==E) for i in possible&F))
    miss={i for i in A-F if len(N[i])>1 and
          not (two(i) and tuple(sorted(N[i])) in V)}
    slack=len(L)+v0-delta-len(miss)
    if slack<0:return 'pivot'
    def bracket(P):
        return any(P in w and w not in G and
                   sum(sum(w)-P in e for e in V)==2 for w in J)
    assert len(L)==2
    assert all(bracket(next(iter(N[i]))) for i,j in L)
    if slack==0:return 'square'
    assert slack==1
    leaves=A-F-miss
    assert not leaves&possible
    assert all(len(N[i])==1 and S[i]==N[i] and N[i].issubset(C) for i in leaves)
    assert len(leaves)>=6
    return 'capacity' if len(leaves)>6 else 'spare'

ct=Counter()
for row in base['seven']():
    mode=base['verdict'](row,False)
    if mode not in ('small','big','both'):continue
    G,A,N,T,D,C,J,M,_,Z,F,h,L,_,E,S,_,possible=row
    V=J|({tuple(sorted(E))} if len(E)==2 else set())
    if mode!='small':
        ct[test(row,V)]+=1
    if mode!='big':
        ct['remaining']+=1
        if '--ledger' in argv:
            fmt=base['s']
            print(fmt(G),fmt(M),base['letters'](C),fmt(V))
print(sorted(ct.items()))
assert ct==Counter(pivot=2,square=77,capacity=7,spare=3,remaining=49)
