"""Test both filters against literal placement of a few labelled multipliers."""
from itertools import product
from math import gcd, prod
from tempfile import TemporaryDirectory
from subprocess import run
from verify import build, PROBES, input_data


def brute(r, atoms):
    # One labelled atom may be fixed at position 0 by rotation.
    for rest in product(range(r), repeat=len(atoms)-1):
        slots = (0,) + rest
        d = [1]*r
        for j, p in zip(slots, atoms):
            d[j] *= p
        occupied = sorted(set(slots))
        gaps = [((j-occupied[k-1]-1) % r, j) for k, j in enumerate(occupied)]
        L, i = max(gaps)
        m = prod(q for q in PROBES if q-2 <= L)
        x = -1 % m
        for v in d[i:]+d[:i]:
            x = (v*x-1) * pow(2, -1, m) % m
            if gcd(x, m) != 1:
                break
        else:
            if x == m-1:
                return True
    return False


def main():
    input_data()
    with TemporaryDirectory() as folder:
        programs = [build(name, folder) for name in ('caps', 'replay')]
        cases = [(r, v) for r in (5, 6, 7, 9, 11, 13)
                 for v in [(3,), (4291,), (3, 3), (3, 7), (7, 13),
                           (3, 5, 11), (5, 11, 17), (3, 3, 43), (3, 17, 331),
                           (11, 31, 43), (13, 31, 61), (331, 331, 331)]]
        cases += [(15, (3, 3, 11, 331))]
        positive = 0
        excluded = [0, 0]
        for r, atoms in cases:
            possible = brute(r, atoms)
            positive += int(possible)
            for k, exe in enumerate(programs):
                p = run([str(exe), str(r), *map(str, atoms)], capture_output=True, text=True)
                assert p.returncode in (0, 1)
                tail = p.stdout.splitlines()[-1].split()
                assert tail[0] == str(r)
                if k == 0:
                    assert tail[1] == 'end' and int(tail[-1]) == p.returncode
                else:
                    assert tail[-1] == ('unresolved' if p.returncode else 'excluded')
                if p.returncode == 0:
                    assert not possible, (r, atoms, k)
                    excluded[k] += 1
        assert 0 < positive < len(cases) and min(excluded) > 0
        print('Synthetic residue tests plus the real r=15 input:', len(cases))
        print('Placements with a cyclic witness:', positive)
        print('Witnesses lost by either implementation: 0')
        print('Exclusions by caps and replay:', *excluded)


if __name__ == '__main__':
    main()
