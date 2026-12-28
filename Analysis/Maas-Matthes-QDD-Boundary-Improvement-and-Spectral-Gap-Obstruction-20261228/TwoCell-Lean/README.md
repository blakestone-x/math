# Exact Lean two-cell counterexample to the four spectral-gap substitutions (Maas–Matthes QDD)

Source: Maas and Matthes, *Long-time behavior of a finite volume discretization for a fourth order diffusion equation*, source Remark 9 spectral-gap strengthening, audited manuscript `Maas-Matthes-FiniteVolume-QDD-Remark9-Boundary-StrictImproved-CDI-AllBoxes-AllFixedGrids-Exact-SpectralGapSubstitution-Obstruction-CubicEigenfunction-Review-20261229.md`. **Scope:** verified exact N=2 obstruction to substituting the spectral gap into all four entropy/Fisher dissipation inequalities. This is not a disproof of the original Theorem 1 with its proven convexity parameter, and not a Lean proof of full-grid strict CDI or mesh-uniform estimates.

## Actual mathematical claims
The real-valued two-cell coordinate is f1=1+ε, f2=1−2ε with reversible masses 2/3 and 1/3. Actual source potential V(x)=x²+(2 log 2−1)x has cell averages 2∫_0^{1/2}V and 2∫_{1/2}^{1}V. Their difference is exactly log 2. The module proves these integrals, exponential normalization, finite-volume rates a=4/√2 and b=4√2, reversibility, and the generator decomposition into the constant mode and eigenvector (1,−2), gap Λ=6√2. No approximation.

The witness ε=−1/10 is positive density with weighted mean exactly one. The actual entropy and edge Fisher definitions have exact real entropy/Fisher derivatives. The weighted edge gradient difference is exactly (3/2)I′(ε); FP dissipation is I and J=ΛεI′(ε). The two-cell logarithmic mean and weighted QDD identities give entropy production J and Fisher production D satisfying D·I=J². In particular actual witness I,J>0 and the slope is nonzero. The module proves strict I<2ΛH and J<2ΛI and consequently QDD entropy dissipation <4Λ²H and QDD Fisher dissipation <4Λ²I.

The decisive logarithmic comparisons use derivative-certified global polynomial bounds log(1+x)≤x−x²/2+x³/3 and log(1+x)≥x−x²/2+x³/3−x⁴/4 at nonnegative x; and a derivative-certified lower bound on log(1−x) for 0≤x≤b<1. Their rational substitutions prove the signs strictly with `linarith`, not floating estimates. This covers all four actual local differential inequalities, and initial data at the witness would violate exponential decay estimates with the corresponding constants if such estimates were asserted for all times (that general ODE implication remains prose). The full finite-volume framework is identified by direct source formulas, not modeled as a stochastic process or solved in Lean.

## Reproduction
Save these exact files as TwoCellQDD.lean, Check.lean and build.sh alongside each other. The wrapper checks Lean 4.30.0-rc1 compiler commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 and all eight transitive git pins are in the script. With the pinned dependency checkout and prebuilt artifacts available, set LEAN_BIN to the pinned executable and TWOCELLQDD_DEPS to the .lake/packages directory (which includes the pinned mathlib checkout), then run `bash build.sh`. The script creates a fresh object directory, compiles the proof object and imports it from a separate checker.

Exact author clean build completed EXIT0 (fresh separate object directory /tmp/two-cell-qdd-build.oClCzz). 32 unique theorem declarations and 64 axiom reports, all exactly {propext, Classical.choice, Quot.sound}; no warnings or errors, no admissions. Author log SHA256 bf4b4b97e2ebb03dd05e6135f6a146833f11953fbced7c3b9e7c2da1c6b6ae6d. This is an actual local reproducibility test against pinned prebuilt dependency artifacts, not a claim of external CI or external acceptance.

Exact source files:
- TwoCellQDD.lean: 15702 bytes, SHA256 9cde03438a837d60860845091892c86d4350f5bc1c78f317d6e0b91d9db8161f.
- Check.lean: 2661 bytes, SHA256 46bbaf73b10f756edb3dd46e73e46426711e23d11c875f22566acac02b0f2374.
- build.sh: 1633 bytes, SHA256 f074b54da44dff2d79bbe339b99ccc553fbc9666cac9e104d83d0f8f65202705.

No public edits or external announcements by the authoring lane. Independent replay pending root.

## Independent fresh-object replay, 28 December 2026

Exact SHA-256 verified for both input files and build script. Pinned Lean 4.30.0-rc1 compiler and Mathlib artifacts; separate proof object and importer both exited 0. 32 proof declarations checked twice, all exactly propext, Classical.choice, Quot.sound. Module SHA 9cde03438a837d60860845091892c86d4350f5bc1c78f317d6e0b91d9db8161f, importer log 48579173d1496c52a87a4159c84a356743f16c964cabfef1220104c1f6559733; module log ec7534f71762285addaaf7fe75098caf46f0e84cbae2ca33bb9308a7c7233bd4. No warnings, errors, admits, sorry or custom axioms. [Module checks](module.log) and [importer checks](importer.log). This is a pinned local replay, not public CI or external peer review. The full stochastic/mesh-uniform theorem remains prose.
