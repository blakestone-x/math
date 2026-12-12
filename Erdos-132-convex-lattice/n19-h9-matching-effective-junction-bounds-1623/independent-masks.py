from itertools import combinations
from collections import Counter
B=range(9); edges=list(combinations(B,2))
def eq(i,j,k,l):
    return len({i,j,k,l})<4 or (((k-i)%9<(j-i)%9)!=((l-i)%9<(j-i)%9))
def cross(e,f):return eq(*e,*f)
def diags(e,f):
    a,b,c,d=sorted(e+f)
    return {(a,c),(b,d)}
def branches(start,choices,ok):
    yield start
    for k,e in enumerate(choices):
        yield from branches(start|{e},[f for f in choices[k+1:] if ok(e,f)],ok)
stats=Counter(); pivots=Counter(); marks=Counter(); limits=[0]*4
for u,v in combinations(range(1,9),2):
    if not u<=v-u<=9-v: continue
    C=[j for j in B if j not in (0,u,v)]
    isolated=(0,u,v); Cset=set(C)
    G0={tuple(sorted((C[j],C[j+3]))) for j in range(3)}
    extras=[e for e in edges if not set(e)<=Cset and all(cross(e,f) for f in G0)]
    for G in branches(G0,extras,cross):
        S=[[k for k in [(j+h)%9 for h in range(1,9)] if tuple(sorted((j,k))) in G] for j in B]
        if any(Cset.intersection(row[1:-1]) for row in S):continue
        idle=[j for j in B if not S[j]]
        good={e for e in edges if e not in G and all(cross(e,f) or diags(e,f)<=G for f in G)}
        stats[len(good)]+=1
        N=[frozenset(S[i])&Cset for i in isolated]
        if min(map(len,N))>=2:
            assert len(set(N))==3 and set(N)<={frozenset((C[t],C[(t+1)%6])) for t in range(6)}
            pivots[len(G)]+=1
        mark_ok=lambda e,f:cross(e,f) or bool(diags(e,f)&G)
        center_edges={e for e in good if set(e)<=Cset}
        for M in branches(set(),sorted(good),mark_ok):
            e,k=len(M),len(M&center_edges)
            if k>3 or e<6 or (e>=9 and len(idle)<2):continue
            q=sum(sum(tuple(sorted((v,c))) in M for c in C)==2 for v in idle)
            assert e<=11 and e-q<=min(8,6+k)
            marks[k]+=1;limits[k]=max(limits[k],e-q)
print("diameter sets by candidates",sorted(stats.items()))
print("all pivots by diameter count",sorted(pivots.items()))
print("mark assignments",sorted(marks.items()),"max e-q",limits)
