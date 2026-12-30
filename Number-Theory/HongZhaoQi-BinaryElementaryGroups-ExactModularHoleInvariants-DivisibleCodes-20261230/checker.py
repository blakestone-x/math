"""Exhaustive finite diagnostic for binary modular holes (Python >= 3.8).

For ranks 1--3 and moduli 2--16 enumerate all potentially bad sequences,
using XOR/length reachability. This checks the stated formulas, not the
general theorem proof.
"""
from math import gcd

def formula(r, k, a):
    if a:
        D = 0
        for d in range(1, r + 3):
            g = gcd(2**(d-1), k)
            if a % g:
                continue
            c = (a//g)*pow(2**(d-1)//g, -1, k//g) % (k//g)
            if c*(2**d-1) <= r+d:
                D = max(D, d)
        return r+D+1
    e = (k & -k).bit_length()-1
    u = k // 2**e
    if e == 0:
        return r+1+r//(u-1)
    if e == 1:
        return r+1+max(0, (r-u)//(u-1))
    if e == 2:
        eta = [0, 2, 2, 1]
        return r+1+max(d for d in range(r+1) if (2*u-1)*d+u*eta[d%4] <= r)
    # For these ranks only, k>=8>D(C2^r)=r+1.
    return r+1

def brute(r, k, a):
    q = 1 << r
    # Zero contributes a singleton, so at most one; a repeated
    # nonzero element contributes a pair, and four copies contribute
    # both a pair and a quadruple. k=2,a=0 is the excluded infinite case.
    allowed = [1 if a == 1 else 0] + [3 if 2%k == a else 1]*(q-1)
    best = 0

    def rec(j, dp, N):
        nonlocal best
        if j == q:
            best = max(best, N)
            return
        rec(j+1, dp, N)
        for c in range(1, allowed[j]+1):
            dp = [dp[x] | (dp[x^j] << 1) for x in range(q)]
            if any((dp[0] >> t) & 1 and t%k != a for t in range(1, N+c+1)):
                break
            rec(j+1, dp, N+c)

    rec(0, [1]+[0]*(q-1), 0)
    return best+1

cases = 0
for r in range(1,4):
    for k in range(2,17):
        for a in range(k):
            if k == 2 and a == 0:
                continue
            actual, expected = brute(r,k,a), formula(r,k,a)
            assert actual == expected, (r,k,a,actual,expected)
            cases += 1
print("PASS", cases, "exhaustive binary modular-hole cases; ranks 1--3, moduli 2--16")
