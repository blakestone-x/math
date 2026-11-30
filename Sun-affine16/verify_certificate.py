#!/usr/bin/env python3
"""Independent exhaustive verification of all 65,536 binary linear maps.

Only certificate data are read. This does not invoke the generator, its BFS,
or the search for circles. Matrix multiplication is checked by evaluating
the two sides as maps on all sixteen vectors. Every transported circle is
then checked directly against the original matrix.
"""
from collections import Counter
from pathlib import Path
import hashlib
import json

HERE = Path(__file__).resolve().parent
I = 0x8421
V = set(range(16))


def image(matrix):
    columns = [(matrix // (16 ** j)) % 16 for j in range(4)]
    values = []
    for x in range(16):
        y = 0
        for j, column in enumerate(columns):
            if (x // (2 ** j)) % 2:
                y ^= column
        values.append(y)
    return values


def good_circle(matrix_values, cycle):
    return (len(cycle) == 16 and set(cycle) == V and
            {matrix_values[x] ^ cycle[(j+1) % 16] for j, x in enumerate(cycle)} == V)


def main():
    if not __debug__:
        raise SystemExit('Run without -O: this verifier uses Python assertions.')
    reps = json.loads((HERE/'representatives.json').read_text())
    certs = json.loads((HERE/'conjugacy_certificates.json').read_text())
    assert len(certs) == 65536
    assert len(reps) == 34
    assert [r['index'] for r in reps] == list(range(34))
    assert len({r['matrix'] for r in reps}) == 34
    matrices = [image(m) for m in range(65536)]
    identity_cases = []
    invertible = 0
    checked_circles = 0
    counts = Counter()
    for record in reps:
        m = record['matrix']
        assert 0 <= m < 65536
        if m == I:
            assert record['cycle'] is None
        else:
            assert good_circle(matrices[m], record['cycle']), ('representative', m)
    for m, cert in enumerate(certs):
        assert len(cert) == 3
        index, b, q = cert
        assert 0 <= index < 34 and 0 <= b < 65536 and 0 <= q < 65536
        r = reps[index]['matrix']
        M, B, Q, R = matrices[m], matrices[b], matrices[q], matrices[r]
        assert all(B[Q[x]] == x and Q[B[x]] == x for x in range(16)), ('inverse', m)
        assert all(M[B[x]] == B[R[x]] for x in range(16)), ('conjugacy', m)
        counts[index] += 1
        invertible += len(set(M)) == 16
        if r == I:
            assert m == I
            identity_cases.append(m)
        else:
            transported = [B[x] for x in reps[index]['cycle']]
            assert good_circle(M, transported), ('transported circle', m)
            checked_circles += 1
    assert identity_cases == [I]
    assert checked_circles == 65535
    assert invertible == 20160
    assert all(counts[r['index']] == r['orbit_size'] for r in reps)
    print('All matrices covered: 65536')
    print('Invertible matrices: 20160')
    print('Singular matrices: 45376')
    print('Representative matrices: 34')
    print('Representative circles verified: 33')
    print('Conjugacy and inverse certificates verified on all sixteen vectors: 65536')
    print('Transported circles directly verified: 65535')
    print('Unique excluded linear map: identity (matrix code33825 =0x8421)')
    print('All sixteen output translations preserve each verified label permutation.')
    for path in (HERE/'representatives.json', HERE/'conjugacy_certificates.json'):
        print(f'SHA256 {path.name}: {hashlib.sha256(path.read_bytes()).hexdigest()}')
    print('Status: PASS')


if __name__ == '__main__':
    main()
