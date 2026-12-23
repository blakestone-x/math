# Small-potential crossing speeds on the integers

A proof of Kosygina's 2013 conjectured equation (1.14), under its full assumption (1.1): for every nonnegative iid potential with finite positive expectation, both the quenched and annealed crossing speeds satisfy

`v_(γV) ~ sqrt(2 γ E[V])` as γ decreases to zero.

This also answers the distinct fixed-density Bernoulli question from the end of Section 1.2: the quenched speed is strictly increasing in obstacle height. It does not establish annealed unimodality or higher-dimensional results.

The proof uses positive transfer matrices over the weak-potential spatial scale, typical-block homogenization and an annealed conditional comparison suppressing atypical runs. These give uniform integrability of the rescaled diagonal Green function, avoiding the otherwise unjustified differentiation of a one-sided asymptotic Lyapunov exponent.

* [Primary source](https://arxiv.org/abs/1212.4447); [prior no-return crossing reduction](https://arxiv.org/abs/1103.0515).
* [Paper PDF](paper.pdf), [LaTeX](paper.tex), [prior-art gate](PRIOR-ART.md), [audit 1](AUDIT-1.md), [audit 2](AUDIT-2.md).

Two independent internal exact-source mathematical audits passed. This is not external peer review or formal Lean certification. Priority is provisional; direct WRS archive access was unavailable, as documented in the prior gate.

To verify the packet: `sha256sum -c SHA256SUMS`. The paper uses standard LaTeX with amsmath, amssymb, amsthm, geometry and hyperref; compile twice.
