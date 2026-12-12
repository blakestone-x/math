"""Independent four-core tests for the binary n=8 cutoff. Python 3.10+."""
from itertools import combinations, combinations_with_replacement, permutations


def require(ok, label):
    if not ok:
        raise ValueError(label)


def bases(a, b, c, d):
    # Four distinct nonzero binary vectors are independent precisely when
    # their sum is nonzero and no three sum to zero.
    return (a ^ b ^ c ^ d) not in (0, a, b, c, d)


def normal_sets():
    for a, b, c in permutations((1, 2, 3)):
        for z in range(12, 16):
            yield (1, 2, 4, 8, z, 4 ^ a, 8 ^ b, z ^ c)
    for omit in range(12, 16):
        yield (1, 2, 4, 8, 9, 10) + tuple(z for z in range(12, 16) if z != omit)


def planes():
    return [sum(1 << z for z in (a, b, a ^ b))
            for a, b in combinations(range(1, 16), 2) if b < (a ^ b)]


def admissible(a, b, c, d):
    # In a fiber above u in the quotient, exactly h independent hyperplanes
    # occur when h of a,b,c,d contain u. They cover 16 - 2^(4-h) points.
    # Over u=0 the four hyperplanes cover 14 nonzero points.
    if a & b & c & d:
        return True
    single = a | b | c | d
    double = (a & b) | (c & d) | ((a | b) & (c | d))
    triple = ((a & b) & (c | d)) | ((c & d) & (a | b))
    return 14 + 8*single.bit_count() + 4*double.bit_count() + 2*triple.bit_count() > 98


def table(P):
    # For each ordered triple, store the allowed fourth choices as a bitset.
    allowed = {}
    for i, j, k in combinations_with_replacement(range(len(P)), 3):
        options = sum(1 << t for t, p in enumerate(P) if admissible(P[i], P[j], P[k], p))
        for key in permutations((i, j, k)):
            allowed[key] = options
    return allowed


def search(normals, P, allowed):
    # The two anchor planes are complementary, so normalize their bases.
    n = len(normals)
    prior = [[(i, j, k) for i, j, k in combinations(range(d), 3)
              if bases(normals[i], normals[j], normals[k], normals[d])]
             for d in range(n)]
    chosen = [P.index(14), P.index(16 + 256 + 4096)] + [-1]*(n - 2)
    all_planes = (1 << len(P)) - 1
    counts = [0]*(n+1)

    def extend(d):
        counts[d] += 1
        if d == n:
            raise ValueError(("surviving assignment", normals, chosen))
        options = all_planes
        for i, j, k in prior[d]:
            options &= allowed[chosen[i], chosen[j], chosen[k]]
            if not options:
                return
        while options:
            bit = options & -options
            options ^= bit
            chosen[d] = bit.bit_length() - 1
            extend(d+1)

    extend(2)
    return counts[2:]


if __name__ == "__main__":
    P = planes()
    require(len(P) == len(set(P)) == 35, "plane count")
    allowed = table(P)
    require(len(allowed) == 35**3, "table size")
    print(len(P), "quotient planes,", len(allowed), "ordered triples")
    cases = list(normal_sets())
    for n in (8, 9):
        tests = [search(S, P, allowed) for S in cases if len(S) == n]
        require(len(tests) == (24 if n == 8 else 4), "normal list count")
        print(len(tests), "normal lists of length", n)
        print("Surviving assignments at lengths 2 through", n, list(map(sum, zip(*tests))))
    print("No complete assignment survives.")
