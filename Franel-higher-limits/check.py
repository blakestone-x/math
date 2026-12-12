"""Exact coefficient certificate and independent stress tests. Python 3.9+."""
from fractions import Fraction
from itertools import combinations
from math import factorial


def v(x):
    if not x:
        return float("inf")
    a, b = x.numerator, x.denominator
    return (a & -a).bit_length() - (b & -b).bit_length()


def residue(x, modulus):
    return (x.numerator * pow(x.denominator, -1, modulus)) % modulus


def coefficients(q):
    # Exact integer recurrence, no signed sums or doubling formulas.
    n = 2**q - 1
    modulus = 2**96
    b = 1
    totals = [0]*22
    for k in range(n+1):
        u = b % modulus
        a = (u*u-1) % modulus
        for i in range(22):
            u = u*a % modulus
            totals[i] += u
        b, rem = divmod(b*(n-k), k+1)
        assert not rem
    # Division is rational. The modular error then has order at least 46.
    den = [2**(3*q-2)*factorial(i) for i in range(1,23)]
    assert min(96-v(d) for d in den) >= 46
    return [Fraction(t,d) for t,d in zip(totals, den)]


def certificate():
    rows = {q:coefficients(q) for q in range(4,12)}
    for q in (4,5):
        r = [residue(x,8) for x in rows[q]]
        assert r == [1,6]+[0]*20
        print(f'q={q}, coefficients mod 8: {r[:2]}, then twenty zeros')
    print('q   v(first difference)   v(second combination)')
    print('    i=1    min i=2..22    i=1    min i=2..22')
    for q in range(5,10):
        a,b,c = (rows[j] for j in (q,q+1,q+2))
        first = [v(y-x) for x,y in zip(a,b)]
        second = [v(z-3*y+2*x) for x,y,z in zip(a,b,c)]
        assert first[0] == q-1 and min(first[1:]) >= q
        assert second[0] == 2*q-4 and min(second[1:]) >= 2*q-3
        print(f'{q:1} {first[0]:5} {min(first[1:]):10} {second[0]:9} {min(second[1:]):10}')
    print('All i >= 23 have normalized order >= 16 throughout the certificate.')


def stress():
    # Generate the row from odd units modulo 2^192. Large exponent gaps
    # exercise precision after division. No initial coefficient data used.
    bits = 192
    modulus = 2**bits
    checks = [0,0]
    for parity in (0,1):
        exps = sorted({parity+2*i for i in range(9)}
                      | {parity+(1 << j) for j in (8,26,60,100)})
        history = {}
        pairs = list(combinations(exps,2))
        for q in range(5,15):
            row = [1]
            for k in range(1,2**(q-1)):
                a = v(k)
                num = (1 << (q-a))*pow(k >> a,-1,modulus)-1
                row.append(row[-1]*num % modulus)
            F = {e: 2*sum(pow(x,e,modulus) for x in row) % modulus for e in exps}
            h = 3*q-3 if parity else q+1
            for r,t in pairs:
                den = 2**h*(r-t)
                assert bits-v(den) > 2*q+2
                u = Fraction(F[r]-F[t],den)
                assert v(u)==0
                seq = history.setdefault((r,t),[])
                if seq:
                    assert v(u-seq[-1])==q-2
                if len(seq)>=2:
                    k = q-2
                    b = (u-3*seq[-1]+2*seq[-2])/(6*4**k)
                    if parity:
                        assert v(b)==-5
                    else:
                        assert residue(b,4)==((r+t)//2)%4
                    checks[parity] += 1
                seq.append(u)
    print(f'Stress tests at q=5..14: {checks[1]} odd and {checks[0]} even three-row comparisons.')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Run without -O so assertions are checked.')
    certificate()
    stress()
