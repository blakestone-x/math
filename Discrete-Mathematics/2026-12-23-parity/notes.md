# Checks, limitations and research decisions

23 December 2026 · [Earlier decision log](../2026-12-23-exact-degrees/decisions.md) · [Original shortlist](../2026-12-23/README.md)

## What changed

The earlier [parity sketch](../2026-12-23-frontiers/circulants/parity.md) used a diagonal sequence, class counts and primes in short relative intervals. It remains **INFORMAL PROOF**. This release proves the same coefficient with a finite construction. We used the first horizontal coordinate to fix the sign, the second one to select a slope, and two candidate primes to avoid the chosen graph order. The argument uses the earlier verified exact-degree theorem for the starting coefficient and for completing a finite certificate. A separate proof strengthens the conclusion to paths and jump deletion.

**LEAN-VERIFIED** The [build transcript](verification.txt) records 42 compilations and 48 dependency reports with the three standard Lean axioms only. The pinned Mathlib revision is `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. The [script](verify.sh) compiles each local proof file into a fresh directory. The work uses no `sorry`, `admit`, new axiom or native decision procedure. The source comparison on each problem page is a human-readable interpretation. Research priority is outside the proof.

A supplementary invocation of Lean 4.36.0's `leanchecker` on `GraphTheorem` and `ComparisonStrong` together exited with a segmentation fault. The cause is undetermined. Running the two modules separately with a larger process stack succeeded for each. The standalone source build also reproduced the transcript byte for byte. As an additional check, [kernel.sh](kernel.sh) uses [Lean.Kernel.Environment.replay](https://github.com/leanprover/lean4/blob/v4.36.0/src/Lean/Replay.lean) to replay all 547 local declarations together against the imported external environment. [This check passed](kernel.txt). As with Lean's own `leanchecker`, the trusted kernel is Lean's.

## Attempts to exceed the coefficient

**LEAN-VERIFIED** [ceiling](lean/ComparisonStrong.lean) shows that $2x/(1+x)^2\le\sqrt2-1$ on $0\le x\le\sqrt2-1$. This rules out improving the guarantee by further applications of that numerical recurrence alone.

**FAILED** [search.cpp](search.cpp) tests symmetric subsets of cyclic groups with $d\le20$ labels and at least one orbit of size two. The desired parameters are $w/d^2>\sqrt2-1$, with every nonzero residue expressible by two labels in different negation orbits. This is the sufficient base pattern behind the [order-130 construction](../2026-12-23-frontiers/circulants/construction.md). It allows one special orbit to handle the zero layer. The search found [no witness](search.txt). This computational experiment supplies no general upper bound and has no Lean exclusion proof.

For $t$ opposite pairs and $f$ fixed labels, $d=2t+f$, there are at most $2t(t-1)+2tf+\binom f2$ eligible unordered sums. This bounds the orders to inspect. With just one fixed label in even order, translating by the half-turn lets us use zero. Track residues up to sign. After $j$ pairs, at most $(t-j)(t+j-1+f)$ additional residue classes up to sign can be reached. The program prunes if this is too few. We also remove equivalent sets under multiplication by units. If the smallest gcd of a chosen nonfixed label with $w$ is $g$, some unit carries such a label to $g$. Indeed invert its quotient by $g$ modulo $w/g$ and choose the lift coprime to the remaining primes in $w$ by the Chinese remainder theorem. Every other positive representative is at least $g$. If $g=1$, minimize the second representative among these normalizations. No ratio of another label to an invertible label, read up to sign, can be smaller than that second representative. The program rejects a prefix violating this condition. The 128-bit set tracks sign classes and the input limit prevents exceeding the array bounds.

A separate search without the second-representative test returned the same negative outcome through 19 labels, and a direct search without unit scaling did so through 16. Only the final search code is needed to reproduce the table.

**FAILED** We did not extract a better coefficient by symmetrizing [the sharp directed result](https://arxiv.org/abs/2612.35261). Its Theorem 3 allows a directed two-basis with a sparse difference set. Adding both signs introduces many pairs whose differences occupy very few residues. The parity proof also leaves the odd-plus-odd sums unused as a source of savings. A next question is whether an odd part that still covers all mixed targets can repair a positive fraction of the even targets and permit a smaller even part.

**LEAN-VERIFIED** The stronger direction that did work is [uniform multiplicity](robust.md). The projection-zero case needs a different count. Using only the projected labels would make the degree threshold depend more heavily on the multiplicity. Counting all lifted first jumps allows $D\ge mK$ with $K$ independent of $m$.

## Small checks

* [pilot.py](pilot.py) exhausts the relevant pairs of slopes and projected points on three small parameter sets. The largest test missed 4,278 of 55,867 projections, all in the predicted exceptional classes. Some spacings in these tests are smaller than the sufficient factorial spacings. The tests address the local arithmetic only. [Output](pilot.txt).
* [path_tests.py](path_tests.py) checks reflection in the exceptional repair box. With $q=4,p=8,r=3$, the local rule fails at $(2,4)$. This test lies outside the final coprimality hypotheses. The proof explicitly arranges $q>4$. All 2,584 tested boxes with $q\ge5$ passed. The script also checks full cyclic inverse images for $m=1,2,3,4$, including shared prime factors, and all choices of $m-1$ forbidden jump types for the chosen small seeds. [Output](path_tests.txt).

From this directory, use Python 3 with assertions enabled and a C++17 compiler. The PDF can be rebuilt with [brief.py](brief.py).

```sh
set -eo pipefail
python3 -B pilot.py | cmp - pilot.txt
python3 -B path_tests.py | cmp - path_tests.txt
mkdir -p .replay
g++ -O3 -std=c++17 search.cpp -o .replay/search
.replay/search | cmp - search.txt
python3 brief.py
```

## Repeat literature search

We started with the [earlier source review](../2026-12-23-frontiers/circulants/prior.md). Follow-up queries used arXiv, Crossref, DataCite, OpenAlex, Semantic Scholar and GitHub, including 2026 AI-assisted papers and public Lean submissions. They combined “undirected circulants”, “diameter”, “0.414”, “sqrt2”, “Jia”, “symmetric bases” and “parity”. After deriving the stronger theorem we searched combinations with “common neighbors”, “disjoint paths”, “generator pairs”, “robust”, “wide diameter” and “fault”. Some metadata services timed out or returned 503. No external priority claim follows from these searches.

* [Jia–Shen, arXiv:2612.32407](https://arxiv.org/abs/2612.32407) gives the directed parity map. [Jia–Shen, arXiv:2612.35261](https://arxiv.org/abs/2612.35261) credits Cinna Davis with OpenAI Codex and achieves the sharp directed coefficient. Their directed statements do not impose inverse closure.
* [Truth Mines #892](https://github.com/tomato414941/truth-mines/pull/892) reports a common fixed-diameter limit for exact and approximate undirected covers. [Solved Conjectures #51](https://github.com/vincentkoc/solved-conjectures/pull/51) reports an exact-degree limit in diameter two using symmetric lifts and repair. We claim no priority for convergence or that general method.
* [Ishii et al.](https://doi.org/10.1016/j.dam.2022.12.007) study degree, diameter and disjoint paths. We corroborated the citation in the metadata and used the [repository's exact robust definitions](../Robust-Circulants-Disjoint-Paths-0415/README.md) for the comparison. The repository's large-diameter theorem is distinct from the uniform diameter-two result here.
* We found no independently matching proof in the returned records for the undirected square-root coefficient or the uniform robust transfer. The square-root bound was already stated in this repository. Neither formal checking nor this search establishes first discovery.
