#!/usr/bin/env python3
"""Exact tests of sparse projection, witness compression and a bit buffer.

Run with Python 3.10+ and no dependencies. The finite witness list is supplied
as test data. It is not an implementation of a deletion-code witness finder.
"""
from collections import Counter
from itertools import combinations


def check(condition, message):
    if not condition:
        raise AssertionError(message)


def gf_mul(x, y, modulus):
    """Multiply binary polynomials, then reduce by a monic irreducible polynomial."""
    top = 1 << (modulus.bit_length() - 1)
    result = 0
    while y:
        if y & 1:
            result ^= x
        y >>= 1
        x <<= 1
        if x & top:
            x ^= modulus
    return result


def vandermonde(d, W, modulus):
    """Columns packed into W binary blocks for the powers 0 through W-1."""
    a = modulus.bit_length() - 1
    check(0 < W <= d <= 1 << a, "invalid projection dimensions")
    for x in range(1, 1 << a):
        check(any(gf_mul(x, y, modulus) == 1 for y in range(1, 1 << a)),
              "polynomial does not define a field")
    columns = []
    for x in range(d):
        value, power = 0, 1
        for j in range(W):
            value |= power << (a*j)
            power = gf_mul(power, x, modulus)
        columns.append(value)
    return columns


def project(vector, columns):
    value = 0
    while vector:
        bit = vector & -vector
        value ^= columns[bit.bit_length()-1]
        vector ^= bit
    return value


def test_projection(d, W, modulus):
    cols = vandermonde(d, W, modulus)
    supports = combos = 0
    for count in range(1, W+1):
        for support in combinations(range(d), count):
            # Recover all binary combinations on this single coordinate set.
            images = {0}
            for i in support:
                images |= {value ^ cols[i] for value in images}
            check(len(images) == 1 << count, "collapsed coordinate subspace")
            supports += 1
            combos += len(images)-1
    print("Projection", "d", d, "W", W, "a", modulus.bit_length()-1,
          "supports", supports, "nonzero_combinations_with_multiplicity", combos)


def row_reduce(checks):
    """RREF of binary constraints. Require independent rows."""
    basis = {}
    for row in checks:
        for pivot in sorted(basis):
            if row & pivot:
                row ^= basis[pivot]
        if not row:
            raise ValueError("dependent checks")
        pivot = row & -row
        for p in basis:
            if basis[p] & pivot:
                basis[p] ^= row
        basis[pivot] = row
    return basis


class Witness:
    """A prefix label and the independent projections to be annihilated."""
    def __init__(self, label, vectors, columns, W, p, r):
        used = 0
        for vector in vectors:
            used |= vector
        check(used.bit_count() <= W, "support budget")
        self.checks = [project(v, columns) for v in vectors]
        self.basis = row_reduce(self.checks)
        self.p, self.r, self.label = p, r, label
        self.free = [1 << j for j in range(p) if (1 << j) not in self.basis]
        check(len(label) == r*len(self.basis)-1, "wrong witness label length")
        check(all(x < 1 << p for x in self.checks), "oversized check")

    def killed(self, seed):
        for i in range(self.r):
            row = seed >> (i*self.p)
            if any((row & g).bit_count() % 2 for g in self.checks):
                return False
        return True

    def pack(self, seed):
        check(self.killed(seed), "seed does not kill projection")
        code = int(self.label, 2)
        for i in range(self.r):
            row = seed >> (i*self.p)
            for bit in self.free:
                code = (code << 1) | int(bool(row & bit))
        return code

    def unpack(self, code):
        seed = 0
        for i in reversed(range(self.r)):
            row = 0
            for bit in reversed(self.free):
                if code & 1:
                    row |= bit
                code >>= 1
            # Each reduced row contains only its own pivot and free coordinates.
            for pivot, constraint in self.basis.items():
                if (row & constraint).bit_count() & 1:
                    row |= pivot
            seed |= row << (i*self.p)
        check(code == int(self.label, 2) and self.killed(seed), "bad recovery")
        return seed


