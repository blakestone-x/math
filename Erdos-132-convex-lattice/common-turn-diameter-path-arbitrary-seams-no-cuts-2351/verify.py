"""Optional exact diagnostics only; the proof is analytic for all L."""
from fractions import Fraction as F
from collections import Counter
assert __debug__


def scalars():
    assert F(4, 1)**2 / 3 < F(7, 3)**2
    assert F(363, 64) > F(28, 25)+3+1
    for j in range(1, 1200):
        D = 1+F(j, 10000)
        R, c = D**3/(3*D+1), (1+1/D)/2
        sin2_phi = (D-1)/(4*D)
        assert F(1, 4) < R < F(1, 2) and c > F(53, 56)
        assert 4*(1-c*c) == (D-1)*(3*D+1)/D**2
        # r(3 theta)=rho; radius rho/D barrier for odd L.
        assert 2*R*(1+4*c**3-3*c) == 1
        cb = 1-2*sin2_phi*(D+3+1/D)
        assert R*(1+1/D**2+2*cb/D) == 1
        x0 = (1-2*R)/(D*D-2*R)
        assert 0 < x0 < 1
        assert 1/D**2-x0*D**2-(1-x0)**2*R == (D-1)**2*(1+D-D**2)/D**2 > 0
        gamma_lo = 1-7*(D-1)/(3*D)
        diff = (D+1)*(1+gamma_lo)-(2/D-1)*(3*D+1)
        assert D*diff == (D-1)*(8*D-1)/3 > 0
    print("scalar test points", 1199)


def masks():
    total = odd = 0
    for L in range(6, 17):
        I = set(range(1, L-1))
        outer = {1, L-2}
        legs = {1, 2, L-3, L-2}
        angles = {Q: [j if j % 2 == 0 else Q-j for j in range(L)]
                  for Q in range(L+4, 2*L+1) if Q % 2}
        for mask in range(1 << (L-2)):
            if mask.bit_count() < 3:
                continue
            T = [j for j in range(1, L-1) if mask & (1 << (j-1))]
            a = len(T)
            r = L-2-a
            delta = r+r//2
            p, r0 = len(legs.intersection(T)), len(outer.difference(T))
            assert 4-p+r0 <= min(6, r+2, 2*r)
            assert sum(0 <= j+shift < L for j in T for shift in (-3, 3)) == 2*a-p
            assert all(max(j, L-1-j) >= 3 for j in T)
            # Actual slot sets, without assuming any numerical disjointness.
            AC = {abs(i-j) for i in T for j in range(L)}
            CC = {i-j for i in T for j in T if i > j}
            u, v = T[0]-1, L-2-T[-1]
            ell, sign = (T[0], 1) if u <= v else (T[-1], -1)
            far = L-2-min(u, v)
            assert u+v <= r and L-2-far <= r//2
            assert 0 <= ell+sign*far < L
            assert set(range(far+1)) <= AC
            seed = {x-T[0] for x in T if x > T[0]}
            assert seed <= CC and len(seed) == L-3-r
            assert 0 in AC and 3 in AC
            assert len(set(range(2, L-1))-AC)+len(set(range(1, L-2))-CC) <= delta
            total += 1
            # Odd resonance: merge equal-angle indices before counting.
            for Q, key in angles.items():
                J = (Q-1)//2
                bs = len({key[j] for j in range(2, L) if j != 3})
                bm = len({key[j] for j in AC if j >= 2})+1  # M0
                bc = len({key[j] for j in CC})  # includes C1 if realized
                b0 = sum(min(L-j, J) for j in (1, 2, 3))-2
                assert b0-delta <= bs+bm+bc <= b0
                odd += 1
    print("occupied masks", total, "odd merged slot checks", odd)


def counts():
    rows = 0
    for L in range(6, 101):
        for r in range(L-4):
            a = L-2-r
            for h in range(2):
                if a+h < 4:
                    continue
                for p in range(5):
                    if p > a or 4-p > r:
                        continue
                    for r0 in range(3):
                        if not 0 <= 4-p-r0 <= 2:
                            continue
                        change = 4-p+r0
                        # All bounds are affine in i; check both endpoints.
                        for i in (0, a+h-4):
                            N0 = L+a+h+i
                            assert L-3+2*(a+h) > N0
                            assert 2*i+8-h+r0 <= N0
                            assert 2*i+6-h+L-4 <= N0-2-h
                            Nmax = 2*a-p+8+2*i+8-h+r0-1
                            assert Nmax <= 4*L-5+h-4*r+change <= 4*L-2-3*r
                            for k in (0, i):
                                for y in (0, min(2, i-k)):
                                    for i0 in (0, i-k-y):
                                        ap = i-i0+k+y
                                        assert ap+i-k+6-h+r0 <= 2*i+8-h+r0
                                        F = ap+4-2*y+y+i0+6-h+r0
                                        assert F == i+k+10-h+r0
                                        assert 2*a-p+8+F-N0-1 == k+11-2*h-r+change
                                        rows += 1
    print("original pair-budget endpoints", rows)


def resonance():
    for L, b in enumerate([10, 11, 13, 16, 17], 6):
        assert b >= 2*L-3
    rows = pins = 0
    for L in range(11, 101):
        assert 3*L-14 >= 2*L-3
        for Q in range(L+4, 2*L+3):
            if Q % 2 == 0:
                continue
            g, J = Q-L, (Q-1)//2
            # Phase in units theta. Double midpoint coordinates avoid halves.
            phases = sorted(j*(Q-1) % (2*Q) for j in range(L))
            gaps = [(x, (y-x) % (2*Q)) for x, y in
                    zip(phases, phases[1:]+phases[:1])]
            exc = [g+1, g+3] if L % 2 == 0 else [g+2, g+2]
            assert Counter(w for x, w in gaps) == Counter([2]*(L-2)+exc)
            m, n = [2*x+w for x, w in gaps if w != 2]
            assert min((m-n) % (4*Q), (n-m) % (4*Q)) == 2*(Q-L % 2)
            b0 = sum(min(L-j, J) for j in (1, 2, 3))-2
            if J >= L-3:
                assert b0 >= 2*L-3
                continue
            assert 2*b0+4 == 3*(Q-1)
            key = lambda j: j if j % 2 == 0 else Q-j
            extra = {key(j) for j in range(4, L//2+1)}
            assert len(extra) == L//2-3 and key(3) not in extra
            for ell in range(1, L-1):
                assert max(ell, L-1-ell) >= L//2
                pins += 1
            for r in range(L-4):
                delta = r+r//2
                threshold = 2*b0+4-2*delta
                for h in range(2):
                    smin = threshold+1-(L+2*(L-2-r+h)-4)
                    assert smin == 3*g+6+2*r-2*delta-2*h
                    for change in (0, min(6, r+2, 2*r)):
                        kmin = smin-11+2*h+r-change
                        assert kmin == 3*g-5+r % 2-change >= 1
                        assert threshold+2*len(extra) > 4*L-2-3*r
                        rows += 1
    print("resonant endpoints", rows, "inner pin locations", pins)


if __name__ == "__main__":
    scalars()
    masks()
    counts()
    resonance()
