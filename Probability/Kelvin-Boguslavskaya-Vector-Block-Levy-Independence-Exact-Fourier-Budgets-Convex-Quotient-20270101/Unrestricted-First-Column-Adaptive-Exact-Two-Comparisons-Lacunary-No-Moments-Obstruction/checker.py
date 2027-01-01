from fractions import Fraction as Q
from itertools import permutations
from random import Random

# Finite exact torus grid sanity check, not the continuum proof.
grid = 0
for N in range(1, 81):
    def b(x):
        r = x % N
        return min(r, N-r)
    for u in range(N):
        for v in range(N):
            assert any(3*b(k*u) <= N for k in (1,2))
            assert any(7*b(a*v) <= N for a in range(1,7))
            assert any(b(k*u)+b(a*v) == b(k*u+s*a*v)
                       for k in (1,2) for a in range(1,7) for s in (-1,1))
            grid += 1

# Verify exact conditional permutation square-sum identities for
# centered, arbitrary two-dimensional integer arrays.
rng=Random(20270101)
arrays=0
ranks=0
for m in range(2,8):
    for trial in range(12):
        X=[(Q(rng.randrange(-3,4)), Q(rng.randrange(-3,4))) for _ in range(m)]
        Y=[(Q(rng.randrange(-3,4)), Q(rng.randrange(-3,4))) for _ in range(m)]
        def center(W):
            a=sum(w[0] for w in W)/m; b0=sum(w[1] for w in W)/m
            return [(x-a,y-b0) for x,y in W]
        X,Y=center(X),center(Y)
        C=[[[x*a-y*b0 for a,b0 in Y] for x,y in X],
           [[x*b0+y*a for a,b0 in Y] for x,y in X]]
        sumsq=[sum(c*c for row in A for c in row) for A in C]
        prod=sum(x*x+y*y for x,y in X)*sum(x*x+y*y for x,y in Y)
        assert sum(sumsq)==prod
        for A,N2 in zip(C,sumsq):
            assert all(sum(row)==0 for row in A)
            assert all(sum(A[i][j] for i in range(m))==0 for j in range(m))
            E=Q(0);E2=Q(0); count=0
            for perm in permutations(range(m)):
                z=sum(A[i][j] for i,j in enumerate(perm))
                E+=z;E2+=z*z;count+=1;ranks+=1
            assert E==0 and E2/count==N2/(m-1)
        arrays+=1
print("PASS", grid, "rational torus pairs", arrays, "exact arrays", ranks, "projection permutation evaluations")
