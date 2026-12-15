# Batch 3213: The weak 21-site shared-cut polygon with a vacancy

This packet contains the theorem and reproducible checks. It handles
orders 25 and 26 with a weak minimum, at least three original
edge-bearing diameter components including a retained path on at
least eight vertices, and exactly 21 original active-or-cut sites
when genuine cuts share an endpoint and a genuine jump is vacant.

Shared cut arcs force two possible active–active side lengths. The
marked-switch comparison reduces the configuration to one occupied
jump and four, five, or six components. The proof treats the original
missing-leg budget, the equality-cycle, hidden and nonhidden
five-component rows, tight six-component rows, and high-ratio
minimum separately. The proof and exact source pins are in
[the theorem](theorem.md) and [the antecedent ledger](antecedents.tsv).

```sh
sha256sum -c 3213.sha256
python3 -IB verify.py | diff -u replay.txt -
```

The integer checker is diagnostic, not a claim of geometric
realizability. Matching cuts, all-occupied cases, other site counts
and the unrestricted conjecture are outside the scope. No formal
verification, priority or external peer-review claim is made.
