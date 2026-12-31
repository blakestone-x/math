# Verification record

**Scope:** fixed d≥2, singular limits p→∞ and p↓1. Both sections passed two independent internal analytic reviews. The all-p exact stationary identity and optimal exponent characterization depend on the companion published theorem at immutable [edf10a7666dbd1d4059f0f61275ed91bebbd392e](https://github.com/blakestone-x/math/commit/edf10a7666dbd1d4059f0f61275ed91bebbd392e). No numerical extrapolation or formal Lean claim. These reviews are not external expert acceptance.

## p→∞
- Root independent review: FULL PASS. Recomputed inner Volterra ODE and parameter scaling, uniform compact convergence, stationary localization, monotonicity and strict minimum, physical radius, classical cone limit.
- Independent structural worker: FULL PASS. Separate analytic review of equations, strict lower/upper bounds, compact localization, unique limiting minimizer, uniform eigenfunction limit.
- No final p→∞ estimate for arbitrary domain or joint d,p path.

## p↓1
- Root independent review: FULL PASS. Recomputed flux normalization and log expansion, stationary relation, exponentially small z, endpoint-radius asymptotic and sharp prefactors.
- Independent structural worker: FULL PASS. Independent reconstruction, including dividing logarithmic errors by ε without losing the prefactor. Identified mandatory exact prior eigenvalue asymptotic Benedikt–Drábek 2013 (DOI 10.1016/j.na.2013.07.026); credited in final text. The proposed curvature and radius asymptotics are distinct.
- No joint dimension–p limit claim.

## Sources and prior-art scope
Gallo–Moraschi arXiv:2612.48945v1, primary historical ball-power concavity discussion lines 131–145, references P. Lindqvist 1994. The original Lindqvist text (A note on the nonlinear Rayleigh quotient, Nordic congress proceedings, pp. 223–231) was not accessible for direct comparison; no claim improving earlier bounds or historical priority. Benedikt–Drábek eigenvalue asymptotic is independently rederived and explicitly credited; classical infinity cone limit credited Juutinen–Lindqvist–Manfredi. Targeted recent and older literature searches did not identify the exact curvature endpoint equivalents; this is not an exhaustive originality certification.

No code or numerical experiments are needed for these analytic proofs. The document is intended to be compiled using pdflatex twice for references. Build and external review are separate.

