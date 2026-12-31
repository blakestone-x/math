# Verification

Two independent nonauthor reviews (including complete raw checker replay) passed the full three-shared arbitrary-angle theorem, all normalized Gale cases, the Liu cone-law projection and equality argument, the exact symbolic reductions, and both compact interval domains. Prior two-shared and other next-size structures were independently audited in the pinned [full size 2n−2](https://github.com/blakestone-x/math/tree/10388b5b5b88192830637efc3295d6bef41e9c4a/Geometry/Kelvin-Jarry-Bolduc-Acute-Two-Shared-Paired-Positive-Basis-Sharp-20261231/Full-Size-2n-Minus-Two-Sharp-Cosine-Measure) and [structural partial](https://github.com/blakestone-x/math/tree/7ec2e394227deda0c8571607166d702b12f9114f/Geometry/Kelvin-Jarry-Bolduc-Acute-Two-Shared-Paired-Positive-Basis-Sharp-20261231/Full-Size-2n-Minus-Two-Sharp-Cosine-Measure/Next-Size-2n-Minus-Three-Structural-Partial) packets.

Run:
```
node verify-distinct-cut.js
node verify-coincident.js
```
Expected terminal lines:
```
{"n":101427,"counts":[0,312,1814,2985,30343,15260],"depth":37,"leaves":50714,"status":"PASS","fallbacks":0}
{"n":7945,"counts":[0,9,5,1797,2141,21],"depth":21,"leaves":3973,"status":"PASS","fallbacks":0}
```
Intermediate lines of the distinct-cut checker are progress counters.

The counts encode: distinct (ordering312, positive1814, triangle budget2985, triangle30343, diagonal15260); coincidence (ordering9, impossible5, positive1797, triangle2141, diagonal21). Both satisfy nodes=2(leaves)−1, zero unresolved leaves. Separate domains are counted once each; repeated independent runs are replays, not additional proof nodes. No earlier diagnostic, terminated 6D run, or approximate search is part of the proof.

All branch decisions use fixed dyadic integers of denominator 2²⁰. Checked safe-integer products verify quotient and square-root candidates exactly; unsafe products fall back to BigInt, and overflow/unresolved guards fail closed. No fallback was needed on either final run. Arithmetic is conservatively directed outward, closed children exactly cover each parent, and sorted-coordinate exclusions use symmetry. The manuscript gives the compact domains and every symbolic lower bound including the trace elimination and five diagonal inverse-budget refinements.

Primary source arXiv:2612.30920v1 Conj2.6. Liu Hexagon2612.04835v1 Lemma 2.1, Eq. (4.1) centered trace law and Theorem 1.3 arbitrary d+3 coverings (n6 current size already prior); Theorems 1.4–1.5 stability and conditional prior. Evidence Press DOI10.5281/zenodo.24242263 Thm3.1 and 8.2/Cor8.3 overlap direct and shifted blocks. Additional unconditional positive-basis family n≥7 only, subject to provisional priority. No proof-assistant verification or external peer review is claimed.


Root compiled twice and visually inspected 9 PDF pages. SHA-256 `a7facc9ea4fdd1f10e0c7afd19f40b2199914bbf46978f7cb6af1912833ccfbc`. Root independently re-ran both Node checkers with matching terminal outputs and zero fallback.

