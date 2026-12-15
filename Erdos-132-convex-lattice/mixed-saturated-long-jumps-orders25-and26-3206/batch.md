# Batch 3206: Mixed occupied/vacant saturated long-path rosters

This packet closes exactly the three order-25/26 mixed profiles
(h,q)=(5,3),(6,2),(7,1) with a retained long path and original weak
minimum. The original low-deficit complement is cited at its public
immutable pin. The new calculation is all-ratio for the remaining
high-deficit sector, without a numerical search.

An actual switch and the rank-two side cap force both of its
two-step chords to be minimum. Each occupied singleton cut then
requires two genuinely distinct original arm losses. This alone
contradicts rich unit multiplicity at q=3. At q=1,2 the same roles
force full vacant legs; two separate local original-pair bounds
then control active pairs and cut exits, giving original third-rank
caps 21 and 24, respectively (16 in the order-25 q=1 case).
The proof does not depend on 3201 or 3205.

See [the proof](theorem.md) and [immutable antecedents](antecedents.tsv).

```sh
sha256sum -c 3206.sha256
python3 -IB verify.py | diff -u replay.txt -
```

The integer checker tests the comparison constants and original roster
implications, not Euclidean realizability. No full Erdős–Pach #132,
formal verification, priority or external referee claim is made.
