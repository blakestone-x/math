# Linear-time spanning-tree congestion on P₄-sparse graphs

**[Spanning-tree congestion on compact cographs and P₄-sparse graphs](Compact-Linear-20261231/Packed-20261231/Unified-20261231/README.md)** · 31 December 2026. Consolidated preprint, revised histogram construction, Lean proofs of packed matching and a conditional linear work bound. The complete solver-to-model proof remains open.

**[Packed spanning-tree congestion and the Lean path theorem](Compact-Linear-20261231/Packed-20261231/README.md)** · 31 December 2026. C++20 solver for compact cographs and P₄-sparse graphs, 45,120 exact comparisons in two configurations and a Lean proof of ordered matching on any fixed path. The word-RAM bound is a written argument.

**[Linear time on compact cotrees and P₄-sparse decompositions](Compact-Linear-20261231/README.md)** · 31 December 2026. Proposed O(n) word-RAM proof for minimum spanning-tree congestion and a witness, independent of edge count. Includes a reference solver, 45,120 exact checks and Lean lemmas. The packed time bound awaits independent review.

**[Lean 4.19 verification](Lean/README.md)** · The cograph classification and six-vertex regression have been machine-checked. The extension and running time remain written proofs.

[Manuscript](P4-Sparse-STC.pdf) · [TeX](P4-Sparse-STC.tex) · [Solver](p4.py) · [Census](run.log) · [Cograph companion](../README.md)

**AI-assisted research preprint, 31 December 2026.** The proofs are proposed mathematics for external review. The linear bound is for ordinary adjacency lists. On a compact cotree the proved upper bound here is still O(n log³ n).

## Results

- For connected, simple, unweighted P₄-sparse graphs an optimal spanning tree has radius at most two. The exact exception to quasi-star optimality is unchanged from the cograph case. It consists of two independent hubs joined to a disconnected graph without isolated vertices.
- Root spiders with k body vertices and r head vertices have congestion k + r − 1 for thin legs and 3k + r − 5 for thick legs (k ≥ 3). The proof also handles spider modules with outside neighbors and previously assigned vertices.
- Sparse inputs have few potential centers and each viable center has few nonneighbors. Compressing their lists of eligible partners removes the logarithmic overhead relative to input size. Dense inputs absorb the O(n log³ n) decomposition algorithm in the O(n + m) budget. The classical linear recognition and decomposition theorem is cited in the manuscript. The code accepts the decomposition directly.

## Reproduce

Use Linux, GNU coreutils, Bash, g++ with C++17 support and Python 3.10+ with assertions enabled.

~~~bash
sha256sum -c MANIFEST.sha256
python3 p4.py
bash run.sh 12
~~~

Use 9 for a shorter replay. The exponential verifier runs six local processes. The reduced tree syntax is documented in p4.py. The optional mode argument to optimum forces either the sparse or dense algorithm, with direct cases handled first. Both return the optimum and an edge list. The helper centers returns representative centers only, since a body dominates the other choices within a spider.

The 45,120 connected graphs through order 12 include 12,604 outside cographs. census.py compares both modes and routes all graph edges on both outputs. It cross-checks representative feasibility against explicit matching at every integer threshold from maximum degree through 2n through order eight, and at the distinct thresholds Δ, max(Δ,k−1), max(Δ,k) through order ten, where k is the optimum. It checks the five-vertex condition directly through order nine. exact.cpp checks the upper bound and rules out one less on every positive optimum without any decomposition assumptions. The companion's cotree.py, solve.py, baseline.py and verify.py are included for standalone replay.

## What remains

The compact-input question asks for O(n) even when the graph represents quadratically many edges. The sparse argument alone cannot give this since the number of candidate centers can grow with density. The new compact follow-up above addresses this question by changing how thresholds and matching profiles are represented. Independently scrutinize the spider terminal rematching, the root two-hub case with a connected spider opposite the hubs, and the sparse cost accounting in Sections 3–5.
