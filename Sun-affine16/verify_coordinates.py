#!/usr/bin/env python3
"""Second certificate check, using coordinate tuples and arithmetic modulo two.

The matrix action is a four-by-four dot product, independently of the
generator's packed-matrix multiplication and the first checker's xor tables.
Every nonidentity matrix is checked against its own transported circle.
Checks are explicit exceptions and remain active with Python's -O option.
"""
from pathlib import Path
import hashlib
import json
import re


HERE = Path(__file__).resolve().parent
VECTORS = tuple(tuple((x // 2**j) % 2 for j in range(4)) for x in range(16))
UNIVERSE = set(VECTORS)


def require(condition, detail):
    if not condition:
        raise ValueError(detail)


def rows(code):
    return tuple(tuple((code // 2**(4*j+i)) % 2 for j in range(4))
                 for i in range(4))


def act(matrix, vector):
    return tuple((r[0]*vector[0] + r[1]*vector[1] +
                  r[2]*vector[2] + r[3]*vector[3]) % 2 for r in matrix)


def add(x, y):
    return tuple((a+b) % 2 for a, b in zip(x, y))


def multiply(left, right):
    return tuple(tuple(sum(left[i][k] * right[k][j] for k in range(4)) % 2
                       for j in range(4)) for i in range(4))


def rank(matrix):
    work = [list(row) for row in matrix]
    count = 0
    for column in range(4):
        pivot = next((i for i in range(count, 4) if work[i][column]), None)
        if pivot is None:
            continue
        work[count], work[pivot] = work[pivot], work[count]
        for i in range(count+1, 4):
            if work[i][column]:
                work[i] = [(x+y) % 2 for x, y in zip(work[i], work[count])]
        count += 1
    return count


def conjugacy_invariant(matrix):
    identity = tuple(tuple(int(i == j) for j in range(4)) for i in range(4))
    powers = [identity]
    for _ in range(4):
        powers.append(multiply(powers[-1], matrix))
    # Every monic binary polynomial of degrees one through four.
    # Similar matrices have the same rank for each evaluated polynomial.
    result = []
    for polynomial in range(2, 32):
        evaluated = tuple(tuple(sum(powers[k][i][j]
                                    for k in range(5)
                                    if (polynomial // 2**k) % 2) % 2
                                for j in range(4)) for i in range(4))
        result.append(rank(evaluated))
    return tuple(result)


def main():
    representatives = json.loads((HERE / 'representatives.json').read_text())
    certificates = json.loads((HERE / 'conjugacy_certificates.json').read_text())
    require(len(certificates) == 2**16, 'Matrix coverage length')
    invariants = [conjugacy_invariant(rows(r['matrix'])) for r in representatives]
    require(len(invariants) == 34 and len(set(invariants)) == 34,
            'Representatives must be pairwise nonsimilar')
    checked = 0
    for m in range(2**16):
        if m == 33825:
            continue
        index, basis_code, inverse_code = certificates[m]
        require(0 <= index < len(representatives), ('Representative index', m))
        cycle = representatives[index]['cycle']
        require(cycle is not None and len(cycle) == 16, ('Cycle length', m))
        require(all(isinstance(x, int) and 0 <= x < 16 for x in cycle),
                ('Vector codes', m))
        require(0 <= basis_code < 2**16, ('Basis code', m))
        basis = rows(basis_code)
        ordering = [act(basis, VECTORS[x]) for x in cycle]
        require(set(ordering) == UNIVERSE, ('Ordering', m))
        matrix = rows(m)
        labels = [add(act(matrix, ordering[i]), ordering[(i+1) % 16])
                  for i in range(16)]
        require(set(labels) == UNIVERSE, ('Labels', m))
        checked += 1
    require(checked == 65535, 'Circle count')
    identity = rows(33825)
    require(all(act(identity, v) == v for v in VECTORS), 'Identity encoding')
    for c in VECTORS:
        require({add(v, c) for v in VECTORS} == UNIVERSE,
                ('Output translation is a bijection', c))
        require(all((add(add(x, c), y) == c) == (x == y)
                    for x in VECTORS for y in VECTORS),
                ('Identity obstruction', c))
    frobenius = json.loads((HERE/'frobenius_witnesses.json').read_text())
    lean_source = (HERE/'BinaryFrobeniusSmall.lean').read_text()
    orders = []
    for entry in frobenius:
        d = entry['d']
        if d not in (5, 6):
            continue
        q = 2**d
        vectors = [tuple((x // 2**j) % 2 for j in range(d)) for x in range(q)]
        cycle = entry['cycle']
        require(len(cycle) == q and set(cycle) == set(range(q)),
                ('Frobenius circle', q))
        labels = []
        for i, x in enumerate(cycle):
            rotated = vectors[x][-1:] + vectors[x][:-1]
            label = add(rotated, vectors[cycle[(i+1) % q]])
            labels.append(sum(bit * 2**j for j, bit in enumerate(label)))
        require(labels == entry['labels'] and set(labels) == set(range(q)),
                ('Frobenius labels', q))
        match = re.search(r'def circle'+str(q)+r'\b.*?cycleOfCode\s+'
                          +str(d)+r'\s+(\d+)', lean_source, re.S)
        require(match is not None, ('Frobenius Lean witness', q))
        packed = int(match.group(1))
        require([packed // q**i % q for i in range(q)] == cycle,
                ('Frobenius packed witness', q))
        orders.append(q)
    require(sorted(orders) == [32, 64], 'Both additional field orders covered')
    print('Independent coordinate-matrix checker')
    print('Pairwise distinct conjugacy invariants for all 34 representatives: PASS')
    print('Nonidentity matrices with directly checked circles: 65535')
    print('Exceptional identity: its labels omit c for every distinct-adjacent cycle')
    print('Output-translation bijections checked: 16')
    print('Affines covered: 1048576; admitted: 1048560; excluded: 16')
    print('Additional coordinate Frobenius circles and literal Lean witnesses: 32, 64 PASS')
    for name in ('representatives.json', 'conjugacy_certificates.json',
                 'frobenius_witnesses.json', 'BinaryFrobeniusSmall.lean'):
        print('SHA256', name, hashlib.sha256((HERE / name).read_bytes()).hexdigest())
    print('Status: PASS')


if __name__ == '__main__':
    main()
