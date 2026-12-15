# Batch 3215: The rank-two single-cut weak 21-site polygon

This packet contains the theorem and reproducible checks. It resolves
the weak single-cut branch at orders 25 and 26 with a long retained
diameter path, at least three original edge-bearing components, a
vacant jump, and 21 original active-or-cut sites, when every
active–active polygon side has one of the two smallest lengths.

The original long arc forces two actual long arms. The marked switch
excludes the two short arms, leaving one singleton strip and a small
exact topology list. The original active-flank census includes the
strict half-period wrap, every literal second-path orientation, and
the genuinely present hidden mate with one missing flag. The three
tight order-26 profiles have five actual doubles; a two-distinct-leg
rule supplies the required outside bound.

See [the proof](theorem.md) and [immutable antecedents](antecedents.tsv).

```sh
sha256sum -c 3215.sha256
python3 -IB verify.py | diff -u replay.txt -
```

The exact mask checks do not assert geometric realizability. Rank-three
sides, multiple cuts, and the unrestricted conjecture are outside the
theorem. No formal-verification, priority or external peer-review claim
is made.
