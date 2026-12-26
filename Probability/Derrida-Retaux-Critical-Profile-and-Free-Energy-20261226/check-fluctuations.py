"""Exact enclosures using marked count convolutions, Python 3.10+."""
from collections import defaultdict
from fractions import Fraction as Q
from math import isqrt

# x is measured in half units. Each entry represents three numerators
# for E[1, Z, Z^2 ; twice the resource equals x].
def product(left, right):
    ans = defaultdict(lambda: [0, 0, 0])
    for x, (a, b, c) in left.items():
        for y, (d, e, f) in right.items():
            row = ans[x+y]
            row[0] += a*d
            row[1] += b*d + a*e
            row[2] += c*d + 2*b*e + a*f
    return ans


def step(data, den, weights):
    out = defaultdict(lambda: [0, 0, 0])
    terms = {0: (1, 0, 0)}
    r = len(weights)-1
    for degree, mult in enumerate(weights):
        if degree:
            terms = product(terms, data)
        if mult:
            factor = mult * den**(r-degree)
            for y, nums in terms.items():
                row = out[max(0, y-2)]
                for j in range(3):
                    row[j] += factor*nums[j]
    return out, sum(weights)*den**r


def sqrt_upper(x):
    assert x >= 0
    scale = 10**14
    return Q(isqrt((x.numerator*scale**2)//x.denominator)+1, scale)


def bounds(lo, hi):
    power = 10**9
    return (lo*power).__floor__(), (hi*power).__ceil__()


def run(weights, active, p, n):
    D = [Q(x, sum(weights)) for x in weights]
    assert sum(i*a for i, a in enumerate(D)) == 2
    var = sum((i-2)**2*a for i, a in enumerate(D))
    b = p.denominator
    data = {0: (b-p.numerator,)*3, active: (p.numerator,)*3}
    for j in range(n+1):
        size = 2**j
        assert sum(t[0] for t in data.values()) == b
        assert sum(t[1] for t in data.values()) == b*size
        second = size**2 + var*size*(size-1)/2
        assert sum(t[2] for t in data.values()) == b*second
        if j != n:
            data, b = step(data, b, weights)

    F = Q(sum(x*a for x, (a, _, _) in data.items()), 2*b*size)
    EX2 = Q(sum(x*x*a for x, (a, _, _) in data.items()), 4*b)
    EXZ = Q(sum(x*z for x, (_, z, _) in data.items()), 2*b)
    estimate = (EX2 - 2*F*EXZ + F*F*second) / size
    positive = sqrt_upper(estimate)
    err = ((sqrt_upper(var)+Q(1, 2))*(sqrt_upper(Q(2))+1)
           + sqrt_upper(var/2)) * sqrt_upper(Q(1, size))
    lower = max(Q(0), positive-Q(1, 10**14)-err)
    fre = bounds(max(Q(0), F-Q(1, size)), F)
    vib = bounds(lower**2, (positive+err)**2)
    print(f"D weights {weights}  active {Q(active,2)}  p {p}  n {n}")
    print(f"  F in {fre} * 10^(-9)   v in {vib} * 10^(-9)")
    return fre, vib


if __name__ == "__main__":
    for dist in ([0, 0, 1], [0, 1, 0, 1], [1, 0, 0, 2]):
        run(dist, 5, Q(3, 4), 5)
    run([0, 0, 1], 4, Q(1, 2), 9)
    run([0, 0, 1], 4, Q(1, 4), 9)
