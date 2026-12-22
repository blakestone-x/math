# Same-history ordering fails before path ordering does

For the two offspring laws in [the weighted-cloud theorem](theorem.md), start all particles at one site. After removing the common drift of (-d) per generation, dark children stay in place and bright children advance one lattice unit. Thus every front increment is zero or one. Let (H) be the observed sequence of front increments.

**Exact finite check.** With (N=7) and (H=11101), the conditional probabilities of a rise on the next step are respectively
\[
 \frac{2166463808602742178496215416150816332655}{8222580547762521034236976599493720274744}
 <
 \frac{767759769352544619073645069}{2911613245978405761209335808}
\]
for A and B. The probabilities are about 0.26347736 and 0.26368879. Both histories have positive probability. The direction likewise reverses at (N=8,9) with (H=1101). Yet, for (N=7), the law of the entire six-step vector of **cumulative front displacements** in A stochastically dominates the corresponding law in B in the coordinatewise order.

## Reproducible verification

- Run `node check-hazards.js`. The state is the histogram centered at the front. Enumerate all family assignments with integer product weights, discard everything below the top (N) ranks, and filter transitions by the specified increment. The surviving state mass after the last prescribed step is the denominator in units of the common law denominator to the power (N|H|); row sums for an additional rise give the numerator in units for one further step. Compare integer cross-products.
- Run `node check-six-step-transport.js`. Independently enumerate labeled positions before recentering. Each side has 64 paths, with mass scaled to the same total (56^{42}). Make a bipartite flow graph with one vertex per path per law, source/sink capacities equal to the path weights, and a cross edge exactly when the A path has at least the B cumulative displacement at every time. Integer augmenting paths ship the entire mass. Dividing the flow by (56^{42}) is a coupling supported on ordered paths.

The first fact rules out extending the pointwise conditional-rise comparison of [the two-particle theorem](../4316-two-particle-order/theorem.md). The second shows why it does not disprove trajectory ordering: an ordered coupling need not match the same prior histories. No minimum failing population or horizon, all-time order, iterable coupling, stationary speed comparison, or speed correction is established here.
