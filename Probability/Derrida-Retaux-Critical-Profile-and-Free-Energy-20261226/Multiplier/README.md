# A periodic prefactor at the Derrida–Retaux transition

**Research draft, 26 December 2026.** [Read the paper](paper.pdf) · [Editable source](paper.tex) · [Wider research record](../README.md) · [Handoff](../HANDOFF.md)

## What is being measured?

Imagine a tree on which each group of children contributes its resources to its parent. The parent pays a cost and keeps any surplus. Near a critical fraction of active leaves, the retained share of the original resources is exponentially small. Previous work determined how fast its logarithm diverges. That still leaves room for a factor multiplying the share itself.

Our proposed answer is that this factor can keep changing no matter how close one gets to the critical point. Each round of pooling advances a whole generation. A smooth calculation accurately tracks how many rounds the system spends close to its critical state. Its fractional part matters. Two different ways to measure the progress of the system both count each whole round correctly, but they can disagree between rounds. Their disagreement produces the oscillation.

For a geometric number of children of mean two and a geometric active input in whole units, the proof detects an effect so small that standard floating-point iteration is unreliable. Two exact calculations enclose values of a time difference in disjoint intervals. Their separation exceeds $2.23\cdot10^{-16}$. This bound concerns the time correction, measured in generations. The variance and the free energy have distinct multipliers.

## The claim

Use independent geometric offspring on the positive integers of mean $m>1$. A leaf is active with probability $p$. Its positive law is exponential or geometric on multiples of $d=1/b$ for a positive integer $b$. Independently at each node subtract $Z>0$, with $\mathbb E\log(1+Z)<\infty$ and $Z/d$ integer in the lattice case. Denote the energy by $F(p)=\lim m^{-n}\mathbb E X_n$ and suppose the activation threshold is interior.

For $B=C/\sqrt{p-p_c}$ and every fixed integer $N\ge0$ the proposed expansion is

$$m^B F(p)=\sum_{j=0}^N B^{-j}\mathcal H_j(B)+O(B^{-N-1}).$$

The coefficients are real analytic functions of period one. The leading one is strictly positive. This is an asymptotic expansion, with no assertion of convergence of its infinite series.

* With a fixed deduction law bounded away from zero, the leading coefficient is nonconstant for all sufficiently large means, uniformly in admissible input families.
* With the additional assumption that $Z$ has an exponential moment, the possible exceptions for each fixed spacing, including the continuous case, form a bounded set with no accumulation in $(1,\infty)$. Whether any exceptions exist is open.
* For $Z=1$ and $d=1$ nonconstancy also holds at $m=2$. Geometric offspring of mean two allow arbitrarily many children. The fixed binary recursion remains a separate problem.

## Where to check the proof

1. [The model and outgoing trajectory](paper.tex) reduce the problem to an exact two-variable map. Summability of the losses at large arguments uses only the logarithmic moment.
2. [Transit through the critical region](transit.tex) determines $C$ from the incoming parameter derivative and matches normalized times on both sides. The cancellation of logarithms between the two ends is needed for the equivalent.
3. [Nonconstancy](outgoing.tex) compares the time derivative on the outgoing curve with the energy there. The large-mean proof permits a random deduction, including laws without a finite mean. Another [three-point proof](../geometric-nonconstant-independent.tex) applies to a unit deduction.
4. [A mean-two witness](certificate.tex) propagates polynomial inequalities along the outgoing orbit. [The inversion](conclusion.tex) gives the leading multiplier.
5. [The calculation to all orders](allorders.tex) constructs successive approximate invariants and integrates rational functions on their levels. Parity excludes logarithmic terms from the symmetric part of the integral. [Complex parameter dependence](analytic.tex) gives analyticity and restricts the exceptional means.

## Prior results and uncertainty

[Alsmeyer, Hu and Mallein, Theorems 1.3, 2.6 and 2.12](https://arxiv.org/abs/2502.02991v2) already established the leading logarithmic asymptotic for the geometric model. We use their recurrence. [Li and Zhang](https://arxiv.org/abs/2411.13068v3) analyze higher orders on the critical trajectory. [Hu, Mallein and Pain, Theorem 1.10](https://arxiv.org/abs/1811.08749v2) prove a constant multiplier for their solvable continuous-time model. [Costin and Giacomin](https://arxiv.org/abs/1206.1468) and [Derrida and Giacomin](https://arxiv.org/abs/1303.5971) treat periodic amplitudes in other hierarchical models. See [the literature notes](../LANDSCAPE.md). The potential contribution here is the complete inverse-square-root expansion, the periodic factor in this particular transition and the proof that it can genuinely vary. No worldwide priority or external verification is claimed.

The paper has a self-contained argument and can be assessed independently of the broader study. That study contains significant overlap with earlier fixed-arity work as [documented here](../priority.tex). The companion paper uses neither the inverse spectral construction nor the general inverse-square-root theorem from that study.

## Reproduction and reviews

Run these commands in this directory using TeX Live with latexmk, Python 3.10 or later and SymPy for the second calculation.

~~~sh
out="$(mktemp -d)"
latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir="$out" paper.tex
python3 ../check-transit.py | diff -u ../transit-checks.txt -
python3 ../check-certificate-independent.py | diff -u ../certificate-independent.txt -
~~~

The first checker uses rational coefficient bounds, directed decimal arithmetic and a logarithm series. The second uses Bernstein positivity, directed dyadic arithmetic, twenty more steps and a different logarithm series. Tested with Python 3.12.14 and SymPy 1.14.0. See the [certificate review](../certificate-review.md) and [Lean source and audit](../formal/transit/README.md). Lean verifies propagation of both barriers under specified hypotheses. The analytic reduction to the orbit, verification of the hypotheses by polynomial signs and rational numerical enclosures are outside Lean.

Internal mathematical audits include [the random deduction proof](multiplier-review.md), [a separate review including high-order matching](random-multiplier-review.md), [analyticity and exceptional means](analytic-review.md), [the unit cost sign and transit review](../phase-extension-review.md), [the unit cost expansion](../allorders-review.md) and [the derivative and three-point comparison](../nonconstant-review.md). The reviews record their scopes and include checks by contributors of other sections. They provide no external peer review.
