"""Finite exact diagnostics for sparse-label arguments and graph encodings."""
from itertools import product, combinations, permutations
from fractions import Fraction as F
from collections import Counter, defaultdict


def add(a,b):
    return (a[0]+b[0],a[1]+b[1])


def sub(a,b):
    return (a[0]-b[0],a[1]-b[1])


def sq(a):
    return a[0]**2+a[1]**2


def d2(a,b):
    return sq(sub(a,b))


def dif(A,B):
    return {sub(a,b) for a in A for b in B}


# Missing-edge capped path lower bound, at a fixed absolute height.
def cap_test(A,B,s,g):
    cnt = Counter((x-y)**2+g*g for x,y in product(A,B))
    signed = set()
    used = set()
    for i in range(s):
        cells = [(i,j) for j in range(len(B)-i)]
        cells += [(j,len(B)-1-i) for j in range(i+1,len(A))]
        assert not used.intersection(cells)
        used.update(cells)
        path = [A[j]-B[::-1][l] for j,l in cells]
        assert all(u<v for u,v in zip(path,path[1:]))
        signed.update(path)
    assert len(used)==s*(len(A)+len(B)-s)
    count = 0
    for mask in range(1<<len(cnt)):
        G = {v for j,v in enumerate(cnt) if (mask>>j)&1}
        loss = sum(k for v,k in cnt.items() if v not in G)
        mass = sum(min(cnt[v],2*s) for v in G)
        assert mass+loss>=s*(len(A)+len(B)-s)
        count += 1
    return count


L = 32
assert (1-F(1,2*L))*(1-F(4,L))/(1+F(1,L))>F(1,2)
assert 5*F(4,5)-F(7,2)-F(1,4)==F(1,4)
paths = 0
for A,B in [([0,1,4],[1,2,3]),([0,3,5,6],[1,2,3,4]),([0,2,6],[0,2,6])]:
    for s,g in product(range(1,min(len(A),len(B))+1),(0,5)):
        paths+=cap_test(A,B,s,g)

# Capped pooling inequality with nonintegral normalized masses.
pool = 0
for z in product([F(i,5) for i in range(9)],repeat=4):
    assert min(1,sum(z))>=sum(min(v,1) for v in z)-sum(u*v for u,v in combinations(z,2))
    pool += 1

