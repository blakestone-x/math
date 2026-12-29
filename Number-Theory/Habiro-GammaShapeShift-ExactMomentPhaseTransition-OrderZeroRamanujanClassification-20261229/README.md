# Sharp moment phase transition for Habiro-type Gamma mixtures

[Seven-page proof (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex)

For kernels satisfying the explicit paired Euler-product and sector-decay hypotheses in the manuscript, Gamma shape \(0<\alpha<2\) and shift \(\lambda\ge0\), ordinary coefficients are determinate Stieltjes and Hamburger moments with strictly positive Hankel minors exactly when \(\alpha+\lambda\le1\). Above that threshold they are not even Hamburger moments, every finite tail fails, and no finite modification can repair them.

For the **intended** Ahlgren–Kim–Lovejoy Ramanujan-type Habiro family \(G_k\), \(\alpha=1/2\), \(\lambda=k^2/(2k+1)\). The ordinary coefficients of \(G_1\) have the positive moment property, while every \(k\ge2\) fails even Hamburger. This does not cover the altered literal exponent in the published GJKO misprint or arbitrary Habiro functions.

The proof uses the classical Krein Stieltjes criterion (Karp–Prilepkina), Carleman and Schmüdgen determinacy, Gamma-mixture Euler products and the contour sign argument. Source normalizations and positivity prior are credited, including the previous order-one obstruction. Two independent internal mathematical audits passed, including source coefficients and sharp positive/negative phases. Not Lean-formalized or externally peer-reviewed; priority remains provisional.

- **[All positive Gamma shapes](AllPositiveShapes/README.md):** dual-audited companion removes the restriction α<2 via boundary beta thinning, giving the exact threshold for every α>0. The kernel hypotheses remain unchanged.
