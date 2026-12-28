# Exact local v-numbers and polynomial global computation for every tree

For any finite tree and any allowable cutset T, contract the components C_i of the deleted tree. Choose two distinct outside neighbors for every cut vertex; let A_i be the internal vertices of C_i together with chosen neighbors in C_i, and d_i the number of chosen incidences there. The exact local Vasconcelos number of the binomial edge ideal is

$$v_{P_T}(J_G)=\min\sum_i\max(|A_i|,d_i).$$

The determinant product yields a separator and a rank-one divisibility argument on an acyclic incidence forest gives the matching lower bound. This holds over all fields and with adjacent cut vertices or singleton/two-vertex components. A polynomial-time dynamic program computes every prescribed local value and the global minimum, with an optimal separator.

[Liwski latest v2](https://arxiv.org/html/2610.18213v2) §7.2 already establishes restricted internal-support and two-neighbor lower conditions under (H), plus partial equalities. Dey et al. empty-cut results and [He P006629](https://worldresearchstate.com/research/papers/WRS-P006629/v/1/) complete-binary-tree global resolution are prior. KPT global cycle result also prior; our earlier local cycle classification is separate. Only the unrestricted all-tree determinant-capacity formula and algorithm claimed as distinct; no all-graph or §4 Question2 general resolution. Three cold mathematical audits, historical priority provisional.

[Proof](Proof.md) · [Director audit](Audit-Director.md) · [Hypercube audit](Audit-Hypercube.md) · [Prior audit](Audit-Prior.md).


**[Actual Lean graph support-isolation proof](Lean/README.md):** 59 declarations, 118 standard-or-fewer axiom reports from independent fresh module and standalone importer. Full graph support-connected upper argument, internal-core forcing, exact local merged-component isolation, endpoint allocation. Polynomial ideal/transversal separator and acyclic degree-capacity algebra remain prose; the complete v-number result is not claimed fully formalized.
