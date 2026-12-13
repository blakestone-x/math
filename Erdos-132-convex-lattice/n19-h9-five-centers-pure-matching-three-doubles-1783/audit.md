# Internal independent review: the five-center matching

**Verdict: PASS** for theorem.md SHA256
`7c4023095b31abf672fdfa7a8c8a3a01239ea4ea0ce516fad8167267434071e6`.
This is a necessary condition for the entire diameter graph consisting
of four disjoint edges at nine strict hull vertices and five centers,
in the stated nineteen-point, exactly-nine-distance counterexample
setting. It is not a closure of five centers.

I checked the transfer of 1766 (theorem SHA256 starts eec11b4f)
and both ray rules of 1778 (ab83120a). With eight endpoints in
matching order every partner violates exactly its mate's disk.
The positive arcs therefore occur in octagon order, no double
can skip an arc, and four occupied junctions require one run of
five centers. In order 0,…,4 their contacts point in increasing
ray order. For observer 5 the successive arcs 2–4 have the order
P,5,1; for observer 6 arcs 3–4 have P,6,2. For observers on arc
1 strictly before its last junction, and correspondingly arc 2,
the second rule applies across later arcs: the supporting center
and the later center are not partners, and the earlier site is
strictly short of the later disk radius. The reversed comparison
uses the same strict condition for a site beyond the junction.

For the stronger rank restrictions, successive targets lie on
a common positive arc. Its minor cap is in the full intersection
by convexity. Every other selected site lies in the supporting
disk but outside that cap: other listed sites by boundary order,
external observers by violation of a partner disk. Thus these
chords are exposed edges, not merely noncrossing chords. In the
case with no middle single, S is exposed by 0; T needs protection
only with at most one external observer at a time, so at least
one of 1,2 works. Requiring the convex order for all four
observers together would not follow from that argument and
is not used. For the one-middle case, Y₃ has 0 and Y₄ has
2 when needed; the target arcs 2–4 include 5 in their disks.

The optional independent enumeration below confirms the rank
budgets. Applying the two end bounds and reversing if necessary
gives 30003 for N=10 and 20003, 20012, 20021, 20030, 20102 for
N=9. Only 20102 requires the last argument. The eleven ordered
triples satisfying the two one-agreement bounds and componentwise
strict comparison all give W starting 1,2,3. Reflection and the
decreasing comparison along arc 2 force consecutive equal minimum
chords and equal two-step chords on Y₄,…,Y₇. The triples have
equal signed orientation by strict convexity in boundary order:
the rotation about 2 taking Y₄ to Y₅ takes Y₅ to Y₆ by the short
arc, hence Y₆ to Y₇ by oriented congruence. This would give Y₇
three supports. No unsupported point was used as an observer or
target. The remaining j=3 forces t=0 and e=7 by the unit count.

```sh
python3 -B audit.py | diff -u audit.txt -
```
This small check does not substitute for the geometric arguments.
