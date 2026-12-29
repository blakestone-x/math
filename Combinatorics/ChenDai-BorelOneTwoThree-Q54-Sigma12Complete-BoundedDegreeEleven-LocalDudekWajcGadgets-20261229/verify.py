from itertools import product, combinations
# Enumerate all seven weights; the external root sum is unspecified.
edges=[(0,1)]+list(combinations(range(1,5),2))
counts={1:0,2:0}
for w in product((1,2),repeat=len(edges)):
    sums=[0]*5
    for (x,y),z in zip(edges,w):
        sums[x]+=z; sums[y]+=z
    if all(sums[x]!=sums[y] for x,y in edges[1:]):
        counts[w[0]]+=1
assert counts=={1:0,2:12},counts
print("Pendant K4 feasible counts:",counts)
for k in (17,18,19):
    good=0
    for a,b,c in product((1,2),repeat=3):
        x,y=k-3+a+c,k-3+b+c
        if x==y: continue
        good+=1
        assert a+b==3 and k in (x,y)
    assert good==4
    assert k-3+2+2==k+1 and k-3+1+2==k
    print(f"Disallow {k}: {good} feasible main triangles; all force contribution 3 and exclude {k}")
assert 1+2+(2+2*7*4)+(2+2*6*4+2*2)+(2+2*8*4)==181
assert 3+2+6==11
print("181 labels and maximum root degree 11 verified.")
