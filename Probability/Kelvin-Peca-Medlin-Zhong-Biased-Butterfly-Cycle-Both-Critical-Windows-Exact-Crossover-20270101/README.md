# Exact critical-window crossover laws for biased binary butterfly cycle counts

Answers the explicit order-1/n bias-window question of [Peca-Medlin–Zhong, arXiv:2612.49419v1 §6.5](https://arxiv.org/html/2612.49419v1) at both transition points.

Let r = 3/2 and Ψ(z) = (exp(z)−1)/z with Ψ(0) = 1. For q_n = q_crit + λ/n + o(1/n), the cycle count divided by n r^n has the exact critical limiting random law multiplied by Ψ(4λ/3) at the upper transition, and Ψ(−4√2 λ/3) at the lower transition. Convergence is in L² under a common branching coupling. Normalization by the actual mean removes this crossover factor.

- [Proof](paper.tex)
- [Verification](VERIFICATION.md)

The fixed-critical laws, mean constants and immigration method are source prior; only the moving-window theorem is new. No larger-window or general time-varying branching-process claim is made.

