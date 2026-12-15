# Batch 3221: Rank-two cuts in the 20-site weak polygon

This packet contains the theorem and reproducible checks. Its finite
theorem treats orders 25 and 26, a weak minimum, a long retained path
in at least three original diameter components, an actual cut and a
vacant jump, and exactly 20 original active-or-cut sites with
active–active polygon sides of the two smallest lengths. Cuts
may be shared or matching. Two explicit original cut-arc patterns
are shown to imply the side premise.

The low-deficit statements are separate: a general rank-two
transfer with at most seven outside sites, and a corollary at orders
25 and 26 with an actual cut and at most six outside sites that
does not assume rank-two sides or a vacancy.

For the finite high-deficit count, the original strip, active masks,
hidden-isolate allowance and joint outside graph are disjoint.
The outside role search uses genuine supported arcs, real cut
arms, strict circle-cap slot deletions and the original convex
order; a pin is handled by its actual insertion constraints. The
certificate visits 14,708 signed boards, 8,052 of them by its joint
outside search, with zero open boards.

See [the proof](theorem.md) and [immutable antecedents](antecedents.tsv).

```sh
sha256sum -c 3221.sha256
python3 -IB verify.py | diff -u replay.txt -
```

The finite role checks supplement the analytic comparisons. No
unrestricted conjecture, formal-verification, priority or
external peer-review claim is made.
