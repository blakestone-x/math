from fractions import Fraction as F

q = F(1,3) - F(14,15)**18
S = sum(F(3,2)**j for j in range(18))
assert q*400000 > 6*S + 1

A, D, P, far = {}, {}, [], []
least = 0
for n in range(1501):
    old_least = least
    for a in range(3*n//2 + 1):
        b = 3*n-a
        r, s = a-n, b-n
        if a in A or b in A or r in D or s in D:
            continue
        rec = (a,b,r,s,n)
        if r < 0:
            k = -r
            assert k == len(far)+1 and a == old_least
            assert a <= 3*k
            if far:
                assert a > far[-1][0]
            far.append(rec)
        P.append(rec)
        A[a] = A[b] = rec
        D[r] = D[s] = rec
    while least in A:
        least += 1

rays = [(3,0),(0,3),(2,1),(1,2)]
oracle = set()
cells = 0
for n in range(70):
    for a in range(3*n+1):
        b = 3*n-a
        blocked = any(
            (a-k*u,b-k*v) in oracle
            for u,v in rays for k in range(1,n+1)
            if a >= k*u and b >= k*v
        )
        if not blocked:
            oracle.add((a,b))
        expected = (a in A and
                    A[a][:2] in [(a,b),(b,a)])
        assert expected == (not blocked)
        cells += 1

print(len(P),len(far),cells)
# 1064 563 7315
