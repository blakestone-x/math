# Verification and novelty record

**Candidate scope:** finite Gibbs pairs, sharp operator reconstruction, time-horizon stability, TV observability, posterior and trace-power companions. Not an exact all-time extremal formula.

**Independent internal proof checks:** author reconstruction, root independent mathematical review FULL PASS (2027-01-02), and separate cold reviewer FULL PASS as relayed by root (2027-01-02). External expert review and novelty priority remain provisional.

**Executable exact diagnostics:** `python check_examples.py` verifies 87,280 rare-block initial distributions on rational grids; 8,700 rank-one time identities; 21,844 high-dimensional Gibbs entries; 28,314 scalar trace-power inequalities. Exact Fraction arithmetic. Diagnostic finite families are not substitute for the general proofs.

**Primary source:** Ivan Z. Feng, arXiv:2612.51183v1 (2026-12-31), §2.1.3, Theorem 2.9 and Proposition 2.10. His proof gives both exact factorization and trace identity; Lemma 2.7 gives spectral chi-square relation. The package is a quantitative companion, not an answer to an explicitly posed new source conjecture.

**Prior checks:** Choi–Wang arXiv:2610.39239v1 (2026-10-29), §3 Bregman projection and Theorem 4.1 / Corollary 4.3 on strict Frobenius comparison; Michel–Siegle arXiv:2403.07618v3 Theorems 4–5 on general transient L1 reduction errors; Buchholz (1994) near-lumpability; related December 2026 spectral JEPA preprint arXiv:2612.46358v1 F.1–F.2 has eigenspace observability and displacement rather than Gibbs reconstruction. Gentle measurement has the related rank-one disturbance calculation. The distinct claimed contributions are the explicit sharp operator modulus from the lost dual operator norm, sharp time order, mass-factor inverse and finite counterexamples, and sharp trace-power inequalities, not the underlying known identities.

**Canonical gate:** nontruncated full recursive relevant category trees at main commit abac273f90f25353fbe605c4636e992a56a41267: Probability (14,258 paths), Analysis (4,259), Combinatorics (3,555), Algebra (3,605), Computer-Science (567), Dynamical-Systems (224), Graph-Algorithms (1,405), Graph-Theory (4,996), Group-Theory (660), Information-Theory (247), Machine-Learning (41), Mathematical-Physics (3,498), Optimal-Transport (88), Optimization (874), Statistics (119); no exact target. GitHub commit search exact source and title terms returned zero with incomplete_results=false. Recheck latest main before publication.

**Formalization:** prose proof with exact arithmetic fixtures; no Lean claim.


**Final live gate:** main `6898e841631439ee249240355b70b9fd0f67a2d2`, root 523 entries, nontruncated full recursive trees of all 15 categories above. Probability remained 14,258 paths; Graph-Theory advanced to 5,014; other counts unchanged. No target/source-ID/adjacent equivalent identified. Michel–Siegle v3 Theorems 4 and 5 and Choi–Wang Theorem 4.1/Corollary 4.3 were directly reinspected.

**Rendering:** two-pass pdfLaTeX compilation completed; no overfull, underfull, unresolved reference, or error warnings in last pass. All five final pages rendered by Poppler and visually inspected. The Python exact diagnostic rerun passed before compilation.
