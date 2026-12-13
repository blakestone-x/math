"""Independent series checks and deliberately incorrect inputs."""

from hashlib import sha256
from sys import argv
from tempfile import TemporaryDirectory
from pathlib import Path

from flint import fmpz_poly
from evaluate import R, load_cache, vector, seeds, generate
import compare


def residual(v, d, n):
    return sum(a * d[n - k] for k, a in enumerate(v[: n + 1]))


def check(cache):
    Q = load_cache(cache)
    y = compare.algebraic() + compare.elliptic()
    assert y.prec > 1024
    d = [y[i].numerator for i in range(1025)]
    assert all(y[i].denominator == 1 for i in range(1025))
    assert d[0] == 1 and seeds() == d[1:71]
    text = "".join(str(x) + "\n" for x in d).encode()
    print("independent d_0 through d_1024 SHA256", sha256(text).hexdigest())
    e = R * fmpz_poly(d)
    support = []
    for n in range(71):
        if sum(q(n) * e[n - i] for i, q in enumerate(Q[: n + 1])):
            support.append(n)
    assert support == list(range(8, 71))
    print("initial output support 8..70, all 63 coefficients nonzero")
    hits = 0
    for n, en, dn in generate(1024, Q):
        assert en == e[n] and dn == d[n]
        hits += 1
    assert hits == 954
    print("954 consecutive filtered and reconstructed terms agree, N=71..1024")
    for n in [71, 72, 73, 74, 100, 512, 1024]:
        v = vector(n)
        assert v == vector(n, Q) and v[0] and residual(v, d, n) == 0
        print(n, "vector bits", max(a.bit_length() for a in v), "residual 0")

    # Deliberate errors: remove last coefficient, reverse, shift N, alter one value.
    v = vector(100, Q)
    assert residual(v[:-1], d, 100) != 0
    assert residual(v[::-1], d, 100) != 0
    assert residual(vector(101, Q), d, 100) != 0
    v[0] += 1
    assert residual(v, d, 100) != 0
    assert residual(vector(100, Q), d, 100) == 0
    try:
        vector(70, Q)
    except ValueError:
        pass
    else:
        raise AssertionError("N=70 must be rejected")
    with TemporaryDirectory() as folder:
        bad = Path(folder) / "bad.csv"
        bad.write_bytes(Path(cache).read_bytes()[:-1])
        try:
            load_cache(bad)
        except ValueError:
            pass
        else:
            raise AssertionError("Truncated expansion accepted")
    print(
        "Rejected missing lag, reversed lags, shifted N, +1 perturbation, N=70 and truncated cache"
    )
    print("d_100", d[100])
    print("d_1024 modulo 1000000007", int(d[1024]) % 1000000007)


if __name__ == "__main__":
    assert len(argv) == 2
    check(argv[1])
