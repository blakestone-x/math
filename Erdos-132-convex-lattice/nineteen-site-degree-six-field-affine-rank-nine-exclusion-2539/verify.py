"""Auxiliary exact checks; Python >=3.9, no dependencies besides the standard library."""
from itertools import product, combinations
from fractions import Fraction as F
from math import comb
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


def projection_lower(k, deleted):
    bound = 3 if k+deleted == 6 else 1
    return 2*k-2*bound


zlow = [projection_lower(k,1) for k in (3,4,5)]
dlo = [projection_lower(k,2) for k in (2,3,4)]
assert zlow == [4,6,4] and dlo == [2,4,2]
print("Two-projection rank bounds (closed / discrepancies):", zlow, dlo)

possible = [l for l in (3,4,5) if (l-2)+6*(5-l) >= 9]
assert possible == [3]
print("Dimensions of the common quadratic space:", possible)

# Equal-sized classes under a transitive action.
def partitions(S,b):
    if not S:
        yield ()
        return
    i = min(S)
    for T in combinations(sorted(S-{i}),b-1):
        C = {i,*T}
        for rest in partitions(S-C,b):
            yield (C,)+rest


J = set(range(6))
patterns = {}
for b in (1,2,3):
    n = 0
    for classes in partitions(J,b):
        n += 1
        assert any(not any((J-set(T))<=C for C in classes)
                   for T in combinations(J,3))
        for col in J:
            other = J-{col}
            must_agree = [(i,k) for i,k in combinations(other,2)
                          if not any((J-{col,i,k})<=C for C in classes)]
            reached = {min(other)}
            for _ in range(5):
                for i,k in must_agree:
                    if i in reached or k in reached:
                        reached |= {i,k}
            assert reached == other
    patterns[b] = n
assert patterns == {1:1,2:15,3:10}
print("Kernel class patterns, with connected forced agreement:", patterns)

double = 0
for classes in partitions(J,2):
    for T in combinations(J,4):
        counts = sorted(len(set(T)&C) for C in classes)
        if counts[0] == 0:
            assert counts == [0,2,2]
            double += 1
assert double == 45
print("Two-direction four-index selections among three duplicates:", double)

# Test the degree-four to degree-two moment map without floating arithmetic.
# Gaussian integers are represented by pairs.
def mul(a,b):
    x,y = a
    z,t = b
    return (x*z-y*t,x*t+y*z)


def gp(z,k):
    w = (1,0)
    for _ in range(k):
        w = mul(w,z)
    return w


def mom(w,i,j):
    z = [mul(gp((x,y),i),gp((x,-y),j)) for x,y in grid]
    return tuple(sum(a*b for a,b in zip(w,row)) for row in zip(*z))


grid = list(product(range(5), repeat=2))
moments = []
checks = 0
for i in range(5):
    j = 4-i
    w = [(-1)**(a+b) * comb(i,a)*comb(j,b) for a,b in grid]
    assert all(mom(w,a,b) == (0,0)
               for a in range(4) for b in range(4-a))
    u,v = mom(w,1,3)
    s,t = mom(w,2,2)
    assert t == 0 and mom(w,3,1)==(u,-v)
    moments.append([u,v,s])

    def D(x,y):
        return sum(h*((x-a)**2+(y-b)**2)**3 for h,(a,b) in zip(w,grid))

    for x,y in product(range(-4,5),repeat=2):
        even = D(x,y)+D(-x,-y)-2*D(0,0)
        assert even == 2*(6*(u*(x*x-y*y)-2*v*x*y)+9*s*(x*x+y*y))
        checks += 1
assert rank(moments) == 3
print("Sixth-power leading-moment tests:", checks, "rank:", rank(moments))

# Exact pullbacks with a common rank-r term. Deleting one of the
# first three coordinate pairs removes every correction except the
# common line squared (r=2) or zero (r=3).
def gram(rows,diag):
    return [[sum(d*a*b for a,b,d in zip(x,y,diag))
             for y in zip(*rows)] for x in zip(*rows)]


def sub(A,I):
    return [[A[i][j] for j in I] for i in I]


rng = Random(2539)
cases = 0
for r in (2,3):
    for _ in range(30):
        roots = [[int(i==j) if j<9 else rng.randint(-4,4)
                  for j in range(18)] for i in range(r)]
        shared = gram(roots, list(range(1,r+1)))
        L = [0]*9+[rng.randint(1,6) for j in range(9)]
        for i in range(3):
            a,b = 9+2*i,10+2*i
            e = [[int(j==k) for j in range(18)] for k in (a,b)]
            A = gram(roots+[L]+e, list(range(1,r+1))+[3-r,-1,2])
            schur = [[A[j][k]-sum(F(A[j][h]*A[h][k],A[h][h])
                                   for h in range(r)) for k in range(18)]
                     for j in range(18)]
            assert all(A[j][k]-schur[j][k]==shared[j][k]
                       for j,k in product(range(18),repeat=2))
            I = sorted(set(range(18))-{a,b})
            assert rank(sub(A,I)) == 3
            assert rank(sub(schur,I)) == 3-r
            assert all(schur[j][k] == (3-r)*L[j]*L[k] for j,k in product(I,repeat=2))
            cases += 1
print("Exact Schur deletions:", cases)
print("PASS: auxiliary arithmetic and support checks.")
