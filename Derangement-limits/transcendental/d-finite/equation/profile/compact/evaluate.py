"""Calculate d_N or its full span-70 coefficient vector. Use --cache for long runs."""

from argparse import ArgumentParser
from contextlib import redirect_stdout
from functools import lru_cache
from hashlib import sha256
from io import StringIO
from pathlib import Path

from flint import fmpz, fmpz_poly as Poly
from blocks import R, cofactors, system
from expand import primitive, DIGEST

BASE = Path(__file__).resolve().parent


def load_cache(path):
    raw = Path(path).read_bytes()
    if sha256(raw).hexdigest() != DIGEST:
        raise ValueError("Expansion checksum mismatch")
    return [
        Poly([fmpz(v) for v in row.split(",")]) for row in raw.decode().splitlines()
    ]


@lru_cache(maxsize=1)
def prepared():
    with redirect_stdout(StringIO()):
        return system()


@lru_cache(maxsize=1)
def early():
    raw = (BASE / "early.txt").read_text()
    assert (
        sha256(raw.encode()).hexdigest()
        == "84896a3bc39a7ea1904d5d84c730599289bc9114fcd6b7df9f3ca76092d5702c"
    )
    return [[fmpz(v) for v in line.split()] for line in raw.splitlines()]


def filtered(n, Q=None):
    if n < 71:
        raise ValueError("The primitive recurrence starts at N=71")
    if Q is not None:
        return [q(n) for q in Q]
    if n <= 73:
        return early()[n - 71]
    return cofactors(prepared(), n)


def vector(n, Q=None):
    """d_N,...,d_(N-70), greatest common divisor 1, last component positive."""
    v = list(Poly(filtered(n, Q)) * R)
    assert len(v) == 71 and v[0]
    return primitive(v[::-1])[::-1]


def seeds():
    raw = (BASE / "seeds.txt").read_text()
    assert (
        sha256(raw.encode()).hexdigest()
        == "2b445f3b6cb6c990fadaff132a708913a85590da7353178d441037be7da55b0c"
    )
    return list(map(fmpz, raw.split()))


def generate(last, Q=None):
    """Starting with d_1,...,d_70, yield (N,e_N,d_N) for 71 <= N <= last."""
    r = list(R)
    d = seeds()[::-1]
    e = [sum(a * b for a, b in zip(r, d[j:])) for j in range(27)]
    d = d[:43]
    for n in range(71, last + 1):
        q = filtered(n, Q)
        assert len(q) == 28 and q[0]
        en, rem = divmod(-sum(a * b for a, b in zip(q[1:], e)), q[0])
        assert not rem
        dn, rem = divmod(en - sum(a * b for a, b in zip(r[1:], d)), r[0])
        assert not rem
        e = [en] + e[:-1]
        d = [dn] + d[:-1]
        yield n, en, dn


def main():
    parser = ArgumentParser(description=__doc__)
    group = parser.add_mutually_exclusive_group(required=True)
    group.add_argument(
        "--at", type=int, help="integer coefficient vector for d_N through d_(N-70)"
    )
    group.add_argument("--term", type=int, help="compute d_N by forward iteration")
    parser.add_argument("--cache", type=Path, help="CSV from expand.py --export")
    args = parser.parse_args()
    Q = load_cache(args.cache) if args.cache else None
    if args.at is not None:
        if args.at < 71:
            parser.error("The recurrence starts at N=71")
        print(",".join(map(str, vector(args.at, Q))))
    elif args.term < 0:
        parser.error("Negative index")
    elif args.term <= 70:
        print(([1] + seeds())[args.term])
    else:
        for _, _, value in generate(args.term, Q):
            pass
        print(value)


if __name__ == "__main__":
    main()
