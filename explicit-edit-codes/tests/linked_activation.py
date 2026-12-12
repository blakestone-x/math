#!/usr/bin/env python3
"""Adversarial integration check for two closure rejections. Python 3.10+.

Run beside witness_codec.py and seed_test.py.
The catalogue here is a deliberately selected subset of
genuine four-substitution rules, their reversals and decoys. We use full negative
edge activation, the m-word adjacency of the main proof, and the early cutoff.
We do not run the irregular-record prefilter or enumerate the global catalogue.
The simulated matrix uses four active Vandermonde powers. Full projection rows
would just have additional zero tails, which are omitted for memory efficiency.
This is a certificate test, not a full-code implementation or a proof.
"""
from dataclasses import dataclass
from functools import lru_cache
from hashlib import shake_256
from random import Random

from witness_codec import (Parameters, Bubble, substrings, require, encode,
                           decode, source_index, validate)
from seed_test import row_reduce


# Use the main proof's k and w, preserving the test codec's wire format.
class Settings(Parameters):
    @property
    def k(self):
        return 2*self.h+self.b+4

    @property
    def w(self):
        return (64*(self.q+1)**(self.b+1) *
                (self.L+2*self.t*self.b+2*self.t*self.limit+self.t+2)**2-1).bit_length()

P = Settings(q=2, b=1, t=2, n=2**17)
D = 8*(P.L+P.t*P.b)
R_BITS = (2*P.t-1)*P.h + 512*(P.t+1)*P.w
DIM = 128
WIDTH = 4*DIM
MASK = (1 << DIM)-1
MOD = (1 << DIM) | 0x87  # X^128 + X^7 + X^2 + X + 1


def times(a, b):
    """Carryless multiplication and reduction in the binary extension."""
    y = 0
    while b:
        if b & 1:
            y ^= a
        b >>= 1
        a <<= 1
    while y >> DIM:
        hi = y >> DIM
        y = (y & MASK) ^ hi ^ (hi << 1) ^ (hi << 2) ^ (hi << 7)
    return y


def check_field():
    z = 2
    for j in range(1, 129):
        z = times(z, z)
        if j == 64:
            a, b = MOD, z ^ 2
            while b:
                while a and a.bit_length() >= b.bit_length():
                    a ^= b << (a.bit_length()-b.bit_length())
                a, b = b, a
            require(a == 1, "field gcd")
    require(z == 2 and P.L <= DIM, "field degree")


@lru_cache(None)
def column(gram):
    u = int(gram, 2)
    square = times(u, u)
    return 1 | (u << DIM) | (square << (2*DIM)) | (times(square, u) << (3*DIM))


def projection(grams):
    out = 0
    for gram in grams:
        out ^= column(gram)
    return out


def grams(seq):
    return set(substrings(seq, P.L))


def flip(word, sites):
    s = list(word)
    for p in sites:
        s[p] = str(1-int(s[p]))
    return ''.join(s)


@dataclass
class Rule:
    name: str
    bubbles: tuple

    def __post_init__(self):
        self.negative = set()
        self.positive = set()
        self.vertices = set()
        self.selected = set()
        for b in self.bubbles:
            first, second = b.path(0), b.path(1)
            self.negative.update(grams(first))
            self.positive.update(grams(second))
            self.vertices.update(substrings(first, P.m))
            self.vertices.update(substrings(second, P.m))
            for j in b.header.windows(P.L):
                self.selected.add(first[j:j+P.L])
        self.support = frozenset(self.negative | self.positive)
        self.image = projection(self.support)

    def reverse(self):
        return Rule("~"+self.name,
                    tuple(Bubble(b.A, b.V, b.B, b.U) for b in self.bubbles))


