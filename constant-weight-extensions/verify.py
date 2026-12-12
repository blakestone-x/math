"""Check the signed-pattern certificates by direct pair counts. Python 3.10+."""
from collections import defaultdict
from fractions import Fraction
from itertools import product
from math import comb, factorial, gcd, lcm, perm, prod


def check(ok, message):
    if not ok:
        raise ValueError(message)


def pattern_table(N, w, row):
    """List h on every marked bit string, including those with h=0."""
    a, b, blocks, alpha, beta, q, multiplier = row
    check(a >= 0 and b >= 0 and multiplier > 0, "invalid row")
    t = a + b + sum(d for d, _ in blocks)
    check(0 < t < N, "invalid number of marks")
    values = []
    for u in range(1 << t):
        h = int(u % (1 << (a + b)) == (1 << a) - 1)
        offset = a + b
        for d, c in blocks:
            check(d >= 2 and 0 <= 2*c <= d, "invalid block")
            mask = (1 << d) - 1
            label = (u >> offset) & mask
            low = (1 << c) - 1
            if label == low:
                h *= (-1)**(d - 1)
            elif label != (mask ^ low):
                h = 0
            offset += d
        values.append(h)
    # Every surviving word has unused weight congruent to k modulo g.
    weights = [w - u.bit_count() for u, h in enumerate(values) if h]
    k = weights[0]
    g = gcd(*(x - k for x in weights))
    return N - t, values, k, g


