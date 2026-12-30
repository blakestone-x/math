from itertools import product, combinations
n=0
for k in range(3,13):
    for u,v in product(range(k),repeat=2):
        ok=all(any(x!=y and x!=u and y!=v
                   for x,y in product((i,k-1),repeat=2))
               for i in range(k-1))
        assert ok==(u!=v)
        n+=1
print("all terminal colour cases passed:",n)
# All H on 4 vertices and k=3,4, check completion quadruples.
total=0
for k in (3,4):
    original=list(combinations(range(4),2))
    for mask in range(1<<len(original)):
        refs=list(range(4,4+k-1)); N=[]; edges=set(combinations(refs,2))
        def edge(a,b):edges.add(tuple(sorted((a,b))))
        for j,(u,v) in enumerate(original):
            if not mask>>j&1:continue
            for i in range(k-1):
                x=4+k-1+len(N);y=x+1; N.extend((x,y))
                edge(x,y);edge(x,u);edge(y,v)
                for z in refs:
                    if z!=refs[i]:edge(x,z);edge(y,z)
        edges.update(combinations(N,2))
        for S in combinations(range(4+k-1+len(N)),4):
            degree=[sum(tuple(sorted((u,v))) in edges for v in S if v!=u) for u in S]
            assert degree!=[1]*4
            total+=1
print("completion quadruples passed:",total)
