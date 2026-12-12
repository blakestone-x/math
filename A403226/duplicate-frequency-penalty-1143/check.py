"""Exact checks for A403226. Standard Python 3; run without -O."""
from math import exp, pi, sqrt
from collections import Counter

published = [1,1,1,2,3,3,7,8,15,18,28,36,54,69,94,113,169,204,
             268,336,443,532,699,856,1092,1325,1662,2012,2531,3045,
             3745,4540,5562,6639,8119,9719,11729,14015,16842,19998,
             24035,28426,33845,40087,47561,56006,66273,77901,91785,
             107654,126416,147825,173236,202000]

def parts(n, hi):
    if n == 0:
        yield ()
    for j in range(1, min(n, hi)+1):
        for p in parts(n-j, j):
            yield (j,) + p

# Direct census of the two-parameter problem.
direct = Counter()
for total in range(37):
    for p in parts(total, total):
        k = sum(set(Counter(p).values()))
        direct[total-k, k] += 1

# Independently enumerate frequency vectors after dropping the ones.
# The statistic N+R increases by j*m and by an extra m for a collision.
cap = len(published)-1
recovered = Counter()
ordinary = [0]*(cap+1)
def scan(lo, w, S, mask):
    ordinary[w] += 1
    # The positive new multiplicity case; k=w for diagonal checks.
    for k in range(37-w):
        if k > S and not (mask >> (k-S)) & 1:
            recovered[w, k] += 1
    if 2*w > 36 and w > S and not (mask >> (w-S)) & 1:
        recovered[w,w] += 1
    # No ones or duplicated multiplicity of ones.
    recovered[w,S] += 1
    x = mask
    while x:
        b = x & -x
        m = b.bit_length()-1
        if w+m <= cap:
            recovered[w+m,S] += 1
        x -= b
    for j in range(lo, cap-w+1):
        for m in range(1, (cap-w)//j+1):
            d = 0 if (mask >> m) & 1 else m
            z = w+(j+1)*m-d
            if z <= cap:
                scan(j+1, z, S+d, mask | (1 << m))
scan(1,0,0,0)
for n in range(37):
    for k in range(37-n):
        assert recovered[n,k] == direct[n,k], (n,k)
assert [recovered[i,i] for i in range(cap+1)] == published
assert all(recovered[n,n+1] <= ordinary[n] for n in range(36))
assert all(recovered[n,2*n+1] == ordinary[n] for n in range(12))
gamma = 0.57721566490153286061
C = sqrt(pi)*exp(1.5*(1-gamma))/(4*2**0.25*3**0.75)
assert abs(C-0.30820228959781559073) < 1e-15
print("PASS: 703 (n,k) cells with n+k <= 36; 54 OEIS terms n=0..53.")
print("PASS: 36 upper bounds and 12 stable-range identities; C = %.15f" % C)
