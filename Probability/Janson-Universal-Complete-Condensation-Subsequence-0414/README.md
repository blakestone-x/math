# Universal complete-condensation subsequence

**Blake Stone — AI-assisted mathematical research** · December 23, 2026

[Proof PDF](universal-complete-condensation-subsequence.pdf) · [LaTeX](universal-complete-condensation-subsequence.tex) · [Independent internal audit](universal-complete-condensation-subsequence.audit.md)

**Theorem:** Every noncritical simply generated tree weight sequence with boundary mean \(0\le\nu<1\) admits an admissible sequence of tree orders \(n_j\to\infty\) on which its two largest normalized outdegrees converge in probability to \(1-\nu\) and zero, respectively. No regularity of the weight sequence is assumed. This applies both to positive-radius subcritical probability laws and radius-zero weights.

This is stronger than the proposed existence of a macroscopic subsequence in the exact simply generated tree regime of Janson's Problems 19.40 and 19.41. It does **not** claim that complete condensation holds along every order, or for every arbitrary preassigned allocation-total sequence with only an asymptotic total/box ratio. Janson's examples and our separate regular-weight counterexamples show why complete condensation need not hold on every order.

Primary source: [Janson, Probability Surveys 9 (2012), Problems 19.40 and 19.41](https://www2.math.uu.se/~svantejs/papers/sj264.pdf). The proof credits Janson's prior empirical degree theorem and relevant regular-tail condensation results. Priority remains provisional. This is an independently internally audited analytical proof, not external peer review or Lean certification.

Reproduce with an ordinary TeX Live installation: `pdflatex universal-complete-condensation-subsequence.tex`.


**Further companions:** [Geometric width/profile/distance results](../Janson-Universal-Condensation-Width-Profile-0415/README.md), [bounded-deviation allocations](../Janson-Complete-Condensation-Bounded-Allocation-Rays-0416/README.md), and [uniform-increment paths](../Janson-Uniform-Increment-Allocation-Paths-0417/README.md). The general irregular allocation path case remains open.
