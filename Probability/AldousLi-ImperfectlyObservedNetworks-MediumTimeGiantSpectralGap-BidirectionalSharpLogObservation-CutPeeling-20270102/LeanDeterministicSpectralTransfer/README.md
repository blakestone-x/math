# Aldous–Li: complete deterministic finite spectral giant-transfer mechanism

Parent source: https://github.com/blakestone-x/math/blob/ef9803718649be7035043254a79ee691f2c363d9/Probability/AldousLi-ImperfectlyObservedNetworks-MediumTimeGiantSpectralGap-BidirectionalSharpLogObservation-CutPeeling-20270102/proof.md

The model uses actual finite vertex types, nonnegative real symmetric weights, literal finite-set cuts, induced degrees, and the unnormalized Laplacian Rayleigh inequality GapAtLeast. Energy is half the sum over ordered vertex pairs, exactly the unordered weighted squared-difference sum. Expands tests every nonempty smaller side of every induced cut.

The package proves:
- peel_from: finite strong-induction cut-peeling argument starting at an arbitrary initial removed set with accumulated cut bound, ending either below budget with an expanding induced remainder or at the exact first-crossing size and cut-cost certificate.
- reverse_fixed_cut, reverse_deterministic_certificate: one fixed true cut from failure of a large true expanding induced set, with arbitrary observed weights and any observed large spectral giant forcing its cut weight at least gamma times the removed count /8 while the true weight is at most gamma times the count /32. Fixed true cut is chosen constructively by finite termination; no assumed existential witness.
- gap_cut_lower, gap_expansion: actual centered indicator proof of exact Rayleigh cut lower and gamma/2 expansion.
- forward_peeling, trim_degree_sum, trim_small, forward_deterministic: actual initial high-degree trimming via positive excess and subsequent low-expansion peeling, uniform large cuts ensuring no budget crossing, exact induced size and degree cap.
- coarea_bound: finite coarea inequality by strong induction on the number of positive values, subtracting the minimum positive value and accounting for the threshold-cut contribution. No unproved measure identity.
- nonnegative_cheeger, finite_median, cheeger_lower: actual weighted Cauchy–Schwarz and finite median proof of the cardinality Cheeger lower bound h²/(2D) for the exact Rayleigh definition.
- reverse_spectral_certificate: if no true induced set of size n-R+1 has gap at least gamma²/(2048D), the same deterministic one-cut obstruction holds for every observation with large observed gap.
- forward_spectral_deterministic: on actual deterministic large-cut and degree-excess good conditions, produces an induced set of size n-r+1, expansion gamma/64, degree at most 6D, spectral gap gamma²/(49152D).

This is the complete deterministic spectral mechanism of source Theorems 1–2, including the spectral Cheeger bridge; probabilistic Poisson event bounds, sharp-leading observation threshold and probabilistic necessity are not yet claimed formalized here. The weighted cut and variational gap model uses only finite sets and real arithmetic.

Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run pinned MATHLIB_ROOT and LEAN_BIN with bash build.sh; exact sources compiled module by module, fresh-import axiom reports matched and checked.
