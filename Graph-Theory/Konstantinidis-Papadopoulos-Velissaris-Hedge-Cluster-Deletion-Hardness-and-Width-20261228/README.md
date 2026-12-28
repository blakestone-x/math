# Hedge Cluster Deletion: exact complexity boundaries for paths, hedge-intersection width and triple packing

Answers specific restriction questions in [Konstantinidis–Papadopoulos–Velissaris, ISAAC 2026, §7](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ISAAC.2026.47) and improves the classification of the preprint Theorem 3.3 underlying connected-triple packing parameter.

- [Exactly two-edge hedges on a simple path](Two-Edge-Hedges-and-Intersection-Width.md): NP/APX hardness; separate at-most-two nonadjacent-edge-hedge construction; weighted FPT for hedge-intersection treewidth via the local constraint formulation. No combined exact-two/matching claim for the path result.
- [Underlying connected-triple packing W[1]-hard](Underlying-Triple-Packing-W1-Hardness.md), strengthened by the [quadratic single-core depth-two forest construction](Quadratic-Forest-W1-Hardness.md) even when every hedge is a matching. This refutes FPT under standard hypothesis FPT≠W[1], not an unconditional algorithmic impossibility or W[1] membership claim.

Both independent mathematical/source audits ([Formal lane](Audit-Formal.md), [Energy](Audit-Energy.md)) passed. Source constraint system, standard graph hardness and parameterized clique priors credited. External review and historical priority remain provisional.