def codebook():
    d, W, a, r = 4, 3, 2, 2
    p = a*W
    S = p*r
    columns = vandermonde(d, W, 0b111)
    catalogue = [("0", [1]), ("100", [2, 4]), ("101", [4, 8]),
                 ("110", [2, 8]), ("111", [3, 6])]
    witnesses = [Witness(label, vectors, columns, W, p, r)
                 for label, vectors in catalogue]
    # Negative controls. A support of size W+1 can collapse, and dependent
    # constraints must not receive the storage allowance of a larger rank.
    check(project(0b1111, columns) == 0, "expected unrestricted kernel")
    try:
        row_reduce([columns[0], columns[1], columns[0] ^ columns[1]])
    except ValueError:
        pass
    else:
        raise AssertionError("dependent equations accepted")

    def unpack(code):
        matches = [w for w in witnesses
                   if code >> (S-1-len(w.label)) == int(w.label, 2)]
        check(len(matches) == 1, "not prefix-free and complete")
        return matches[0].unpack(code)

    # Exhaust all admissible (witness, matrix) pairs, including matrices with
    # more than one witness. Use the first valid witness for deterministic packing.
    packed, inverse, ambiguous = {}, {}, 0
    for seed in range(1 << S):
        multiplicity = 0
        for w in witnesses:
            if w.killed(seed):
                code = w.pack(seed)
                check(0 <= code < 1 << (S-1), "wrong compressed length")
                check(code not in inverse, "noninjective pair encoding")
                check(unpack(code) == seed, "incorrect pivot reconstruction")
                inverse[code] = seed
                packed.setdefault(seed, code)
                multiplicity += 1
        ambiguous += multiplicity > 1
    check(len(inverse) == 1 << (S-1), "incomplete test codebook")
    print("Seeds", "S", S, "matrices", 1 << S, "bad", len(packed),
          "multiple_witnesses", ambiguous, "pairs", len(inverse))
    return S, packed, inverse


def encode_buffer(value, length, S, packed, trace=None):
    """Split the final state into (seed tag, remaining tail, tail length)."""
    while True:
        tail_length = length - S
        seed = value >> tail_length
        tail = value & ((1 << tail_length)-1)
        if trace is not None:
            trace.append(format(value, f"0{length}b"))
        if tail_length == 0 or seed not in packed:
            return seed, tail, tail_length
        value = (packed[seed] << tail_length) | tail
        length -= 1


def decode_buffer(tag, tail, tail_length, initial_length, S, packed, inverse):
    value, length = (tag << tail_length) | tail, S + tail_length
    if tail_length > 0 and tag in packed:
        raise ValueError("nonterminal bad seed")
    if not (S <= length <= initial_length):
        raise ValueError("invalid length")
    while length < initial_length:
        right = length - (S-1)
        code = value >> right
        seed = inverse[code]
        if packed[seed] != code:
            raise ValueError("noncanonical witness")
        value = (seed << right) | (value & ((1 << right)-1))
        length += 1
    return value


def test_buffer():
    S, packed, inverse = codebook()
    example = None
    for initial in range(S, S+6):
        failures = Counter()
        terminal_bad = 0
        for value in range(1 << initial):
            output = encode_buffer(value, initial, S, packed)
            recovered = decode_buffer(*output, initial, S, packed, inverse)
            check(recovered == value, "buffer inversion failed")
            tag, tail, length = output
            count = initial - S - length
            failures[count] += 1
            terminal_bad += length == 0 and tag in packed
            if (initial == S+5 and count >= 3 and length > 0 and tail
                    and value >= 1 << (initial-1) and example is None):
                example = []
                encode_buffer(value, initial, S, packed, trace=example)
        print("Buffer", "length", initial, "inputs", 1 << initial,
              "terminal_bad", terminal_bad, "failures_by_count",
              [failures[i] for i in range(initial-S+1)])
    check(example is not None and terminal_bad, "missing multi-step cases")
    print("Multiple failures followed by success")
    for string in example:
        print("seed", string[:S], "tail", string[S:])
    print("Terminal case", "0"*(S+5), "shrinks to", "0"*S,
          "after five failures")


if __name__ == "__main__":
    test_projection(4, 3, 0b111)
    test_projection(8, 4, 0b1011)
    test_projection(16, 5, 0b10011)
    test_buffer()
    print("All checks passed.")
