# Verification, scope and corrections

26 December 2026. This project contains proposed mathematical proofs. Independent internal AI review, exact finite arithmetic and partial formal verification are recorded separately. There has been no external review or submission.

## Reproduction

From this directory the experiments use Python's standard library. The recorded interpreter was Python 3.12.14. Leave assertions enabled. The commands create temporary output outside the committed sources.

```sh
sha256sum -c SHA256SUMS
python3 -B accuracy.py
out=$(mktemp -d)
for name in check determinant triple
do
  python3 -B "$name.py" > "$out/$name.txt" && diff -u "$name.txt" "$out/$name.txt"
done
(cd formal && lake build)
for pass in 1 2 3
do
  pdflatex -interaction=nonstopmode -halt-on-error -output-directory="$out" paper.tex
done
```

The typeset source uses pdfLaTeX with the packages in [paper.tex](paper.tex). Keep [design.tex](design.tex), [finite.tex](finite.tex) and [connected.tex](connected.tex) alongside it. Timestamps and PDF identifiers can differ between builds. The manuscript was rendered to inspect page layout after compilation. The supplement is editable Markdown.

## Proofs and adversarial review

* The main estimates and matching constructions are in Sections 2–5. A reviewer independently checked the falling-factorial normalization, remainder with just one high-mass draw, local mixed norm comparison, deletions, both orientations of the error inequalities, order of limits at unbounded loads and star coefficients. The distinction between a fixed limiting panel size and a growing grid is explicit.
* The two-round extension was challenged separately. The calculation was simplified using the direct bound on the loaded pair gain. This avoids multiplying an unspecified vanishing error by a diverging load. Both models must use the same measured first round. Theorem 6.1 and the interval-intersection lemma specify how a noisy report induces the pair tolerance.
* A separate review of Section 7 examined the conditioning on signs when equality constraints cross, the geometric tails and the replacement of the two scales starting from both ends of a walk. It found no unresolved gap. The condition concerns off-diagonal row energies in both systems.
* One independent argument for the finite bound originally used two deletions, with an avoidable fourth-root loss. Review produced an oriented pair identity, a sum over sets with geometrically decreasing mass and a two-sensor obstruction. A second reviewer checked the multiplicities and refined the estimate for small $q$ by sampling rectangles at different rates. The resulting Theorem 8.2 uses a cubic root. The example in the manuscript uses a direct derivative calculation valid on any nontrivial band.
* The section on connected determinants was reviewed for the permutation cancellation, degree bound, summation of repeated labels by independent sign vectors, cost of the endpoint multipliers and Laurent recursion. A second researcher implemented an exact comparison against permutation enumeration and direct powers. Lemma 9.3 is the part needed to avoid a factor growing with dimension. Its constants can depend strongly on $r$.
* The [third-order supplement](third-order.md) arose from a separate proof effort. An independent reader checked the two triple equations, the normalized operator estimates, randomized tests with clipping, the trace-norm argument and the separation of small hidden weights from large coherent outputs. The final text spells out the projective bound on the off-diagonal difference and the weighted Cauchy–Schwarz step. This longer proof deserves additional scrutiny. Its conclusion for two settings at $r=3$ is separate from Theorem 9.1, which uses four settings at that order.

These checks concern the mathematical arguments. Editorial changes and added clarifications following review were not separately peer reviewed.

## Finite computations

| Artifact | What was checked |
|---|---|
| [check.py](check.py) · [output](check.txt) | 80 panel expectation identities over all subsets in four rational systems, $d_k$ through $k=100$, 6,182 discrete load multisets, 126 exact primal versus dual hull optima, six reciprocal examples, 1,680 trials of the compressed sharp examples, adaptive thresholds on two signal shapes, 17,680 star count and load combinations, and the cubic cancellation at four scales. |
| [determinant.py](determinant.py) · [output](determinant.txt) | 648 coefficient kernels from subset inversion versus signed pairs of permutations on four systems of orders four and five. The dense case attains the proper-subset bound 180 times. Direct load measurements at $u+1$ settings reproduce the transform. The recursive recovery agrees with direct walks for 544 Laurent coefficients. These tests know the model determinants and check the comparison identity. |
| [triple.py](triple.py) · [output](triple.txt) | 1,728 rational checks of ordered triples and loads. All 64 pairs of random sign choices for each of three tensors at three clipping levels. A family of 79 hidden-diagonal discrepancies checks the failure of a proposed shortcut. |
| [formal/](formal/README.md) | Ten finite theorems in Lean 4.19.0. The [build log](formal/build.txt) contains the axiom reports. The proof of the sampling estimates and all global limit claims remain outside Lean. |

The calculator uses a finite slope scan for piecewise linear functions, and a closed expression for the inverse. The simulation part of the checks uses rational arithmetic after converting the approximate square root and logarithmic loads. Floating point is used for the adaptive split, mesh comparisons and decimal summaries. The large star experiments count selected leaves and solve a compressed problem. The tested scalar sweep is a finite grid, with the continuum result proved separately by a quadratic inequality.

## Failure modes worth retaining

1. **Finite accuracy can be far from the limit.** In Section 5's matched family take the first spectral law with weights $5/6,1/6$ at $1,4$ and the second law at 2. Their inverse gap is $3/8$ and mean gap $1/2$. With $k=4$, $q=1/R^2$, the ratio of largest tested absolute discrepancy to its first-order prediction is 2.17147 at $R=16$. This refutes a tentative test envelope of $15/R$ on the deviation from 1. It is 1.00171 at $R=8192$. The exact countercheck for the coarse example is retained. No universal finite constant for the transition curve is claimed.
2. **Singleton errors alone give the wrong numerical coefficient.** For $d=2,w=1/2,T=1$ in Section 8, a first test estimated the normalized discrepancy from the second singleton, giving a limit of 12.5. Direct solution finds a larger discrepancy at the pair with load zero. The corrected check verifies the exact absolute difference $480v^3/((1+v^2)((15/4-25v^2)^2-(45v)^2))$, whose ratio to $v^3$ tends to $512/15$. The first-moment gap divided by $v$ tends to 2. At a third load $1/2$ the pair discrepancy divided by $v$ tends to $1/72$. The order in the theorem is unchanged.
3. **Exact inversion is not a uniform noise estimate.** Taking a small denominator in a reconstruction formula can amplify an entry error. The signed estimates control a spectral statistic without a lower bound on the individual source coordinates. They do not provide a stable estimator of every edge.
4. **A tiny weighted diagonal difference need not imply a tiny output.** Section 8 of the supplement gives models with second moments 20 and 25 and identical gain at load zero on every panel. Their order-three discrepancy at the other load detects what the pair estimate misses.

Next research steps and limitations of the settings policies are listed in the [project index](README.md). See the [literature record](prior-art.md) for what has earlier precedents.
