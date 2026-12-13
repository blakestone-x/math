# Review of two-copy counts in the tenth greedy gap

**PASS · 13 December 2026 · Internal adversarial review**

I found no blocking defect in the [density package](../Greedy-Bh/tenth/cost/density/README.md). The conclusion is an exact formula for $h\ge10^{30}$, with a common limiting proportion on the 25 classes outside $S=\{1,5,11,15,21\}\pmod{30}$ and zero counts on $S$. The two claimed least eventual quasipolynomial periods pass the checks below. The numerical onset is sufficient. Its optimality remains open.

## Scope and replay

I assembled the [prior tenth-term code](../Greedy-Bh/tenth/tail/tenth.py), [ninth-term code](../Greedy-Bh/ninth/ninth.py), eighth-term formulas and the required sixth through eighth digit tables from the repository. I ran the new [replay](../Greedy-Bh/tenth/cost/density/replay.py) in a separate directory. The coverage, geometry, periodic and point-audit transcripts all matched. The staged code and transcripts agreed byte for byte with the files tested. I checked the staged manuscript and README against them. The review assumes the earlier minimality proofs through the ninth positive term. It does not require the earlier tenth-step cover to establish the new tail result.

## Collision budgets and contacts

Padding with zero after cancellation proves both directions of the signed criterion. Equal multiplicities of the new point in a nontrivial collision would already contradict the old $B_h$ property. Including the coordinate $m-\sum v_i$ makes the full positive cost equal to $\max(P(v),m+N(v))$. This justifies all four permutations, including those moving the zero-weight slot. The kernel generation uses elimination from the largest weight down, with unit pivots and $w_1=1$.

I recomputed the model assignment at all 600 residues and solved for the column changes by rational matrix inversion. Their determinants have absolute value one. I checked the affine steps and transformed errors on 2,500 ordinary and 1,800 special representatives. The maxima in total absolute error are $28607/200$ and $68363/1200$ respectively. Independent descending enumeration with coefficient trials from $-50$ to $50$ gave the nine primary contacts in each model and none for two or three copies. The inverse row-sum bound of 10 already bounds each limiting coefficient by 40 at these multiplicities. My contact determinants were 12 and 30. In each case the final inverse numerator row has a component one and all components positive. Its congruence cuts out the entire image lattice by index. Thus minimizing the top slack really gives all candidates in the minimum layer.

At $10^{30}$ the pivot error $200$ plus seven earlier contributions bounded by $4(h+200)/h$ each gives the claimed ratio error below 240, using downward weight ratios bounded by $4/h$. For a possible shift the inequality $Z\le10(4+200Z/h)$ implies $Z\le41$. Errors in the target and the finite matrix then sum to less than one unit after scaling. Integrality of the limiting costs rules out all other shifts. Since the proposed endpoint exceeds $hW/4$, higher multiplicities cannot hit it.

## Real cover and the endpoint

The normalization uses the first three slope columns, whose first two columns are unit vectors. Thus reducing the third entry first and then the other two stays within the coefficient bound of 100. The perturbations after clipping, adding a trial shift and charging the last entry consume less than the reserved two units even at the larger scale. In a primary box only the first eight entries may each consume 500 units of the inactive margin. The last entry stays nonnegative and its possible increase above the target is negligible. The strict integral margin above 4,000 suffices.

The [cover](../Greedy-Bh/tenth/cost/density/cover.cpp) uses upper costs at opposite corners. Each cut saves the full required excess by changing one coordinate. The retained equality planes and overlapping children preserve real boundary points. Discarding a trial alone cannot close a box. Secondary rows apply to the same coordinates, and the alternate lower bound for a negative row remains valid without signs. The 32-bit arithmetic has ample room even under $800G$.

