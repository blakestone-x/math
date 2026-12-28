# Permutation-game nucleolus: ordinary polynomial algorithm and partitioned hardness

The [Benedek–Biró–Csáji–Johnson–Paulusma–Ye EJOR 2026 paper, §5](https://doi.org/10.1016/j.ejor.2025.12.046) asks for the complexity of the nucleolus of permutation and partitioned permutation games. This packet proves the entire ordinary weighted branch: exact deterministic polynomial time for rational utility matrices, including the literal [Reduction Research Q076](https://codingthrust.github.io/problem-reductions/open-questions/permutation-game-nucleolus-to-linear-programming.html) rational LP reduction. On the core, span-avoiding least excess is exactly a shortest nonzero directed cycle, enabling the lexicographic LP stages. Existing Ebert–Ellerbrock general LSA-MinExcess reduction and Hörsch et al. directed nonzero cycle algorithm are mandatory credited tools; no new general oracle claim.

[Proof](Proof.md) · [Cold audit](Audit-Geometry.md) · [Second audit](Audit-Director.md) · [Exact finite checker](verify.js). Independent Node replay of 750 seeded small instances passed; this checks the separation identity, not arbitrary full LP outputs. The ordinary proof is separate from the partitioned theorem below. Internal proof audit, not external acceptance or medical advice; priority provisional.


## Partitioned games: exact hardness even unweighted at width ≤6

[Full partitioned proof](Partitioned-WidthSix.md): the same source's other OP1 branch is NP-hard to compute, even on unweighted games where each owner has at most six vertices. Reduction from the source's width-two hard core-membership instances uses exact complete-owner clone chains and a disjoint privileged bonus cycle. Exact nucleolus equals 3·1 iff source tested allocation in core. Exact computation has FP^NP upper and Turing completeness. No width 2–5 threshold claimed here, no approximation hardness. [Independent cold audits](Partitioned-Audit-Geometry.md), [two](Partitioned-Audit-Director.md) and [three](Partitioned-Audit-Prior.md). Both ordinary and partitioned branches addressed with different computational outcomes. No clinical or allocation-system advice.


## Weighted width two and unweighted width four: stronger hardness

[Exact strengthened theorem](Partitioned-WidthTwoFour.md): the same source's restricted Exact 3-Cover allocation can be perturbed to enforce a strict positive gap on every proper coalition in NO instances. Complete-owner clone chains yield NP-hard exact nucleolus already for specified directed-graph games with positive integer weights and width exactly two, sharp against ordinary width one. Unweighted width≤4 follows via private two-cycle uplift. Width2–3 **unweighted** remains open here. No complete-zero-matrix convention assumed for the weighted graph; missing arcs forbidden, dummy zero loops for unused vertices only. The earlier width-six proof above remains a separate simpler antecedent, not a separate named problem count. [Independent audit](Partitioned-WidthTwoFour-Audit-Geometry.md), [second audit](Partitioned-WidthTwoFour-Audit-Proof.md), [director audit](Partitioned-WidthTwoFour-Audit-Director.md). No historical-priority or human-peer-review claim.


### Actual clone-chain core verified in Lean
[Formalization and replay](Lean-CloneChain/README.md): arbitrary finite chain lengths, exact projection/lift inverse, all-or-nothing activation and coalition gate. 28 declarations independently replayed; this does not formalize the weighted sum, X3C gap, or nucleolus classification.


### Weighted clone and source arithmetic verified in Lean
[Weighted clone extension](Lean-WeightedClone/README.md) independently replayed 70 declarations, including 42 beyond the first gadget. Actual weighted-value preservation, coalition cardinality and width-two fiber, exact rational count-case gap and equal-efficient uniqueness are formalized; graph combinatorial count/no-cover implications and full complexity theorem remain outside formal scope.


### Literal X3C graph and both gap directions in Lean
[132-declaration exact graph formalization](Lean-X3CGraph/README.md) independently compiled and imported. Actual graph counting and exceptional no-cover exclusion now proven, not hypotheses. Explicit YES witness gives negative slack; NO exact gap positive for all feasible proper coalitions. Full grand packing and complexity/nucleolus not yet formalized in this packet.


### End-to-end mathematical weighted width-two reduction, 309 Lean declarations
[Literal reduction and solver map](Lean-Literal-Reduction/README.md) has now independently replayed all exact modules and imports with no admissions. The mathematical reduction is complete: standard restricted X3C, literal computable graph and bounded integer weights, actual characteristic values, both efficient and imputation lex nucleolus, and exact Boolean reverse map. Cardinalities 3888m³ players, 7776m³ graph vertices, positive integer edge weights≤432m². The formal complexity-class inference and machine runtime proof remain prose, and unweighted width four remains outside this formal scope.


[Executable enumeration and polynomial charged-work model](Lean-Literal-Reduction/Enumerator-README.md) now independently checked: 388 cumulative declarations, 776 axiom reports. Declared conservative word-table charges only, not actual machine runtime nor complexity classification.
