"""Certified static-distance intervals for strict binary abelian BB covers.

Requires a term-preserving cover as defined in Bicycle-Covers.pdf and exact
encoded dimensions. All computations are integral. An input d can be replaced
by d_lower and d_upper if only a certified interval is known.
"""
def odd_frobenius_min(h):
    if h < 1:
        raise ValueError("Positive degree required")
    while h % 2 == 0:
        h //= 2
    factors = []
    p = 3
    while p*p <= h:
        if h % p == 0:
            factors.append(p)
            while h % p == 0:
                h //= p
        p += 2
    if h > 1:
        factors.append(h)
    def order(p):
        r, a = 1, 2 % p
        while a != 1:
            r += 1
            a = a * 2 % p
        return r
    return min(map(order, factors), default=None)

def cube_threshold(d):
    """Least positive even w for which w**3 >= 4*d."""
    lo, hi = 0, 1
    while (2*hi)**3 < 4*d:
        hi *= 2
    while hi-lo > 1:
        j = (lo+hi)//2
        if (2*j)**3 >= 4*d:
            hi = j
        else:
            lo = j
    return 2*hi

def interval(h, k, k_cover, d_lower, d_upper=None, *, k_mid=None):
    """k_mid is the dimension after quotienting the cover by its odd kernel."""
    if d_upper is None:
        d_upper = d_lower
    if not all(isinstance(x,int) and x>0 for x in (h,k,k_cover,d_lower,d_upper)):
        raise ValueError("Positive integer inputs required")
    if k%2 or k_cover%2 or k_cover<k or d_upper<d_lower:
        raise ValueError("Inconsistent dimensions or distances")
    f = odd_frobenius_min(h)
    if h%2:
        if k_mid not in (None,k):
            raise ValueError("For odd degree the intermediate group is the base")
        k_mid=k
    if f is None:
        if k_mid not in (None,k_cover):
            raise ValueError("For 2-power degree the intermediate group is the cover")
        k_mid=k_cover
    if k_mid is not None:
        if not isinstance(k_mid,int) or k_mid%2 or not k<=k_mid<=k_cover:
            raise ValueError("Inconsistent intermediate dimension")
        if k_mid!=k_cover and k_cover-k_mid<2*f:
            raise ValueError("Impossible odd-stage dimension increment")
    safe = (k_mid==k_cover or f is None or k_cover-k<2*f)
    lo = 6 if d_lower>=6 else 2
    if safe:
        lo = max(lo, d_lower if h%2 else cube_threshold(d_lower))
    hi = h*d_upper if h%2 else h*d_upper**3 // 4
    lo,hi = lo+(lo%2),hi-(hi%2)
    if lo>hi:
        raise ValueError("No compatible even distance")
    return lo,hi

if __name__=='__main__':
    for h in range(1,501):
        r=odd_frobenius_min(h)
        if r is None:
            assert h & (h-1)==0
        else:
            from math import gcd
            assert gcd(h,2**r-1)>1
            assert all(gcd(h,2**j-1)==1 for j in range(1,r))
    for d in range(1,10000):
        w=cube_threshold(d)
        assert (w-2)**3<4*d<=w**3
    # Examples in the paper and prior double-cover examples
    for a,known in [((7,4,28,26),6),((7,4,4,26),182),
                    ((7,4,16,8),6),((2,4,4,6),14),((2,4,8,14),12)]:
        L,U=interval(*a)
        print(a,"->",L,U,"known",known)
        assert L<=known<=U
    print("No odd increment",interval(14,4,8,1000))
    print("Intermediate dimension resolves risk",interval(14,4,20,1000,k_mid=20))
    assert interval(14,4,20,1000)[0]==6
    assert interval(14,4,20,1000,k_mid=20)[0]==16
    assert interval(7,4,4,26)==(26,182)
    assert interval(7,4,28,26)==(6,182)
    print("Integer bounds and examples passed")
