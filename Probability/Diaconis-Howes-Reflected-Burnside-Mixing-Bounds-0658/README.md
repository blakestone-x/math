# Reflected Burnside mixing on integer partitions: rigorous bounds in both directions

**Status:** internally independently audited mathematical proofs (AI-assisted research, not external peer review). The full asymptotic-order question remains open.

Diaconis and Howes proposed the reflected Burnside sampler for uniform integer partitions. Their simulations suggested very rapid convergence of measured features. The whole-state question is whether the worst starting partition mixes in logarithmically many steps. We prove two rigorous bounds:

- [Logarithmic lower bound (PDF)](paper.pdf), [LaTeX](paper.tex): the reflected sampler requires at least a constant multiple of log n steps at fixed accuracy. From the one-row partition it remains at total-variation distance tending to one at every o(log n) time. The new mechanism is a uniformly bounded expected increase in the entropy of the row containing a uniform box, including the arithmetic gcd contribution.
- [Polynomial upper bound (PDF)](polynomial-upper.pdf), [LaTeX](polynomial-upper.tex): both the reflected and unreflected samplers mix in O_eta(n^(8+eta) log n) steps at fixed accuracy for every eta>0. More precisely the upper bound is C_eta n^(15/2+eta) log n (sqrt(n)+log(1/epsilon)) for accuracy epsilon in (0,1/2). The proof compares the squared Burnside kernel to a local split-merge walk using uniform commuting pairs, then encodes multiplicities in binary to apply the prior Morris–Sinclair truncated-cube theorem. This is polynomial in the integer n, not the much larger number of partitions.

These are whole-partition worst-case total-variation bounds, not just convergence of individual features. They do not prove a logarithmic upper bound, a matching asymptotic mixing order, or a speedup from reflection. A targeted prior search found no equivalent preceding bounds for these exact kernels; priority is provisional.

Original source: [Diaconis–Howes, Statistics and Computing (2025), §4.3](https://doi.org/10.1007/s11222-025-10708-5), [arXiv:2503.02818v2](https://arxiv.org/abs/2503.02818v2).
Exact open question: [AIM Problem 535](https://github.com/MColbrook/AIM/blob/a153f469ee0ea64e876b2ad97c79d252c19a3e22/problems/535-reflected-burnside-mixing.md), [Clopen OP-00304](https://clopen.solutions/OP-00304/).

Independent mathematical audit receipts: [lower](lower-audit.md), [upper](upper-audit.md), and [independent alternative entropy derivation](independent-entropy-derivation.md). See also [prior-art comparison](PRIOR-ART.md) and SHA256SUMS. The proofs are analytic; no numerical evidence or unverified computation is used.
