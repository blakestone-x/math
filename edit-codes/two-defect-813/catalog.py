"""Two red and two blue unoriented edges, with up to nine vertices.
The eight endpoint slots use at most eight vertices, so ignore isolates.
"""
from itertools import combinations, permutations, product
def key(red,blue):
    keys=[]
    for r in permutations(red):
        for b in permutations(blue):
            for orientations in product((False,True), repeat=4):
                labels={}; pattern=[]
                for e,rev in zip(r+b,orientations):
                    for x in (e[::-1] if rev else e):
                        if x not in labels: labels[x]=len(labels)+1
                        pattern.append(str(labels[x]))
                keys.append(''.join(pattern))
    return min(keys)
catalog={}
# Normalize the two red edges: either incident or disjoint.
for red in (((0,1),(0,2)),((0,1),(2,3))):
    other=[e for e in combinations(range(8),2) if e not in red]
    for blue in combinations(other,2):
        k=key(red,blue)
        if k in catalog: continue
        E=red+blue; V=set().union(*map(set,E))
        tau=next(d for d in range(1,5) if any(all(set(C).intersection(e) for e in E)
                         for C in combinations(V,d)))
        catalog[k]=tau
for d in range(1,5):
    kk=sorted(k for k,v in catalog.items() if v==d)
    print('cover',d,'types',len(kk),' '.join(kk))
