# Explicit counterexamples with unbounded gap to the connected-domination-critical independence/clique bound

Negative answer to the 2018 Kaemawichanurat–Jiarasuksakun question in AKCE 15(2), DOI 10.1016/j.akcej.2017.09.004. Explicit graph family F_r, r≥2, has n=5r, γ_c=3r, α=ω=2r and is edge-critical for every missing edge. For r≥4 it violates the proposed α+ω≤n−floor(k/2)+1 by floor(r/2)−1, unbounded; at r=4 n=20,k=12 gives 16>15. Dual independent mathematical audits of base and direct criticality. Exact C++ certificate independently rerun: 167,960 candidate size-11 sets, 44 edges and all 146 missing-edge witnesses. No claim for other k or external priority.

[Standalone PDF](manuscript.pdf) · [LaTeX source](manuscript.tex) · [C++ certificate](finite_certificate.cpp) · [Expected output](finite_certificate.txt)

PDF SHA-256: `a7c194e4fcac2b7b36bfbd9f5f2bc4ee9a27aa1179de13169c0b8f3e087d7b1f`.

Reproduction: `g++ -O3 -std=c++17 finite_certificate.cpp -o verify && ./verify`. Independent replay byte-identical, output SHA-256 `51ff6cfa1c0f6f9d1886bd8f9fb9c6440f1b6174a14ac0d3eedffd590c710fb0`. The analytic proof works for all r≥2; checker is a finite independent diagnostic. Not externally peer-reviewed. Substantial AI assistance disclosed.

**Formal verification:** [full Lean graph-theoretic theorem](lean/README.md), all r≥4 literal criticality and counterexample using actual Mathlib graph definitions and independence/clique numbers, 78 declarations, two fresh pinned clean builds, no admissions. Exact α=ω=2r upper bounds are prose; machine-verified lower bounds suffice for the full disproof.

**Mixed-path strengthening:** [12-vertex k=6 counterexample and all even k≥6/odd k≥9](../Kaemawichanurat-Jiarasuksakun-ConnectedDominationCritical-MixedShortPaths-K6-20261229/README.md).
