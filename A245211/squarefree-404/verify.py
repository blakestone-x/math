"""Recompute the squarefree A245211 exclusion. No network access or third-party Python packages."""
from collections import Counter
from itertools import product
from math import gcd, prod
from pathlib import Path
import argparse
import json
import os
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parent
PROBES = (3, 5, 11, 13, 19, 29, 37, 53, 59, 61, 67, 83)


def support(r):
    """Exactly the primes dividing a small positive integer."""
    p = 2
    while p * p <= r:
        if r % p == 0:
            yield p
            while r % p == 0:
                r //= p
        p += 1
    if r > 1:
        yield r


def curve_certificate(row,known):
    """An explicit point of a certified large prime order modulo every prime divisor."""
    n,t,s,a,(x,y)=row
    assert n>3 and gcd(n,6)==1 and t*t<4*n
    assert s>0 and (n+1-t)%s==0
    q=(n+1-t)//s
    assert q in known and q<n
    # q > (n^(1/4)+1)^2. Two squarings in the integers.
    v=(q-1)**2-n
    assert q>1 and v>0 and v*v>16*q*n
    b=(y*y-x*x*x-a*x)%n
    assert gcd(4*a**3+27*b**2,n)==1
    def check(P):
        if P is not None:
            u,v=P
            assert (v*v-u**3-a*u-b)%n==0
        return P
    def plus(P,Q):
        if P is None:return Q
        if Q is None:return P
        u,v=P
        w,z=Q
        if u==w:
            if (v+z)%n==0:return None
            assert v==z and gcd(2*v,n)==1
            rise=(3*u*u+a)*pow(2*v,-1,n)%n
        else:
            assert gcd(w-u,n)==1
            rise=(z-v)*pow(w-u,-1,n)%n
        X=(rise*rise-u-w)%n
        return check((X,(rise*(u-X)-v)%n))
    def times(k,P):
        Q=None
        for bit in bin(k)[2:]:
            Q=plus(Q,Q)
            if bit=='1':Q=plus(Q,P)
        return Q
    Q=times(s,check((x%n,y%n)))
    assert Q is not None and times(q,Q) is None
    known.add(n)


