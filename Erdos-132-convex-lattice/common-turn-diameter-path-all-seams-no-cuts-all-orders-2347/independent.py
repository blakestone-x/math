"""Supplementary independent arithmetic for 2347. No nonstandard modules."""
from fractions import Fraction as F
from math import comb
from itertools import combinations
from collections import Counter
assert __debug__


def orientations():
    masks = cases = 0
    for L in range(6, 47):
        # Build both actual parity runs. Which particular exceptional
        # junctions are occupied on the two boundaries is independent.
        supports = [0] + list(range(L-1 if L % 2 == 0 else L-2, 0, -2))
        supports += list(range(L-2 if L % 2 == 0 else L-1, 0, -2))
        slots = list(zip(supports, supports[1:] + [0]))
        exceptional = [set(e) for e in slots if abs(e[0] - e[1]) != 2]
        assert len(exceptional) == 2 and set.union(*exceptional) == {0, 1, L-2, L-1}
        mixed = sum(abs(x-p) == 3 for x in range(1, L-1) for p in supports)
        assert mixed == 2*(L-4)
        for bits in range(16):
            def occupied(shift):
                return [e for j,e in enumerate(exceptional) if bits >> (j+shift) & 1]
            H = occupied(0)
            Y = occupied(2)
            h, y = len(H), len(Y)
            term = set.union(*exceptional)
            u_singles = len(term.difference(*H))
            d_singles = len(term.difference(*Y))
            available = u_singles + h + 2
            masks += 1
            for i in range(L+1):
                # Number of singles cancels from the unit inequality.
                n = L + (L-2) + h + i
                one = (L-3) + 2*(L-2+h)
                if one <= n:
                    continue
                assert i <= L-6+h
                for k in range(min(L-2, i-y)+1):
                    unmarked = i-y-k
                    for zero in range(unmarked+1):
                        ap = 2*(k+y) + (unmarked-zero)
                        b1 = available + i-k
                        b2 = available + zero + y + min(unmarked-zero, d_singles)
                        assert ap+b1 <= 2*i+8-h
                        assert ap+b2 <= i+k+10-h
                        # d>B: an extra s on both sides cancels.
                        assert L-4 + ap + b1 <= n-h
                        # d=B: richness forces N <= mu_bound-1.
                        assert mixed+8+ap+b1-1 <= 4*L-5+h
                        assert mixed+8+ap+b2-1-n <= k+11-2*h
                        cases += 1
    print("terminal mask readings", masks, "pin population readings", cases)


def resonances():
    tests = rescue = places = 0
    for L in range(11, 89):
        for Q in range(L+4, 2*L+5):
            if Q % 2 == 0:
                continue
            # Phase classes mod Q, in units 2 theta. No use of slot parity.
            def arc(j):
                x = j*((Q-1)//2) % Q
                return min(x, Q-x)
            p = [arc(j) for j in range(L)]
            pairtypes = {(tag, a) for tag, values in enumerate(
                [p[1:], p[0:-1], p[1:-2]]) for a in values}
            for t in [(0, p[1]), (0, p[3]), (1, p[1])]:
                pairtypes.remove(t)
            b = len(pairtypes)
            assert b == sum(min(k, (Q-1)//2) for k in [L-1, L-2, L-3])-2
            tests += 1
            if b*2+4 >= 4*L-3:
                continue
            rescue += 1
            order = 2*b+5
            for h in range(3):
                # Test the smallest order not already excluded.
                i = L+h-6
                s = order-(2*L-2+h+i)
                assert s-(11-2*h) == 3*(Q-L)-5 >= 7
            used = set(p[4:L//2+1])
            assert len(used) == L//2-3 and p[3] not in used
            assert all((t, a) in pairtypes for t in range(3) for a in used)
            assert 2*(b+len(used))+4 > 4*L-3
            for ell in range(1,L-1):
                actual = {p[abs(j-ell)] for j in range(L)}
                assert used <= actual
                places += 1
    print("odd Q rows", tests, "rescue rows", rescue, "placements", places)


def exact_examples():
    predicates = options = 0
    for L in range(13, 27):
        # tan(theta/2)=1/(3L) ensures theta<2/(3L).
        a = 9*L**2
        c = F(a-1,a+1)
        D = 1/(2*c-1)
        R = D**2/(2*(1+c))
        assert 1 < D < F(28,25)
        cosines = [F(1), -c]
        while len(cosines)<L:
            cosines.append(-2*c*cosines[-1]-cosines[-2])
        sq = [2*R*(1-x) for x in cosines]
        assert sq[1] == D**2 and sq[2] == D*(D-1) and sq[3] == 1
        def f(x):
            return x*D**2 + (1-x)**2*R
        def root(z):
            assert f(0) < z < f(1)
            lo, hi = F(0), F(1)
            for j in range(100):
                x = (lo+hi)/2
                if f(x) <= z:
                    lo = x
                else:
                    hi = x
            assert f(lo) <= z <= f(hi)
            return lo, hi
        gl, gu = root(1)
        def mixed(x):
            return x + (1-x)**2*R
        dl, du = mixed(gl), mixed(gu)
        el, eu = root(dl)[0], root(du)[1]
        assert 0 < el < eu < gl < gu < 1 and 1/D**2 < dl <= du < 1
        def interval(r,s,j):
            # The active, witness and pin layers are ordered by radius.
            x,y = r
            z,w = s
            return (R*max(0,x-w)**2 + x*z*sq[j],
                    R*(y-z)**2 + y*w*sq[j])
        layers = [(1,1),(gl,gu),(el,eu)]
        for v in range(3):
            for w in range(v,3):
                for j in range(L):
                    if j == 0 and v == w:
                        continue
                    low, high = interval(layers[v], layers[w], j)
                    assert 0 < low <= high
                    if v == 0 and j == 1:
                        assert [D**2, 1, dl][w] >= low
                        assert [D**2, 1, du][w] <= high
                    elif v == 0 and j == 3 and w <= 1:
                        assert low <= [1,dl][w] and high >= [1,du][w]
                    else:
                        assert high < dl
                    predicates += 1
        # Count the symbolic high-rank graph on every seven chosen pins.
        for chosen in combinations(range(1,L-1),7):
            extra = sum((j>0)+(j<L-1) for j in chosen)
            assert extra + 2*(L-4) == 2*L+6
            assert (L-3)+2*(L-2) > 2*L+5
            options += 1
    assert options == comb(25,8)-comb(11,8)
    print("exact layer-separation tests", predicates, "seven-pin selections", options)


if __name__ == "__main__":
    orientations()
    resonances()
    exact_examples()
