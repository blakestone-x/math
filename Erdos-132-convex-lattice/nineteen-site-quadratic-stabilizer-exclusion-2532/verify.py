"""Auxiliary exact checks; Python >=3.9, no dependencies besides the standard library."""
from itertools import product, combinations
from fractions import Fraction as F
from random import Random


def rank(A):
    M = [list(map(F, row)) for row in A]
    h = 0
    for j in range(len(M[0])):
        p = next((i for i in range(h, len(M)) if M[i][j]), None)
        if p is None:
            continue
        M[p], M[h] = M[h], M[p]
        u = M[h][j]
        M[h] = [a/u for a in M[h]]
        for i in range(h+1, len(M)):
            c = M[i][j]
            M[i] = [a-c*b for a,b in zip(M[i], M[h])]
        h += 1
    return h


# Necessary line patterns.
patterns = {}
for m in (4, 5, 6):
    triples = list(combinations(range(m), 3))
    for a in range((m-1)//2+1):
        if m*a % 3:
            continue
        good = 0
        for T in combinations(triples, m*a//3):
            if any(sum(i in t for t in T) != a for i in range(m)):
                continue
            if any(len(set(u)&set(v)) >= 2 for u,v in combinations(T,2)):
                continue
            good += 1
            if a == 2:
                assert len(T) == 4
                assert all(len(set(u)&set(v)) == 1 for u,v in combinations(T,2))
        if good:
            patterns[m,a] = good
assert patterns == {(4,0):1,(5,0):1,(6,0):1,(6,1):10,(6,2):30}
print("Triple patterns (point count, degree):", patterns)

# Complementarity graphs on four points with equal positive degree.
graphs = {}
for d in (1,2,3):
    graphs[d] = sum(all(sum(i in e for e in G) == d for i in range(4))
                    for G in combinations(combinations(range(4),2),2*d))
assert graphs == {1:3,2:3,3:1}
print("Complementarity graphs by degree:", graphs)

# Test the reciprocal formula.
rng = Random(2532)
samples = 0
counts = [0]*3
for trial in range(350):
    Z = [[rng.randint(-2,2) for _ in range(2)] for _ in range(4)]
    a,b,c = (rng.choice((-2,-1,1,2)) for _ in range(3))
    if trial == 0:
        Z = [[1,0],[0,1],[1,0],[0,1]]
        a,b,c = -2,-2,1
    if rank(Z) < 2:
        continue
    samples += 1
    D = (a,a,b,b)
    P = [[D[i]*(i==j) + c*sum(x*y for x,y in zip(Z[i],Z[j]))
          for j in range(4)] for i in range(4)]
    R = [[int(i==j) + sum(F(c,D[k])*Z[k][i]*Z[k][j] for k in range(4))
          for j in range(2)] for i in range(2)]
    assert 4-rank(P) == 2-rank(R)
    counts[rank(R)] += 1
assert all(counts)
print("Reciprocal 2-by-2 ranks 0,1,2:", counts)

# Test the real pencil.
pencils = 0
for slopes in combinations((-4,-3,-2,-1,1,2,3,4),3):
    if min(slopes)*max(slopes) > 0:
        continue
    indef = 0
    for a in slopes:
        vals = [1-F(b,a) for b in slopes if b != a]
        assert all(vals)
        indef += min(vals) < 0 < max(vals)
        assert max(vals) > 0
    assert indef == 1
    pencils += 1
print("Real quotient-pencil samples:", pencils)

# Check the tensor identity.
def dot(a,b):
    return sum(x*y for x,y in zip(a,b))


def bil(a,Q,b):
    return dot(a,[dot(r,b) for r in Q])


def testproduct(X,Y,Q,R,w,v):
    def dist(X,Q,i,j):
        d = [a-b for a,b in zip(X[i],X[j])]
        return bil(d,Q,d)

    def mix(w):
        return [[sum(t*x[i]*y[j] for t,x,y in zip(w,X,Y))
                 for j in range(2)] for i in range(2)]

    for h in (w,v):
        assert sum(h) == 0
        assert not any(dot(h,z) for z in [*zip(*X),*zip(*Y)])
    n = len(X)
    left = sum(w[i]*v[j]*dist(X,Q,i,j)*dist(Y,R,i,j)
               for i in range(n) for j in range(n))
    q = [bil(x,Q,x) for x in X]
    r = [bil(y,R,y) for y in Y]
    A,B = mix(w),mix(v)
    right = dot(w,q)*dot(v,r) + dot(w,r)*dot(v,q)
    right += 4*sum(A[i][j]*Q[i][k]*R[j][l]*B[k][l]
                   for i,j,k,l in product(range(2), repeat=4))
    assert left == right


def form():
    a,b,c = (rng.randint(-4,4) for _ in range(3))
    return [[a,b],[b,c]]


def plane():
    P = [[rng.randint(-3,3) for i in range(2)] for j in range(4)]
    return P + [[-x,-y] for x,y in P] + [[0,0]]


def weights():
    h = [rng.randint(-5,5) for _ in range(4)]
    return h+h+[-2*sum(h)]


for _ in range(150):
    X,Y,Q,R,w,v = plane(),plane(),form(),form(),weights(),weights()
    testproduct(X,Y,Q,R,w,v)
    testproduct(X,X,Q,Q,w,v)
print("Tensor and trace product tests:", 300)

# Exact 4-by-4 table support enumeration. No nonzero singleton and
# no A,B coexistence in one row or column. Zero is a free symbol.
def legal(row):
    return not ('A' in row and 'B' in row) and all(row.count(c)!=1 for c in "ABC")


rows = ["".join(row) for row in product("0ABC",repeat=4) if legal(row)]
tables = {}
for M in product(rows, repeat=4):
    word = "".join(M)
    if not all(c in word for c in "ABC") or not all(legal(r) for r in zip(*M)):
        continue
    I,J = [i for i,r in enumerate(M) if "A" in r], [j for j,r in enumerate(zip(*M)) if "A" in r]
    assert len(I) == len(J) == 2
    for i,j in product(range(4),repeat=2):
        if (i in I) == (j in J):
            assert M[i][j] == ("A" if i in I else "B")
    corners = [{M[i][j] for i,j in product(range(4), repeat=2)
                if (i in I)==t and (j in J)!=t} for t in (True,False)]
    assert all(len(s) == 1 for s in corners)
    k = sum(s=={"C"} for s in corners)
    assert k in (1,2)
    tables[k] = tables.get(k,0)+1
assert tables == {1:72,2:36}
print("Tables by number of forced C corners:", dict(sorted(tables.items())))

print("PASS: auxiliary exact checks, not a substitute for the proof.")
