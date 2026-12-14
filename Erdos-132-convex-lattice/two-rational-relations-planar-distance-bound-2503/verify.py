"""Supplementary integer and modular diagnostics. Python 3.9+."""
from itertools import combinations
from math import comb, isqrt


def rank_mod(A, p):
    basis = {}
    for row in A:
        r = [x % p for x in row]
        for i in range(len(r)):
            a = r[i]
            if not a:
                continue
            if i not in basis:
                t = pow(a, -1, p)
                basis[i] = [(x*t) % p for x in r]
                break
            r = [(x-a*y) % p for x,y in zip(r, basis[i])]
    return len(basis)


for N in range(5, 2001):
    assert comb(N+2,2)-comb(N,2)-comb(N-1,2)+comb(N-3,2) == 6
for s in range(4, 1001):
    for q in (6,7):
        assert q//(q-3) <= 2 and 2*s-1 > s+2
        for v in range(2*s-1, 2*s+1):
            if v+q+1 >= 2*s+7:
                assert v*2 > 3*s
                assert 2*s-v <= 1
print("conic dimensions N=5..2000; integer gates s=4..1000")

# A quadratic root really can have multiplicity three for a rational
# symmetric matrix of order six: direct sum of [[1,1],[1,-1]].
A = [[(1 if i%2 == 0 or j%2 == 0 else -1) if i//2 == j//2 else 0
      for j in range(6)] for i in range(6)]
assert all(sum(A[i][k]*A[k][j] for k in range(6)) == 2*(i == j)
           for i in range(6) for j in range(6))
assert sum(A[i][i] for i in range(6)) == 0
assert [q//(q-3) for q in (6,7)] == [2,1]
print("rational order-six control: square twice identity and trace zero")


def split(s):
    # Split reduction of t^s - 2. Only a finite-field check of the
    # hyperplane and block formulas, not an argument about real sites.
    for p in range(1+s, 200000, s):
        if any(p % j == 0 for j in range(2,isqrt(p)+1)):
            continue
        if pow(2,(p-1)//s,p) != 1:
            continue
        r = [x for x in range(p) if pow(x,s,p)==2]
        assert len(r) == s
        return p,r
    raise AssertionError("no test prime")


tests = loss = 0
for s in range(4, 11):
    p, r = split(s)
    assert rank_mod([[pow(t,j,p) for j in range(s)] for t in r],p)==s
    # Hyperplane in the nonphysical blocks from Tr(x + t*y)=0,
    # physical coordinates zero. Metric diag(1,t).
    h = [z for t in r[1:] for z in (1,t)]
    Y = [[(-h[i] if j == 0 else int(j == i)) for j in range(len(h))]
         for i in range(1,len(h))]
    assert all(sum(a*b for a,b in zip(y,h)) == 0 for y in Y)
    for k in range(s):
        for mask in combinations(range(1,s),k):
            d = [z if i in mask else 0
                 for i in range(1,s) for z in (1,r[i])]
            Z = [[sum(a*b*c for a,b,c in zip(x,y,d)) for x in Y] for y in Y]
            rk = rank_mod(Z,p)
            assert 2*k-2 <= rk <= 2*k
            if k < s-1:
                assert rk == 2*k
            if k >= 2:
                assert rk >= 4
            tests += 1
            loss += int(rk < 2*k)
print("split-field hyperplane restrictions / positive rank losses:", tests, loss)
print("n=19 d<=8: cases with s>=6 surviving kernel and new bound:",
      [(d,s) for d in range(6,9) for s in range(6,d+1)
       if (d==s and 18<=2*s) or (d==s+1 and 18<=2*s+3)
       or (d==s+2 and 19<=2*d+2)])
