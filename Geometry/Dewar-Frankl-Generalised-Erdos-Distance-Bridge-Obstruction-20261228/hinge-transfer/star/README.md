# Three arms at one center and branching trees of bridges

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