def input_data():
    assert __debug__
    data = json.loads((ROOT / 'numbers.json').read_text(encoding='utf-8'))
    known = set()
    for p, (g, factors) in sorted((int(k), v) for k, v in data['lucas'].items()):
        assert p > 1 and prod(factors) == p - 1
        assert set(factors) <= known
        assert pow(g, p - 1, p) == 1
        for q in set(factors):
            assert pow(g, (p - 1) // q, p) != 1
        known.add(p)
    assert len(known) == 1512 and len(data['ecpp']) == 28
    for row in data['ecpp']:
        assert row[0] not in known
        curve_certificate(row, known)
    for q in PROBES:
        assert all(q % i != 0 for i in range(2, q))
        assert {pow(2, i, q) for i in range(q - 1)} == set(range(1, q))
    assert prod(PROBES) == 46386460035477705 < 2**56
    orders = {}
    for key, f in data['orders'].items():
        r = int(key)
        assert all(type(a) is int and a > 0 and int(p) in known for p, a in f.items())
        atoms = sorted(int(p) for p, a in f.items() for _ in range(a))
        assert prod(atoms) == (1 << r) + 1
        assert 1 <= len(atoms) <= 17 and r >= 15 and (r - 1) // len(atoms) >= 1
        orders[r] = atoms
    # Neither the count list nor the primality of the factors is assumed.
    assert set(orders) == {r for r in range(3, 405, 2) if len(list(support(r))) >= 2}
    assert len(orders) == 111
    assert 10**49376 < (2**405 - 1)**405 < 10**49377
    return orders, len(known)


def r15():
    """Fix one occurrence of 3 at slot zero, then place the other three factors."""
    tally = Counter()
    for slots in product(range(15), repeat=3):
        d = [1] * 15
        d[0] = 3
        for q, i in zip((3, 11, 331), slots):
            d[i] *= q
        assert prod(d) == 2**15 + 1
        x = 0
        for i, v in enumerate(d):
            x = x * v + 2**i
        xs = [x]
        for v in d:
            z = v * xs[-1] - 1
            assert z % 2 == 0
            xs.append(z // 2)
        assert xs[-1] == x and min(xs) >= 32767
        q = next(q for q in (3, 5, 7, 11) if any(t % q == 0 for t in xs))
        tally[q] += 1
    assert sum(tally.values()) == 3375
    return dict(sorted(tally.items()))


def build(name, where):
    exe = Path(where) / (name + ('.exe' if os.name == 'nt' else ''))
    subprocess.run([os.environ.get('CXX', 'c++'), '-O3', '-std=c++20',
                    str(ROOT / (name + '.cpp')), '-o', str(exe)], check=True)
    return exe


def check(exe, name, r, atoms):
    p = subprocess.run([str(exe), str(r), *map(str, atoms)], text=True,
                       capture_output=True, check=True)
    lines = [s.split() for s in p.stdout.splitlines()]
    expected = (r - 1) // len(atoms)
    assert lines
    count = 0
    if name == 'caps':
        end = lines.pop()
        assert len(end) == 4 and end[:2] == [str(r), 'end'] and end[3] == '0'
    for tok in lines:
        assert int(tok[0]) == r
        if name == 'caps':
            assert len(tok) == 8 and tok[1] == 'range' and tok[4] == 'nodes' and tok[-2:] == ['found', '0']
            lo, hi = map(int, tok[2:4])
            count += int(tok[5])
        else:
            lo, hi = map(int, tok[1:3])
            assert tok[-1] == 'excluded'
            if tok[3] == 'joint':
                assert len(tok) == 6
                count += int(tok[4])
            else:
                assert len(tok) == 8 and tok[3] == 'projection' and tok[5] == 'max'
                assert int(tok[6]) < r
                m = prod(q for q in PROBES if q - 2 <= lo)
                assert int(tok[4]) > 1 and m % int(tok[4]) == 0
        assert lo == expected and lo <= hi < r
        assert hi == min([r-1] + [q-3 for q in PROBES if q-2 > lo])
        expected = hi + 1
    assert expected == (81 if r in (315, 385) else r)
    if name == 'caps':
        assert int(end[2]) == count
    return len(lines), count


def bridge(exe, name, r, atoms, root):
    with tempfile.TemporaryDirectory(dir=root) as work:
        args = [str(exe), str(r)]
        if name == 'caps':
            args += ['81', str(r-1)]
        p = subprocess.run([*args, *map(str, atoms)], cwd=work, text=True,
                           capture_output=True, check=True)
    lines = [s.split() for s in p.stdout.splitlines()]
    assert list(map(int, lines[0])) == [r, 81, r-1, prod(PROBES)]
    if name == 'caps':
        assert len(lines) == 4
        assert lines[1][0] == 'left' and lines[2][0] == 'right'
        counts = (int(lines[1][1]), int(lines[2][1]))
    else:
        assert len(lines) == 6
        assert lines[1][:2] == ['pass', '0'] and lines[2][:2] == ['pass', '1']
        assert lines[3][0] == 'retained'
        assert lines[4] == ['pass', '2', lines[1][2]]
        counts = (int(lines[1][2]), int(lines[2][2]))
    assert lines[-1][0] == 'equal' and lines[-1][2:] == ['possible', '0']
    result = (*counts, int(lines[-1][1]))
    print(f'{name} {r} long gaps. Left {result[0]}, right {result[1]}, '
          f'equal {result[2]}, compatible 0.', flush=True)
    return result


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('checker', choices=['caps', 'replay', 'both'], nargs='?', default='replay')
    ap.add_argument('--extension-only', action='store_true', help='Just the new counts above 300.')
    ap.add_argument('--scratch', type=Path, default=None, help='Existing directory for temporary files.')
    args = ap.parse_args()
    if not __debug__:
        sys.exit('Run with Python assertions enabled.')
    data, prime_count = input_data()
    print(f'Checked {prime_count} primes, {len(data)} products and {len(PROBES)} sieve moduli.')
    print('r=15 by first small divisor', r15())
    if args.scratch:
        assert args.scratch.is_dir()
    pairs = {}
    for name in (['caps', 'replay'] if args.checker == 'both' else [args.checker]):
        with tempfile.TemporaryDirectory(dir=args.scratch) as folder:
            root = Path(folder).resolve()
            exe = build(name, root)
            side = build('bridge' if name == 'caps' else 'rebridge', root)
            print(name, 'r  factors  intervals  joint_nodes')
            rr = ii = nn = 0
            for r, atoms in sorted(data.items()):
                if r == 15 or (args.extension_only and r <= 300):
                    continue
                intervals, nodes = check(exe, name, r, atoms)
                if r in (315, 385):
                    counts = bridge(side, name, r, atoms, root)
                    assert min(counts[:2]) > 0
                    if r in pairs:
                        assert pairs[r] == counts
                    pairs[r] = counts
                    intervals += 1
                print(f'{name} {r:3} {len(atoms):5} {intervals:7} {nodes:14}', flush=True)
                rr += 1
                ii += intervals
                nn += nodes
            assert rr == (33 if args.extension_only else 110)
            assert set(pairs) == {315, 385}
            print(f'{name} complete. {rr} support sizes, {ii} intervals, {nn} joint nodes.')


if __name__ == '__main__':
    main()
