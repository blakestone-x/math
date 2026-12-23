"""Small complete enumeration for the parity cut. No Lean dependencies."""
from itertools import product


def sums(A, B, n):
    return {(x + y) % n for x in A for y in B}


def test(w):
    n = 2 * w
    orbits = [{i, n - i} for i in range(1, w + 1)]
    count = full = one_sided = 0
    for flags in product((False, True), repeat=w):
        S = {0}.union(*(a for a, keep in zip(orbits, flags) if keep))
        count += 1
        A = {x for x in range(w) if 2 * x in S}
        B = {x for x in range(w) if 2 * x + 1 in S}
        assert len(A) + len(B) == len(S)
        assert A == {-x % w for x in A}
        assert B == {(-1 - x) % w for x in B}
        T = sums(S, S, n)
        missing = set(range(w)) - sums(A, A, w)
        assert {2 * x for x in missing} == set(range(0, n, 2)) - sums(
            {2 * x for x in A}, {2 * x for x in A}, n
        )
        if len(T) < n:
            continue
        full += 1
        assert len(sums(A, B, w)) == w <= len(A) * len(B)
        assert missing <= {(x + y + 1) % w for x in B for y in B}
        one_sided += not missing
    return count, full, one_sided


if __name__ == "__main__":
    print("order  symmetric_sets_with_zero  full  full_without_odd_pairs")
    for w in range(1, 14):
        print(2*w, *test(w))
