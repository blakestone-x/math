"""Integer examples for the eventually exact search, not a finite threshold."""
from fractions import Fraction as Q
from math import isqrt
from pathlib import Path
from optimum import window, winners, SHORTLIST


def crossing(h):
    # Nearest integer to (48+16*sqrt(6))*p-26.79, including rounding.
    p = 1 << h
    L = 48*p+(isqrt(6*(1600*p)**2)-2629)//100
    n = (2*L//3+(3, 4, 4)[L % 3])*L+(6056*L+5000)//10000
    return n, L


def main():
    assert __debug__
    print('Exact comparisons among 41 x 26 candidates only')
    seen = set()
    h = 25
    lines = Path(__file__).with_name('degree_envelope.txt').read_text().splitlines()
    for line in lines[lines.index('A dyadic witness for each profile')+1:]:
        desc, phase = line.split()
        a, b = map(int, desc[2:].split(','))
        k = Q(phase)*2**h
        assert k.denominator == 1
        n = round(Q(2, 3)*k*k)
        rows = winners(window(n))
        assert rows and {r[2] for r in rows} == {(4,)*a+(b,)}
        seen.add(rows[0][2])
        print('ordinary', desc, phase, 'n', n, 'triangles', *(r[1] for r in rows))
    print('Rare profile sequence and scaled gap to second place, rounded down at 1e-6')
    for h in (9, 10, 11, 12, 14, 17, 20, 25, 35, 52, 80):
        n, t = crossing(h)
        rows = sorted(window(n))
        assert len(rows) == 41*26
        assert rows[0][1:] == (t, (4,)*9+(13,))
        margin = t*(rows[1][0]-rows[0][0])
        assert margin > 0
        seen.add(rows[0][2])
        print('h', h, 'n', n, 'triangles', t, 'scaled millionths', margin*10**6//1)
    assert seen == set(SHORTLIST)
    print('All 26 profiles encountered.')


if __name__ == '__main__':
    main()
