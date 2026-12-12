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
stats=Counter(); remain=set()
for u,v in combinations(range(1,9),2):
    if not u<=v-u<=9-v: continue
    V=(0,u,v); C=[i for i in B if i not in V]; cs=set(C)
    G0={tuple(sorted((C[j],C[j+3]))) for j in range(3)}
    extras=[e for e in edges if not set(e)<=cs and all(cross(e,f) for f in G0)]
    for G in branches(G0,extras,cross):
        S=[[k for k in [(j+h)%9 for h in range(1,9)] if tuple(sorted((j,k))) in G] for j in B]
        if any(cs.intersection(row[1:-1]) for row in S):continue
        idle=[j for j in V if not S[j]]
        good=[e for e in edges if e not in G and not set(e)<=cs and all(cross(e,f) or diags(e,f)<=G for f in G)]
        ok=lambda e,f:cross(e,f) or bool(diags(e,f)&G)
        for M in branches(set(),good,ok):
            if len(M)<6:continue
            contacts={j:{c for c in C if tuple(sorted((j,c))) in M} for j in V}
            dd={j for j in idle if len(contacts[j])==2};q=len(dd)
            stats[len(M),q]+=1
            if q+10-len(M)>=6:continue
            assert len(M)==6 and q<=1
            for gaps in combinations(range(6),2):
                sides=[{C[i],C[(i+1)%6]} for i in gaps]
                if any(contacts[j] not in sides for j in dd):continue
                inside=lambda j,g: (j-C[g])%9<(C[(g+1)%6]-C[g])%9
                W={j for j in V if any(inside(j,g) for g in gaps)}
                if any((not (set(S[v])&cs) and w not in W) or (not (set(S[w])&cs) and v not in W)
                       for v,w in (G|M) if v in V and w in V):continue
                remain.add((V,gaps,tuple(sorted(G)),tuple(sorted(M))))
print("masks by marks, inactive doubles",sorted(stats.items()))
print("remaining V, I-vacancies, diameters, marks",len(remain))
for r in sorted(remain):print(*r)
