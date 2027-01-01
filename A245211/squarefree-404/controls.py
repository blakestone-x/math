"""Test both filters against literal placement of a few labelled multipliers."""
from itertools import product
from math import gcd, prod, comb
from pathlib import Path
from copy import deepcopy
import os
import json
import verify
from verify import ROOT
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



def positive_long_controls():
    """Test production searches with a known match and with competing uses of one atom."""
    m = prod(PROBES)
    # All atoms are 1 mod m. The shifted residue is always zero.
    # For each used size j=1..7, ordered positive compositions give 2^(j-1)
    # paths. If one atom has a different label, select the part containing it.
    plain = 1 + sum(2**(j-1) for j in range(1, 8))
    marked = sum(sum(k*comb(j-1,k-1) for k in range(1, j+1)) for j in range(1, 8))
    assert (plain, marked) == (128, 448)
    for name in ('bridge', 'rebridge'):
        with TemporaryDirectory() as tmp:
            # The real programs reject a nonempty result by throwing an error.
            # Catch at the main boundary, leaving both search algorithms unchanged.
            root = Path(tmp).resolve()
            src = (ROOT / (name + '.cpp')).read_text(encoding='utf-8')
            decl = 'int main(int argc,char**argv){'
            assert src.count(decl) == 1
            wrapped = src.replace(decl, decl[:-1] + ' try {')
            wrapped += '\ncatch(const std::runtime_error&) { return 65; }\n'
            cpp = root / (name + '.cpp')
            cpp.write_text(wrapped, encoding='utf-8')
            exe = root / (name + ('.exe' if os.name == 'nt' else ''))
            run([os.environ.get('CXX', 'c++'), '-O3', '-std=c++20', str(cpp), '-o', str(exe)], check=True)
            for b in (0, marked):
                values = [m+1]*14 + [m+1 if not b else 2*m+1]
                args = [str(exe), '385']
                if name == 'bridge':
                    args += ['81', '384']
                with TemporaryDirectory(dir=root) as scratch:
                    out = run([*args,*map(str,values)], cwd=scratch, text=True, capture_output=True)
                lines = out.stdout.splitlines()
                count = plain + b
                assert out.returncode == 65
                assert lines[0] == f'385 81 384 {m}'
                i = 1 if name == 'bridge' else 2
                assert all(int(line.split()[i]) == count for line in lines[1:3])
                # Every pair has equal key. A pair fails compatibility exactly
                # when both sides used the unique differently labelled atom.
                assert lines[-1] == f'equal {count**2} possible {count**2-b**2}'
                print(name, 'marked paths', b, lines[-1])


def corrupt_input_controls():
    original = json.loads((ROOT / 'numbers.json').read_text(encoding='utf-8'))
    with TemporaryDirectory() as tmp:
        saved = verify.ROOT
        try:
            verify.ROOT = Path(tmp)
            for kind in ('lucas', 'ecpp', 'product'):
                data = deepcopy(original)
                if kind == 'lucas':
                    data['lucas']['3'][0] = 1
                elif kind == 'ecpp':
                    data['ecpp'][0][2] = 0
                else:
                    data['orders']['315']['3'] += 1
                (verify.ROOT / 'numbers.json').write_text(json.dumps(data), encoding='utf-8')
                try:
                    input_data()
                except AssertionError:
                    print('Rejected deliberately corrupted', kind, 'input')
                else:
                    raise AssertionError(kind)
        finally:
            verify.ROOT = saved


def main():
    assert __debug__
    input_data()
    corrupt_input_controls()
    positive_long_controls()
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
