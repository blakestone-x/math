"""Independent finite checks for the small forests. No third-party modules."""
from collections import Counter
from itertools import combinations, permutations, product

def forests(u):
    pairs = tuple(combinations(range(u), 2))
    for m in range(u):
        for edges in combinations(pairs, m):
            components = list(range(u))
            degree = [0]*u
            for i, j in edges:
                a, b = components[i], components[j]
                if a == b:
                    break
                components = [a if e == b else e for e in components]
                degree[i] += 1
                degree[j] += 1
            else:
                yield edges, sorted(degree)

# Rank of the Gram matrix is at most two; evaluate every 3-by-3
# determinant in Z[sqrt(3)], representing a+b*sqrt(3) by (a,b).
def mul(x, y):
    a, b = x
    c, d = y
    return a*c+3*b*d, a*d+b*c

def planar(t, edges, points):
    def label(i, j):
        return (0, 0) if i==j else t if tuple(sorted((i,j))) in edges else (1, 0)
    def twice_dot(i,j,k):
        return tuple(a+b-c for a,b,c in zip(label(i,k), label(j,k), label(i,j)))
    k,*l = points
    assert len(l)==3
    x=y=0
    for p in permutations(l):
        term = ((-1)**sum(a>b for a,b in combinations(p,2)), 0)
        for i,j in zip(l,p):
            term = mul(term,twice_dot(i,j,k))
        x+=term[0];y+=term[1]
    return x==y==0

c4=Counter()
for edges,degree in forests(4):
    ok=planar((3,0),edges,range(4))
    assert ok==(len(edges)==1)
    c4[ok]+=1
assert c4 == {False:32, True:6}
print("Four-site labeled forests (nonzero, zero Gram determinant at D^2=3):", c4[False], c4[True])

c5=Counter()
for edges,degree in forests(5):
    if len(edges)-degree[-1]<=1:
        # After the four-point test, not every four-subset has one D.
        assert any(sum(i not in edge for edge in edges)!=1 for i in range(5))
        c5["deletion"]+=1
    else:
        assert degree==[1,1,2,2,2]
        assert any(not planar((2,1),edges,pts) for pts in combinations(range(5),4))
        c5["P5"]+=1
assert c5=={"deletion":231,"P5":60}
print("Five-site labeled forests:",dict(c5))

# Extra checks of the size vs short-pair ledger, not the proof for all n.
# The four columns are size, short pairs, diameter edges, max diameter degree.
types=[(u,u*(u-1)//2-d,d,min(2,d)) for u in range(1,4) for d in range(u)]
types.append((4,5,1,1))
cases=0
for counts in product(range(5),repeat=len(types)):
    short=sum(k*v for k,(_,v,_,_) in zip(counts,types))
    order=sum(k*u for k,(u,_,_,_) in zip(counts,types))
    if short<=order or not any(k and deg==2 for k,(_,_,_,deg) in zip(counts,types)):
        continue
    assert counts[-1]>=3 and sum(k for k,(_,_,d,_) in zip(counts,types) if d)>=4
    cases+=1
print("Surplus and nonmatching sample profiles:",cases)
assert cases>0
