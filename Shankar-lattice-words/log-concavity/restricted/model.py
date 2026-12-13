"""Diagnostics for the restricted exponents and tilted sampling estimates."""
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


checks = Counter()
for k in range(1,25):
    row = direct(k)
    D = max(row)
    assert D == 3*k//2-1 and min(row[j] for j in range(D+1)) > 0
    if k <= 6:
        print("k",k,"row",*[row[j] for j in range(D+1)])
    for j in range(1,D):
        R = F(row[j]**2, row[j-1]*row[j+1])
        B = F(comb(D,j)**2,comb(D,j-1)*comb(D,j+1))

        m = D-j
        if k % 2 and m == 1:
            checks["omitted"] += 1
        elif (k,j) in ((2,1),(4,2)):
            assert (R,B) == ((9,4) if k == 2 else (F(147,44),2))
            checks["equality"] += 1
        elif (k,j) == (3,1):
            assert R**3 > B**5
            checks["isolated"] += 1
        elif k % 2 and m in (2,3,4):
            theta = {2:F(12612768,6555995),3:F(2789469147,1715044912),
                     4:F(2748504776380,1862834171643)}[m]
            assert (R/theta)**4 > (B*F(m,m+1))**7
            checks["adjusted"] += 1
        else:
            assert R**4 > B**7
            checks["ordinary"] += 1
print("Direct positions through k=24",dict(checks))


def compositions(n,d):
    if d == 1:
        yield (n,)
        return
    for i in range(n+1):
        for tail in compositions(n-i,d-1):
            yield (i,)+tail


# Six vacancies. Each tuple fixes the cut by U-V.
from math import factorial,prod
leads = {}
for r in (3,5,7,9,11,13):
    terms = []
    for v in compositions(r+2,6):
        a,b,f,e,c,g = v
        if c > a and b > e:
            terms.append(F((c-a)*(b-e),2**r * prod(map(factorial,v))))
    leads[r] = sum(terms)
    print("Vacancy tuples, offset",r,"positive terms",len(terms),"lead",leads[r])
ratios = [leads[r]**2/(leads[r-2]*leads[r+2]) for r in (5,7,9,11)]
assert ratios == [F(12612768,6555995),F(2789469147,1715044912),
                  F(2748504776380,1862834171643),F(1796915573306919,1298811411973240)]
print("Limiting ratios",*ratios)


def prob(size, color, t):
    low, high = max(0,t-size+color), min(t,color)
    return {i:F(comb(color,i)*comb(size-color,t-i),comb(size,t))
            for i in range(low,high+1)}



stats = Counter()


def check_tilt(law,mu):
    mass = sum(law.values())
    m = -sum(i*v for i,v in law.items())
    var = sum(i*i*v for i,v in law.items())-m*m
    assert mass == 1 and m >= 0 and var > 0
    lam = m/(var+m/3)
    if lam >= 2:
        return
    # Check against a smaller rational approximation to exp(-m*lam/2).
    assert m*lam < 128
    tail = (1-m*lam/128)**64
    fac = F(45,100) if var*(1-lam) >= 4 else F(63,100)
    assert var*(law[0]*(1-lam/2))**2 <= (tail*fac)**2
    stats["tilted atoms"] += 1
    stats["improved Fourier atoms"] += fac == F(45,100)
    if lam**2*mu > F(1,4):
        prob = sum(v for i,v in law.items() if i>0)
        pos2 = sum(i*i*v for i,v in law.items() if i>0)
        assert var*(prob*lam)**2 <= (tail*fac)**2
        assert var*(pos2*lam**3*(1-lam/2))**2 <= (2*tail*fac)**2
        stats["tilted positive tails"] += 1


def diff(left,right):
    law = Counter()
    for i,w in left.items():
        for j,v in right.items():
            law[i-j] += w*v
    return law


def check_cut(x,y,t):
    U,V = 2*x+y+1, x+2*y+1
    K = F(U+V,2)
    L = K-t
    mu = t*L/K
    u = diff(prob(U,x,t),prob(V,x,t))
    minus_v = diff(prob(U,y,t),prob(V,y,t))
    check_tilt(u,mu)
    check_tilt(minus_v,mu)
    # Given A,C examine v. Given B,E examine u. Do this independently
    # of any interval grid or polynomial reconstruction.
    for is_x,color,other in ((True,x,y),(False,y,x)):
        for i in prob(U,color,t):
            for j in prob(V,color,t):
                a = prob(U-color,other,t-i)
                b = prob(V-color,other,t-j)
                law = diff(b,a) if is_x else diff(a,b)
                mean = sum(m*w for m,w in law.items())
                var = sum(m*m*w for m,w in law.items()) - mean**2
                assert var <= min(t,L)/2
                pos = sum(m*w for m,w in law.items() if m>0)
                assert 4*(pos-max(mean,0))**2 <= var
                if is_x:
                    assert mean == F(y,U-x)*(i-j+F((U-V)*(t-j),V-x))
                    if i>=j:
                        assert mean >= 0
                    if i==j:
                        assert mean <= F((U-V)*y*t,(U-x)*(V-x))
                elif i == j:
                    assert mean <= 0
                stats["conditional states"] += 1
    stats["cuts"] += 1


for k in range(2,14):
    for x in range((k+1)//2,k):
        for t in range(1,2*k-x+1):
            check_cut(x,k-x,t)
# Reach the stronger Fourier branch at larger variance.
for k in (30,50,80):
    for x in (k//2,k//2+1,3*k//5):
        t = 3*k//4
        U, V = x+k+1, 2*k-x+1
        mu = F(t*(3*k+2-2*t),3*k+2)
        for color in (x,k-x):
            check_tilt(diff(prob(U,color,t),prob(V,color,t)),mu)
for name,v in sorted(stats.items()):
    print(name,v)
assert stats["improved Fourier atoms"]>0
