# Cyclotomic orthomorphisms with linear partners: the complete Fear–Wanless classification

**Full answer to the published Fear–Wanless (2017) exception conjecture.** For a finite field of order $q$ and a divisor $d$ of $q-1$, a least-index-$d$ orthomorphism orthogonal to a linear orthomorphism exists if and only if $(q,d)$ is not one of the ten exceptions stated in the original Theorem 11.

The previous theorem left two infinite families. This paper combines the geometric-cycle and characteristic-three constructions from the [earlier independently audited partial result](https://github.com/blakestone-x/math/tree/5a2bb5c71f6797e6999148ca0ed99fecd3fc2802/Algebra/Fear-Wanless-Linear-Partners-Cyclotomic-Orthomorphism-Exception-Narrowing-1008) with a new signed six-periodic construction that handles all remaining prime safe-prime orders. **No exceptional families remain unsettled.** The earlier paper's partial status is superseded, not withdrawn.

The periodic construction is also valid on every cyclic ring of order $12k-1$, with exact unit equivariance subgroup $\{\pm1\}$. It is a symbolic all-order proof, not inference from finite computations.

- [Manuscript (PDF)](paper.pdf)
- [LaTeX source](paper.tex)
- [Independent mathematical audit](audit.md)
- [Second independent mathematical audit](audit-second.md)
- [Source and prior-art assessment](prior-art.md)
- [Supplementary exact replay](verify.py) and [recorded results](replay.txt)

The original mathematical question is stated after [Theorem 11, printed p.12](https://arxiv.org/pdf/2101.00859v1#page=12), see also [published paper](https://doi.org/10.1007/s10801-017-0740-z). Our theorem relies on the authors' established result for the other pairs and their finite-range classification; the ten excluded pairs are additionally independently replayed. The supplemental verifier also checks the periodic construction in 1,000 cyclic rings and several geometric-cycle examples. No finite experiment is required for the algebraic existence proof.

Internal proof audits do not constitute external peer review or formal verification. Priority remains provisional.

Reproduce: `python3 verify.py`. Verify package hashes: `sha256sum -c SHA256SUMS`.
