"""Verify every short transition, plus its aggregate witness-gap cost."""
from pathlib import Path
from itertools import combinations
from functools import lru_cache
import json
assert __debug__
rows=json.loads((Path(__file__).parent/'invariant.json').read_text())
def state(a,D,L):
    return (a,frozenset(D),frozenset(L))
R=state(7,[6],[])
A=state(2,[2,3],[])
B=state(6,[6],[])
S={state(a,D,L):w for a,D,L,w in rows}
assert len(S)==len(rows)==76 and {R,A,B} <= S.keys()
def subsets_of_sum(total,forbidden):
    pool=[x for x in range(2,total+1) if x not in forbidden]
    return sorted(C for n in range(len(pool)+1) for C in combinations(pool,n)
                  if sum(C)==total)
moves=dead=0
edges={}
for q in S:
    a,D,L=q
    T=max(D)
    assert 0<=a<=T+1 and 0<=min(D)<=T<=16
    assert all(2<=x<=19 for x in L)
    assert q==R or a in D
    choices=iter(S[q])
    edges[q]=[]
    for b in range(a,T+4):
        if b in D: continue
        for C in subsets_of_sum(b-a,L):
            c=next(choices)
            assert 0<=c<b and c not in D
            nxt=state(c,D|{b,c},L.union(C))
            moves+=1
            if 2 in nxt[2] and c==max(nxt[1])-1:
                dead+=1
                nxt=None
            else:
                assert nxt in S and len(nxt[1])==len(D)+2
            edges[q].append((nxt,b-c-1,C))
    assert next(choices,None) is None
assert moves==271
print('PASS:',len(S),'states;',moves,'short moves;',dead,'transitions to the no-two class.')
@lru_cache(None)
def worst(q,avoid_two):
    if q is None:return 0
    return max([0]+[e+worst(r,avoid_two) for r,e,C in edges[q]
                    if not (avoid_two and 2 in C)])
for q,name,expected in [(R,'R',(56,4)),(A,'A',(16,0))]:
    got=worst(q,False),worst(q,True)
    print(name, 'maximum cumulative excess (arbitrary, avoiding 2):',got)
    assert got==expected
