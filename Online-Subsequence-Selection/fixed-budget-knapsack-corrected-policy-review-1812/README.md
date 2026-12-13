# Correcting a moving cutoff in stochastic knapsack

[Read the 10-page manuscript](policy.pdf) · [LaTeX](policy.tex) · [BibTeX](references.bib)

**Question.** At fixed capacity, can a correction to the usual fluid threshold keep expected loss bounded relative to the optimal online rule, even when the density near zero oscillates on many scales?

**Answer under the stated hypotheses.** Yes. The correction is specified by one scalar Gaussian integral equation. Its slope can be approximated with bounded pre-offer errors whose squared bounds are summable over units of log scale. Theorem 1 gives the finite-horizon error formula, and the proof compares the proposed rule to the actual discrete Bellman recursion.

This is not a bounded-loss claim versus a clairvoyant offline rule. The law is known and fixed, rewards are bounded, and the reward-weighted ratio law must satisfy both conditions in (1). For unit rewards the second condition follows from the first. No complexity guarantee is made for computing the feedback.

## Provenance and checks

This self-contained exposition condenses the [corrected-policy proof, 1800](https://github.com/blakestone-x/math/blob/6b54720a11bee9769b08d1033cf8beb5a80a73ad/Online-Subsequence-Selection/fixed-budget-knapsack-bounded-control-correction-1800/theorem.md) and the estimates it uses from [the CDF comparison, 1786](https://github.com/blakestone-x/math/blob/ad09b65294d557aa9681069308d357af08d70e7e/Online-Subsequence-Selection/fixed-budget-knapsack-cdf-energy-criterion-1786/theorem.md). The mathematical scope remains that of 1800. The [counterexample, 1780](https://github.com/blakestone-x/math/blob/8b9ddefb2628ac2ecd43e1bd8cd50c159eb74a2d/Online-Subsequence-Selection/fixed-budget-knapsack-typical-law-counterexamples-1780/theorem.md) motivates the question; it is not needed in the proof.

The two proof packets received internal independent review. The reproducibility table on page 10 links each pinned revision's public verifier, expected text output and batch note. From either revision's proof directory run:

```sh
python3 -IB verify.py | diff -u replay.txt -
```

The scripts test finite identities and checks on model examples. They do not establish the analytic theorem. This research draft is not an external review, formal verification, priority claim or submission.

For a separate theorem on how often the uncorrected rule has large expected gaps across horizons and capacities, see [1802](https://github.com/blakestone-x/math/blob/14475c477e1693837f5fd6c0b1da17c32eea9559/Online-Subsequence-Selection/fixed-budget-knapsack-reoptimization-exponential-exposure-1802/theorem.md).

## Rebuild

Use pdfLaTeX with Latin Modern, AMS packages, geometry, microtype, xcolor, fancyhdr, TikZ, booktabs and hyperref. Run from this directory:

```sh
pdflatex -interaction=nonstopmode -halt-on-error policy.tex
bibtex policy
pdflatex -interaction=nonstopmode -halt-on-error policy.tex
pdflatex -interaction=nonstopmode -halt-on-error policy.tex
```

The diagram is drawn from the formula in the text. No network, external data, shell escape or simulation is needed. PDF timestamps or font-tool versions may change the byte digest on rebuild.
