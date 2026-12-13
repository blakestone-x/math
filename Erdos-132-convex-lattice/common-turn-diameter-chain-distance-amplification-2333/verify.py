"""Exact finite diagnostics, not used to infer continuous angle bounds."""
from fractions import Fraction as F
from itertools import combinations
from math import isqrt

assert __debug__


def chain(L, P, R, long, probe=None):
    # D=P/R. Use squared distances in Q(sqrt(rad)); if rad is
    # square, collapse to rationals before hashing or sign tests.
    D = F(P, R)
    assert 1 < D < F(28, 25)
    a, b = 4*P*P-P*(P-R), 4*R*R-P*(P-R)
    rad = a*b
    r = isqrt(rad)
    assert rad > 0

    def pair(x, y=0):
        return (x+r*y, 0) if r*r == rad else (x, y)

    def product(v, w):
        x,y = v
        u,t = w
        return x*u+rad*y*t, x*t+y*u

    def add(v, w):
        return v[0]+w[0], v[1]+w[1]

    def lt(v, w):
        x,y = w[0]-v[0], w[1]-v[1]
        if x >= 0 and y >= 0:
            return x > 0 or y > 0
        if x <= 0 and y <= 0:
            return False
        return x*x > rad*y*y if x > 0 else x*x < rad*y*y

    t2 = pair(F(a+b, 4*R*R), F(-1, 2*R*R))
    g = pair(F(4*R*R-a-b, 4*P*P), F(1, 2*P*P))
    gg = product(g, g)
    assert lt(pair(0), t2) and lt(pair(F(3,4)), g) and lt(g, pair(1))

    c = (1+1/D)/2
    # T_j(c)=cos(j theta); U_{j-1}(c)=sin(j theta)/sin(theta).
    T, U = [F(1), c], [F(0), F(1)]
    for j in range(2,L+5):
        T.append(2*c*T[-1]-T[-2])
        U.append(2*c*U[-1]-U[-2])
    if long:
        # Successive positive sines certify (L+4)*theta < pi here.
        assert min(U[1:]) > 0

    A = [pair(D*D*(1-(-1)**j*T[j])/(1+c)) for j in range(L)]
    M = [add(t2, product(g, v)) for v in A]
    C = [product(gg, v) for v in A]
    assert A[1] == pair(D*D) and A[2] == pair(D*(D-1))
    assert M[1] == A[3] == pair(1)
    assert A[5] == pair((1-2*(D-1)+(D-1)**2/D)**2)
    seq = [pair(0),t2,C[2],M[2],A[2],M[4],A[4],A[5],C[3],C[1],M[3],pair(1)]
    assert all(lt(v,w) for v,w in zip(seq,seq[1:]))
    if not long:
        return

    for j in range(2,L):
        assert lt(t2,C[j]) and lt(C[j],M[j]) and lt(M[j],A[j])
        if j != 3:
            assert lt(A[j],C[1])
        if j+2 < L:
            p,q = (j,j+2) if j%2 == 0 else (j+2,j)
            assert lt(A[p],C[q])

    if probe is not None:
        x,y = probe
        assert lt(A[y],A[x])
        tests = [(M[x],A[y]), (C[x],A[y]), (C[x],M[y])]
        return tuple(lt(u,v)-lt(v,u) for u,v in tests)

    entries = A[2:]+M[2:L-1]+C[2:L-2]+[t2,C[1]]
    lows = {v for v in entries if lt(v,pair(1))}
    assert len(entries)-1 == 3*L-8
    assert len(lows) >= 3*(L//2)+1
    # These rational cosines are not cos(pi/q) for odd q>=9:
    # at rational cos(pi/q) the value 2cos(pi/q) would be a rational
    # algebraic integer strictly between 1 and 2. Check the stronger line.
    assert len(lows) >= 3*L-14
    return 3*L-8-len(lows)


def check():
    assert (1325-F(7,10)*1568)**2 < 159*327
    assert 4*F(28,25)*F(3,25) < F(9,16)
    assert 19**2*3*8**2 > 5**2*50**2
    choices = 0
    for L in (6,7):
        for size in range(4,L-1):
            for W in combinations(range(1,L-1),size):
                assert {1,2,3} <= {y-x for x,y in combinations(W,2)}
                assert {2,3,4} <= {abs(x-y) for x in W for y in range(L)}
                choices += 1
        for P in range(1001,1120):
            chain(L,P,1000,False)
    print("short_witness_choices", choices, "short_exact_samples", 2*119)

    losses = []
    for L in range(6,55):
        P = (L+4)**2
        for k in (1,4,7,9):
            losses.append(chain(L,P,P-k,True))
    print("long_exact_samples", len(losses), "max_sample_loss", max(losses))

    # At each bracket the index x has the larger chord. Each of the
    # three possible equalities changes sign; no common root is asserted.
    for x,y,k1,k2 in [(10,11,224,240),(11,10,223,203)]:
        assert chain(14,10000,10000-k1,True,(x,y)) == (1,1,1)
        assert chain(14,10000,10000-k2,True,(x,y)) == (-1,-1,-1)
    print("cross_band_sign_brackets", 6)

    cases = 0
    for L in range(6,151):
        for Q in range(L+4,2*L+2):
            if Q%2 == 0:
                continue
            # Angles in units of phi. Bands on distinct even slots
            # cannot meet; slot equality retains three separate labels.
            keys = {(a,j if j%2 == 0 else Q-j) for a in (1,2,3)
                    for j in range(2,L-a+1)}
            B = len(keys)+1  # discard s3, insert t and C1
            assert B == sum(min(L-a,(Q-1)//2) for a in (1,2,3))-2
            assert B >= 3*(L//2)+1
            cases += 1
    print("odd_integral_slot_cases", cases)
    assert 11*25+5 == 280 > 24*23//2
    for b in range(1,1001):
        N = 2*b+4
        assert N*(N-1)//2-(b+1)*(N+1) == 1
    print("count_endpoints",1000)


if __name__ == "__main__":
    check()
