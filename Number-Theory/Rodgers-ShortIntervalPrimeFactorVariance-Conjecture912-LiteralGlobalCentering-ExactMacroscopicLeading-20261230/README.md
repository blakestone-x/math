# A deterministic centering obstruction to Rodgers's Conjecture 9.12

**Result:** literal globally centered variance conjecture false, for every fixed \(0<\delta<1\). For \(f=\omega\) or \(\Omega\), every positive \(H=o(X/\log^2X)\) satisfies
\[
\liminf_{X\to\infty}\frac{(\log X)^2}{H^2}\operatorname{Var}_{x\in[X,2X]} \sum_{x<n\le x+H} f(n)\geq 1-2(\log 2)^2>0.
\]
The variance divided by \(H\) diverges whenever \(H/\log^2X\to\infty\), including all fixed \(H=X^\delta\).

**Matching asymptotic:** for every fixed \(17/43<\delta<1\) and \(H=X^\delta\), we prove
\[
\operatorname{Var}_{x\in[X,2X]} \sum_{x<n\le x+H} f(n)
\sim (1-2(\log2)^2)\frac{H^2}{(\log X)^2}.
\]
The proof establishes the deterministic local average expansion in normalized \(L^2\) to error \(o(1/\log X)\) after dividing by \(H\).

- [Manuscript PDF](manuscript.pdf) and [editable LaTeX](manuscript.tex).
- Source: Rodgers, *Algebra & Number Theory* 12 (2018), Conjecture 9.12, equation (68), [DOI](https://doi.org/10.2140/ant.2018.12.1243), [latest preprint](https://arxiv.org/abs/1609.02967).
- Method: classical second-order total mean, binwise averaging and total variance for the obstruction. The matching result uses Guth–Maynard's almost-all prime interval estimate [Cor. 1.4](https://arxiv.org/abs/2405.20552) and the classical Montgomery–Vaughan additive large sieve. Adjacent previous work by Mangerel and by Kaur–Sankaranarayanan is credited; no pointwise short-interval novelty claim.
- Scope: not a theorem of \(O(H)\) locally centered variance, not a refutation of the separate truncated-prime estimate, and not an assertion of a matching upper for smaller exponents.
- Verification: two independent internal mathematical reconstructions passed for each of the lower and matching theorems; primary published formulation and inputs checked; direct current and historical exact-priority screen found no matching correction or exact shorter-range limit. External expert review and priority remain provisional. No Lean verification is claimed.
- Independent research with substantial AI assistance.
