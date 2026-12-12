"""Check the finite short-step portion of the obstruction. Assertions required."""
from pathlib import Path
from itertools import combinations
import json
assert __debug__
rows=json.loads((Path(__file__).parent/'invariant.json').read_text())
def state(a,D,L):
    return (a,frozenset(D),frozenset(L))
R=state(7,[6],[])
A=state(2,[2,3],[])
B=state(6,[6],[])
A4=state(2,[2,6],[])
S={state(a,D,L):w for a,D,L,w in rows}
assert len(S)==len(rows)==148 and {R,A,B,A4} <= S.keys()
# Deliberately enumerate via combinations rather than generator recursion.
def subsets_of_sum(total,forbidden):
    pool=[x for x in range(2,total+1) if x not in forbidden]
    return sorted(C for n in range(len(pool)+1) for C in combinations(pool,n)
                  if sum(C)==total)
moves=dead=0
reach={R,A,B,A4}
work=list(reach)
while work:
    q=work.pop()
    a,D,L=q
    T=max(D)
    assert 0<=a<=T+1 and 0<=min(D)<=T<=16
    assert all(2<=x<=19 for x in L)
    assert q==R or a in D
    choices=iter(S[q])
    for b in range(a,T+4):
        if b in D: continue
        for C in subsets_of_sum(b-a,L):
            c=next(choices)
            assert 0<=c<b and c not in D
            nxt=state(c,D|{b,c},L.union(C))
            moves+=1
            if 2 in nxt[2] and c==max(nxt[1])-1:
                dead+=1
            else:
                assert nxt in S
                if nxt not in reach:reach.add(nxt); work.append(nxt)
    assert next(choices,None) is None
assert reach==S.keys() and moves==468 and dead==321
print('PASS:',len(reach),'reachable finite states;',moves,'short moves;',dead,'transitions to the no-two class.')
print('Long jumps and no-two responses use the uniform inequalities in the proof.')
