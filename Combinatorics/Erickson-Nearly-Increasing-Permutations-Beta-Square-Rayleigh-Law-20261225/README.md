# Nearly increasing permutations: beta-square fixed-point law and growing-defect Rayleigh limit

**Status:** mathematical candidate passed two fresh independent cold audits, including separate exact permutation and mixture enumerations. Not externally peer-reviewed or Lean-verified.

The distribution of the proportion of fixed points, conditioned on each Robinson–Schensted shape with first row n−m, converges to the square root of Beta(1,m) for fixed m. If m tends to infinity with m=o(n^(2/3)), its correctly rescaled fixed-point proportion converges to a standard Rayleigh law, with convergence of every positive moment. The results are uniform over tail shapes. The proof also supplies a finite beta-binomial reference with the intersection correction and a sharper ballot-conditioning bound.

- [Paper PDF](proof.pdf) · [Clarified typeset LaTeX](proof.tex) · [Exact audited original](audited.tex)
- [Independent audit 1](audit-taranenko.md) · [Independent audit 2](audit-geometry.md)
- [Erickson, original mean questions](https://arxiv.org/abs/2605.00378v3)
- [Earlier IIS solution, fixed-tail mean and rank lemma](https://isitsolved.com/journal/2611.00399/the-wallis-limit-for-fixed-points-in-nearly-increasing)
- [Prior Lean receipt, mixture mean conditional on LIS defect](https://isitsolved.com/lean/receipts/4b605c0b3431)

No first solution of the earlier mean questions 1.6 or 1.7 is claimed. The distinct candidate contribution is the distributional law, growing-defect regime and all positive moments. The typeset version clarifies the prior Lean scope and abbreviates one long citation link for layout; all mathematical assertions are unchanged.
