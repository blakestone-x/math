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
        assert 1 <= len(atoms) <= 15 and r >= 15 and (r - 1) // len(atoms) >= 1
        orders[r] = atoms
    # Neither the count list nor the primality of the factors is assumed.
    assert set(orders) == {r for r in range(3, 301, 2) if len(list(support(r))) >= 2}
    assert len(orders) == 78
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
    assert expected == r
    if name == 'caps':
        assert int(end[2]) == count
    return len(lines), count


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('checker', choices=['caps', 'replay', 'both'], nargs='?', default='caps')
    ap.add_argument('--extension-only', action='store_true', help='Run just the interval 201 to 300')
    args = ap.parse_args()
    if not __debug__:
        sys.exit('Run with Python assertions enabled.')
    data, prime_count = input_data()
    print(f'Checked {prime_count} primes, {len(data)} products and {len(PROBES)} sieve moduli.')
    print('r=15 by first small divisor', r15())
    for name in (['caps', 'replay'] if args.checker == 'both' else [args.checker]):
        with tempfile.TemporaryDirectory() as folder:
            exe = build(name, folder)
            print(name, 'r  factors  intervals  joint_nodes')
            rr = ii = nn = 0
            for r, atoms in sorted(data.items()):
                if r == 15 or (args.extension_only and r < 201):
                    continue
                intervals, nodes = check(exe, name, r, atoms)
                print(f'{name} {r:3} {len(atoms):5} {intervals:7} {nodes:14}', flush=True)
                rr += 1
                ii += intervals
                nn += nodes
            assert rr == (32 if args.extension_only else 77)
            print(f'{name} complete. {rr} support sizes, {ii} intervals, {nn} joint nodes.')


if __name__ == '__main__':
    main()
