# Supercritical growth and type laws of EWT with finite mean

This extends the main supercritical generation-growth, type-distribution and retained-child-count results of Moharrami, Subramanian, Liu and Sundaresan (2023), their Theorems 5.17, 5.21, 5.26, 5.27 and Corollary 5.19, from a positive exponential moment of the potential-degree law to a finite first moment. It addresses their Section 4 Question 4 for these results. The original scalar eigenvalue/eigenfunction series persists; mean generation growth holds in all spectral regimes; almost-sure and L² supercritical normalized counts converge, the amplitude is positive exactly on survival, and the type and descendant laws have deterministic shapes. Item 3 (descendant law) is explicitly restricted to supercritical β>1.

The proof uses the accepted incoming edge cost as type, a compact mean operator on bounded functions, a uniform Poisson domination of actual offspring counts even for unbounded heavy-tailed capacities, and conditional marking of original types. Simultaneous almost-sure weak convergence is proved, while each deterministic Borel test has its own almost-sure statement; simultaneous samplewise setwise convergence of empirical measures to a continuous threshold law is not claimed.

[Primary paper](https://arxiv.org/abs/2002.03993); [giant component and first-moment extinction companion](../Moharrami-Subramanian-Liu-Sundaresan-Giant-Component-Finite-Mean-EWT-1142/README.md).

[Paper](paper.pdf) · [LaTeX](paper.tex) · [Prior art](PRIOR-ART.md) · [Audit 1](AUDIT-1.md) · [Audit 2](AUDIT-2.md).

Two independent internal exact-source mathematical audits passed. This is not external peer review or formal Lean certification. Scope excludes infinite-mean P and the separate Yaglom questions (treated separately).

Verify with sha256sum -c SHA256SUMS; compile twice with pdflatex.
