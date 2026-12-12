"""Exact incidence ledger for eight centers, eight junctions, one unsupported."""
from collections import Counter
from itertools import combinations

H,C,T=range(9),set(range(8)),8
edges=list(combinations(H,2))

def pair(i,j):
    return min(i,j),max(i,j)

def graphs(G,tail):
    N=[{u+v-i for u,v in G if i in (u,v)} for i in H]
    if all(N[i] for i in C):
        if all(x==T for i in H for x in sorted(N[i],key=lambda v:(v-i)%9)[1:-1]):
            yield G,N
    for k,(i,j) in enumerate(tail):
        if len((N[i]|{j})&C)>2 or len((N[j]|{i})&C)>2:continue
        after=[(u,v) for u,v in tail[k+1:]
               if {u,v}&{i,j} or (i<u<j)!=(i<v<j)]
        yield from graphs(G+((i,j),),after)

def angle(G,N):
    for M in combinations(G,4):
        if len({i for e in M for i in e})==8:return 4
    for M in combinations(G,3):
        U={i for e in M for i in e}
        if len(U)==6 and all(len(N[i]&U)==1 for i in U):return 3
    raise AssertionError(G)

def subsets(xs):
    for k in range(len(xs)+1):
        yield from combinations(sorted(xs),k)

def cases(G,N,B):
    A={i for i in H if N[i]}
    possible=[(i,j) for i,j in edges if j-i in (1,8) and N[i]==N[j] and len(N[i])==1]
    for mset in subsets(possible):
        M=set(mset)
        low={i for i in B if tuple(sorted(N[i]&C)) in M}
        allowed={i:{c for c in C if c!=i and pair(i,c) not in M
                    and all(c in N[i] or c in N[v] for v in N[i])}
                 for i in A-B}
        double={i for i in A-B if any({j,(j+1)%8}<=allowed[i] for j in C)}
        for c in sorted(C):
            for Q in subsets({i for i in A-B-double if c in allowed[i]}):
                if any(N[i]&N[j] for i,j in combinations(Q,2)):continue
                for U in subsets(low or B):
                    # U is the set of pivots with any minimum to the supported layer.
                    lost={i for i in C if not N[i]<=B or (i in B and N[i]&set(U))}
                    y=9-len(lost-{c})
                    t=0 if N[T] else 3
                    total=len(M)+len(U)+len(Q)+len(double)+y+t
                    assert total<=15
                    yield total

cnt=Counter()
exceptional=[]
for G,N in graphs((),edges):
    B={i for i in H if len(N[i]&C)==2}
    if not B:
        exceptional.append(G)
        continue
    assert all(j not in N[(j+1)%8] for j in C)
    kind='active' if N[T] else 'inactive'
    cnt['graphs',kind,max(map(len,N))]+=1
    cnt['angle',angle(G,N)]+=1
    scores=Counter(cases(G,N,B))
    cnt['ledgers',kind]+=sum(scores.values())
    cnt['saturated',kind]+=scores[15]
expect=((0,4),(1,5),(2,6),(3,7))
assert set(exceptional)=={expect,expect+((3,8),),expect+((4,8),)}
print('no occupied flank:',len(exceptional),'graphs covered by batch 1360')
for key in sorted(cnt):print(*key,cnt[key])
assert sum(v for k,v in cnt.items() if k[0]=='graphs')==211
print('all ledgers at most 15 before counting the unsupported site')
