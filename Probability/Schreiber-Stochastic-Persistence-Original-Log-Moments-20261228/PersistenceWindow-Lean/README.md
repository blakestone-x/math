# Actual square-integrable martingale last-visit tail proof (Lean 4)

This module formalizes the genuine probabilistic finite-time core of the q=2 logarithmic persistence tail argument in the audited Schreiber–Benaïm–Atchadé program. It is not a formal proof of the ecological drift reduction, the original full Markov persistence theorem, the other q moments, or the HNC hypothesis counterexample. The original article, exact audited 20612-byte review, and related prior are credited there.

## Main checked statement

On an arbitrary probability space, let M be a real discrete-time martingale for a Mathlib filtration, all M_n in L², with E[(M_{k+1}−M_k)²]≤C for every k, and C≥0. Suppose the real processes V,d obey for each sample path:
- V_t≥0 and V_{t+1}=V_t+d_t+M_{t+1}−M_t;
- d_t≤B everywhere and d_t≤−δ when V_t>J;
- V_0≤Vinit.

For positive integers n,R with δ>0, J≤R, J+B+δ≤R/2 and Vinit≤δn/2, the checked theorem `PersistenceWindow.persistence_tail` gives

μ{V_n>R} ≤ ofReal(32 C/((min(1,δ))²R)) + ofReal(4C/(δ²n)).

This proves the finite quantitative core from actual Mathlib probability, not a conditional assumption of the maximal inequality or a deterministic inequality masquerading as probability. The pointwise path assumptions can be achieved by standard choice of versions on a common full-measure set in discrete time, but the modification/AE extension is not separately formalized in this file. No stronger full source claim is made.

The module constructs shifted filtrations and martingales; proves the exact squared-moment increment identity using conditional variance, square-submartingale property via conditional Jensen, and fixed-window maximal square estimate by Mathlib's Doob inequality. It proves the last-low telescope, obtains the deterministic dyadic window cover via minimal dyadic index, sums the geometric bound using measure countable subadditivity, and treats paths without any low visit separately. The last low visit is never assumed to be a stopping time. The proof uses no assumed desired probability bound.

## Reproduction

Frozen files (rename to local basenames):
- `PersistenceWindow.lean` 17800 bytes; SHA256 dea083b03ed9eb5d8c80657633387c0587880d64bafe022dbfe2ddd8b5f2c7a7.
- `Check.lean` 1376 bytes; SHA256 ab90776bb1039de07a5a820a7db0dd8a9aacd12f982486210cbcc7a60fcf00ae.
- `build.sh` 1653 bytes; SHA256 39aef30a80a684143704850efc437942f05b2d3b5515b4d2dab200cd9c9b8dab.

Pinned Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. The script checks all nine dependency pins; supply already built matching Mathlib dependencies via PERSISTENCEWINDOW_DEPS and compiler via LEAN_BIN. The dependency build/cache is separate; this is not a claim of a public CI run. It builds a fresh proof object in a unique temporary directory and compiles an independent importer using that object. Author local independent object/importer replay EXIT0: 14 distinct theorem axiom reports twice (28 total), all exactly propext, Classical.choice, Quot.sound, no warnings/errors/placeholder/custom axioms. Source proof and standalone importer are separate Lean processes. Independent pinned compiler and standalone importer replay passed.

## Independent replay

Source SHA-256 `dea083b03ed9eb5d8c80657633387c0587880d64bafe022dbfe2ddd8b5f2c7a7`, Check `ab90776bb1039de07a5a820a7db0dd8a9aacd12f982486210cbcc7a60fcf00ae`. Fresh module and importer each returned exit zero, 14+14 standard-only axiom reports, no warnings or admissions. [Module log](PersistenceWindow.log), [importer log](Check.log). Actual q=2 martingale/Doob dyadic core under exact hypotheses; not the whole ecological Markov drift or general q theorem.
