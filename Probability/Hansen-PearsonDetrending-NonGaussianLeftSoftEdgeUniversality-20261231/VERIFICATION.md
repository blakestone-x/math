# Technical verification

31 December 2026. Three independent mathematical reviews (root, combinatorics, literature/referee lane) passed the complete proof at 6501 bytes SHA-256 ceb31a869d44c4cf3e9875a322edee88b1e9ae63aba77102ae56dbb4026c681c in freeze.md. The manuscript is the same argument with expanded notation and primary references.

Checked: raw covariance variance normalization and all isotropic-law assumptions; nonzero MP edge and zero atom; mesoscopic exponents 4/9<a<1/2; real/complex resolvent bound; perturbation on the resolvent vector; near-edge mass O_p(Δ^{3/2}) and far-edge contribution; limiting Schur matrix sqrt(q) I_r; spectral positivity and post-projection column normalization; fixed-rank entrywise cubic expansion and fifth-order bound; reflected left-edge TW scaling.

Prior screen: primary Bloemendal–Erdős–Knowles–Yau–Yin 1308.5729 Theorem 2.4, Pillai–Yin 1112.2381, Bao–Pan–Zhou 1110.5208, Ma 1203.0839, and Hansen 2612.47577. The 2017 Bun–Bouchaud–Potters review notes the rank-one demeaning idea heuristically; rank alone does not give soft-edge-scale control. The original Sept 2026 heavy-tail manuscript 2609.15731v1 was withdrawn and merged into Li et al. 2610.06731v2; these treat first-order and outlier regimes of uncentered correlations, not this soft-edge coupling. Targeted recent and historical searches did not locate the exact centered nonsymmetric result. Known Gaussian unknown-mean and non-Gaussian known-mean universality are explicitly credited. The proof asserts fixed-rank deterministic detrending only, not projections selected using the data.

Reproduce by compiling manuscript.tex twice with standard LaTeX packages amsmath, amssymb, amsthm, geometry, hyperref. No numerical or computational proof dependencies.
