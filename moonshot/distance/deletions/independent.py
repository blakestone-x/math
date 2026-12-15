"""Independent exact audit of the 7/10 binary renewal certificate.

Python 3.10+ standard library. Run from any directory. No inputs or imports
from the author's code. All 2**18 prefixes are used, with no symmetry quotient.
"""
from fractions import Fraction as Q
from math import factorial

N, M = 18, 10
J = N + M
T, z = Q(7, 10), Q(4, 3)
scale = [10**m * factorial(m) for m in range(J + 1)]


def check(test, name):
    if not test:
        raise ArithmeticError(name)


# Compute probability differences and rescale by a ratio of factorials.
survival = [T**k / factorial(k) for k in range(J + 1)]
h = [None] + [survival[k - 1] - survival[k] for k in range(1, J + 1)]
weights = []
for m in range(J + 1):
    row = [scale[m] * h[m - i] / scale[i] for i in range(m)]
    check(all(c.denominator == 1 for c in row), 'integrality')
    weights.append([int(c) for c in row])


def sigma(x, length):
    # x encoded most significant bit first, including leading zeros.
    end = x & 1
    if end != x >> (length - 1):
        return 0
    count = x.bit_count()
    if end:
        count = length - count
    return -1 if count % 2 else 1


def renewal():
    # Condition on FIRST block, using a table of all shorter suffixes.
    G = [[1]]
    for m in range(1, N + 1):
        row = weights[m]
        values = []
        for x in range(1 << m):
            acc = 0
            for i in range(m):
                sign = sigma(x >> i, m - i)
                if sign:
                    acc += row[i] * sign * G[i][x % (1 << i)]
            values.append(acc)
        check(max(map(abs, values)) <= scale[m], 'renewal norm')
        G.append(values)
    return G


def deletion_audit(G, limit=12):
    # Verify against the original distinct-deletion operator, without using
    # the sign or the renewal formula. Also check D f_T = 1 - G_T exactly.
    power, integrals = [(1,)], [T]
    for m in range(1, limit + 1):
        new_power, new_integrals = [], []
        for x in range(1 << m):
            w = format(x, '0%db' % m)
            children = {int((w[:k] + w[k+1:]) or '0', 2) for k in range(m)}
            d = (1,) + tuple(map(sum, zip(*(power[y] for y in children))))
            val = sum(c * (-T)**k / factorial(k) for k, c in enumerate(d))
            check(val * scale[m] == G[m][x], 'deletion values')
            check(sum(integrals[y] for y in children) + val == 1, 'signed identity')
            new_power.append(d)
            new_integrals.append(sum(T * c * (-T)**k / factorial(k + 1)
                                     for k, c in enumerate(d)))
        power, integrals = new_power, new_integrals
    print('Distinct-deletion and integration checks through length', limit, 'PASS')


def crossing(G):
    sums = [0] * (J + 1)
    for x in range(1 << N):
        pref = [G[i][x >> (N - i)] for i in range(N)]
        # At j=N the endpoint is already known. Check the last-block formula
        # against the first-block recurrence for every prefix.
        at_N = sum(weights[N][i] * pref[i] * sigma(x % (1 << (N - i)), N - i)
                   for i in range(N))
        check(at_N == G[N][x], 'last-block recursion')
        sums[N] += abs(at_N)

        # For j>N all terms use the same extra letters beyond N. Replacing
        # those letters by copies of the endpoint changes at most a common
        # sign. Compute sigma literally on each suffix with one t appended.
        for t in (0, 1):
            terms = []
            for i in range(N):
                suffix = x % (1 << (N - i))
                value = pref[i] * sigma(2 * suffix + t, N - i + 1)
                if value:
                    terms.append((i, value))
            for j in range(N + 1, J + 1):
                row = weights[j]
                sums[j] += abs(sum(row[i] * v for i, v in terms))
    return sums


def report(sums):
    finite = Q()
    print('j, integer sum scaled to denominator 2^N, weighted contribution')
    for j in range(N, J + 1):
        raw = sums[j]
        count = 1 << (N + int(j > N))
        contribution = Q(raw, count * scale[j]) * z**j
        finite += contribution
        normalized = Q(raw << N, count)
        check(normalized.denominator == 1, 'normalization')
        print(j, normalized, float(contribution))

    # For j>J each individual geometric tail starts at k=J+1-i.
    def remainder(k):
        return z**k * survival[k - 1] / (1 - z * T / k)
    tight = sum(z**i * remainder(J + 1 - i) / 2 for i in range(N))
    paper = remainder(M + 2) * (z**N - 1) / (2 * (z - 1))
    check(0 < tight <= paper, 'tail comparison')
    check(finite < Q(995311, 10**6) and paper < Q(5, 10**6), 'printed bounds')
    for label, amount in [('finite', finite), ('paper tail', paper),
                          ('sum', finite+paper), ('separate tails', tight)]:
        print(label, '=', amount, ' <= ', -(-amount * 10**12 // 1), '/ 10^12')
    check(finite + paper < 1, 'contraction')
    print('PASS')


if __name__ == '__main__':
    G = renewal()
    early = [z**m * Q(sum(map(abs, G[m])), scale[m] * 2**m) for m in range(N)]
    check(early[0] == 1 and max(early[1:]) == early[3] == Q(5854, 10125),
          "optional initial norm bound")
    print("Maximum z^m A_m over 1 <= m < 18 =", max(early[1:]), "at m=3")
    deletion_audit(G)
    report(crossing(G))
