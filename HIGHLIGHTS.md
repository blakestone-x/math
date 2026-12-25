# Start here: selected mathematical results

A compact reading guide to strong results and proof packages, ranked provisionally by mathematical scope, source significance, and reproducibility, not by established publication priority. The detailed historical ledger remains in [README.md](README.md), [RELEASE-INDEX.md](RELEASE-INDEX.md), and [RESEARCH-CATALOG.md](RESEARCH-CATALOG.md).

**Verification terminology.** Formal source compilation means Lean checked the stated proposition in the specified pinned toolchain. Independent internal mathematical audit means a separate proof review; it is not human referee acceptance. A candidate source question can be answered mathematically yet still require external scrutiny and priority review.

## Formalized result to start with

1. [Random simplex hull Gaussian critical window](Geometry/Frieze-Pegden-Tkocz-Simplex-Random-Hull-Sharp-Gaussian-Threshold-20261225/formal/gaussian-hull-window-modern/README.md). The expected missing mass converges to a Gaussian tail with exact variance π²/6−1. Actual uniform chart, iid samples, hull, and limit checked by Lean. Independent source replay passed; separate import-only check was interrupted, and public clean checkout remains pending for this modern integrated bundle. Earlier [sharp first-order upper theorem](Geometry/Frieze-Pegden-Tkocz-Simplex-Random-Hull-Sharp-Gaussian-Threshold-20261225/formal/uniform-simplex-upper/README.md) has a fresh public proof-source replay.

## Selected complete or clearly scoped internally audited research

2. [Broadcasting DAG problems 4 and 5](Information-Theory/Makur-Mossel-Polyanskiy-Deterministic-Broadcasting-Open4-5-20261225/README.md). Deterministic constructions; the separately investigated random-network converses are not included in this release.
3. [Radial Coulomb–Sobolev endpoint compactness](Analysis/Bellazzini-Ghimenti-Mercuri-Moroz-VanSchaftingen-Radial-Coulomb-Sobolev-Compactness-20261225/README.md). Complete α=1 classification including exact exceptional scaling line.
4. [Planar-grid hierarchy rank](Optimization/Rowland-Pacchiano-Weller-Sharp-Planar-Grid-Hierarchy-Rank-20261225/README.md) and [weighted planar stable-set rank](Optimization/Laurent-Sun-Weighted-Planar-Subcubic-High-Girth-Rank-20261225/README.md). Sharp unconditional asymptotic rank obstructions with bounded coefficients, including arbitrary fixed girth for the weighted result.
5. [Curie–Weiss critical-window nonrepresentability](Probability/Forsstrom-Gantert-Steif-Critical-Curie-Weiss-Poisson-Union-Fluctuations-20261225/README.md). Exact finite-array intermediate-scale fluctuation obstruction; fixed subcritical and supercritical prior explicitly credited.
6. [Symmetric quantum witness spectrum](Mathematical-Physics/Champagne-Johnston-MacDonald-Pipes-Symmetric-Witness-Spectrum-20261225/README.md). Exact rank-one negative inertia floor(d²/3) and explicit supported witness attaining universal maximum.
7. [Directed distance-count matrices and network portraits](Graph-Theory/Boldi-Prezioso-Furia-Stewart-Directed-Distance-Count-Network-Portrait-Recognition-20261225/README.md). Strong NP-completeness for directed recognition and directed/undirected shell-count histogram feasibility. Not sampling or connected-only undirected recognition.
8. [Unbiased nonnegative mean-factory characterization](Probability/Jacob-Thiery-Nonnegative-Unbiased-Factories-Exact-Characterization-20261225/README.md) and [closed polyhedra](Probability/Jacob-Thiery-All-Closed-Polyhedra-Exact-Factory-Characterization-20261225/README.md). Source conjecture counterexample and broader classification with prior bounded multiparameter framework credited.
9. [Aldous uniform nearest-neighbor coverage](Probability/Chatterjee-Diaconis-Holmes-Aldous-Uniform-Nearest-Coverage-20261225/README.md) and [all-rank extension](Probability/Chatterjee-Diaconis-Holmes-All-Rank-Coverage-20261225/README.md). Distribution-free expected squared-supremum error guarantees without dimension assumptions.
10. [Random Josephus R1](Probability/Adiceam-Robertson-Shirandami-Tsokanos-Josephus-R1-All-Bias-CLT-20261225/README.md). All fixed biases, exact midpoint and CLT; [R2/R3](Probability/Adiceam-et-al-Josephus-R2R3-Joint-Coin-Phase-Diagram-20261225/README.md) are distinct phase-law results with remaining outer nonuniformity question.

These are selected examples, not a count of novel problems solved. All prose results above have separate internal mathematical checks. None is labeled externally accepted merely because it appears in this catalog.
