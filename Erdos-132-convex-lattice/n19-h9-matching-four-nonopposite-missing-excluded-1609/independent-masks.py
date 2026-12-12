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
r=Counter(); outside=Counter()
for u,v in combinations(range(1,9),2):
    if not u<=v-u<=9-v: continue
    C=[j for j in B if j not in (0,u,v)]
    Cset=set(C)
    G0={tuple(sorted((C[j],C[j+3]))) for j in range(3)}
    extras=[e for e in edges if not set(e)<=Cset and all(cross(e,f) for f in G0)]
    for G in branches(G0,extras,cross):
        S=[[k for k in [(j+h)%9 for h in range(1,9)] if tuple(sorted((j,k))) in G] for j in B]
        if any(Cset.intersection(row[1:-1]) for row in S):continue
        idle=[j for j in B if not S[j]]
        good={e for e in edges if e not in G and all(cross(e,f) or diags(e,f)<=G for f in G)}
        step=[tuple(sorted((C[j],C[(j+2)%6]))) for j in range(6)]
        def mark_ok(e,f): return cross(e,f) or bool(diags(e,f)&G)
        for j,k in combinations(range(6),2):
            d=min(k-j,6-(k-j))
            if d==3:continue
            M0=set(step)-{step[j],step[k]}
            if not M0<=good or not all(mark_ok(e,f) for e,f in combinations(M0,2)):continue
            more=[e for e in sorted(good) if not set(e)<=Cset and all(mark_ok(e,f) for f in M0)]
            for M in branches(M0,more,mark_ok):
                n=len(M)
                if n>=9 and len(idle)<2:outside[n,len(idle)]+=1;continue
                q=sum(sum(tuple(sorted((v,c))) in M for c in C)==2 for v in idle)
                assert n<=8+q
                r[d,n]+=1
print("outside by (marks, inactive)",sorted(outside.items()))
print("tested by missing step and marks",sorted(r.items()))
