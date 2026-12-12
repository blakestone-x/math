"""Independent finite tests for signed Franel rows. Python 3.9+, no dependencies."""
from collections import Counter
from itertools import combinations
from math import comb


def require(cond, context):
    if not cond:
        raise ArithmeticError(context)


def order(p, x):
    if x == 0:
        return float("inf")
    a = 0
    while x % p == 0:
        x //= p
        a += 1
    return a


def row(p, q):
    n = p**q - 1
    return [(-1)**k * comb(n, k) for k in range(n+1)]


def power_sum(xs, z, mod):
    return sum(pow(x, z, mod) for x in xs) % mod


def coefficients(xs, p, prec):
    # Reconstruct ordinary power-series coefficients directly from a row.
    # Terms i >= 2*prec-1 have i-v_p(i!) >= (i+1)/2 >= prec.
    modulus = p**prec
    ans = [len(xs)] + [0]*(2*prec-2)
    basis = [1]
    fact = 1
    require(all((x-1) % p == 0 for x in xs), p)
    for i in range(1, len(ans)):
        basis = [a-(i-1)*b for a, b in zip([0]+basis, basis+[0])]
        fact *= i
        k = i - order(p, fact)
        if k >= prec:
            continue
        reduced = p**(prec-k)
        unit = fact // p**(i-k)
        moment = sum(pow((x-1)//p, i, reduced) for x in xs)
        weight = p**k * (moment*pow(unit, -1, reduced) % reduced)
        for j, a in enumerate(basis):
            ans[j] = (ans[j]+weight*a) % modulus
    return ans


def main_checks():
    rows = pairs = values = 0
    for p, depth in [(3, 6), (5, 4), (7, 3), (11, 3), (13, 3),
                     (17, 2), (19, 2), (23, 2), (29, 2), (31, 2)]:
        prec = 2*depth
        coeff = {}
        sums = {}
        # The extra digits cover exponents extremely close to 0 or 1.
        mod = p**(prec+33)
        exponents = [0, 1, 2, 3, 4, 6, 10, 20]
        exponents += [p**k+j for k in (1, 2, 7, 31) for j in (0, 1)]
        for q in range(1, depth+1):
            xs = row(p, q)
            coeff[q] = coefficients(xs, p, prec)
            for i, a in enumerate(coeff[q]):
                target = int(i == 0)-int(i == 1)
                require((a-p**q*target) % p**(q+1) == 0, (p, q, i))
            sums[q] = {z: power_sum(xs, z, mod) for z in sorted(set(exponents))}
            for z, a in sums[q].items():
                require(order(p, a) == q+order(p, z-1), (p, q, z))
            rows += 1
        for s, q in combinations(range(1, depth+1), 2):
            scale = p**(q-s)
            for i, (x, y) in enumerate(zip(coeff[q], coeff[s])):
                target = int(i == 2)-int(i == 1)
                delta = x-scale*y-p**(q+s)*target
                require(delta % p**(q+s+1) == 0, (p, q, s, i))
            pairs += 1
            for z, x in sums[q].items():
                d = (x-scale*sums[s][z]) % mod
                require(order(p, d) == q+s+order(p, z*(z-1)), (p, q, s, z))
                values += 1
    print('Coefficient checks:', rows, 'rows and', pairs, 'row pairs across 10 primes')
    print('Direct inter-row valuation checks:', values)


def fibers(p, q, s, n):
    # Independent of the polynomial routine. Keep n guard digits so that
    # every divided difference, even on the diagonal, is known mod p**n.
    m = p**n
    xs, ys = row(p, q), row(p, s)
    denom = p**(q+s)
    mod = denom*m*m

    def R(z):
        d = (power_sum(xs, z, mod) - p**(q-s)*power_sum(ys, z, mod)) % mod
        require(d % denom == 0, ('normalization', z))
        return d // denom

    val = [R(z) for z in range(2*m)]

    def divided(z, w):
        if z == w:
            w += m  # f(z+m)-f(z) = m*f'(z) mod m**2
        h = p**order(p, z-w)
        d = val[z]-val[w]
        require(d % h == 0, ('division', z, w))
        return (d//h)*pow((z-w)//h, -1, m) % m

    phi = []
    for z in range(m):
        candidates = [w for w in range(m) if not divided(z, w)]
        require(len(candidates) == 1, (z, candidates))
        phi.append(candidates[0])
    fixed = [z for z in range(m) if phi[z] == z]
    require(len(fixed) == 1 and phi[0] == 1, (p, fixed))
    c = fixed[0]
    require(Counter((x-val[c]) % m for x in val[:m]) ==
            Counter(x*x % m for x in range(m)), ('fibers', p))
    examples = {}
    for z in range(m):
        require(phi[phi[z]] == z and (z+phi[z]-1) % p == 0, (z, phi[z]))
        for w in range(m):
            actual = order(p, (val[z]-val[w]) % m)
            expected = order(p, z-w)+order(p, w-phi[z])
            require(min(n, actual) == min(n, expected), (z, w, actual, expected))
            if (0 < z < w and z % 2 == w % 2 == 0 and
                    actual == n-1 and order(p, w-phi[z]) >= 2):
                examples.setdefault((z-w) % p == 0, (z, w, phi[z]))
    print(f'p={p}, q={q}, s={s}, mod {m}: c={c}, {m*m} ordered pairs')
    for z, w, companion in examples.values():
        print(f'  z={z}, w={w}, phi(z)={companion} mod {m}, v_p(R(z)-R(w))={n-1}')


if __name__ == '__main__':
    main_checks()
    for test in [(3, 2, 1, 5), (3, 4, 2, 5), (5, 3, 2, 3), (7, 2, 1, 3)]:
        fibers(*test)
    print('All checks passed.')
