# Diameter degree at most five in the 17-point Erdős–Pach case

**Theorem.** A 17-point counterexample to the first question of [Erdős–Pach #132](https://www.erdosproblems.com/132) has at most **five** diameter neighbors at each point. The full 17-point problem remains open.

The [diameter-cover obstruction](README.md) implies that such a counterexample has eight distances, at most ten diametral pairs and diameter vertex-cover number at least four. The [previous degree-seven exclusion](diameter-degree-seven.md) therefore bounds every diameter degree by six. Normalize a putative degree-six point to the origin and the diameter to one. Its six neighbors lie in a strict angular arc shorter than π/3, as equality would give a diameter triangle and thus a cover of size three. On this arc the positive angular differences correspond injectively to nonunit chord lengths, so there are at most seven.

The [real collision-rank argument](diameter-degree-six-rank-one.md) reduces the six ordered angles to free rank one or two, by the difference-set lower bound. These cases are exhaustive:
- Rank one with six or seven positive differences gives [fourteen bounded integer shapes](diameter-degree-six-rank-one.md). The exact norm and modular incidence certificate excludes all fourteen.
- Rank one with five positive differences is the [full six-term progression](diameter-degree-six-ap6.md). The exact four-incidence check excludes both possible types of additional diametral pair.
- Rank two attains equality in the planar difference bound and gives [two translates of a common three-term progression](diameter-degree-six-two-translates.md), by [Stanchescu's equality theorem](https://www.fieldsinstitute.ca/programs/scientific/07-08/harmonic_analysis/combinatorics/Stanchescu.pdf#page=31). The bivariate and exact number-field checks exclude all seven order regions.

Every exact check and receipt is linked from its case proof. Thus the degree-six vertex cannot exist.
