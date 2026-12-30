# Transcendental multiplicity densities of valuation shifts

For every integer q >= 2, this paper studies the inverse multiplicities of n -> n ± v_q(n), including composite q. It establishes a common exact laminar-depth distribution, an O_q(log X) uniform counting error, transcendence of the nontrivial arithmetic-progression tail densities and their rational span, natural boundaries of the corresponding digit series, and complete multiplicity laws on every fixed reduced prime progression with arbitrary logarithmic-power convergence error.

## Scope and prior

Korolev's arXiv:2612.42241v1 (2026), Lemmas 1–3, Theorems 1–3 and final remark give the prior binary progression nesting, multiplicity densities, tower decay and suggestion of prime-base extensions. His plus-sign progression sets already occur in the nesting test. The present contribution is the disjoint-depth count, full plus/minus law, isolated perturbation of the depth sequence, rational-span transcendence, arbitrary q-power residue arrays, and all fixed integer/prime AP distributions. The classical S-adic Subspace Theorem, Adamczewski–Bugeaud repetition criterion, Pólya–Carlson, Siegel–Walfisz and Brun–Titchmarsh are explicitly credited. This is a source-adjacent extension, not a claim that the classical transcendence machinery is new.

The prime-target result concerns inverse multiplicities of valuation shifts, not raw Ω or ω correlations. No varying-modulus estimate, algebraic independence, cross-q independence, or general algebraic-point transcendence is claimed.

## Verification

All three frozen arguments were independently reconstructed by two internal AI review lanes: laminar forest and discrepancy, isolated shift at the unique digit index N, arbitrary allowed cells, rational signed-digit identity, the normalized S-adic Subspace Theorem height/product hypotheses, natural boundary, reflected plus/minus distributions, all CRT and prime-progression probabilities, and the uniform SW/BT/large-modulus tail bounds. The primary Korolev source and actual Adamczewski–Bugeaud Theorem E were checked. Current exact source/title and historical searches and a direct current research registry check did not identify an equivalent transcendence or prime-target theorem. Priority remains provisional, and no external expert review or complete Lean formalization is claimed.

The standalone paper was compiled twice cleanly and all rendered pages inspected. AI assistance is disclosed.

An exact finite diagnostic, `python3 verify.py` (Python standard library only), checked 509,674 isolated-shift cases, 220 greedy-child cases, 45,415 residue-bound cases, and 55,000 direct plus/minus multiplicity and depth-chain cases for q = 2 through 12. The recorded output is in verification.txt. This checks finite structural identities, not the analytic asymptotic or transcendence proofs.
