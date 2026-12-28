# Lean: bounded stopping-time variance isometry and rare-event increment bound

Mathematical application: Černý–Locher regular-tree Gaussian free-field moving near-critical conditional measure-valued Feller process [audited functional-limit theorem](../Functional-Feller-Window.md), exact 17925-byte source note §4, equation (8). This module checks the actual probability-theoretic stopping interval, predictable-variance splitting and rare conditioning. It is a reusable result on arbitrary discrete-time square-integrable martingales, not a formalization of the GFF branching law or entire FCLT.

## Verified scope

For a real L² martingale M on a Mathlib probability space with filtration F, and arbitrary predictable sets A_i∈F_i, construct the genuine stochastic sum S_n=∑_{i<n} 1_{A_i}(M_{i+1}−M_i). The module proves adaptedness, L² membership and conditional mean-zero increments; S is a martingale. Its second moment is exactly the sum of predictable conditional variance integrals. Specialize to bounded stopping times τ≤σ≤N, A_i={τ≤i<σ}. The stopped value difference is exactly S_{N+1}, by Mathlib's bounded-stopping telescoping identity. Therefore

E[(M_σ−M_τ)²] = ∑_{i≤N} E[1_{τ≤i<σ} V_i],

where V_i=E[(M_{i+1}−M_i)² | F_i]. This is a genuine actual-measure statement, not assumed optional orthogonality or deterministic surrogate. The extra i=N term vanishes by σ≤N.

For nonnegative M and σ≤τ+ℓ, the occupation bound ∑ E[1_{τ≤i<σ}M_i]≤ℓ E M_0 is proved via a concise deterministic-terminal transfer: each A_i is F_i measurable, so its integral against M_i equals that against M_N by the martingale property; pathwise there are at most ℓ indices. This avoids the need to invoke optional sampling separately at each translated stopping time. If V_i≤K M_i+H_i almost surely, K≥0, H_i≥0 integrable, then the theorem `stopping_tail_variance_bound` proves E[(M_σ−M_τ)²]≤Kℓ E M0+∑_{i≤N}EH_i.

For arbitrary positive-probability event E and r>0, `rare_stopped_increment` proves the actual probability ratio P(E∩{|M_σ−M_τ|≥r})/P(E)≤[Kℓ E M0+∑EH_i]/[r² P(E)] by Markov's inequality. No martingale assumption under the conditional probability. This makes the source's rare-event Aldous estimate quantitative from its explicit variance assumptions; GFF-specific parent branching moments, tail-integrability estimates, survival asymptotics, filtration completion and convergence/tightness remain audited prose, not formalized here. Nonnegative M and bounded-time relations are pointwise premises, as supplied in the intended application. One second-moment lemma is reproduced under local namespace from our earlier self-contained PersistenceWindow proof so the module needs no repository-local import.

## Reproduction

Exact source files: `StoppedVariance.lean`, `Check.lean`, `build.sh`:
- StoppedVariance.lean 16543 bytes; SHA256 ff2da7ee71799a096be06cd9735e6892b86f06406dabc2430f9b89c8add054e5.
- Check.lean 1701 bytes; SHA256 b12bdc7d8e12a2b3840953971e4e4cf8dcc223a6da2be8d30e2e3ca53951b78f.
- build.sh 1647 bytes; SHA256 d62d002e176c3e0b1e240f1d961e6d4fc28b934fa04d0f27aaccaaf7062ed36e.

Pinned Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. With matching prebuilt dependencies, set STOPPEDVARIANCE_DEPS and LEAN_BIN then run bash build.sh. Script checks nine dependency revisions, creates fresh isolated object directory, compiles the proof and separate importing Check process. Author fresh clean replay EXIT0 17 distinct theorems twice (34 standard-only axiom reports, each propext, Classical.choice, Quot.sound), no warnings/errors/placeholders/custom axioms. A separate fresh local object/importer replay passed (34 standard-only axiom reports, no warnings/errors). [Replay log](root-replay.log). No public CI claim.
