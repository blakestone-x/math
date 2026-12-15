"""Separate mask traversal via all raw products and sorted 4-vertex diagonals."""
from itertools import combinations, product
from hashlib import sha256
import sys

if not __debug__:
    raise RuntimeError("Enable assertions.")


def pair(a, b):
    return tuple(sorted((a, b)))


def generate(state):
    for om in product(range(5), repeat=4):
        u = sum(om)
        if not 1 <= u <= 4:
            continue
        p = 6
        groups = []
        for count in om:
            groups.append(list(range(p, p+count)))
            p += count
        hull = [0]+groups[0]+[2]+groups[2]+[4, 1]+groups[1]+[3]+groups[3]+[5]
        index = {v: j for j, v in enumerate(hull)}
        D = {(j, j+1) for j in range(5)}
        D |= {(j+1, w) for j in range(4) for w in groups[j]}
        corners = []
        for j in range(3):
            left = groups[j][-1] if groups[j] else j
            right = groups[j+1][0] if groups[j+1] else j+3
            corners.append(pair(left, right))
        marks = corners+[(0, 4), (1, 5)]
        seats = [(0, 2), (1, 3), (2, 4), (3, 5), (0, 5), (1, 4)]
        for e in range(32):
            E = {c for j, c in enumerate(marks) if e >> j & 1}
            if len(E) < 1+u:
                continue
            possible = set()
            for X in combinations(range(p), 2):
                if X in D or X in E:
                    continue
                for Y in D:
                    if len(set(X+Y)) != 4:
                        continue
                    a, b, c, d = sorted(X+Y, key=index.get)
                    diagonals = {pair(a, c), pair(b, d)}
                    # Symmetric crossing check: either tested pair can
                    # occupy the first diagonal in the four-vertex order.
                    if X in diagonals or Y in diagonals:
                        assert X in diagonals and Y in diagonals
                        continue
                    if not diagonals <= D | E or not diagonals & D:
                        break
                else:
                    possible.add(X)
            for j in range(64):
                maxpins = len(E) + j.bit_count() - 7 - u
                if maxpins < 0:
                    continue
                flagged = {v for k, ends in enumerate(seats)
                           if j >> k & 1 for v in ends}
                for i in range(maxpins+1):
                    state[0] += 1
                    if not i and not (om[0] or om[3] or max(om) >= 2):
                        continue
                    state[1] += 1
                    shift = any((j >> r & 1) and
                                (om[r] or any(r+1 in z for z in E))
                                for r in range(4))
                    assert shift
                    dps = possible.copy()
                    b = (j & 15).bit_count()
                    if (e & 24 == 24 and b >= 3) or b == 4:
                        if e & 24 not in (0, 24):
                            continue
                        clean = [k for k in range(3) if om[k] == om[k+1] == 0]
                        if any(e >> k & 1 for k in clean):
                            continue
                        dps -= {(1, 3), (2, 4)}
                    state[2] += 1
                    mxpin = 8-len(flagged)
                    if j & 48 == 48:
                        nd = 1
                    elif j & 16:
                        nd = 3+i
                    else:
                        nd = 12-j.bit_count()+i-(4-(j & 6).bit_count())
                        if j & 32:
                            nd -= (j & 9).bit_count()
                    naive = 2*p+len(dps)+i*mxpin+nd
                    debit = sum(count for k, count in enumerate(om) if j >> k & 1)
                    yield om, e, j, i, naive-debit, sorted(dps), mxpin, nd


if __name__ == "__main__":
    counts = [0, 0, 0]
    rows = sorted(generate(counts))
    assert max(row[4] for row in rows) == 25
    body = ''.join(str(row)+'\n' for row in rows)
    if sys.argv[1:] == ['--rows']:
        print(body, end='')
    else:
        assert len(sys.argv) == 1
        print('raw / sibling-compatible / turn-compatible:', *counts)
        print('canonical rows SHA-256:', sha256(body.encode()).hexdigest())
        print('omissions active-mask role-mask pins naive debit corrected active-candidates')
        failures = 0
        for om, e, j, i, bound, pairs, _, _ in rows:
            debit = sum(om[k] for k in range(4) if (j >> k) & 1)
            if bound+debit > 25:
                print(om, e, j, i, bound+debit, debit, bound, pairs)
                failures += 1
        assert failures == 33
        print('naive above 25:', failures, 'corrected above 25: 0')
