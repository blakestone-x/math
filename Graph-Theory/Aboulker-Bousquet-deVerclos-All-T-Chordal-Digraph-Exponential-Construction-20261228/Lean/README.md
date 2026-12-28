# Full finite structural t-chordal size step, Lean 4

This integrates the existing exact RainbowTower module and a new RainbowStructure module, independent of nonformal graph structure assumptions. Source: Aboulker–Bousquet–de Verclos, EJC 29(2) P2.17 (2022), DOI 10.37236/11050, §3; Carbonero–Hompe–Moore–Spirkl, EJC 29(4) P4.4 (2022), DOI 10.37236/11179, Lemma 2.1 and Theorem 2.2. Their qualitative theorem and cyclic join construction are prior. The disjoint rainbow partition and compact size improvement are the candidate's proposed contribution.

## Checked theorem
`RainbowTower.complete_source_theorem` states the actual finite graph theorem. For 0<n,k and t≥3, let D be a directed edge predicate on Fin n, oriented (no loops or digons), with every legal k-coloring using all colors, t-chordal (each induced directed cycle has length t), clique number ≤3 for t=3 or ≤2 otherwise, and TT3-free if requested at t=3. With r=k(n−1)+1, there is a finite vertex type V and an actual directed edge predicate A on V satisfying:
* cardinality exactly n·choose(r,n)·t^r;
* A oriented, t-chordal, same clique bound, and TT3-free if t=3 and D was TT3-free;
* no legal k-coloring of A.

The premise that every legal k-coloring of D uses every color holds in particular if D has dichromatic number exactly k; the theorem does not need to assume a legal k-coloring exists. The source's `Legal` is no monochromatic directed closed walk, and **the module proves its equivalence to no monochromatic simple directed cycle** as well as no monochromatic induced directed cycle. This is proved by shortest monochromatic walk (Nat.find) and concrete Fin-indexed shortening at any non-successor directed arc, including the case of a repeated vertex. Thus it is the actual acyclic-coloring condition, not an assumed strengthening.

## Proof mechanisms
The original module checks actual n-subset-indexed base copies, exact cardinality, nonempty partition label classes, independence, missing-fiber pigeonhole, and forced rainbow. It checks the actual t-fold cyclic join, orientation, explicit monochromatic cycle obstruction, future-label independence, and the iterative induced base embedding with all earlier classes missing.

The structural module checks each induced cycle directly under the cyclic join: a crossing forces an outgoing crossing from its arrival part via cyclic induction; any other exit vertex has a forbidden chord from the preceding crossing vertex. Consequently all steps cross. The part coordinate is injective (any repeat yields another forbidden chord), and the cyclic arithmetic forces the length to be t. Noncrossing cycles lie in one part. The base copies likewise have their induced cycles within one component. Crossing cliques inject into the cyclic part graph by independence of the designated labels; for length>3 no three pairwise adjacent parts exist, checked with exact modular arithmetic. The actual TT3-free condition is preserved using all eight configurations of three join arcs. These structural lemmas combine with the existing Stage induction and exact size. The source theorem is therefore mathematically formalized, not merely the scalar size recurrence.

Excluded from Lean: computational output-polynomial runtime and explicit log-size simplification via standard binomial inequalities, optional exact dichromatic k+1 vertex-minimal extraction, literature/priority. These remain ordinary mathematical arguments and citations. No claim of first qualitative high-dichromatic examples.

## Reproduction and author receipt
Keep the base exact `RainbowTower.lean` from the earlier archive unchanged (12790 bytes, SHA256 b8d1e5803c4c95c18f5acac39db5ce57903f9b019ef812977a7e1763b047276e). Save the new exact companion as `RainbowStructure.lean`, and use the integrated `Check.lean` and `build.sh` (replace the old checker/wrapper). The build checks the Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a and every dependency revision, including Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Supply compatible prebuilt dependency objects and run:
```sh
LEAN_BIN=lean RAINBOW_DEPS=/path/to/pinned/.lake/packages bash build.sh
```
Fresh author replay built both modules and standalone importer in a new empty object directory, EXIT0. 82 axiom reports covering 41 distinct declarations: 26 only propext/Classical.choice/Quot.sound, 10 only propext/Quot.sound, 5 only propext; no warnings/errors/admissions/custom axioms, no native_decide. Exact hashes:
* RainbowStructure.lean 18486 bytes, 5b356e87bbb2f0d18a85acdf99fe4bdbe29ecd2bb8b08f8c483b6997c0552f94
* Check.lean 3412 bytes, 0e886cc04979e49ceeaa2466e052798e469841c2ca0ec80dfc12a88b68aedcbf
* build.sh 1654 bytes, 13edee57b57caf38aed82d94f6fe3f2ecd8a4efff26a8029489041b3956f55d6
* author log a286a0f425fc745b737577958ab7732ebf3a4395284f509a89eb41e95d570994.

Independent root replay pending.

Independent director recompiled both exact source modules and standalone importer; reproduced 22+19 = 41 proof declarations and 41 importer axiom reports, all standard-only or fewer, no warnings/errors/admissions. SHA256 matched. Not public CI.
