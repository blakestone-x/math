# Critical survival and scaling in the Derrida–Retaux model

**26 December 2026 · Research draft for specialist review.** Internal agent audit complete for the critical proof. No external review, worldwide priority claim or formal certification of the asymptotics.

[Manuscript](paper.pdf) · [Editable master](paper.tex) · [Inverse problem](transform.tex) · [Local theorem](local.tex) · [Adversarial review](critical-review.md) · [Exact checks](check_critical.py) · [Research handoff](HANDOFF.md)

## The result

Let $X_{n+1}$ have the distribution of the sum of $m\ge2$ independent copies of $X_n$, minus one, with any negative result replaced by zero. Write $a=m-1$. For nonconstant nonnegative integer initial data satisfying $aE[X_0m^{X_0}]=E[m^{X_0}]$ and $E[X_0^3m^{X_0}]<\infty$, the proposed theorem gives

$$\sup_{k\ge1}\left|n^2m^k P(X_n=k)-\frac4a e^{-2k/n}\right|\longrightarrow0.$$

In particular $P(X_n>0)\sim 4/(a^2n^2)$. The conditional law given positivity tends to $P(Y=k)=a m^{-k}$. The uniform error is absolute after the indicated rescaling.

## What it means

Imagine each group of $m$ sites pools its resources and pays one unit before advancing. At the critical balance, almost every group eventually has nothing left in the sense that its chance of a positive amount tends to zero. In the binary model the proposed proof gives that chance as approximately $4/n^2$, and half of the surviving groups have just one unit in the limit. It also describes rarer outcomes in which the amount grows with the number of rounds.

The prediction for binary survival goes back to 1984. [Aïdékon, Chen, Hu and Shi](https://arxiv.org/abs/2612.25036v1) obtain bounds up to constants under stronger tail assumptions and pose the precise equivalent as Conjecture 1.2. The proof here addresses that conjecture, the binary scaling prediction in [Derrida and Shi](https://arxiv.org/abs/2005.10208), and the formulas of [Chen et al.](https://arxiv.org/abs/1705.04787v2), Conjectures 1–4, with the stated third moment restriction. The predictions and the continuum exponential profile have substantial prior history.

## Two proof steps

Subtracting generating functions cancels the unknown loss at zero. The second and third moments then convert a singular limiting equation into a regular vibrating string problem. The theory of Krein identifies the density from the measured boundary slopes. This determines a continuous profile but could still miss every other lattice site. Following each mass as it shifts down by one unit makes a pair of incoming positions determine their merger time. Summation over time then lets weak convergence apply even at a single output site.

## Reproduction

Run the following in this directory with Python 3.10+ and a TeX Live installation with latexmk.

```sh
python3 check_critical.py
latexmk -pdf -halt-on-error paper.tex
```

The checks use exact integers and fractions and pass 552 positive-site identities. Proofs of the limiting statements are analytic. See the review for the individual checks, the hypotheses of the two main external inputs, and remaining scope limits.