# Count near-saturating lifted positive differences by the largest angles.
angle_tests = 0
for size in range(4,12):
    for X in combinations(range(12),size):
        cnt = Counter(y-x for x,y in combinations(X,2))
        for miss in range(1,size//2+1):
            t = 2*miss
            high = [d for d,c in cnt.items() if c>=size-miss]
            upper = Counter(y-x for x,y in combinations(X[-t:],2))
            assert all(upper[d]>=t-miss for d in high)
            assert 2*len(high)*(t-miss)<=t*(t-1)
            angle_tests += 1

# Common-good-neighbor and cross-class injection, including exterior gaps.
def injections(A,B,G):
    V = dif(A,B)
    reps = {sub(x,y):(x,y) for x,y in product(A,B)}
    good = [(x,y) for x,y in product(A,B) if d2(x,y) in G]
    allowed = {sub(x,y) for x,y in good}
    AA,BB = dif(A,A),dif(B,B)
    seen = set()
    common = set()
    for v,(x,y) in reps.items():
        for a,b in good:
            triple = (sub(x,a),sub(y,b),sub(a,b))
            assert triple not in seen
            seen.add(triple)
            assert add(sub(triple[0],triple[1]),triple[2])==v
        if A==B:
            for z in A:
                if d2(x,z) in G and d2(y,z) in G:
                    pair = (sub(x,z),sub(y,z))
                    assert pair not in common and set(pair)<=allowed
                    common.add(pair)
    assert len(V)*len(good)==len(seen)<=len(AA)*len(BB)*len(allowed)
    return len(common),len(seen)


A = [(0,0),(1,1),(3,1),(4,0)]
inj = [0,0]
for gap in (0,1,7,10**50):
    B = [(x,y+gap) for x,y in A]
    vals = sorted({d2(x,y) for x,y in product(A,B)})
    for mask in range(1<<len(vals)):
        G = {d for i,d in enumerate(vals) if (mask>>i)&1}
        u,v = injections(A,B,G)
        inj[0] += u
        inj[1] += v

# Tripartite graph: edges carry their type, even when vertex coordinates coincide.
def triangle_check(T,R):
    edges = {}
    S = {add(x,y) for x,y in product(T,repeat=2)}
    for i,(A,B,C) in enumerate([(T,S,T),(T,S,T),(S,S,R)]):
        for a,b in product(A,B):
            lab = sub(a,b) if i==2 else sub(b,a)
            if lab in C:
                edges[i,a,b] = lab
    solutions = [(x,y) for x,y in product(T,repeat=2) if sub(x,y) in R]
    triangles = []
    for t,u,w in product(T,S,S):
        tri = [(0,t,u),(1,t,w),(2,u,w)]
        if all(e in edges for e in tri):
            x,y,d = [edges[e] for e in tri]
            assert sub(x,y)==d and (x,y) in solutions
            triangles.append(tri)
    assert len(triangles)==len(T)*len(solutions)
    for x,y in solutions:
        all_edges = set()
        for t in T:
            u,w = add(t,x),add(t,y)
            tri = [(0,t,u),(1,t,w),(2,u,w)]
            assert tri in triangles and not all_edges.intersection(tri)
            all_edges.update(tri)
        assert len(all_edges)==3*len(T)
    count = 0
    for seed in range(5):
        # One deliberately varied deletion per triangle, not an efficient removal.
        removed = {tri[(seed+j*j+j*seed)%3] for j,tri in enumerate(triangles)}
        labels = Counter((e[0],edges[e]) for e in removed)
        marked = {(i,a) for (i,a),m in labels.items() if 3*m>=len(T)}
        assert len(T)*len(marked)<=3*len(removed)
        live = {a for a in T if (0,a) not in marked and (1,a) not in marked}
        assert all((2,sub(x,y)) in marked for x,y in solutions if x in live and y in live)
        count+=1
    return len(triangles),count


triangles = deletions = 0
for T in [set(A),{(0,0),(1,0),(0,1)},set(product(range(2),repeat=2))]:
    labels = sorted({d2(x,y) for x,y in combinations(T,2)})
    for mask in range(1<<len(labels)):
        picked = {d for j,d in enumerate(labels) if (mask>>j)&1}
        R = {v for v in dif(T,T) if sq(v) in picked}
        cnt,tests = triangle_check(T,R)
        triangles += cnt
        deletions += tests

# The second moment for target sites grouped by strip.
pin_tests = 0
for gap in (0,1,8,10**6):
    bands = [[(3*i,i%3) for i in range(7)],[(3*i+1,gap+i%3) for i in range(9)]]
    Z = set(bands[0]+bands[1])
    W = 2
    for Q in bands:
        for a,b in permutations(Q,2):
            if abs(a[0]-b[0])<1:
                continue
            for P in bands:
                pins = [p for p in P if d2(a,p)==d2(b,p)]
                assert all(d2(x,y)<=W*W*(1+W*W) for x,y in combinations(pins,2))
                pin_tests += 1
    ordered = sum(sum(t*t for t in Counter(d2(p,x) for x in Z if x!=p).values()) for p in Z)
    grouped = sum(sum(t*t for t in Counter(d2(p,x) for x in Q if x!=p).values())
                  for p in Z for Q in bands)
    assert ordered <= len(bands)*grouped

print("capped path masks / pooled profiles / lifted angle tests:",paths,pool,angle_tests)
print("common-neighbor / cross-class injection images:",*inj)
print("tripartite triangles / deletion tests / bisector tests:",triangles,deletions,pin_tests)
print("PASS: exact finite diagnostics only")
