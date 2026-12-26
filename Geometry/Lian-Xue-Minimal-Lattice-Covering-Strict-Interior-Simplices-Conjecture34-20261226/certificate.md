# Exact finite certificate: Lian–Xue boundary vertex conjecture

This Python 3 code uses only integers and standard library. It verifies every numerical assertion in the proof.

```python
from collections import Counter
M = 198
def residue(k): return (106*k[0]+147*k[1]+169*k[2]) % M
bins = [[] for _ in range(M)]
for x in range(15):
    for y in range(15-x):
        for z in range(15-x-y):
            k=(x,y,z)
            bins[residue(k)].append(k)
for b in bins: b.sort(key=lambda k:(sum(k),k))
assert all(b and sum(b[0])<=11 for b in bins)
assert Counter(sum(b[0]) for b in bins)==Counter(dict(enumerate([1,3,6,10,15,21,26,30,32,28,18,8])))

# q, unique minimal k, second-minimal degree among all other k
anchors = [[[2,9,2],[1,8,1],13],[[2,2,9],[1,1,8],13],[[0,2,1],[0,1,0],12],[[0,2,9],[0,1,8],12],[[7,3,4],[6,2,3],12],[[11,0,2],[10,0,1],12],[[1,0,1],[0,0,0],12],[[2,0,9],[1,0,8],12],[[7,5,2],[6,4,1],12],[[1,2,0],[0,1,0],12],[[2,9,0],[1,8,0],12],[[12,1,0],[11,0,0],12],[[6,4,4],[5,3,3],12]]
anchors = {tuple(q):(tuple(k),m2) for q,k,m2 in anchors}
for q,(k,m2) in anchors.items():
    b=bins[residue(k)]
    assert b[0]==k and len(b)>=2 and sum(b[1])==m2
    assert sum(k)<m2 and m2>11
    u=tuple(q[i]-k[i] for i in range(3))
    assert all(t in (0,1) for t in u)
    assert sum(u)>=14-m2

def det(a,b,c):
    return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0])
def affine_det(q):
    return det(*[tuple(v[i]-q[0][i] for i in range(3)) for v in q[1:]])

# k, private limit points q, integer barycentric numerators, denominator
rows = [[[0,2,3],[[2,9,2],[2,2,9],[0,2,1],[0,2,9]],[4,10,2093,693],2800],[[2,0,7],[[7,3,4],[11,0,2],[1,0,1],[2,0,9]],[79,576,5342,17703],23700],[[9,3,0],[[7,5,2],[1,2,0],[2,9,0],[12,1,0]],[78,764,3785,10973],15600],[[4,7,2],[[7,5,2],[1,2,0],[2,9,2],[6,4,4]],[3597,373,5209,421],9600]]
dets = [-112,-237,156,-96]
for j,(k,q,a,b) in enumerate(rows):
    assert all(tuple(v) in anchors for v in q)
    assert min(a)>0 and sum(a)==b
    assert affine_det(q)==dets[j]
    for i in range(3):
        assert 100*sum(a[l]*q[l][i] for l in range(4))==b*(100*k[i]+1)
    assert residue(k)==9
assert affine_det([r[0] for r in rows])==198
print("PASS: 198 residue covers, 13 private anchors, four strict interior witnesses, rank 3")
```
