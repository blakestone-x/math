# Towsner finite actual Chapman–Kolmogorov, visible covariance projection, integer spectral trace law

This packet is a finite-dimensional matrix verification of the central spectral rigidity behind the independently audited analytic extraction companion (Towsner-Aldous-Zhang-ReversibleMarkovDensityArrays-Exact-Analytic-UltraproductFree-Extraction-TraceDefect-SpectralMultiplicity-UniformIntegrability-Companion-20261229.md). It does not formalize the infinite compactness/extraction, weak convergence, CK uniform integrability, or actual source counterexample. It does give the finite actual weighted feature/kernel theorem, without assuming its covariance projection conclusion.

For arbitrary finite state/feature index types S,I, real feature matrix F (row = feature vector of a state), weight vector w, actual covariance Q=Fᴴ diag(w) F. Nonnegative w implies PSD Q and symmetry holds without sign premise. Actual kernel K(D)=F D Fᴴ. If I−Q is PSD (the contraction hypothesis from weak limits), D is self-adjoint and invertible, and the actual weighted CK identity K(D) diag(w) K(D) = K(D²) holds, then:

* Derive (1−Q) D Fᴴ =0 from the exact CK matrix identity and PSD sandwich vanishing. Proof uses Mathlib's C*-algebra positive factorization on finite matrices, then conjugate-Gram zero iff factor zero. This does not presume diagonal Q or projection.
* Multiply by diag(w) F to derive Q D Q = D Q. The range of DQ is contained in the Q-fixed subspace and therefore range Q. Invertibility of D preserves rank, finite-dimensional equality of subspaces follows; Q acts as identity on its entire range, so Q²=Q. Adjoints imply QD=DQ. Thus one doubled-time CK equation suffices in finite dimension, stronger than requiring all times.
* For D=diag(ell) and strictly positive ell_i (positive limiting eigenvalue time weights), all matrix entries between distinct ell groups vanish by exact coordinate comparison. The block of Q on each equality subtype is an idempotent. Its trace is rank by actual `LinearMap.IsProj.trace`; rank is integer at most block dimension. No arbitrary fractional loss by group.
* Exact diagonal expectation ∑_i w_i K(D)_{ii}=tr(DQ) by cyclic rectangular trace. Group into distinct spectral values and show the trace is one fixed integer multiplicity vector for every real function of the eigenvalues, independent of the test function. Final `finite_ck_trace_law` is literal: under covariance contraction, positive ell and exact CK at ell, there exists d:ℝ→ℕ bounded by group cardinalities, and for every g:ℝ→ℝ, expected weighted diagonal of actual F diag(g(ell)) Fᴴ equals ∑ over distinct ell values g(a)d(a). Taking g(a)=a^t gives entire finite trace profile. No stochastic compactness or infinite-dimensional passage is claimed in Lean.

## Reproduction

Rename three files VisibleSpectrum.lean, Check.lean, build.sh. Run build with LEAN_BIN and VISIBLESPECTRUM_DEPS pointing to pinned executable and built dependency package directory including mathlib. All revisions embedded in script; Lean 4.30.0-rc1 commit714601baf118066cbf3f282361339c6d06665b2a and mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Script verifies dependency revisions, fresh temporary object and standalone Check import. Author EXIT0 both; eighteen unique declarations twice (36 axiom reports), all exactly [propext, Classical.choice, Quot.sound], no warnings/errors/custom axioms/admissions. No public CI claim. Independent parent replay pending.

```
13076 5acb54c3dcd7c19a527bde18e0fad059206a27b2320f63e73391500a6e418c22 VisibleSpectrum.lean
1720  5c79f3042de2ce8574e7071be897240894aeb1ac455a01dc03a8df5c841e1dcb Check.lean
1647  ebf9c6bc895288531878a096c605c450aa4bc668ba59d6e66db2c5dc7d169371 build.sh
e5d0ef003fdb169cd1d9dead2b31330731cd6785a8e1886cb4307b1f07ae284d VisibleSpectrum.log
8c7a8aa2acfdcf4445b11c629579f04c0aee0dcb0406aef85632957d6eb2990a Check.log
```
Object directory /tmp/visible-spectrum-build.xoNjo0. No Git edits.

## Independent verification

Source SHA-256 `5acb54c3dcd7c19a527bde18e0fad059206a27b2320f63e73391500a6e418c22`, Check `5c79f3042de2ce8574e7071be897240894aeb1ac455a01dc03a8df5c841e1dcb`. Module and fresh standalone importer both exit zero, 18+18 standard-only axiom reports, no warnings, errors or admissions. [Module log](VisibleSpectrum.log), [importer log](Check.log). Infinite weak extraction, UI, and literal counterexample remain separate prose proofs.
