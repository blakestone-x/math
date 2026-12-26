# Critical scaling, free energy and open trees in the Derrida–Retaux model

**Research manuscript for specialist evaluation, 26 December 2026.** These are proposed proofs. Internal reviews and limited formal verification are reported below. External validation and priority assessment remain open.

[Manuscript](paper.pdf) · [Editable master](paper.tex) · [Sources](references.tex) · [Research landscape](LANDSCAPE.md) · [Handoff](HANDOFF.md)

## What changes at the transition?

Each group of $m$ sites pools its resources, pays one unit if possible and advances to the next round. At the critical balance, the chance that anything remains after $n$ rounds decays like $4/n^2$ for two sites per group. Increasing the initial chance of having resources by a small amount leaves a positive limiting amount per original site. That amount is exceptionally small. Its logarithm is of order minus the reciprocal square root of the change. Decreasing the initial chance instead leads to a decay rate on the reciprocal time scale for light tails.

The manuscript gives the leading constants and a single profile for the transition between the two regimes. It also identifies the random tree of paths that stay open and the limiting distribution of their count. The main ideas are to recover the unknown profile from a family of boundary slopes, as in an inverse problem for a vibrating string, and to sum over the different times at which two resources could have met. The time sum can detect oscillations between adjacent lattice positions that averaging over positions alone would miss.

## Critical law
Let $X_{n+1}$ have the distribution of the sum of $m\ge2$ independent copies of $X_n$, minus one, with any negative result replaced by zero. Write $a=m-1$. For nonconstant nonnegative integer initial data satisfying $aE[X_0m^{X_0}]=E[m^{X_0}]$ and $E[X_0^3m^{X_0}]<\infty$, the proposed theorem gives

$$\sup_{k\ge1}\left|n^2m^k P(X_n=k)-\frac4a e^{-2k/n}\right|\longrightarrow0.$$

In particular $P(X_n>0)\sim 4/(a^2n^2)$. The conditional law given positivity tends to $P(Y=k)=a m^{-k}$. The uniform error is absolute after the indicated rescaling.

The prediction for binary survival goes back to 1984. [Aïdékon, Chen, Hu and Shi](https://arxiv.org/abs/2612.25036v1) obtain bounds up to constants under stronger tail assumptions and pose the precise equivalent as Conjecture 1.2. The proof here addresses that conjecture, the binary scaling prediction in [Derrida and Shi](https://arxiv.org/abs/2005.10208), and the formulas of [Chen et al.](https://arxiv.org/abs/1705.04787v2), Conjectures 1–4, with the stated third moment restriction. The predictions and the continuum exponential profile have substantial prior history.

## Both sides of criticality

Take an initial value equal to a positive integer random variable $X_0^*$ with probability $p$ and zero otherwise. Assume $P(X_0^*\ge2)>0$ and a finite third tilted moment. Write $p_c$ for the critical choice above, $\Delta=p/p_c-1$, $g=E_{p_c}m^{X_0}$, $M_j=E_{p_c}X_0^jm^{X_0}$ and

$$L=\frac{3}{2a(M_3+(m-2)M_2/a-g/a^2)}.$$

The [scaling limit](window.tex) for $N^2\Delta\to\sigma\ne0$ controls $a N^2 m^k P(X_{\lfloor Nt\rfloor}=k)$ for bounded $k/N$ up to the first singularity of the local profile. It selects the continuum solutions from [Chen et al.](https://arxiv.org/abs/2001.00853). Three consequences follow.

* For $F_\infty=\lim m^{-n} E_p X_n$, the [escape lemma](escape.tex) and [free energy theorem](free.tex) give $-\sqrt{\Delta}\log F_\infty\to\pi\log(m)/\sqrt L$ from above. [Chen et al.](https://arxiv.org/abs/1907.01601) prove the exponent $1/2$ with a vanishing correction in the exponent. Our claim gives the constant in the logarithm, leaving the multiplicative prefactor of $F_\infty$ open.
* The [dual theorem](dual.tex) addresses [Chen, Hu and Shi](https://arxiv.org/abs/2306.12717), including Problems 4.1 and 4.2. For $0<p<p_c$ the rate $\gamma=\lim -n^{-1}\log E_p X_n$ exists even with only a first tilted moment. It is positive exactly when an exponential moment exists beyond $m$. Under this last hypothesis $\gamma/\sqrt{-\Delta}\to2\sqrt L$ from below.
* Evaluating $-\log F_\infty$ and $\gamma$ at equal distances on opposite sides and multiplying gives the universal limit $2\pi\log m$ when the latter hypothesis holds.

## Open paths and a correction to a printed prediction

A path is open if the sum of child values is positive at every step. Conditionally on root value $k_n\ge1$ with $k_n/n\to x\ge0$, the [tree](tree.tex) converges after division of lengths by $n$ to the growth and splitting process of [Derrida and Shi](https://arxiv.org/abs/2005.10208v1), §7.1. At criticality [leaf counts and marks](marks.tex) and a [boundary measure](ghp.tex) give convergence with mass $1/n^2$ per open leaf. At height $s$ a mass $y$ grows at speed one and splits uniformly at rate $2y/(1-s)^2$. The count transform agrees after scaling with the continuum law in [Duquesne and Shi](https://arxiv.org/abs/2609.11435).

**The proposed second moment differs by a factor of two from (34) as printed in that arXiv version of Derrida and Shi.** With $m=2$ and $A=\lim E N_n$, we obtain $E[N_n^2]/n^2\to3A^2/20$. The printed transform gives $3A^2/10$ by expansion. Paths can end at a zero root. The full probability of at least one open path is asymptotic to $8/n^2$. The [comparison](tree-review.md) records the convention and both formulas. We make no claim about intended wording or any subsequent revision.

## Verification

[Critical transform](transform.tex) · [Lattice argument](local.tex) · [Critical review](critical-review.md) · [Transition review](window-review.md) · [Tree review](tree-review.md) · [Second independent audit](independent-dr.md) · [Lean scope and axiom audit](formal/README.md)

The reviews refer to snapshots. Subsequent edits clarify assumptions and one-sided masses at splits, spell out the normalization discrepancy and add the subcritical threshold time suggested by the second audit. The proofs of convergence are analytic. Lean verifies finite inequalities for the time sum, survival seeds and clipped recursion. The formal files use Lean 4.37.1 with Std.

~~~sh
python3 check_critical.py
python3 window-identities.py
python3 window_check.py
python3 check-tree-count.py
(cd formal && bash replay.sh)
latexmk -pdf -halt-on-error paper.tex
~~~

Python 3.10+ suffices. The two identity scripts check 552 critical and 1,016 perturbed lattice identities exactly. The [window calculations](window_check.txt) and [open-path counts](counts.txt) use integer enclosures for finite values. The limiting columns in the first table are floating-point evaluations. With $P(X_0=2)=1/5$ in the binary example the second moment ratio at 256 is 1.026727554, versus candidate limits $16/15$ and $32/15$. These computations check the predictions at finite scales and cannot decide a limit theorem.
