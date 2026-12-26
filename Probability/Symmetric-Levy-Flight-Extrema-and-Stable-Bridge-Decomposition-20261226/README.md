# Symmetric Lévy flights and stable bridges

Research checkpoint, 26 December 2026. The manuscript is a draft for independent mathematical review. The identification of prior work is ongoing. No global priority is claimed.

[Read the manuscript](paper.pdf) · [Main TeX source](paper.tex) · [Literature comparison](literature.md)

For a walk with independent identically distributed symmetric nonatomic increments, delete the segment between its two global extremes. A change of signs turns the remainder into a free walk. The segment itself can be obtained by rotating a second free walk with a sign change on passing its endpoint. One comparison of the two walks then gives the exact probability of every signed time gap.

The resulting local limit addresses the scaling problem posed after (38) of the supplement to [Mori, Majumdar and Schehr (2019)](https://arxiv.org/abs/1909.05594) and near (183)–(185) of [their 2020 paper](https://arxiv.org/abs/2002.12352). The proof covers regularly varying absolute tails of exponent between zero and two, and the normal domain of attraction. The walk must have no ties. The theorem makes no assertion of the same finite probabilities for lattice increments.

A second application cuts a symmetric stable bridge at both extrema. Weighting the law by its range and rescaling each of the two pieces by its duration turns the pieces into independent paths with an explicit common law. The signed gap and the range of the bridge can consequently be recovered from two independent free paths.

## Source map

- [intro.tex](intro.tex) sets notation and compares the bridge range to the Brownian agreement formula.
- [arc.tex](arc.tex) proves the bridge decomposition by independent uniform sampling times. The normalization is checked separately by cyclic averaging.
- [ref.tex](ref.tex) identifies the maximum of the shifted free path by the reflected heat trace and gives the signed bridge gap density.
- [gap.tex](gap.tex) proves the exact walk formula, local limit including shrinking gaps, endpoint constants, and the conditional path description.
- [references.tex](references.tex) contains the bibliography.

## Reproduction

Run these commands in this directory.

    pdflatex -interaction=nonstopmode -halt-on-error paper.tex
    pdflatex -interaction=nonstopmode -halt-on-error paper.tex
    python3 gap-check.py

The 11-page PDF was built with pdfTeX from TeX Live 2025. The [exact finite checks](gap-check.py) use the Python standard library and reproduce [gap-check.txt](gap-check.txt). They enumerate whole signed permutation orbits and verify the counting identities on each. The proofs do not depend on finite enumeration.

## Continuation

Priority checks should include first and last records of symmetric walks, strip probabilities and discrete versions of cyclic transformations of bridges. A mathematical next step is to derive a controlled error for approximating the spectral gap formula by finitely many interval eigenvalues, including near zero where terms from large frequencies can be important. The signed rotation uses symmetry essentially. The corresponding gap question for walks with drift remains separate.

## Verification and precise result

Let $\Delta_n$ be the time of the walk minimum minus that of its maximum. Let $D_k$ be the range of a free $k$-step walk, including its starting point, and let $U_j=2\max_{0\le i\le j}|S_i-S_j/2|$ from an independent walk. The exact signed gap law for $1\le j\le n$ is

$$P(\Delta_n=j)=P(\Delta_n=-j)=\frac{1}{2j}P(D_{n-j}< U_j).$$

For $j=n$ each endpoint order has probability $1/(2n)$. In Theorem 4 the same comparison yields a density $f_r$ with $\sup_{1\le |j|\le n}|nP(\Delta_n=j)-f_r(j/n)|\to0$ including the regime $j/n\to0$. For Cauchy flights the center value is $1/4$ and the left derivative at one is $-1/2+2/\pi^2$. Theorems 1–3 relate the two bridge arcs to free stable paths and a reflected heat trace. The mean bridge range and the Brownian comparison have established precedents described in the [literature record](literature.md).

[Gap audit](gap-review.md) · [Arc audit](arc-review.md) · [Lean statement and scope](formal/README.md) · [Continuation record](HANDOFF.md)

Lean verifies the weighted signed-rotation counting step for every positive length given strict minimality in the doubled period. It does not certify the complete probability theorems. Internal reviewers checked the two walk arguments and independently recalculated the constants. One reviewer also proposed the extension to the normal domain of attraction and path conditioning. External peer review remains outstanding.
