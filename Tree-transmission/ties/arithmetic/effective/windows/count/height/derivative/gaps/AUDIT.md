# Proof dependencies, checks and limitations

13 December 2026 · Author's record

The project snapshot for the inherited arguments is [7af6e305](https://github.com/blakestone-x/math/tree/7af6e305b0d6a90be98c52f366cc082f97c020fb/Tree-transmission/ties). The two independent parts here are an effective score bound on one quadratic relation and an exhaustive finite census. Their combination yields the two height exclusions.

## Sources and scope

| Input | Role |
|---|---|
| [Unit-arm crossing](../../../../../../../proof.pdf), pp. 3–5 | Score formula, monotonicity, convexity, endpoint estimates and the two tests bracketing the small-score range |
| [Arithmetic](../../../../../../proof.pdf), pp. 5–6 | Small-order census through $2^{32768}$, strict near misses in the strip and qualitative sharp gap result |
| [Effective reduction](../../../../../proof.pdf), pp. 2–4 | Rounding bounds and geometry of the residual directions at infinity |
| [Height](../../proof.pdf), pp. 2–7 | Norm forcing the top part of a relation and the fixed-slope octic argument |
| [Derivatives](../proof.pdf), pp. 3–11 | Integral jet determinants, the previous sieve and the obstruction to applying only the strip |
| [Stacks Project, Situation 53.6.2](https://stacks.math.columbia.edu/tag/0B5D) and [Lemma 53.22.4](https://stacks.math.columbia.edu/tag/0E3D) | Surjectivity on jets of a proper integral curve with rational constant field |

The earlier finiteness and strip obstruction use the Subspace Theorem. The two new proofs do not require it. The finite argument relies on the inherited small census and the exact score and strip, independently of the new surface geometry.

## Variable score checks

- [geometry.py](geometry.py) recomputes $F=9D$ and the Jacobian at infinity. The shifted cubic is $F-9D$, so the chart changes only by $-162Dt^3$. The symbol `q` in the eliminations stands for the integer score.
- The direction $O$ would require a nonintegral score in each of 88 cases. For a finite slope the program computes the quadratic/cubic resultant in the intercept using a pre-expanded symbolic resultant. Both signs of $v$ would force simultaneous vanishing of its constant and linear remainders. Elimination of the score gives degree 37. The certificate gives a prime where the primitive leading coefficient survives and every residue gives a nonzero value. The reciprocal direction is handled by a separate coprimality calculation.
- A single line imposes only one sign condition. The degree-27 polynomial in the slope has coefficient degree at most four in the score. The top two coefficient polynomials have constant gcd. The largest absolute coefficient row sum is 78,185,794,523,793,046,869,505,398,613,608,960. Thus the rational root theorem bounds the primitive pair even if the leading term drops after substituting the score.
- [examples.py](examples.py) exhibits 12 line sections, nine on nonzero shifts. For instance, the line $(k,p,u)=(2-Z,Z,Z-2)$ occurs at $(d,e,h,D)=(0,0,-2,-8)$. This disproves simply reusing the list of lines of the zero-score surfaces. These are identities on the shifted cubic and quadric. No admissible tree point on those lines is claimed. The same script sums distances to check both ties and their four immediate neighbours.
- The degree-five argument uses the ideal of the linked quintic. The proof does not assume smoothness of the cubic for all shifts. The rational point lies on the component through the distinguished branches by a complex disc verified before interpolation. This checks that the constant field is rational.
- Review corrected the independence argument on page 9. On the plane cubic alone, $x^2=2$ also allows $y=0$. The residual line is rational, and removing its direction and the four simple conjugates leaves a single rational point at infinity on the quintic. Thus $x$ is rational there and $x^2-2$ is nonzero.
- [check.py](check.py) repeats the coefficient estimates over all shifts and the vertices of the normalized quadric cube, the analytic inequalities, integer matrix dimensions, determinant bounds and exponent comparisons. It uses $U^{1/3}$ in the column scale and $U^{1/2}$ in the derivative cost. Treating these as the same scale would lose control of the displacement term $162Dt^2$ after dividing the equations by the branch parameter.
- The first gap implication uses the sharper degree-six and degree-five bounds separately. Inserting the larger exponent of $H$ and the larger exponent of $U$ simultaneously into that implication would be insufficient.

## Finite census checks

- Before the new run, the author replayed the preceding [symbolic checks](../check.txt), [stress cases](../stress.txt) and [full prior sieve](../sieve.txt) and matched all three transcripts. The [new prefix](prefix.txt) reproduces the previous retained totals 6,603,316 and 6,599,205 with much smaller trial counts.
- The approximate continued fraction step is only a choice of unimodular basis. Completeness follows from the exact determinant, coordinate error bounds and checked ranges at every block. Carries can change when representatives are recomputed at a new precision. The proof does not use exact identification of the continued fraction digits or of the true radical fractional parts for the translated origins.
- The program retains exact integer coordinate residues modulo $2^{64}$ for both basis rows and both origins. The phase calculation uses 80 fractional bits and unsigned 128-bit arithmetic. A runtime check ensures that each floor needed for an actual tie is stable. Signed fixed-point lattice products are bounded separately. The implementation checks the large entry of the scaled error matrix before reconstructing it in a signed 128-bit integer.
- The [diagnostic](verify.txt) recompiles for a shorter range with undefined-behaviour checks. It reconstructs the complete matrices, both integer coordinates, the two normalized coordinates to their certified tolerances, all three rounded cutoffs and the modular score at the 87,489 retained points. This shorter check supplements the proof for the [full range](sieve.txt).
- The small-order certificate and the new run overlap. Both endpoints of the enlarged coordinate intervals are tested. The final block starts at $2^{25\,000\,000}$ and is deliberately extra. Counts include points admitted by the enlarged box, so they do not count exact near ties.

## Limits of the covering route

Pigeonholing the six small integers in the [height paper](../../proof.pdf), p. 8, gives only $O(K^{1/5})$. The strip on its own forces $H>K^{1/9-\varepsilon}$ eventually, with no effective threshold. It has infinitely many strict near misses. Thus an argument producing $H\le K^{1/31}$ for every sufficiently large point of the strip is false. The exact zero-score question survives this obstruction. No counterexample to the two-tie conjecture, absolute last-order proof, priority claim or formal verification is asserted.
