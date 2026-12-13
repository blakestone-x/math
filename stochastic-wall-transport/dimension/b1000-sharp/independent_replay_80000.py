"""Independent monomial-bubble replay for the nine-shell 1/80000 reserve."""
from fractions import Fraction as Q
from hashlib import sha256
from math import isqrt
from pathlib import Path
import json

HERE = Path(__file__).resolve().parent
import replay

EXPECTED_SHA = "746c5b8144213e0084fd25557b59c626cb0e2916b58e7f06badac81ed09ecf28"
SUPPORT = [32, 34, 485, 3601, 3866, 21640, 100570, 530180, 3898161]


def sum2(n):
    x, p = n, 2
    while p*p <= x:
        exponent = 0
        while x % p == 0:
            x //= p
            exponent += 1
        if p % 4 == 3 and exponent % 2:
            return False
        p = 3 if p == 2 else p+2
    return x % 4 != 3


def representation(n):
    for x in range(isqrt(n)+1):
        y = isqrt(n-x*x)
        if x*x+y*y == n:
            return x, y
    return None


def main():
    source = HERE / "B1000D3.json"
    assert sha256(source.read_bytes()).hexdigest() == EXPECTED_SHA
    assert json.loads(source.read_text())["ks"] == SUPPORT
    data = replay.prepare("B1000D3")
    forms, I, J, nominal, scale, sup, lower = data
    assert lower is None and scale == 10**18 and len(forms) == 31
    lam = nominal*(1+Q(1, 80000))
    upper = (J+500000*lam)/I**2
    cutoff = int(sup*sup/lam)
    assert representation(3601) == (1, 60)
    assert replay.check(data, 3601, lam)

    calls = leaves = 0
    bad = []
    allowed = []

    def trial(m, span=0):
        nonlocal calls
        calls += 1
        if calls % 250 == 0:
            print("progress", calls, m, span, flush=True)
        return replay.check(data, m, lam, span)

    def endpoint(lo, hi, step):
        n = lo if step > 0 else hi
        while lo <= n <= hi:
            if sum2(n):
                return n
            n += step
        return None

    def block(lo, hi):
        nonlocal leaves
        a = endpoint(lo, hi, 1)
        if a is None:
            return
        c = endpoint(a, hi, -1)
        if a == c or hi-lo < 4:
            for m in range(a, c+1):
                if sum2(m):
                    leaves += 1
                    rep = representation(m)
                    assert rep is not None
                    allowed.append((m, rep))
                    if not trial(m):
                        bad.append(m)
            return
        span = c-a
        if span <= 2*a and trial(a, span) and trial(c, span):
            return
        mid = (a+c)//2
        block(lo, mid)
        block(mid+1, hi)

    block(1, cutoff)
    assert not bad
    lower4 = Q(5000000000000000000000000, 18400822603157160215809)
    gap = lower4-upper
    assert upper < Q(271724, 1000)
    assert gap > Q(3019, 10**6)
    print("witness sha256", EXPECTED_SHA)
    print("support", SUPPORT)
    print("shell 3601", representation(3601), "direct form", True)
    print("lambda", lam.numerator, lam.denominator)
    print("upper", upper.numerator, upper.denominator)
    print("N4 lower", lower4.numerator, lower4.denominator)
    print("gap", gap.numerator, gap.denominator)
    print("triangle tail cutoff", cutoff)
    print("calls", calls, "leaves", leaves, "allowed", allowed, "bad", bad)
    print("INDEPENDENT 1/80000 REPLAY PASSED")


if __name__ == "__main__":
    main()
