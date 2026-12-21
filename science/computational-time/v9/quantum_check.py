"""Exact finite checks for the collective two-experiment comparison."""
from fractions import Fraction as F
from math import comb, ceil


def counts(s, p):
    row = [comb(s,j)*p**j*(1-p)**(s-j) for j in range(s+1)]
    assert sum(row) == 1
    return row


def tails(row):
    out = [F(0)]
    for mass in reversed(row):
        out.append(mass+out[-1])
    return out[::-1]


def main():
    a = F(1,4)
    b = 1-a
    delta = F(1,8)
    rho = delta/8
    s, B = 40,36
    D = s-B
    assert B == ceil(s/(1+delta))
    assert a**D*B*b/a <= 1-a**D-D*b*a**(D-1)
    q = rho**B/2**(s+B)
    source_alt, dest_alt = tails(counts(s,b)), tails(counts(B,b))
    source_null, dest_null = tails(counts(s,q)), tails(counts(B,rho*q))
    for j in range(1,B+1):
        assert source_alt[j+1]>=dest_alt[j]
        assert source_null[j+1]<=dest_null[j]
    print('Joint input test comparison: 36 power and 36 size inequalities.')
    windows = 0
    for k in (16,17,31,32,48,64,80,96,128):
        h = q/k
        length = int(k*delta)
        t = counts(length,h)
        u = [t[0]+t[1]] + t[2:] + [F(0)]
        assert sum(u) == 1
        for j in range(length+1):
            Q = a*u[j]+b*u[j-1]
            assert a*t[j]/(1-rho*q)<=Q<=b*t[j]/(rho*q)
            windows += 1
    print('Exact window mixture inequalities:', windows, 'pairs.')
    cases = 0
    for k in range(16,65):
        for sizes in [(40,40),(40,79),(79,40),(79,79),(53,41),(41,53)]:
            last=0
            base=0
            for size in sizes:
                n = ceil(size/(1+delta))
                for i in range(n):
                    start = base + 1 + ((2*i+1)*size*k)//(2*n)
                    end = start + int(k*delta)-1
                    assert base<start<=end<=base+size*k
                    assert end-last<=(1+2*delta)*k+1
                    last=start
                base += size*k
            assert base+1-last<=(1+2*delta)*k+1
            cases += 1
    print('Fine-path maximum spacing checks:', cases)
    print('Isolated-stage comparison only. No general adaptive path transfer.')


if __name__ == '__main__':
    main()
