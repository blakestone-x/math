from random import Random

rng = Random(20261229)
count = {k: 0 for k in ("samples", "good", "low", "high", "T_equals_x", "overflow", "overflow_equal", "marked_ties", "extreme", "sparse", "fixed")}

def verify(X, x, marked, rn, den, en, ed, regime):
    N = len(X)
    assert x > 0 and 0 < rn <= den * N and 0 < en < ed
    assert all((a > x and b) or (a < x and not b) or a == x
               for a, b in zip(X, marked))
    V = sum(X)
    idx = [rn * a > den * V for a in X]  # strict Xi > T
    R, L = sum(idx), sum(marked)
    Dn = rn - den * R  # D = Dn / den
    Wn = sum(min(a, x) for a in X)  # W = Wn / x
    assert Dn >= 0
    identity_rhs = sum(rn*a - den*V if b else rn*a
                       for a, b in zip(X, idx))
    assert Dn * V == identity_rhs  # both sides are multiplied by rn
    count["samples"] += 1
    count[regime] += 1
    count["marked_ties"] += sum(a == x and b for a, b in zip(X, marked))
    count["extreme"] += int(max(X, default=0).bit_length() > 256)
    # G: |L-(1-eta)r| <= eta*r/2.
    good = 2 * abs(L * ed * den - (ed-en)*rn) <= en*rn
    if good:
        count["good"] += 1
        if den*V >= rn*x:
            count["high"] += 1
            assert Wn >= x*R
        else:
            count["low"] += 1
            assert 0 < L <= R
            # W >= R - (R-L)*D/L
            assert den*L*(x*R-Wn) <= x*(R-L)*Dn
            # L*(x-T) <= D*T, multiplied by den*rn.
            assert rn*L*x-den*L*V <= Dn*V
    if den*V == rn*x:
        count["T_equals_x"] += 1
    if den*Wn >= rn*x:
        count["overflow"] += 1
        count["overflow_equal"] += int(den*Wn == rn*x)
        assert R <= L
        if good:
            assert 2*ed*Dn >= en*rn  # D >= eta*r/2

for j in range(10000):
    sparse = j % 3 == 0
    N = (2000+rng.randrange(3000)) if sparse else (80+rng.randrange(220))
    den = 10
    rn = (80+rng.randrange(160)) if sparse else ((2+rng.randrange(7)) * N)
    # r/N small or bounded away from one. eta in {1/5,1/10,1/20}.
    en, ed = 1, (5, 10, 20)[j%3]
    x = (1 << 130) if j%17 == 0 else 100
    L = min(N, max(1, (ed-en)*rn//(ed*den)+rng.randrange(-3,4)))
    X, marked = [], []
    for i in range(N):
        if i < L:
            a = x if i%3 else x + (rng.randrange(2) if j%2 else rng.randrange(x))
            b = True
        else:
            # Unmarked ties deliberately present, alongside zero/tiny values.
            a = x if i%53 == 0 else rng.randrange(2 if j%2 else x)
            b = False
        X.append(a); marked.append(b)
    if j%19 == 0:
        X[0] = 1 << (1024+j%29)
    verify(X,x,marked,rn,den,en,ed,"sparse" if sparse else "fixed")

# Boundary fixtures with T=x and W=r, plus independently selected equality ties.
for r in range(2,81):
    N = 2*r+11
    for k in range(4):
        x = 10**40 + k
        X = [x]*r + [0]*(N-r)
        marked = [rng.randrange(2)==1 if a==x else False for a in X]
        verify(X,x,marked,r,1,1,5,"fixed")
        # Put outlier above x, select all actual >x as required.
        X[0] = 2**1024
        marked[0] = True
        verify(X,x,marked,r,1,1,5,"fixed")

print(count)
