# Joint finite-offset entanglement law for random stabilizer states

[Manuscript PDF](paper.pdf) · [Proof source](paper.md) · [Diagnostic code](Diagnostics/replay.py) · [Diagnostic log](Diagnostics/replay.log)

For a uniformly random pure stabilizer state split into parties of sizes a, b, and a+b+s, with a,b tending to infinity at arbitrary relative rates and any fixed signed integer s, the full joint GHZ/Bell/local-factor entanglement distribution has an explicit limit. Draw the limiting rectangular binary-matrix kernel dimension, then conditionally take the nullity of a uniform alternating binary form.

**Prior scope.** Zixuan He [WRS-P006582-v1](https://worldresearchstate.com/research/papers/WRS-P006582/v/1/), Theorem 1 (Dec 10, 2026), already proves the same graph GHZ marginal mixture for balanced smaller parties and the rectangular-kernel cancellation mechanism. This manuscript extends that result to arbitrary growing smaller-party sizes, the full joint centered signature, and the uniform stabilizer ensemble with convergence of all fixed centered polynomial moments. It is not a priority claim for the graph GHZ mixture itself.

At exact half-system equality the limiting mean GHZ count is approximately 0.712529. The exterior profile decays as 2^(-s), while the interior limit recovers the established even/odd GHZ parity laws.

Zhang–Zhang [arXiv:2608.03102v3](https://arxiv.org/abs/2608.03102) establish the strict-triangle law and L² graph approximation; Xu–Zhang [arXiv:2407.03206](https://arxiv.org/abs/2407.03206) observe the partition-induced transition numerically. This work does not claim monitored-circuit critical exponents or arbitrary simultaneous-offset regimes.

Exhaustive diagnostics check 69,928 finite tripartite graphs. The companion finite symplectic census develops a direct exact finite counting law.
