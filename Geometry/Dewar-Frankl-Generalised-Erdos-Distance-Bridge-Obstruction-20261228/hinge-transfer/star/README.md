# Pinned distances and arbitrary trees of bridges

**27 December 2026 · Research drafts for independent review**

The sharp pinned question [Erdős #604](https://www.erdosproblems.com/604) and the formula for all graphs on unrestricted planar sets remain open in these notes. Put $L=\log(2n)$. All logarithms are natural. Counts use distinct points and labeled edges.

## Coupled residues and larger vector lists · 27 December 2026

[Balanced projections](balanced-masks.md) gives a conditional bound $n^2/(\sqrt L\,(1+\log A)^C)$ up to constants in the Gaussian square with a single correlated set of permitted residues, where $A$ is the projection ratio in [the earlier estimate](../../pin-scales/correlated.md). The key is to average over projections that include the changed primes and omit singular primes. [Integer residues](rational-residues.md) supplies alternatives when the ratio grows. Both use the conditional box arguments.

[Arbitrary paired primes](../../all-paired.md), [inert powers](../../split-inert-full.md), [widely separated blocks](separated-blocks.md), [a larger sieve](../../low-patterns.md) and [its logarithmic refinement](../../log-patterns.md) give direct results in the Gaussian model. Their restrictions are different. The first three impose a product across blocks. The latter two allow unrestricted cross-prime dependence under local size bounds.

[Displacement lists for three or more bridges](reduction.md) gives the conditional graph bound under a list with exponent $B<3/2$ for three branching bridges and $B<1/2+1/(3(k-2))$ for $k\ge4$ bridges. The length-by-length test of §2 is more general in the first case. [Reproduce seven diagnostics](../../replay-residue-checks.py).

## Repeated vectors and arithmetic structure · 27 December 2026

These are proof candidates. The graph and sharp pinned applications rely on the stated steps of [Price](https://hexagonmath.org/2612.03581v1), [Zou](https://www.proofforum.org/abs/PF:2026.000053) and earlier work in this project. The graph argument also assumes the dense drawing estimates.

* [Vector lists](popular-vectors.md) and [variable field degree](degree-range.md). If $O(n L^{1/2-\epsilon})$ vectors cover all but $O(n^2 L^{-\epsilon})$ ordered differences for fixed $0<\epsilon<1/2$, the proposed graph lower bound is $n^{v-1}L^{-k/2}$ up to constants with $k$ bridges. The proposed pin sum is at least a constant times $n^2/(\sqrt L\,(1+\log L)^C)$. A power of log doubling can replace the last factor if smaller.
* [Across translates](translated.md). Under a small sumset hypothesis, many translated pieces reduce either to boundedly many arithmetic operations on the base or to the pin problem at the size of the translate list. Sections 1–5 do not use the recent preprints.
* [Light-prime estimates](light-sieve.md), [a large subset with controlled doubling](cluster-lemma.md) and [grid runs](grid-runs.md). On a square grid of $N$ sites with $T=1+\log(N/n)\le L^{1/300}/3$, testing just one side of each split prime up to a fixed power of $2T$ suffices for the proposed sharp pinned bound, with the precise inequalities in the last note. A covering of a fixed fraction by at most $O(n/(2T)^A)$ horizontal and vertical lattice intervals of total length $O(n)$ suffices for a sufficiently large absolute $A$.

Run [check_transfers.py](check_transfers.py) and [check_degree_range.py](check_degree_range.py) with Python 3.10 or later and assertions enabled. Compare the [transfer results](transfers-results.txt) and [degree results](degree-range-results.txt). These finite checks exercise the algebra, exceptional cases and parameter margins. They cannot certify the asymptotic estimates or the external inputs.

## Quantitative dependence on doubling · 27 December 2026

[Finite-degree coordinates and sparse progressions](finite-degree.md) · [Iteration in a box](log-doubling.md) · [Tests](check_degree.py) · [Output](degree-results.txt)

For arbitrary subsets of fixed-rank planar progressions with polynomially bounded coefficient ranges, the proposed lower bound for the sum of positive pin counts is
$$
 \frac{c n^2}{\sqrt L\, (1+\log(|P-P|/n))^C}.
$$
The rank and the coefficient exponent are fixed. No density inside the progression is assumed. When the doubling ratio is polylogarithmic this loses only a power of $\log\log(3n)$ beyond the conjectured order. This is conditional on the arithmetic and pinned inputs detailed in the proofs. It does not remove the dependence on doubling.

## New results to check first

* [Pinned distances on bounded-degree curves](algebraic-carriers.md) and [the line and circle cases](carriers.md). With $t$ real algebraic curves of degrees at most a fixed $D$ covering a positive fraction, the proposed lower bound for the sum of the pin counts is $\gg_D n^2/(1+t^{9/7}n^{-2/7})$, with dependence on the fraction. This gives linear growth per pin on a positive fraction for $t=O(n^{2/9})$. It gives the sharp pinned scale up to $t=O(n^{2/9}L^{7/18})$. The proof uses the published Solymosi–Zahl theorem. It is independent of the arithmetic preprints and requires review of the exceptional algebraic surfaces.
* [All bridge trees](all-trees.md). For **any** fixed connected simple graph on $v$ vertices with $k$ bridges, we propose $\gg n^{v-1}/L^{k/2}$ records if a positive fraction has $O(n/L^\gamma)$ distances for any fixed $\gamma>0$. Even $O(n^2/L^\gamma)$ exceptional pairs are allowed. Separate sufficient conditions use a small auxiliary path count or an initial arithmetic box. These are conditions on the point set. The restriction to paths or a few leaves has been removed from the target graph in this argument.
* [An inverse statement for pins](pin-inverse.md). Under the short-list or auxiliary-path hypothesis, a total pin count $O(n^2/\sqrt L)$ forces, for each fixed $\delta>0$, a positive fraction into a box of parameter at most $L^\delta$. The fraction can depend on $\delta$. [Coarse pins](coarse-pins.md) gives $\gg_\epsilon n^2/L^{1/2+\epsilon}$ for each fixed $\epsilon>0$ under those same hypotheses.
* [Three-arm stars](all-trees.md) now require only a positive fraction of pins seeing $\gg n/L^r$ radii for any fixed $r<5/6$. [Radial concentration](radial.md) gives another sufficient test and necessary conditions for counterexamples. Neither supplies the required estimates for arbitrary sets.

The arithmetic proofs use substantial parts of [Liam Price v1](https://hexagonmath.org/2612.03581v1) and a proposed polylogarithmic pin estimate of [Youran Zou v1](https://www.proofforum.org/abs/PF:2026.000053). Both are recent AI-assisted manuscripts. These results are conditional on those inputs and the indicated repository arguments. Finite checks and internal review do not certify them.

## Proof guide

| Step | Role |
|---|---|
| [Two scales](two-scales.md) | Obtains a first, coarse box from concentration of almost all pair lengths. |
| [Weighted neighborhoods](weighted.md) | Completes local sets without losing control of the number of counts at one pin and radius. |
| [Coarse pins](coarse-pins.md) | Gives a near-sharp pin supply and the start of the iteration. |
| [Box localization](box-local.md) | Supplies the first pin estimates inside a slowly growing box. |
| [Four leaves](box-four.md) | Gives a separate endpoint argument and a displacement deletion estimate used in the next step. |
| [Fine pins](fine-pins.md) | Makes the loss per bridge small enough for any fixed number of bridges. |
| [All bridge trees](all-trees.md) | Combines the estimates, iterates and states the inverse conclusions. |

The [tilted sieve](tilt.md) and [coarse restart](restart.md) record intermediate arguments with different dependencies and weaker thresholds. The earlier notes below remain as a record of those steps.

## Reproducible checks

Run each Python script from this directory with Python 3.10 or newer. The algebraic coefficient check uses SymPy. The tests cover finite models and arithmetic margins only.

| Test | Recorded output |
|---|---|
| [Line and circle eliminations](check_carriers.py) | [Output](carriers-results.txt) |
| [Algebraic curve identities](check_algebraic_carriers.py) | [Output](algebraic-carriers-results.txt) |
| [Weighting and affine lines](check_weighted.py) | [Output](weighted-results.txt) |
| [Inverse and radial estimates](check_inverse.py) | [Output](inverse-results.txt) |
| [Two scales](check_two_scales.py) | [Output](two-scales-results.txt) |
| [Four leaves and residue classes](check_box_four.py) | [Output](box-four-results.txt) |
| [Tilt and restart](check_tilt.py) | [Output](tilt-results.txt) |

---

## Earlier work on three arms at one center and branching trees of bridges

**27 December 2026 · AI-assisted research drafts for independent review**

Consider $n$ distinct points $P$ in the Euclidean plane. Let $L=\log(2n)$ with natural logarithms. Write $D_x$ for the number of positive distances from $x$ into $P$. Count distinct ordered triples
$$
 N_\star(P)=\#\{(|x-a|,|x-b|,|x-c|): x,a,b,c\in P\text{ distinct}\}.
$$
The three arms must share their center. The center can vary from one record to another.

## Main conditional results

**Three-arm star.** If a fixed positive fraction of the points have $D_x\ge c n/L^r$ for fixed $c>0$ and $1/2\le r<\log 2=0.693147\ldots$, we propose
$$
                     N_\star(P)\gg n^3/L^{3/2}.
$$
For example, taking $r=0.69$, using only the radii of one qualifying point would give exponent $2.07$. The argument uses the different centers together to reach $1.5$. At that scale an upper bound by a fixed multiple would force a positive fraction of the points into a bounded-parameter arithmetic box, hence bounded additive doubling on that fraction.

**Paths and subdivided stars.** For a fixed connected simple graph $G$ with $v$ vertices and $k\ge3$ bridges, contract the components left after deleting the bridges and restore the bridges to form a tree. Suppose the tree has at most three leaves. We propose the [square-grid order](../../Every-Fixed-Graph-Exact-Square-Grid-Law.md)
$$
                 |\mathcal D_G(P)|\gg n^{v-1}/L^{k/2}
$$
for labeled injective edge-length records under **any one** of the following hypotheses on **some** fixed positive fraction of the points. The exponents are fixed. The auxiliary graphs need not occur inside $G$.

| Sufficient upper bound on that fraction | Exponent required |
|---|---|
| $O(n/L^d)$ distinct distances | $d>1-\log 2=0.306852\ldots$ |
| $O(n^{u-1}/L^g)$ records of a fixed $u$-vertex graph with two bridges | $g>3/2-\log 2$ |
| $O(n^{u-1}/L^g)$ records of a fixed $u$-vertex graph with three bridges in series | $g>4/3$ |

Auxiliary graphs are connected and simple. These tests also give the same inverse conclusion under a matching upper bound. For instance, a counterexample sequence to the proposed lower bound for the plain star would have to have both very few high pins and many distances on every fixed positive fraction. For each fixed $\epsilon>0$ the fraction of pins seeing $\ge n/L^{\log 2-\epsilon}$ radii would tend to zero, while the number of distinct distances on every such subset divided by $n/L^{1-\log 2+\epsilon}$ would tend to infinity. Those two requirements have not been shown incompatible in the plane.

**Status.** The thresholds are sufficient conditions. The unrestricted star, the sharp pinned Erdős problem [#604](https://www.erdosproblems.com/604), and the universal graph formula are open in this work. The proposed sharp results use substantial intermediate arguments of [Liam Price, *A proof of the planar Erdős distinct distances conjecture*, v1](https://hexagonmath.org/2612.03581v1) ([PDF](https://hexagonmath.org/pdf/2612.03581v1), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)). That is an AI-generated preprint. Its ordinary distance conclusion alone would not give these transfers. We have not independently certified it, the earlier repository reductions, or all their dependencies. No claim of peer review, formal verification or priority is made.

## Proofs and limitations

1. [The initial step](start.md) projects a small star count to a hinge bound on the high pins. A witness for the first two lengths can use a third leaf anywhere in the original set. The strict margin at $\log 2$ is needed to keep enough segments in the first sieve.
2. [After the first sieve](after.md) bounds third and fourth moments. One arm can be averaged over the sieve choices while two others use a fixed choice. This supplies a rectangle estimate strong enough for the iteration.
3. [Bridges attached at distinct vertices](branching.md) proves a three-bridge version with an explicit precaution about the pin hypothesis when all three outer components are nontrivial. It gives the calculation for one, two or three actual attachment vertices.
4. [Entering the first box](entry.md) proves the three tests above. It connects the new reductions to [the parallel proof for trees with at most three leaves](../../branching-and-pins/spider.md). It also gives a sufficient hereditary pin bound for longer subdivisions.
5. [An incidence estimate by orienting segments](orientation.md) gives a separate estimate on arbitrary planar sets, independent of the arithmetic reduction. It keeps a radial second-moment term and gives a refinement tracking partial symmetries. [A construction in growing dimension](obstruction.md) and [two sharpness tests](sharpness.md) show the limitations of relying only on the comparison estimates. These are not planar counterexamples.

## Verification

Run `python3 -B check_star.py` in this directory. [Source](check_star.py) · [Recorded output](results.txt). The checks use exact integer or rational arithmetic for the stated margins, projection on subsets of a small grid, the orientation inequality at stationary weights on a square, and mixed weighted comparisons on three attachment patterns of a triangle. The [earlier checks](../next/README.md) cover the path reductions separately. These tests do not certify asymptotic statements, the random constructions or the external inputs.
