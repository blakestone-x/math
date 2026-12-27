# Verification record

**27 December 2026 · Internal mathematical review and finite regression tests**

The statements in the three manuscripts are proposed proofs. Separate internal readers examined the incidence argument, the cycle and path deletion argument and the progression sieve. The finite computations check identities used by the proofs. They cannot certify the asymptotic claims or the external theorems. No new Lean formalization was run.

## Review points

| Step | Check and limitation |
|---|---|
| Equal distances and lines | Distinct equal-length segments correspond to projective intersections. Parallel lines can meet at infinity, accounting for translations. Zero-length comparisons contribute exactly the diagonal. The new affine chart avoids the finitely many intersections. |
| Counting pairs at a point | Rudnev's Theorem 3 bounds distinct points, so it cannot directly count pairs. Lemma 3 separately controls incidences with the larger family on a surface through the smaller family. In real plane factors the unique witnessing line at a point may coincide with the incident line. Those exceptions cost at most one per point. Complex plane factors and the cubic term in Sharir–Solomon 1.3(b) are accounted for. |
| Weighted sum | At high multiplicity, nesting the two families permits a squared count on both. Dyadic **ranks** give the geometric sum from the $h^{3/2}$ term and only one logarithm from the $nh$ term. Pruning rows below one quarter of the original mean degree costs at most half the ordered entries. For injectivity, at most $2kn$ neighbors at any step repeat an earlier coordinate, negligible compared to the surviving minimum degree. |
| Hinges | A uniform hinge and a uniform match have a different distribution from a uniform ordered pair of matching hinges. The square sum of the first law is exactly the number of records divided by the square of the family size. The two arm orientations use direct motions and a reflected second copy. |
| Graph transfer | Entry and exit of a component may be the same vertex. Intersecting the two retained families controls both row and column sums. Dropping cross-component injectivity only enlarges the collision count. |
| Dense families | Backward prefix deletions count the competing prefix before choosing the vertex on a failing bisector. In the residual plane case a null normal forces two lines. Otherwise the second projection either leaves few choices or would preserve a nonsingular conic, ruled out by the two eigenvalue relations. Heavy lines are handled both at pins and at folded targets. |
| Progressions | Algebraic specialization preserves all squared-length equalities and rational independence. For each discriminant form the side used for averaging must have a nonzero coefficient. The restricted prime side is fixed per pair of subfields, even when a row is exceptional at that prime. Varying the side freely between rows could invalidate bounded multiplicity. |
| Uniformity | The Bessel estimate applies in one longest coordinate with row difference fixed. Its statement was corrected to that interval during review. Short coordinates require no equidistribution. A rectangle separated from zero in every embedding is chosen before the one-dimensional estimate. The root induction allows arbitrary bounded forbidden sets independently of the exceptional pins. |

## Source checks

- [Rudnev, Theorems 1–3](https://arxiv.org/pdf/1902.05791) gives the hinge benchmark, projective correspondence, incidence inequality and bipartite intersection theorem used here. [Sharir and Solomon, Theorem 1.3(b)](https://arxiv.org/pdf/1609.09026) gives the complex surface bound. [Passant, Theorem 2.1](https://arxiv.org/pdf/2010.14210) gives the cited chain comparison. We make no exhaustive priority claim.
- The arbitrary-set dense-family proof uses the [weak pinned theorem](https://github.com/openai/math/tree/main/preprints/The-weak-pinned-planar-distance-theorem-September-23-2026) in its uniform pair form. See the external [definitions](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/lean/OAI/Geometry/PinnedDistances/Model.lean) and [proof](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/lean/OAI/Geometry/PinnedDistances/Main.lean). The progression case supplies its own all-fiber bound.
- The progression sieve credits [Price, Sections 26–27](https://hexagonmath.org/2612.03581v1) and uses [Garcia and Lee's unconditional Mertens estimate](https://arxiv.org/pdf/2007.10313). The dense arithmetic-box upper bound is prior work of [Goel, Section 7](https://hexagonmath.org/2612.04101v2). The final extension using his Theorem 6.1 is conditional. No audit of the full general inverse theorem or the full ordinary-distance preprint was performed.

## Reproduction

Use Python 3.10 or newer with assertions enabled. No third-party libraries are required. Run from this directory in Bash with pipe failures enabled.

~~~bash
set -eo pipefail
python3 -B check_operator.py | diff -u operator-results.txt -
python3 -B check_motions.py | diff -u motion-results.txt -
python3 -B check_boxes.py | diff -u box-results.txt -
(cd ../arbitrary-plane && python3 -B check.py | diff -u results.txt -)
(cd ../arbitrary-plane && python3 -B check_cone.py | diff -u cone-results.txt -)
~~~

- [Operator checks](check_operator.py) compare independent path histograms through length four with and without injectivity, degree pruning, projective intersections, block collision matrices and exact finite spectral bounds on grids through 100 points. [Output](operator-results.txt). The numerical diagnostics use the loopless matrix and natural log of $n$. Loops are tested separately.
- [Motion checks](check_motions.py) explicitly construct both isometries of each matched segment, count their richness, and verify both arm restrictions, the degree products, rearrangement and the comparison law using rational arithmetic. [Output](motion-results.txt).
- [Arithmetic checks](check_boxes.py) exercise the binomial minorant and majorant, a cubic-field residue example, and a finite Gaussian sieve with fixed prime choices. Small boxes also test the worst pair of subsets of half the ambient size by enumerating pin sets and minimizing over targets. The finite sieve goes through all relevant split primes and differs from the proof's truncated sieve. [Output](box-results.txt).

All five scripts reproduced their recorded output. Each PDF was built with two passes of pdfLaTeX, checked for unresolved references and overfull lines, and inspected for layout. To rebuild with TeX Live, run the following in this directory.

~~~bash
set -e
for name in operator dense boxes
do
  pdflatex -interaction=nonstopmode -halt-on-error "$name.tex"
  pdflatex -interaction=nonstopmode -halt-on-error "$name.tex"
done
~~~
