#!/usr/bin/env python3
"""Generate conjugacy certificates and explicit circles for all binary 4x4 matrices.

The output is data, not a trusted proof procedure.  verify_certificate.py and
the Lean development independently check the resulting certificates.
"""
from collections import deque
from pathlib import Path
import json
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
IDENTITY = 0x8421


def apply(matrix, vector):
    result = 0
    for j in range(4):
        if (vector >> j) & 1:
            result ^= (matrix >> (4*j)) & 15
    return result


def compose(left, right):
    return sum(apply(left, (right >> (4*j)) & 15) << (4*j) for j in range(4))


def pack(columns):
    return sum(x << (4*j) for j, x in enumerate(columns))


def main():
    generators = []
    for j in range(3):
        columns = [1 << i for i in range(4)]
        columns[j], columns[j+1] = columns[j+1], columns[j]
        generators.append(pack(columns))
    generators.append(pack([1, 3, 4, 8]))
    assert all(compose(g, g) == IDENTITY for g in generators)
    certificates = [None] * 65536
    representatives = []
    with tempfile.TemporaryDirectory(prefix='affine16-circles-') as scratch:
        exe = str(Path(scratch) / 'find_circle')
        subprocess.run(['c++', '-O3', '-std=c++17', str(HERE/'find_circle.cpp'), '-o', exe], check=True)
        for matrix in range(65536):
            if certificates[matrix] is not None:
                continue
            index = len(representatives)
            certificates[matrix] = [index, IDENTITY, IDENTITY]
            queue = deque([matrix])
            orbit_size = 0
            while queue:
                current = queue.popleft()
                orbit_size += 1
                _, basis, inverse = certificates[current]
                for g in generators:
                    conjugate = compose(compose(g, current), g)
                    if certificates[conjugate] is None:
                        certificates[conjugate] = [index, compose(g, basis), compose(inverse, g)]
                        queue.append(conjugate)
                    else:
                        assert certificates[conjugate][0] == index
            columns = [(matrix >> (4*j)) & 15 for j in range(4)]
            record = dict(index=index, matrix=matrix, hex=f'{matrix:04x}',
                          columns=columns, orbit_size=orbit_size)
            if matrix == IDENTITY:
                record['cycle'] = None
                record['obstruction'] = 'The zero label forces a fixed point.'
            else:
                result = subprocess.run([exe, '4'] + [str(x) for x in columns],
                                        capture_output=True, text=True, check=True, timeout=60)
                assert 'found=1' in result.stdout, (record, result.stdout)
                record['cycle'] = [int(x) for x in result.stdout.splitlines()[1].split(':')[1].split()]
            representatives.append(record)
            print(f'class {index:2}: matrix {matrix:04x}, orbit {orbit_size:5}, circle {matrix != IDENTITY}', flush=True)
    (HERE/'representatives.json').write_text(json.dumps(representatives, indent=2)+'\n')
    (HERE/'conjugacy_certificates.json').write_text(json.dumps(certificates, separators=(',', ':'))+'\n')
    print(f'Total: {len(representatives)} classes, {sum(r["orbit_size"] for r in representatives)} matrices.')


if __name__ == '__main__':
    main()
