# Logarithmic locating domination in every orientation of a random graph

Affirmative answer to Bousquet–Deschamps–Lehtilä–Parreau (Discrete Mathematics 346, 2023, published Open Problem 44): every fixed-p Erdős–Rényi graph has with high probability worst-orientation locating-domination number Θ(log n). A single undirected pair-conflict property controls all orientations simultaneously and yields a greedy polynomial-time construction of a small locating-dominating set for a given orientation. Original random graph suggestion credited. Dual hard independent mathematical audits; no explicit deterministic graph construction or arbitrary varying p claim. Priority provisional.

[Standalone PDF](manuscript.pdf) · [LaTeX source](manuscript.tex)

PDF SHA-256: `f67c8a042c767d41c8e8e761c61644b087cfac7656efe5af78065f3a5d527e72`.

Status: independently internally audited mathematical proof, not externally peer-reviewed; deterministic theorem is Lean-verified. Substantial AI assistance disclosed.


**Lean-verified deterministic theorem.** [Proof source and verification receipt](lean/README.md). Exact statement: every orientation satisfying the finite uniform pair-conflict property has a genuine locating-dominating set of size at most ceil((64/β) log(n+1))+ceil(128L/(β log 2))+3L+1, and every locating-dominating set satisfies n−s≤2^s−1. Two fresh pinned replays, 92 declarations/184 axiom reports, zero warnings or admissions. The random graph probability statement and computational running time are conventional proofs, not Lean-formalized.
