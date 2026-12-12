"""Integer regression checks and independent small-game minimax. No dependencies."""
from functools import lru_cache
from math import isqrt


def safe(N,r):
    x = r-1
    a, b = 2*x-N, N-x
    A, B = a-3, b+1
    return A>=0 and (A+2*B)**2>=5*B*B


def boundary(N):
    # ceil(N+2-(N-1)/sqrt(5))
    return N+2-isqrt((N-1)**2//5)


def budget():
    left = right = 0
    for N in range(1,1601):
        r = boundary(N)
        assert not safe(N,r-1) and safe(N,r)
        # Tightest admissible r, and two more values where available.
        for x in {r-1, (r-1+N)//2, N-1}:
            if x<r-1 or x>=N:
                continue
            b, a = N-x, 2*x-N
            B, A = b+1,a-3
            assert safe(N,x+1)
            for s in range(b+1):
                t,S = x+s,s+1
                J = min(2*t-N-1,(t-1)//2)
                assert J == min(A+2*S,(A+B+S)//2)
                assert S<=J<t-J and t-S<x and t-J>N-t
                count = J-S+1
                charge = (S+J)*count//2
                if 2*S<=B:
                    assert charge > S*(B-S)
                    left += 1
                else:
                    assert 2*S>B-1
                    assert charge > count*(B-count)
                    right += 1
    print("budget checks, low/high:", left,right)
    print("first covered r:",[(N,boundary(N)) for N in (20,50,100,1000,10**9)])


@lru_cache(None)
def value(mask,d):
    # One pick at a time; tied or overtaking picks switch the mover.
    if not mask:
        return -int(d>0)
    best = -1
    choices = mask
    while choices:
        bit = choices & -choices
        choices -= bit
        j = bit.bit_length()
        v = value(mask^bit,d-j) if d>j else -value(mask^bit,j-d)
        if v==1:
            return v
        best = max(best,v)
    return best


def games():
    strip, interval = 0,0
    results = [0,0,0]
    for N in range(1,15):
        all_bits = (1<<N)-1
        for x in range(1,N+1):
            if 3*x < 2*N+3:
                continue
            required = (1<<x) - (1<<(N-x))
            optional = all_bits^required
            subset = optional
            while True:
                assert value(required | subset,x)>=0
                strip += 1
                if not subset:
                    break
                subset = (subset-1)&optional
    for N in range(2,18):
        for r in range(2,N+1):
            if not safe(N,r):
                continue
            mask = (1<<N)-2-(1<<(r-1))
            v = value(mask,r-1)
            results[v+1]+=1
            assert v>=0
            interval += 1
    print("strip-support tests through N=14:",strip)
    print("interval tests through N=17:",interval,"[loss, draw, win]:",results)
    print("minimax states:",value.cache_info().currsize)


if __name__=="__main__":
    budget()
    games()
