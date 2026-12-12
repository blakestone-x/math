# Rank 20, ordinary order 22: exact girth five after the two-edge-cut case

**Theorem.** Let $K$ be a simple 3-edge-connected cubic graph on 22 vertices of girth exactly five. If eight distinct links are each subdivided once, the resulting graph has a nine-edge acyclic matching. The verification on the cyclically four-edge-connected seeds is complete. This theorem does not assume the separate rank-20 order-22 two-edge-cut case.

## Ordered transfer of the rank-18 motif certificates

The [rank-20 order-22 three-port theorem](../rank20-o22-eleven-four/README.md) handles every nontrivial three-edge cut under the present triangle-free hypothesis. We can therefore assume the seed is cyclically four-edge-connected. Every pentagon is clean: girth forces distinct outside neighbors, and each exterior component would have to be cyclic and receive at least four boundary links. The pentagon uses only five boundary links. Its portable conflict rules therefore apply, with rank drop two and matching gain at least one.

In this order, apply the earlier local certificates for [duplicate-neighbor hexagons / theta 233](../rank18-o22-duplicate-hexagons/README.md), [intersecting pentagons / theta 144](../rank18-o22-theta-pentagon-pair/README.md), [theta 234](../rank18-o22-theta234-transfer/README.md), and [theta 145](../rank18-o22-theta145-transfer/README.md). The geometric hypotheses of each are provided by the preceding exclusions and the initial cut exclusion. These are local certificates: they preserve the externally matched ports, allow a subset of the local port occupancy, add no new connections between retained ports, and gain a matching edge. For constituent clean hexagons, the named earlier certificates use the already-audited six-port rules and pure hexagon cases with four through six internal marks.

The old proofs used six total marks, so a transfer requires a local-domain check; the total cap cannot simply be imported. [The literal gate audit](gate_audit.py) enumerates all local masks, without a weight cap, using the pentagon pair conflicts on the exact earlier templates. The independent-set counts by weight are:

| Fixture | Coefficients from weight zero |
|:--|:--|
| theta 233, five ports | 1, 13, 39, 42, 21, 5 |
| theta 233, four ports | 1, 14, 34, 24, 9, 2 |
| theta 144, six ports | 1, 9, 10 |
| theta 144, five ports | 1, 11, 23, 12, 2 |
| theta 234 | 1, 9, 20, 18, 7, 1 |
| theta 145 | 1, 10, 29, 37, 22, 5 |

For the duplicate-neighbor templates the audit includes modeled marked spokes. In the other fixtures their units are put on the exterior, as in the original certificates, so only the explicitly modeled internal links are counted. No surviving local pattern has weight six or above. Hence eight total marks introduce no new local patterns. All the invoked replacements drop fictitious rank by two, preserve a simple connected bridgeless unit graph, and gain at least one matching edge. The [rank-18 eight-edge unit witness](../rank20-reduction/README.md) now supplies the smaller matching instead of the earlier rank-16 seven-edge witness. This is a witness lift, not an inference from the scalar line-graph signature.

## Complete census of the structural residue

The [rank-18 exact girth-five census](../rank18-o22-girth-five-exact/README.md) operates on the cubic seeds alone, after the ordered exclusions. Two independent generators enumerate it: rooted pentagon-and-arms completions, and a monotone breadth-first search. Both produce exactly four compatible isotypes. They are identical to the four pinned seeds supplied here; the new proof tests **every** eight-mark assignment on them, with no further filter.

## Exact terminal checks

All 55,536,624 assignments are covered by 25,052 matching cubes with no fallback. A cube forces or forbids marked links so that the same nine edges survive throughout its represented completions. An independent endpoint auditor builds the maximal possible endpoint graph for each cube and checks its induced forest property. A second independent coverage auditor uses a literal 16/17-bit layout, without the generator's combinadic ranking, to check each cube's new coverage and the entire union. It agrees on all 573,538,561 cube-mask memberships counted across the four seeds and on the exact 13,884,156 distinct masks per seed.

```sh
set -eu
python3 gate_audit.py
g++ -std=c++20 -O3 -Wall -Wextra -pedantic -Werror cubes.cpp -o cubes
g++ -std=c++20 -O3 -Wall -Wextra -pedantic -Werror audit.cpp -o audit
g++ -std=c++20 -O3 union_audit.cpp -o union_audit
echo 'c323e0b883e58da153bc0382f7c00bd57cc70d9108fbab8ce00030c942af1cff  seeds.txt' | sha256sum -c
for i in 0 1 2 3; do
  (ulimit -Sv 215000 -t 45; timeout -k 1 50 ./cubes seeds.txt "$i" "cert$i.txt") > "verify$i.log"
  n=$(sed -n 's/.* cubes=\([0-9]*\).*/\1/p' "verify$i.log")
  (ulimit -Sv 180000 -t 40; timeout -k 1 45 ./audit "$i" "cert$i.txt" "$n") > "audit$i.log"
  (ulimit -Sv 180000 -t 40; timeout -k 1 45 ./union_audit "cert$i.txt") > "union$i.log"
done
(cat verify*.log audit*.log union*.log; sha256sum cert*.txt) > fresh.txt
cmp receipts.txt fresh.txt
```