The supplied replay closed 5,992,791 ordinary boxes and 4,645,997 special boxes. In a private copy I reversed the trial order and resolved ties in the longest-coordinate split toward the last coordinate. This changed both trees. The variant closed 5,986,069 ordinary boxes with 1,741 primary and 51,289 secondary leaves, and 4,674,611 special boxes with 6,054 primary leaves and no secondary ones. Thus the five special classes receive a one-copy proof throughout the earlier open gap. This is a second subdivision using the same rules.

## Geometry and exact counting

I entered the thirteen signed supports, constants and shifts from the manuscript, checked their dot products, and used separate exact FLINT determinant and inverse calculations for all subsets of the fourteen inequalities in each dimension. I found 100 vertices in dimension nine and 122 in dimension eight, with fourteen active facets in each case. All vertices are simple. The positive dependencies, the first square ranks and strict slacks ensure bounded full-dimensional polytopes. The determinant bound gives limiting nonzero slack at least $1/9!$. At the stated threshold $h/(288000\cdot9!)>10^{14}$, which dominates every finite slack error. This protects the infeasible bases too.

I recovered the coordinate extrema, fourteen trial shifts in the rounded box, the remaining negative-form margin 3,988 and the two-copy maxima $244314$ and $1263728/5$. Distinct points giving the same integer would have their digit differences in the kernel and first-eight norm below $h/20$. The inverse bound then forces an integral shift of norm strictly below one. At $y_9=Q$, the seventh digit is lower than the accepted candidates by more than $0.1h$ and the difference has magnitude below $0.24h$. This gives the inclusive cutoff $y_8\le r_*$ because $w_8/w_7>h/4$ and the earlier-weight tail is bounded by $120w_7$. The bulk and the cut layer are disjoint.

I recomputed the pulling sums by absolute homogeneous determinants, then repeated with the vertex order reversed.

| Dimension | Submitted order | Reverse order |
|---|---:|---:|
| 9 | 3,292 | 3,138 |
| 8 | 5,981 | 4,017 |

Both orders returned the exact volumes in the [transcript](../Greedy-Bh/tenth/cost/density/geometry.txt). Simplicity guarantees each nonempty intersection used in the pulling recursion has codimension one in its current face. The top layer contributes at most degree eight. Dividing the bulk coefficient by the independently computed gap coefficient $1075251541/379687500000$ gave

$$
\rho=\frac{379419642840052466110916467576270914409}
{8056867684185347281884830321025157693440000000000000000000}.
$$

## Period and stress checks

In each vertex cone the kernel of the inverse numerator modulo $d$ is the image under the basis matrix of the integer lattice, so the slack residues have index $d$. Rescaling the exponential parameter separately in each cone preserves its constant Laurent coefficient. The translation by 36,000 moves each apex by $v/8$. The two denominator least common multiples from my vertices are 8,288,280 and 360,360. Their divisibility gives the global upper period $298378080000$. Restriction to $30n+r$ gives $9945936000$.

I also computed the obstruction differences over $\mathbb F_{1000000007}$ with character $(1,11,11^2,\ldots)$, constructing the exponential series and inverting the product of cleared denominator series directly. I recomputed the top-layer minimum by a one-dimensional minimum-cost recursion over the slack weight and checked the apex drift at each witness. All 175 differences agreed modulo the prime with the submitted exact rationals and were nonzero. Nine witnesses needed a later argument than the progression origin. The seven tested primes are precisely the prime divisors of both proposed periods. Equality on an infinite common refinement would force equality of polynomial constituents. Therefore each prime quotient test excludes its entire family of proper divisors.

In damaged copies the tests rejected a changed facet shift, a truncated cover input, a negative pivot and a changed period transcript. The calculator rejected $10^{30}-1$. Changing the declared period to $P+1$ exposed a limitation of running the obstruction script alone. Its floor quotients stay unchanged for that mutation. The separate geometry divisibility check rejected it, and the altered period header also differs from the recorded transcript. Use the full replay. This does not affect the submitted period, which is exactly divisible by the required factors.

These are internal checks on an AI-assisted computational proof proposal. They provide no formal verification, external peer review or assessment of priority.
