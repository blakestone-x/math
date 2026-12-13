from itertools import combinations,combinations_with_replacement
from collections import Counter
for a in range(2,7):
    U=list(combinations(range(a),2)); cases=Counter()
    for m in range((a+1)//2,a):
        for edges in combinations(U,m):
            g=[set() for _ in range(a)]
            for x,y in edges: g[x].add(y); g[y].add(x)
            if not all(g): continue
            def eccentricity(v):
                q=[v]; d={v:0}
                for i in q:
                    for j in g[i]:
                        if j not in d:
                            q.append(j); d[j]=d[i]+1
                return set(q),max(d.values())
            cc={tuple(sorted(eccentricity(v)[0])) for v in range(a)}
            if m+len(cc)!=a: continue
            sizes=sorted(map(len,cc))
            radii=sorted(max(eccentricity(v)[1] for v in c) for c in cc)
            if a<=4: label='1994'
            elif len(cc)==1:
                D=radii[0]
                if D<=2: label='1964'
                elif D==3: label='2191'
                elif D==4: label='2237/2219'
                else: 
                    assert a==6 and D==5 and max(map(len,g))==2
                    label='remaining P6'
            elif max(radii)==1: label='2072'
            elif max(radii)==2:
                assert len(cc)==2;label='2215'
            else:
                assert sizes==[2,4] and radii==[1,3]
                label='2232/2225/2206'
            cases[label]+=1
    print(a,dict(sorted(cases.items())))