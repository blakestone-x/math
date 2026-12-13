"""Independent diagnostics for the index, exponent bases and thinning lemma."""
from collections import Counter
from fractions import Fraction as F
from functools import cache
from math import comb

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")


# Original words. A 32 subsequence bars every subsequent one.
def direct(k):
    @cache
    def visit(a, b, c, prev, barred):
        if a == b == c == k:
            return Counter({0:1})
        result = Counter()
        for i, ok in enumerate((a < k and not barred, b < a, c < b),1):
            if ok:
                child = visit(a+(i == 1), b+(i == 2), c+(i == 3),
                              i, barred or (i == 2 and c > 0))
                for j, count in child.items():
                    result[j+(prev > i)] += count
        return result
    return visit(0,0,0,0,False)


def log_bounds(x):
    # 2 atanh(z), with a geometric bound on the tail.
    z = (x-1)/(x+1)
    assert 0 < z < 1
    lo = sum(2*z**i/i for i in range(1,302,2))
    return lo, lo+2*z**303/(303*(1-z*z))


def audit_exponent(r, b, floor):
    x, X = log_bounds(r)
    y, Y = log_bounds(b)
    assert floor*Y < 10**12*x and 10**12*X < (floor+1)*y
    print("Exponent",r,"base",b,"floor at 12 places",floor)


audit_exponent(F(64,15),F(3),1320605000710)
audit_exponent(F(9245,3288),F(2),1491463020609)
audit_exponent(F(9),F(4),1584962500721)
checks = Counter()
for k in range(1,21):
    row = direct(k)
    D = max(row)
    assert D == 3*k//2-1 and min(row[j] for j in range(D+1)) > 0
    if k <= 6:
        print("k",k,"row",*[row[j] for j in range(D+1)])
    for j in range(1,D):
        R = F(row[j]**2, row[j-1]*row[j+1])
        B = F(comb(D,j)**2,comb(D,j-1)*comb(D,j+1))
        if (k,j) == (3,2):
            assert R == F(64,15) and B == 3
            checks["equality"] += 1
        elif k % 2 and j == D-1:
            assert B/2 == F(j+1,j)
            assert (R/F(9245,3288))**2 > (B/2)**3
            checks["odd edge"] += 1
        else:
            assert R**2 > B**3
            checks["3/2"] += 1
print("Direct positions through k=20",dict(checks))


def prob(size, color, t):
    low, high = max(0,t-size+color), min(t,color)
    return {i:F(comb(color,i)*comb(size-color,t-i),comb(size,t))
            for i in range(low,high+1)}


def thinning(x, y, t):
    U, V = 2*x+y+1, x+2*y+1
    As, Cs = prob(U,x,t), prob(V,x,t)
    law = Counter()
    mean = moment = cross = first = second = conditional = exact = 0
    for C, pc in Cs.items():
        deletions = prob(U,U-V,C)
        for removed, pd in deletions.items():
            law[C-removed] += pc*pd
            mean += pc*pd*removed
            moment += pc*pd*removed**2
        for A, pa in As.items():
            if A <= C:
                continue
            weight = pc*pa*(A-C)
            first += weight
            second += weight*(A-C)
            cross += weight*sum(d*p for d,p in deletions.items())
            conditional += weight*y*(F(t-C,V-x)-F(t-A,U-x))
            # Enumerate both remaining colors given A,C.
            bs = prob(U-x,y,t-A)
            es = prob(V-x,y,t-C)
            exact += weight*sum(pb*pe*max(0,e-b)
                                for b,pb in bs.items() for e,pe in es.items())
    assert +law == As
    assert mean == F((U-V)*t*x,U*V)
    assert moment <= mean**2+mean and cross <= first*mean
    var = F(t*x*(U-x)*(U-t),U**2*(U-1))
    assert 2*first**2 <= second
    assert var <= second+2*cross+moment
    assert exact >= conditional >= F(y,U-x)*(second+F((U-V)*t,V)*first)


number = 0
for k in range(2,15):
    for x in range((k+1)//2,k):
        for t in range(1,2*k-x+1):
            thinning(x,k-x,t)
            number += 1
print("Thinning laws, moment and conditional inequalities through k=14",number)
