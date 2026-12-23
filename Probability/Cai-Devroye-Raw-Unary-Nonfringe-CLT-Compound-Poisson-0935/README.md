# Cai–Devroye non-fringe count conjecture: a counterexample and the correct unary profile laws

**Blake Stone — December 23, 2026**

The 2017 paper by Cai and Devroye ([ALEA 14, 579–611](https://doi.org/10.30757/ALEA.v14-29), §6, printed p.609) conjectures that a growing non-fringe pattern count, centered at its natural mean scale and divided by its square root, converges to a **standard normal**. We disprove this with unary-chain patterns, even for the critical law with probabilities (1/4, 1/2, 1/4) for offspring counts 0, 1, 2.

For any critical stable-domain offspring law with unary probability q in (0,1), a unary chain of growing height k has root probability q^k. If n q^k tends to infinity, the normalized raw count converges to a normal distribution with variance **(1+q)/(1−q)**, not one. At q=1/2 this means variance three. Overlapping chains are the reason.

The paper also proves the joint Gaussian profile of nearby heights, and a joint compound Poisson approximation in total variation when n q^k is bounded. Each cluster then has a geometric number of overlapping unary occurrences. A terminal branching-vertex pattern, in contrast, has standard-normal fluctuations. Alternating the two shapes gives distinct subsequential limits, also disproving the weaker preprint wording (convergence to some normal distribution).

**Scope and credit:** this is a full disproof of the stated general conjecture, plus exact profile limits for the unary and branching-terminal patterns. It is not a general CLT for arbitrary non-fringe patterns. Cai–Devroye Lemma 5.5 already identified non-Poisson unary overlap; Kortchemski–Vetter 2026 prove declumped Poisson laws and extrema, and independent Bernoulli run clumping is classical. The contribution is the corrected **raw conditioned-tree** limits and the explicit counterexample. It concerns critical stable domains of attraction with index α∈(1,2] and 0<q<1, not general leaf-height counts. Prior search provisional.

- [Proof PDF](paper.pdf)
- [LaTeX source](paper.tex)
- [Prior-art assessment](PRIOR-ART.md)

Compile with `pdflatex paper.tex` twice. Verify with `sha256sum -c SHA256SUMS`. This is an analytical proof with independent internal mathematical audits; not external peer review or formal verification.
