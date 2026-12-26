# Research checkpoint · 26 December 2026

## Starting point

The [sharp-deficit draft at ac253a72](https://github.com/blakestone-x/math/commit/ac253a724e9a5ea00ba2f33e2adf8cceed839a65) had settled the proposed $\sqrt{8/3}$ coefficient and base-two logarithmic term subject to review. Its last obstruction was a bounded set of exceptional blocks. Its fixed tree constructions left a second uncertainty. The winner among all graphs might have smoothed away the oscillation seen in each separate construction.

## What changed

* The [paper](paper.pdf) proposes an exact description of the bounded term with uniform error $O(n^{-1/2})$. Put $c_0=\log_2(3/2)-28/9$. The limiting residual interval after the first two terms is $c_0+[-37039/8448,P(48+16\sqrt6)]$, with $-4.25329358709949<P(48+16\sqrt6)<-4.25329358709948$.
* Every sufficiently large minimizer is a tree with triangles at its leaves, with at most 1,066 implicit candidates per order. The current proof uses the electrical reduction, metric inequality and stability estimates of the preceding draft. The [exact inputs](inputs.tex) include bounded total excess degree. A bounded number of exceptional vertices alone would be insufficient.
* Binary merging creates a parameter derivative of the Takagi–Landsberg series. A minimum of 63,261 plan costs reduces to 25 strict winners and one extra plan optimal only at a triple irrational tie. The [density calculation](density.txt) records all 29 transitions.
* For the walk the extra plan wins strictly at $\Theta(\sqrt R)$ orders through $R$. It has nine quartic junctions and a single degree-13 junction. Each ordinary profile has positive transcendental logarithmic density and distinct algebraic lower and upper natural densities.
* The [price theorem](general.tex) gives a uniform one-integer approximation for any positive price floor away from three. At critical growth, changing an explicit price by $1/d$ removes a family of ties of unbounded size.

## Arguments and traps

1. The variance budget need not pay for a single junction replacing an arbitrary bridgeless block. A 12-cycle with every full degree 12 and a fixed entrance is a counterexample. Its residual is $-37/36$, below the residual at a single degree-120 junction. This invalidates the stronger intermediate comparison. It does not refute the graph theorem. Grouping triples at a second level makes the replacement strictly cheaper for any exterior mass distribution.
2. Moving a bounded total degree weight changes each cut by at most $O(1/n)$. Adding this over $O(n)$ edges loses the fixed gain. Compare pushed measures on a common contracted tree instead. The diameter bound makes the total cost change $o(1)$.
3. Bounding path rounding edge by edge similarly loses a logarithm. The signed sum is a depth-weighted discrepancy, and the reverse binary queue has just two consecutive depths. The internal corrections have size $O(1/L)$ in total.
4. A scan of dyadic phases misses the 26th possibility. The strict comparisons use $L=\operatorname{round}((48+16\sqrt6)2^h-26.79)$ and the fractional parameter $0.6056$. Varying that parameter on a fixed small interval gives consecutive winning orders at every sufficiently large scale. No hypothesis on the distribution of the digits of $\sqrt6$ is needed.
5. For the same leaf count the omitted cross term cancels in the limit. The actual arm vectors differ. The [fresh review](reviews/fresh.md) gave an explicit finite bound and a six-run calculation of the margins.

## Audit state and limits

The [verification guide](VERIFY.md) distinguishes the exact calculations from finite examples. Two envelope programs agree. The independent tree enumeration gives 915 unique fixed-degree winners through tree order 18, and the direct arc solves and heap comparisons agree exactly. The [Lean transcript](lean/replay.txt) covers 18 statements. The unbounded graph theorem, enumeration, analytic estimates and general price theorem are not fully formalized. No effective validity threshold is known for the graph classification. Claims are subject to the earlier paper's inputs and mathematical review. [Literature comparisons](PRIOR.md) are provisional, especially for abstract-only records.

## Next questions

1. **Make the graph theorem effective.** Track the constants in the preceding stability proof, then use the explicit gains in the replacement to bound the last order admitting an exceptional block. Even a coarse independent threshold would convert the eventual algorithm into a certified large-order solver.
2. **Resolve the count near a triple crossing.** Can the number of winning orders for the extra plan be estimated to $o(\sqrt R)$ with an explicit leading term that allows dependence on the binary orbit of $48+16\sqrt6$? Start with the piecewise linear discrepancies in [the fresh calculation](reviews/fresh.md). The proof only uses one strict interval of parameters so far.
3. **Classify critical prices.** At $F(d)=2\log_2 d+C+O(1/d)$ the sign and magnitude of the last term matter. Determine when bounded and unbounded optimal degrees can coexist on infinitely many scales.

No submission or external correspondence was made.
