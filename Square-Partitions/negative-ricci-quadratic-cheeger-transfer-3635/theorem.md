# Quadratic small-cut transfer under a lower Ricci bound

Let Y be a smooth compact connected Riemannian manifold of dimension k≥2, closed or the closure of a smooth geodesically convex domain in the sense of Bayle–Rosales (§2.4), with relative perimeter in the latter case. Assume Ric_Y≥−K, K≥0, as a bound on unit vectors. Let J(t)=I_Y(|Y|t)/|Y| be the normalized two-phase isoperimetric profile and h_δ=inf_{0<t≤δ}J(t)/t, with h=h_(1/2). Set s=√((k−1)K). Then for every 0<δ≤1/2,
```
h ≤ h_δ ≤ √[h²+(1−2δ)²s²]/(2δ).
```
The curvature loss in this upper bound is quadratic in s at fixed positive h. When K=0, the conclusion gives the familiar h/(2δ) transfer from monotone profiles. Neither geometric optimality of the numerical curvature coefficient nor quantitative stability is claimed.

**Proof.** Bayle–Rosales [Theorem 3.2 and Remarks 3.3–3.4](https://arxiv.org/abs/math/0311304), including their closed version (also Bayle, [Theorem 1.1](https://doi.org/10.1155/S1073792804130079)), give the upper centered second-difference bound for J^(k/(k−1)), with curvature input −K/(k−1) in their notation. By their Proposition 3.7 argument this positive power of J is locally semiconcave: on each compact interior volume interval its upper centered second derivative is bounded above by a constant because J is continuous and positive there. Composing with the smooth increasing concave inverse power shows J is locally semiconcave as well. At points of twice differentiability, the power inequality and the chain rule read
```
J J'' + (J')²/(k−1) ≤ K.
```
The second distributional derivative of a locally semiconcave function is a signed measure with nonpositive singular part, and its absolutely continuous density is the almost-everywhere second derivative.

Write s=√((k−1)K). An interior local minimum t_* has both one-sided derivatives equal to zero: the right derivative is at least zero, the left at most zero, and semiconcavity places the left derivative above the right derivative. Consider either direction away from t_* on a compact interior volume interval, writing y(u)=J(t_*±u) for u≥0. This y remains locally semiconcave and the same inequality holds. Its right derivative g=y'_+ has locally bounded variation, with no positive singular derivative or positive jumps. The positive part (g−s)_+ is nonincreasing: its absolutely continuous derivative is zero where g≤s and elsewhere equals g'≤(K−s²/(k−1))/y=0 almost everywhere; its diffuse singular and jump derivatives are nonpositive by the one-dimensional BV chain rule for the nondecreasing truncation x↦(x−s)_+. At the initial point g(0)=0, and the right derivative of a semiconcave function is right continuous, so (g−s)_+=0. No assumed differentiability of minimizing sets or continuity of pressure is required.

To retain the zero initial slope in the estimate, set v=2yg, the right derivative of y², and H=max(v,0). The singular part of Dv is 2y Dg_s, hence nonpositive, because y is locally Lipschitz. On {v>0} we have 0<g≤s, so the differential inequality gives
```
v'_ac = 2g²+2y g'_ac ≤ 2K+2(1−1/(k−1))g² ≤ 2s².
```
The derivative of H vanishes almost everywhere on {v≤0}, and its singular part is nonpositive by monotone truncation. Therefore DH≤2s² du as measures. Since H is right-continuous with H(0)=0, integration gives H(u)≤2s²u and then y(u)²≤y(0)²+s²u².

Fix t∈[δ,1/2]. If J(δ)≤J(t), then J(δ)²≤J(t)²+s²(1/2−δ)² outright. Otherwise symmetry gives J(1−δ)=J(δ)>J(t), so the leftmost minimizer of J on [δ,1−δ] is an interior point t_*≤1/2. Apply the ray estimate toward δ, using J(t_*)≤J(t) and t_*−δ≤1/2−δ. In either case, t≤1/2 gives
```
h_δ² ≤ J(δ)²/δ² ≤ [(J(t)/t)²+(1−2δ)²s²]/(4δ²).
```
For 0<t≤δ this last upper bound for h_δ² follows directly from its infimum definition and 2δ≤1. Infimize over t, without assuming that h is attained. The lower bound is immediate. Both h and s scale as inverse length.

**Product consequence.** Fix any base B and q as in [3499, Theorem 2](https://github.com/blakestone-x/math/blob/2f877030cfcd3c50fbf5c8a606c948f762ad186d/Square-Partitions/cheeger-lower-threshold-arbitrary-ratios-3499/theorem.md): arbitrary-dimensional smooth compact closed/free-wall base, Euclidean space, or free Euclidean half-space, q equal-tension labels and least finite base volume m. For δ at most the small-cut fraction furnished there, the displayed bound makes strict nonproduct behavior automatic whenever m^(1/n)√[h²+(1−2δ)²(k−1)K]<2δc₀, with c₀ the same theorem's small-cut ratio threshold. This includes possibly negative Ricci fibers even as dimensions vary, provided the dimension-corrected curvature term is small at scale m^(1/n). The matching high-side criterion in h alone remains [3495](https://github.com/blakestone-x/math/blob/993c70389ab5db6200a6b95dff06688a3712c3b4/Square-Partitions/arbitrary-ratios-product-isoperimetry-3495/theorem.md). No unrestricted-fiber conclusion or optimal numerical curvature correction is asserted.

**Relationship to comparison geometry.** The underlying curvature differential inequality, semiconcavity, and upper initial-value comparison with the equal-ODE solution at a stationary point are classical inputs (Bayle–Rosales, Theorems 2.5(ii) and 3.2; Bayle, Theorem 1.1). The point here is the quantitative transfer from the ordinary Cheeger ratio to a restricted small-volume ratio, and its use in the previously established partition threshold. We make no historical priority claim about the transfer estimate.
