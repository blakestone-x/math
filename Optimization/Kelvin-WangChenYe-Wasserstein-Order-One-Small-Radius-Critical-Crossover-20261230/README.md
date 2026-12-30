# Joint order-one and small-radius Wasserstein crossover

For a fixed nominal probability law P, this paper determines the exact normalized robust expectation when the Wasserstein radius ε tends to zero, the order p tends to one from above (including p=1), and (p−1)log(1/ε) tends to τ in [0,∞]. The ambiguity set also constrains the norm of the mean displacement by γε.

The limiting coefficient is

$$
\min_\beta\{\gamma g^*(\beta)+\max(A(\beta),e^{-\tau}B(\beta))\},
$$

where A is the supremum of the residual gradient norm on the support and B is the residual forward-secant supremum from that support. Both ground and mean norms are arbitrary; P may have atoms and need only a finite 1+η moment for some η>0. The loss is fixed, globally Lipschitz, continuously differentiable with uniformly continuous gradient. Exact nominal mean preservation is included (γ=0). For convex losses, B is the global residual Lipschitz constant.

The two modes of perturbation are small ordinary moves and fixed rare jumps. Their competition yields a genuine logarithmic transition; the paper gives an explicit symmetric two-atom example.

## Sources and scope

Wang–Chen–Ye [arXiv:2612.46033v1](https://arxiv.org/abs/2612.46033v1), Proposition 4(ii), Eq. (15), already gives the empirical order-one infimal-convolution result and its convex specialization. Bartl–Drapeau–Obłój–Wiesel [2021](https://doi.org/10.1098/rspa.2021.0176) provide foundational fixed-order sensitivity and constrained versions. Fixed-order robust duality and neighboring conic-recourse sensitivity are credited in the paper.

The new proposed scope is the joint order/radius limit, not a new fixed-order theorem, decision optimization theorem, or real-world performance claim. No absolute priority or external peer review is claimed.

## Reproduction

The paper is self-contained apart from standard finite-dimensional convex minimax and Wasserstein coupling facts. Compile with pdfLaTeX (twice for cross-references). Verification is analytic; there is no computational certificate.

[Proof PDF](paper.pdf) · [TeX](paper.tex) · [Verification](VERIFICATION.md). Two independent internal analytic reviews passed.