def make_step(x, name, sites):
    sites = sorted(sites)
    require(len(sites)==4 and sites[0]>=D and len(x)-sites[-1]>=D and
            all(b-a >= D for a,b in zip(sites, sites[1:])), "irregular fixture")
    new = flip(x, sites)
    bb = tuple(Bubble(x[p-P.m:p], x[p], x[p+1:p+1+P.m], new[p]) for p in sites)
    rule = Rule(name, bb)
    validate(P, x, bb)
    # Check the signed spectrum against actual whole-word endpoints.
    before, after = grams(x), grams(new)
    require(len(after)==len(before)==len(x)-P.L+1, "non-Boolean endpoint")
    require(before-after == rule.negative and after-before == rule.positive,
            "false signed rule")
    return rule, new


def fixture(x, mode):
    # Each coarse site is at least D from the next. Each individual step
    # consists of four isolated substitutions on its own current word.
    def at(i):
        return (i+1)*(D+60)
    spectator, _ = make_step(x, "spectator", list(map(at, range(100,104))))
    decoy, _ = make_step(x, "not-killed", list(map(at, range(105,109))))
    if mode == "dependence":
        supplier, edited = make_step(x, "supplier", list(map(at, range(4))))
        a, b, c = [at(0)+1,at(4)], [at(5),at(6)], [at(7),at(8)]
        ab, _ = make_step(edited, "ab", a+b)
        ac, _ = make_step(edited, "ac", a+c)
        bc, _ = make_step(edited, "bc", b+c)
        # ab and ac require supplier grams, bc is enabled from the start.
        order = [decoy, spectator, bc, ab, ac, supplier]
        basis = [spectator, bc, ab, supplier]
    else:
        # Two 9-step chains supply missing windows of the final rule.
        # A third arm touches the trigger only at an endpoint. Its full
        # block must be dropped when extracting the smaller certificate.
        arms = []
        # Returning to a central position creates direct vertex bridges
        # across chronological gaps. The newest-first codec must recover
        # intervening suppliers recursively through unfinished windows.
        def track(j, i):
            return at(j) + (i if j==2 else (0 if i%2==0 else 1+i//2))
        for j, length in enumerate((9,9,5)):
            current, rows = x, []
            for i in range(length):
                sites = [track(j,i)] + [at(5+27*j+3*i+h) for h in range(3)]
                rule, current = make_step(current, f"{j}.{i}", sites)
                rows.append(rule)
            arms.append(rows)
        edited = flip(x, [track(j,i) for j in (0,1) for i in range(9)] +
                      [at(5+27*j+3*i+h) for j in (0,1) for i in range(9)
                       for h in range(3)])
        trigger, _ = make_step(edited, "trigger",
                                [track(0,9), track(1,9), at(2)+P.m+1, at(98)])
        require(bool(trigger.vertices & arms[2][0].vertices) and
                not (trigger.support & arms[2][0].support), "expected endpoint-only join")
        # Scan in reverse chronological order. Missing supplier grams
        # must postpone activation until the necessary earlier rounds.
        order = [decoy, trigger, spectator] + [r for arm in arms for r in reversed(arm)]
        basis = order[1:]
    # Inverses exercise the duplicate-skip branch; they share reductions.
    return [s for r in order for s in (r, r.reverse())], basis


def fix_pivots(row, basis):
    for pivot, constraint in basis.items():
        if (row & constraint).bit_count() & 1:
            row ^= pivot
    return row


def make_matrix(target, salt):
    # A deliberately adversarial seed. The survival filter below still
    # evaluates every offered rule (including the non-killed decoy).
    basis = row_reduce([r.image for r in target])
    rng = Random(salt)
    return [fix_pivots(rng.getrandbits(WIDTH), basis) for _ in range(R_BITS)]


def killed(rows, image):
    return all(not ((row & image).bit_count() & 1) for row in rows)


def blocks(rules):
    groups = []
    for i, r in enumerate(rules):
        hit = [g for g in groups if any(r.vertices & rules[j].vertices for j in g)]
        groups = [g for g in groups if g not in hit]
        groups.append({i}.union(*hit))
    return groups


def activate(x, catalogue, rows):
    """Compute the stopping witness without a supplied list of witness IDs."""
    initial = seen = grams(x)
    waiting = [r for r in catalogue if killed(rows, r.image)]
    rejected = len(catalogue)-len(waiting)
    require(rejected == 2, "expected exactly the decoy and inverse filtered")
    kept, supports, pivots = [], set(), {}
    skipped, rounds = 0, 0
    while waiting:
        rounds += 1
        enabled = [r for r in waiting if r.negative <= seen]
        require(enabled, "stuck without a stopping event")
        waiting = [r for r in waiting if not r.negative <= seen]
        for r in enabled:
            if r.support in supports:
                require(r.positive <= seen, "duplicate added grams")
                skipped += 1
                continue
            # Eliminate on true gram coordinates, *not* on the projection.
            row, used = set(r.support), {len(kept)}
            while row:
                lead = min(row)
                if lead not in pivots:
                    pivots[lead] = row, used
                    break
                other, ids = pivots[lead]
                row ^= other
                used ^= ids
            prior = blocks(kept)
            if not row:
                relation = used - {len(kept)}
                require(len(relation)>=2 and len(used)%2==1, "not an odd dependence")
                xor = set()
                for i in relation:
                    xor ^= kept[i].support
                require(xor == r.support, "wrong dependence")
                chosen = set().union(*(g for g in prior if g & relation))
                why = "dependence"
            else:
                adjacent = [g for g in prior
                            if any(kept[i].vertices & r.vertices for i in g)]
                merged = {len(kept)}.union(*adjacent)
                if len(merged) <= P.h:
                    kept.append(r)
                    supports.add(r.support)
                    seen = seen | r.support
                    continue
                chosen = {len(kept)}
                for window in sorted(r.selected-initial):
                    chosen |= next(g for g in adjacent
                                   if any(window in kept[i].support for i in g))
                for group in adjacent:
                    if len(chosen) > P.h:
                        break
                    chosen |= group
                require(P.h < len(chosen)<len(merged), "no proper cutoff extraction")
                kept.append(r)
                why = "large block"
            selected = [kept[i] for i in sorted(chosen)]
            require(skipped and rounds>=2 and len(selected)<len(kept), "weak fixture")
            require(not any(v.name=="spectator" for v in selected), "unrelated block")
            return why, selected, rounds, skipped, len(kept)
    raise AssertionError("no stopping event")

def recovered_rules(bubbles):
    return [Rule(str(i//4), tuple(bubbles[i:i+4])) for i in range(0,len(bubbles),4)]


def replay(x, rules, rows):
    seen = grams(x)
    chain = 0
    for r in rules:
        require(killed(rows, r.image), "survival lost")
        require(r.negative <= seen, "full replay failed")
        chain += bool(r.negative-grams0(x))
        seen.update(r.support)
    require(chain, "replay did not need suppliers")


@lru_cache(1)
def grams0(x):
    return grams(x)


def free_chunks(pivots):
    """Non-pivot bit intervals from most to least significant."""
    hi = WIDTH
    for col in sorted((p.bit_length()-1 for p in pivots), reverse=True):
        if hi > col+1:
            yield WIDTH-hi, WIDTH-1-col
        hi = col
    if hi:
        yield WIDTH-hi, WIDTH


def compress(x, rows, rules):
    bubbles = [b for r in rules for b in r.bubbles]
    desc, info = encode(P, x, bubbles)
    rank = len(rules)
    bound = (2*P.t-1)*rank + (rank > P.h)
    require(info["roots"] == bound, "fixture missed tight component bound")
    require(info.get("copies",0)>0, "missing non-source windows")
    # Test-codec format. A type bit, a 32-bit length, then the codec payload
    # beginning with R. The manuscript padding bound is checked explicitly.
    header = "1" + format(len(desc),"032b") + desc
    size = R_BITS*rank-1
    require(len(header)<=size, "description overflow")
    hdr = header.ljust(size, "0")
    basis = row_reduce([r.image for r in rules])
    chunks = list(free_chunks(basis))
    free = []
    for row in rows:
        s = format(row,f"0{WIDTH}b")
        free.append("".join(s[a:b] for a,b in chunks))
    packed = hdr + "".join(free)
    require(len(packed) == R_BITS*WIDTH-1, "did not save exactly one bit")
    return packed, info


def unpack(x, packed):
    """No catalogue, activation history, selected IDs, seed or pivot hint."""
    require(len(packed)==R_BITS*WIDTH-1 and packed[0]=="1", "framing")
    ndesc = int(packed[1:33],2)
    rank = int(packed[33:33+P.w],2)
    require(2<=rank<=P.limit, "rank field")
    start = R_BITS*rank-1
    require(33+ndesc<=start and "1" not in packed[33+ndesc:start], "padding")
    decoded = decode(P, x, packed[33:33+ndesc])
    rules = recovered_rules(decoded)
    require(rank == len(rules), "rank mismatch")
    # Derive the projection checks again, from reconstructed path strings.
    # Recompute the columns with an empty cache to expose any hidden state.
    column.cache_clear()
    images = [projection(r.support) for r in rules]
    basis = row_reduce(images)
    # Insert omitted pivot bits into each free-coordinate string, then solve.
    pivots = sorted(WIDTH-p.bit_length() for p in basis)
    step = WIDTH-rank
    rows = []
    for i in range(start,len(packed),step):
        bits = packed[i:i+step]
        for pos in pivots:
            bits = bits[:pos] + "0" + bits[pos:]
        require(len(bits)==WIDTH, "row width")
        rows.append(fix_pivots(int(bits,2),basis))
    return rows, rules


def test(mode, x):
    catalogue, target = fixture(x, mode)
    rows = make_matrix(target, mode)
    reason, selected, rounds, skipped, retained = activate(x, catalogue, rows)
    require(reason==mode, "wrong stopping reason")
    replay(x, selected, rows)
    packed, stats = compress(x, rows, selected)
    if mode=="large block":
        require(stats.get("nested",0)>0 and stats["depth"]>=3,
                "missed recursive supplier transfer")
    # Independent negative control. One flipped seed bit breaks an equation.
    bit = selected[0].image & -selected[0].image
    damaged = rows.copy()
    damaged[0] ^= bit
    try:
        replay(x, selected, damaged)
    except ValueError as exc:
        require(str(exc)=="survival lost", "wrong seed-tampering error")
    else:
        raise AssertionError("damaged matrix survived")
    # One missing supplier invalidates witness generation.
    without = [b for r in selected if r.name not in ("supplier","0.0")
               for b in r.bubbles]
    try:
        validate(P, x, without)
    except ValueError as exc:
        require(str(exc)=="missing earlier supplier", "unexpected negative control")
    else:
        raise AssertionError("lost supplier was not detected")
    restored, reconstructed = unpack(x, packed)
    require(restored==rows, "seed mismatch")
    require([r.bubbles for r in reconstructed]==[r.bubbles for r in selected],
            "geometry mismatch")
    replay(x, reconstructed, restored)
    again = activate(x, catalogue, restored)
    require(again[0]==reason and [r.name for r in again[1]]==[r.name for r in selected],
            "activation replay diverged")
    require(compress(x, restored, again[1])[0]==packed, "recompression mismatch")
    print(f"{mode}: rounds={rounds}, duplicate skips={skipped}, "
          f"retained={retained}, witness={len(selected)}, "
          f"components={stats['roots']}, supplier copies={stats['copies']}, "
          f"nested calls={stats.get('nested',0)}, max depth={stats.get('depth',0)}, "
          f"codec bits={stats['bits']}")
    print(f"  seed {len(rows)*WIDTH} bits -> {len(packed)} bits, "
          "inverse and replay exact, damaged matrix and missing supplier rejected")


if __name__=="__main__":
    check_field()
    x = "".join(str(c&1) for c in shake_256(b"closure-integration").digest(P.n-2048))
    source_index(P,x)
    print(f"n={P.n}, source={len(x)}, h={P.h}, k={P.k}, L={P.L}, "
          f"w={P.w}, r={R_BITS}, active width={WIDTH}")
    for mode in ("dependence","large block"):
        test(mode,x)
    print("All linked checks passed on the restricted catalogues.")
