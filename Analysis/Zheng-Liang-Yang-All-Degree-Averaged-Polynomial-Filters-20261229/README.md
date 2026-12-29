# Exact all-degree convex polynomial filters for firmly nonexpansive linear modes

**Status:** complete single-mode optimization and sharp all-k FNE cap, two independent hard mathematical audits. No external peer review or full Lean formalization. Priority provisional.

[PDF](manuscript.pdf) · [Source](manuscript.tex) · [Audit](AUDIT.md)

Zheng–Liang–Yang arXiv:2612.41684v1 §6 asks higher-degree averaged filters beyond the source's quadratic cap. We give the exact closest convex combination of all powers of a scalar complex mode for every degree, with chord or endpoint optimum and exact sharp FNE fixed-modulus worst case. In the slowly decaying limit the call-normalized speedup factor is 1+(k−1)²/(4k), recovering source 9/8 at k=2. Classical Motzkin–Straus Pacific J Math29 (1969) already proves the minimum positive-coefficient annihilation degree ceil(π/θ), credited; source two-power Ha–Kim and k2 cap credited. Product annihilation under stated finite-spectrum/Jordan conditions preserves averagedness, as prior positivity theory. No simultaneous multimode minimax, nonlinear finite termination, or hardware claim.

Six pages visually checked. SHA-256 source 09bc1672f28b163ea95f41623a864a10b85f70651d2bfec3dd6c6ccd907b2fae; PDF f56e054c656812fb16923a106f04507af7c59f93258200221a484fa0fcfb5fa0.

**Formalization:** [actual full pre-half-turn convex polynomial positive optimum in Lean](Lean/SpiralFilter/README.md), 23 declarations. FNE spectral transfer/speedup and nonlinear parts remain prose; zero-threshold classical prior.
