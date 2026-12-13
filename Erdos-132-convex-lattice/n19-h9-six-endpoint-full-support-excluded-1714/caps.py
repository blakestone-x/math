from itertools import combinations
from collections import Counter

def cross(a,b):
    i,j=a
    return (i<b[0]<j)!=(i<b[1]<j)

def good(a,b,G,need):
    if set(a)&set(b) or cross(a,b):return True
    i,j,k,l=sorted(a+b)
    return len({(i,k),(j,l)}&G)>=need

H=set(range(9))
edges=set(combinations(sorted(H),2))
totals=Counter()
for v in [2,3,4]:
    I={0,v,v+1}
    A=H-I
    base={(0,v),(0,v+1)}
    dia=sorted(z for z in edges if not (set(z)&I) and all(cross(z,t) for t in base))
    for d in (4,5):
        for g in combinations(dia,d):
            G=set(g)
            if not all(good(a,b,G,3) for a,b in combinations(g,2)):continue
            N={i:set().union(*(set(z)-{i} for z in G if i in z)) for i in A}
            if not all(N.values()):continue
            leaves={i for i in A if len(N[i])==1}
            cap=sum(max(0,len(neighbors&leaves)-1) for neighbors in N.values())
            if cap<2:continue
            rem=sum(max(0,len(n)-2) for n in N.values())
            cand=sorted(z for z in edges-G if not set(z)<=I and all(good(z,b,G,2) for b in G))
            for size in range(6+rem,len(cand)+3):
                for extra in combinations(cand,size-2):
                    M=set(extra)|base
                    if not all(good(a,b,G,1) for a,b in combinations(M,2)):continue
                    if any(sum(i in z for z in extra)>(2 if not i else 1) for i in I):continue
                    deg=''.join(map(str,sorted(map(len,N.values()))))
                    assert d==4 and cap==2 and deg in ('111113','111122') and size<=8
                    totals[deg,size]+=1
print(sorted(totals.items()))