def lattice_minimum(n, k, g, M, row):
    """Minimum lower bound on n^2 q for all admissible Z and j."""
    _, _, _, alpha, beta, (A, B, C, D, E, F, G), _ = row
    check(G >= 0 and F >= 0, "invalid quadratic")
    check(F or (C == E == 0), "unbounded linear term")
    if A == B == C == E == F == G == 0 and D >= 0 and abs(alpha) <= M:
        return 0
    best = None
    step = lcm(n, g)
    for Z in range(-M, M + 1):
        z = Z - alpha
        constant = n*n*(A + B*z + D*z*z)
        slope = n*(C + E*z)
        j0 = k*Z - n*beta
        for j in (range(j0, j0 + step, g) if g else [j0]):
            r = j % n
            value = constant + G*r*(n-r)
            if F:
                # For g=0, step=0 and j is fixed.
                if step:
                    j += step*((-slope - 2*F*j) // (2*F*step))
                value += min(j*(slope + F*j), (j+step)*(slope + F*(j+step)))
            if best is None or value < best:
                best = value
    return best


def pair_averages(N, w, overlaps, M, row, n, h):
    """Fix the marked coordinates. Complete BOTH words on the other n bits."""
    _, _, _, alpha, beta, (A, B, C, D, E, F, G), _ = row
    # For each pair of marked strings, accumulate n^2 times the pair
    # polynomial. Its dependence on the final overlap s is affine.
    groups = defaultdict(lambda: [0, 0, 0])
    entries = [(u, w-u.bit_count(), M*f-alpha, M*f*(w-u.bit_count())-n*beta, M*f)
               for u, f in enumerate(h)]
    for u, x, zu, tu, hu in entries:
        for v, y, zv, tv, hv in entries:
            e = (u & v).bit_count()
            terms = groups[x, y, e]
            terms[0] += 1
            terms[1] += (n*n*(A + B*zu + D*zu*zv) + n*(C*tu + E*zu*tv)
                         + F*tu*tv - G*hu*hv*(n*e + x*y))
            terms[2] += G*hu*hv*n

    factorials = [factorial(i) for i in range(n+1)]
    results = {}
    for s in overlaps:
        total = count = 0
        for (x, y, e), (multiplicity, intercept, slope) in groups.items():
            p = s-e
            i, j, k, l = p, x-p, y-p, n-x-y+p
            if min(i, j, k, l) < 0:
                continue
            ways = factorials[n] // (factorials[i]*factorials[j]*factorials[k]*factorials[l])
            total += ways*(intercept + slope*s)
            count += ways*multiplicity
        check(count == comb(N, w)*comb(w, s)*comb(N-w, w-s), "wrong pair count")
        results[s] = Fraction(total, count*n*n)
    return results


def check_by_sampling(N, w, M, row, averages):
    """Reverse the census. Fix a pair and sample ordered marks without replacement."""
    a, b, blocks, alpha, beta, (A, B, C, D, E, F, G), _ = row
    n = N - a - b - sum(d for d, c in blocks)
    denominator = perm(N, N-n)
    # Terms involving at most one sign use the marginal law for a single word.
    m0 = m1 = Fraction(0)
    for labels in product((0, 1), repeat=len(blocks)):
        ones = a + sum(d-c if label else c for (d, c), label in zip(blocks, labels))
        sign = (-1)**sum(d-1 for (d, c), label in zip(blocks, labels) if not label)
        ways = perm(w, ones)*perm(N-w, N-n-ones)
        m0 += Fraction(M*sign*ways, denominator)
        m1 += Fraction(M*sign*ways*(w-ones), denominator*n)
    linear = (A + B*(m0-alpha) + C*(m1-beta) + D*alpha*(alpha-2*m0)
              + E*(alpha*beta-alpha*m1-beta*m0) + F*beta*(beta-2*m1))
    for s, target in averages.items():
        classes = (s, w-s, w-s, N-2*w+s)  # 11, 10, 01, 00
        total = 0
        for labels in product(range(4), repeat=len(blocks)):
            used = [a, 0, 0, b]
            sign = 1
            for (d, c), label in zip(blocks, labels):
                used[label] += d-c
                used[3-label] += c
                if label in (1, 2):
                    sign *= (-1)**(d-1)
            ways = prod(perm(m, r) for m, r in zip(classes, used))
            x = w - used[0] - used[1]
            y = w - used[0] - used[2]
            total += sign*ways*(n*n*D + n*E*y + F*x*y + G*(n*(s-used[0])-x*y))
        other = linear + Fraction(M*M*total, denominator*n*n)
        check(other == target, f"sampling and completion counts disagree at {s}")


def verify(key, rows):
    N, d, w, old, M = key
    check(0 < d <= 2*w <= N and d % 2 == 0 and 2 <= M <= old, "bad parameters")
    H = [Fraction(0) for _ in range(w - d//2 + 1)]
    for row in rows:
        n, h, k, g = pattern_table(N, w, row)
        lower = lattice_minimum(n, k, g, M, row)
        check(lower >= 0, f"lattice failure {key} {row} {lower}")
        P = pair_averages(N, w, [*range(len(H)), w], M, row, n, h)
        check_by_sampling(N, w, M, row, P)
        for s in range(len(H)):
            H[s] += row[-1]*(P[w] + (M-1)*P[s])/M
    check(max(H) < 0, f"nonnegative pair coefficient {key} {max(H)}")
    if (N, d, w, M) == (32, 14, 16, 295):
        for s, value in enumerate(H):
            example = (-3762242743944 + 1373514605925*s
                       - 378213597699*comb(s, 2) + 59717816361*comb(s, 3))
            check(50344*value == example, "worked example mismatch")
    return H


def main():
    from certificates import CERTIFICATES, NEIGHBORS, REFERENCE

    print("Earlier length-32 certificates, direct pair census")
    for key, rows in NEIGHBORS.items():
        H = verify(key, rows)
        w = key[2]
        check([str(x) for x in H] == REFERENCE[w], "old coefficients disagree")
        print(f"w={w}: {len(rows)} rows, all {len(H)} coefficients agree, max={max(H)}")

    print("\n N  d  w | table | direct | rows | overlaps | maximizing s | largest H(s)")
    proofs = {}
    total_rows = total_overlaps = evaluations = 0
    for key, rows in CERTIFICATES.items():
        N, d, w, old, M = key
        H = verify(key, rows)
        check((N, d, w) not in proofs, "duplicate parameters")
        proofs[N, d, w] = M-1
        total_rows += len(rows)
        total_overlaps += len(H)
        evaluations += len(rows)*(1+len(H))
        print(f"{N:2} {d:2} {w:2} | {old:5} | {M-1:6} | {len(rows):4} | {len(H):8}"
              f" | {H.index(max(H)):12} | {max(H)}")
    print(f"\n{len(proofs)} direct bounds, {total_rows} rows, {total_overlaps} "
          f"strictly negative coefficients, {evaluations} row/overlap counts including diagonals.")
    print("Further reductions by shortening on a 1:")
    for N, d, w in sorted(proofs):
        parent = (N-1, d, w-1)
        if parent in proofs:
            new = N*proofs[parent]//w
            if new < proofs[N, d, w]:
                print(f"A({N},{d},{w}) <= floor({N} * {proofs[parent]} / {w}) = {new}")
                proofs[N, d, w] = new
    old_evaluations = sum(len(rows)*(2+w-d//2) for (_, d, w, _, _), rows in NEIGHBORS.items())
    print(f"Both counting methods agree on {evaluations + old_evaluations} averages including the audit.")
    print("All checks passed.")


if __name__ == "__main__":
    main()
