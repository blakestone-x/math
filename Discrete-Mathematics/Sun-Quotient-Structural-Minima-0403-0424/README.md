# Structural bounds and sharp quotient-family minima for Sun-type coset trades

**Follow-up:** [Global sharp order 288 for the specified 6/3/2/1 trade in all finite groups](../Sun-Global-Exact-Coset-Trade-Minimum-0430/README.md) supersedes the quotient-family restriction for that pattern, not the unrestricted Sun minimality question.

**Internal mathematical review: PASS** | December 23, 2026 | Four complementary papers

This packet studies the block-size pattern used by Stone's prior disjoint-coset counterexamples, and a more general index bound. It does not claim a new first counterexample or an unrestricted minimum.

## Existing witness: 49 disjoint cosets

The actual new Lean-certified witness lives at [the pinned 49-coset construction](https://github.com/blakestone-x/math/tree/27e93463b8a36ceebe4816ce9a4e21e3015b98ff/Discrete-Mathematics/2026-12-23-exact-degrees/cosets). Its group has order 288; 47 cosets have subgroup order 6, one order 3, one order 2; 287 points are covered and all 1,176 pairwise gcds of indices equal 48. The 49-coset result credits Ke Xiang's earlier counterexample ([December 4, 2026 DOI](https://doi.org/10.5281/zenodo.24818450)). It improves Stone's prior order-432, 73-coset witness. An independent JavaScript reconstruction of the actual published table checked all translated subgroup closures and right stabilizers, all pair gcds and distinct points, obtaining missing label 276. This is a supplementary replay, not a new Lean compilation or external peer review.

## What the four follow-ups prove

| Paper | Exact result | Status |
|---|---|---|
| [1. Sylow towers and disjoint-coset index bounds](01-Sylow-Tower-LCM-Bound.pdf) ([TeX](01-Sylow-Tower-LCM-Bound.tex)) | A universal subnormal-chain bound using second-largest relative indices. In any Sylow-tower group (including finite supersolvable groups, and after finite quotient reduction arbitrary nilpotent groups), the lcm of pairwise index gcds is at least the number of disjoint cosets. Thus Sun's numerical conclusion holds in this scope if one pairwise gcd is divisible by all others. Not the full nilpotent or supersolvable conjecture for incomparable gcds. | [Independent internal audit](audit-01.md) |
| [2. Sylow obstruction for near-uniform partitions](02-Near-Uniform-Sylow-Obstruction.pdf) ([TeX](02-Near-Uniform-Sylow-Obstruction.tex)) | For finite p-solvable groups whose Sylow p-subgroups have a unique subgroup of order p, a partition into p-divisible subgroup-order cosets plus one p-coprime coset of size t≥2 and a singleton is impossible. In particular the 6/3/2/1 pattern in solvable groups requires noncyclic Sylow 3 and at least two involutions in Sylow 2. | [Independent internal audit](audit-02.md) |
| [3. Sharp order 432 for the S3 × A4 quotient class](03-S3-A4-Quotient-Sharp-Order-432.pdf) ([TeX](03-S3-A4-Quotient-Sharp-Order-432.tex)) | Any finite group admitting quotient S3 × A4 with exactly the 6/3/2/1 partition pattern must have kernel divisible by 6. The order-432 Stone witness attains equality. The later order-288 group has 2-group abelianization and cannot have this quotient; there is no conflict. | [Independent internal audit](audit-03.md) |
| [4. Sharp order 288 for the S4 quotient class](04-S4-Quotient-Sharp-Order-288.pdf) ([TeX](04-S4-Quotient-Sharp-Order-288.tex)) | Any finite group admitting quotient S4 with the 6/3/2/1 partition pattern has order at least 288. This includes all nonsplit extensions and the equal-sign quotient class H = {(p,r) in S4 × S3 : sgn(p)=sgn(r)}. Odd kernels ruled out by a monomial representation; the remaining small kernels reduce to central extensions or S4 × S3 and are excluded by quaternionic representation or the complete four-layer profile argument. Stone's actual 49-coset witness H × C2² attains equality. | [Independent profile audit](audit-04-profile.md), [extension audit](audit-04-extension.md), [S4 completion audit](audit-04-S4-completion.md), [exact checker](profile_certificate.py) |

The 6/3/2/1 partition means ordinary cosets of size six, exactly one coset of size three, one of size two and one singleton. For a group of order 6d the singleton is discarded to obtain d+1 cosets with all pairwise index gcds equal to d. Neither sharp quotient-class theorem controls groups not admitting its designated quotient, other index patterns, the least possible general counterexample, or the integer version of Sun's conjecture.

The underlying subgroup-chain/private-prime and Sylow-fiber methods are credited to earlier published research and contemporaneous public GitHub work (repository visibility independently verified 23 December 2026), as are the original 49 witness's structured profile search and the earlier 73 witness. The classical ingredients are not claimed as original; the papers state exact follow-up conclusions and their limits.

## Reproduction

```sh
python3 profile_certificate.py
sha256sum -c SHA256SUMS
```

The profile checker requires only the Python standard library. It exhausts every projection-profile possibility left by the analytical hole reduction. Its expected output is in [profile-replay.txt](profile-replay.txt). The other three proofs are analytical and need no computational assumptions. All four TeX files can be compiled twice in a normal LaTeX installation using `pdflatex`. The included PDFs were rendered locally from the final sources. These are independently internally audited mathematical review drafts, **not externally peer reviewed or formally Lean-certified**; the earlier concrete 49-witness theorem's distinct Lean status is preserved.


