"""Numerical illustration of the exact construction, not a proof."""
from cmath import exp
from itertools import combinations
from math import cos, pi, sqrt

def verify(k, h, ell):
    u = cos(pi/(2*k))
    v = cos(pi/k)
    rho = (v+2*u-1)/2
    d, D = (1+rho if h>k else 2*cos(3*pi/(2*k))), 2*u
    R = sqrt(d*d-1+v*v)-v
    assert 0<R<1 and 2*u*R<d
    A = [exp(2j*pi*i/k) for i in range(k)]
    P = [R*a for a in A[:min(ell,k)]]
    r = (k-1)//2
    extras = []
    if ell>k:
        normal = (P[0]-A[r])/d
        w = .001
        while True:
            options = [[A[r]+d*normal*exp(sign*1j*w*j/(ell-k))
                        for j in range(1,ell-k+1)] for sign in (-1,1)]
            good = [X for X in options if all(abs(z-A[-r])<d-1e-10 for z in X)]
            if good:
                extras = good[0]
                break
            w *= .5
            assert w>1e-9
    # Put more than one point on some or all caps, testing exposure.
    each, extra = divmod(h-k, k)
    for power in range(12):
        step = .0025/2**power
        B, normals, antipodes = [], [], []
        for i in range(k):
            radial = exp((2*i+1)*1j*pi/k)
            n = each + (i < extra)
            for j in range(n):
                normal = radial*exp(1j*step*(2*j-n+1)/max(n-1,1))
                B.append(-radial+d*normal)
                normals.append(normal)
                antipodes.append((i+(k+1)//2)%k)
        S = A+B+P+extras
        if all(((S[i]-other)*normal.conjugate()).real>1e-12
               for i,normal in enumerate(A+normals)
               for j,other in enumerate(S) if j!=i):
            D_seen, d_seen = set(), set()
            for i,j in combinations(range(len(S)),2):
                length = abs(S[i]-S[j])
                if abs(length-D)<1e-10:
                    D_seen.add((i,j))
                elif abs(length-d)<1e-10:
                    d_seen.add((i,j))
                elif length>d-1e-10:
                    break
            else:
                r = (k-1)//2
                D_expect = {tuple(sorted((i,(i+r)%k))) for i in range(k)}
                d_expect = {(a,k+j) for j,a in enumerate(antipodes)}
                d_expect |= {((i+s)%k,h+i) for i in range(min(ell,k)) for s in (-r,r)}
                d_expect |= {(r,h+k+j) for j in range(len(extras))}
                if h==k:
                    d_expect |= {tuple(sorted((i,(i+r-1)%k))) for i in range(k)}
                if D_seen==D_expect and d_seen==d_expect:
                    return len(D_seen), len(d_seen)
    raise AssertionError((k,h,ell))

assert verify(7,7,7)==(7,21)
assert verify(7,8,6)==(7,13)
for k in range(5,40,2):
    for h in (k,k+1,2*k-1,2*k,2*k+2):
        for ell in (0,1,k-1,k,k+2):
            assert verify(k,h,ell)==(k,(k if h==k else h-k)+ell+min(ell,k))
print("PASS: 450 numerical illustrations, including the 21-versus-13 comparison at N=14.")
