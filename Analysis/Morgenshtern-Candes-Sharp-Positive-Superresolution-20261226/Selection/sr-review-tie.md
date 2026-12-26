# Internal adversarial review of positive moment selection and the cutoff extension

Reviewed 26 December 2026. The primary inputs were the 244-line draft “A sharp tie rule at the smallest cutoff” (SHA-256 2fbb238ee4d1328517aea20ff2de95273f462650be7c44f6f16afc50b04d2278) and the 175-line Prediction section “Interpolation at all identifiable cutoffs” (SHA-256 998aec8015345b731b29c5e3fd3c04d20c06b1e3fb0071be55773bece70a3c4b). Line numbers refer to these copies. This is a mathematical audit, with an independent proof of the main selection estimate. It does not assess historical priority or certify an implementation.

## Assessment

I find the uniqueness and Lipschitz estimates on the entire positive moment cone correct for the circle and the grid. Maximizing the uniform component among positive residual minimizers achieves the claimed improvement at the endpoint. I also find the two extensions in the cutoff section valid under the arc convention of the Prediction paper. I recommend making the grid range of the sharpness argument explicit, clarifying the treatment of unused singleton layers, and supplying the bounded-resolution case if importing the grid lower bound as well as the upper bound.

The main attempted obstruction was the difference of two boundary representatives on the grid. Each can have \(2r\) atoms, so a direct interpolation estimate on their union would require up to \(4r\) conditions. Closely spaced sites can make direct weight inversion arbitrarily ill-conditioned. The manuscript handles this by sign changes. A different argument uses only that on a **single face** of the moment cone the two representatives share a set of at most \(2r\) possible residual sites. The number of faces crossed in moving between the two data vectors costs nothing in the Lipschitz estimate.

## Independent proof

Write \(M\) for the moment map through degree \(r\), \(\mathcal C\) for its positive cone, \(u=M\omega\) for the uniform vector and \(\langle P,b\rangle\) for evaluation of a real polynomial test on a moment vector. The seminorm \(\mathcal E_r\) descends to a norm on differences of moment vectors. Below \(R=H/r\ge1\).

### Interpolation at any \(n\le 2r\) distinct sites

Let \(g\) have degree at most \(H\) and real-circle supremum at most one. At sites \(t_1,\ldots,t_n\) take the alternating factors
\[
 q_j(z)=\tfrac12\left(1-\exp(2\pi i(-1)^j(z-t_j))\right).
\]
Start with \(h_0=g\), set \(c_j=h_{j-1}(t_j)\), and for \(j<n\) divide
\[
 h_j=(h_{j-1}-c_j)/q_j .
\]
These quotients are periodic and holomorphic, since their only possible singularities are removable at the translates of \(t_j\). On the strip \(|\Im z|\le 1/R\), the initial norm is at most \(e^{2\pi r}\) by shifting the trigonometric frequencies and using the maximum principle. On both boundaries
\[
 |q_j|\ge(1-e^{-2\pi/R})/2\ge(1-e^{-2\pi})/(2R).
\]
The maximum principle on the periodic strip bounds the growth at each division by \(C R\). Thus
\[
 p=\sum_{j=1}^n c_j\prod_{i<j}q_i
\]
interpolates \(g\) on the sites and has real supremum at most \(C^rR^{n-1}\). Its degree is at most \(\lceil(n-1)/2\rceil\le r\) by alternating the two signs of frequency. The real-circle factor bounds are one. The same construction works with arbitrary ordering and no spacing restriction. It proves for every signed measure \(\sigma\) supported on at most \(2r\) sites that
\[
 \mathcal E_H(\sigma)\le C^rR^{2r-1}\mathcal E_r(\sigma).
 \tag{1}
\]
The empty support is immediate.

### A segment through the grid moment cone

Consider the compact set
\[
 D=\{P\in\mathcal P_r\text{ real}:P|_\Omega\ge0,\ \int P\,d\omega=1\}.
\]
Here \(\mathcal P_r\) denotes trigonometric polynomials of degree at most \(r\). Compactness follows from the coefficient bounds \(|\widehat P(j)|\le1\) for \(|j|\le r\), since the quadrature is exact through degree \(2r\). Every nonzero dual polynomial has strictly positive integral against \(\omega\). By cone duality,
\[
 t(b)=\max\{t\ge0:b-tu\in\mathcal C\}=\min_{P\in D}\langle P,b\rangle.
\]
The cone is closed by mass compactness. A minimizing polynomial forces every positive measure representing \(b-t(b)u\) onto its zero set, which contains at most \(2r\) points. Consecutive modes starting at \(-r\) determine the weights. This proves uniqueness of the residual \(\xi_b\) and of the selected measure \(S(b)=\xi_b+t(b)\omega\). The bound \(\|P\|_{\infty,\mathbb T}\le2r+1\) also gives
\[
 |t(b)-t(c)|\le(2r+1)\mathcal E_r(b-c).
 \tag{2}
\]
For the circle every zero has even multiplicity. Hence \(\xi_b-\xi_c\) has at most \(2r\) sites and (1), (2) finish the proof directly.

On a finite grid \(D\) is a polytope. Along \(b_x=(1-x)b+xc\), \(0\le x\le1\), \(t(b_x)\) is the lower envelope of finitely many affine functions from the vertices of \(D\). Subdivide the segment into finitely many intervals on each of which one vertex polynomial realizes the minimum, including at the endpoints by continuity. Identical affine functions can be treated as one. For such an interval \([v,w]\), the two measures \(\xi_{b_v},\xi_{b_w}\) are supported on the same vertex polynomial's zero set. Their difference therefore satisfies (1), and
\[
 \mathcal E_r(\xi_{b_v}-\xi_{b_w})
 \le (2r+2)(w-v)\mathcal E_r(b-c)
\]
by (2). Adding back the uniform difference costs at most \((2r+1)(w-v)\mathcal E_r(b-c)\) in the high norm. Summing the resulting bounds by the triangle inequality proves
\[
 \mathcal E_H(S(b)-S(c))\le C^r R^{2r-1}\mathcal E_r(b-c).
\]
The total interval length is one. No estimate on the number or conditioning of the vertices enters.

### Scope of this argument

The same proof works for any compact set \(\Omega\subset\mathbb T\) with a reference probability \(\omega\) supported there, provided the Gram matrix of the frequencies \(-r,\ldots,r\) in \(L^2(\omega)\) has smallest eigenvalue \(\lambda>0\). The bound acquires the additional factor \(1/\lambda\), which equals one for a quadrature exact through degree \(2r\). Indeed, \(\lambda\le1\) by the trace. Multiplying the coefficient vector of a dual polynomial \(P\) by the Gram matrix gives the \(2r+1\) integrals of \(P e(-jt)\) against \(\omega\), each bounded by one in modulus after normalization. Thus \(\|P\|_\infty\le(2r+1)/\lambda\). No nonzero dual polynomial can have zero integral. This proves the finite case as above, including when the reference probability vanishes at some of the permitted sites.

For compact \(\Omega\), the residuals at the two endpoints again have at most \(2r\) sites each by their supporting polynomials. By the finite-dimensional convex hull theorem choose a finite positive probability quadrature on \(\Omega\) agreeing with \(\omega\) through degree \(\max(H,2r)\). Use its sites together with the two residual supports as the finite set. The Gram matrix is unchanged. Each endpoint residual still gives a maximizing representative after replacing \(\omega\) by the quadrature, since its original supporting polynomial remains feasible and gives the same upper bound on the uniform coefficient. All the compared moments are unchanged, so the finite estimate applies exactly. This extension is a deduction within this review, with no priority assessment.

### Why arbitrary residual minimizers can lose one power

An independent upper estimate complements the manuscript's lower example. For any measure \(\mu\ge0\) on \(l\le r\) sites and any \(\nu\ge0\), list each true site twice consecutively. Run the same division as above through all \(2l\) steps, including the last quotient. Removability remains valid at repeated sites because each step subtracts the current value. Then \(g=p+P h\), where
\[
 P(t)=\prod_{x\in\operatorname{supp}\mu}\sin^2(\pi(t-x)),\quad
 \deg P\le r,\qquad
 \|p\|_\infty+\|h\|_\infty\le C^r R^{2r}.
\]
As \(P\) is nonnegative and vanishes on the truth,
\[
 \left|\int P h\,d(\nu-\mu)\right|
 \le\|h\|_\infty\int P\,d\nu
 \le \|h\|_\infty\mathcal E_r(\nu-\mu).
\]
Thus the all-minimizer exponent \(2r\) has a matching upper bound even if no earlier large-cutoff result is invoked. For \(\mu=0\) positivity and the constant test suffice.

## Line audit of the positive selection proof

* **1–47.** The norm uses continuous supremum even on the grid. Uniqueness is stated for each fixed moment vector. The selection among residual minimizers can still leave several optimal fitted vectors. The bound applies to each, as claimed. A smallest coordinate \(a\) corresponds to uniform mass \(Na\) on the grid.
* **49–72.** The dimension and closed-cone argument hold even at the zero vector. A trigonometric polynomial vanishing on more than \(2r\) sites is zero, so the dual normalization is available. The prescribed mass bounds \(t\) and makes the maximizing set compact. A supporting functional at the residual is zero there by conicity. Nonnegativity and zero pairing imply concentration on its zero set. The negative starting frequency in the Vandermonde matrix only contributes nonzero column factors. For a positive measure on at most \(r\) sites the squared annihilator has degree at most \(r\) and strictly positive uniform integral. This rules out any positive uniform component and also proves uniqueness among all positive representatives of those moments.
* **74–85.** It is important to take the supporting polynomial for the measure with the smaller uniform component. The integral is then \(t-t'+\int P_1\,d\nu'\ge t-t'\). Each Fourier coefficient is computed exactly by averaging \(P_1 e(-jt)\), whose degree is at most \(2r<N\). Nonnegativity at the sample sites suffices. The triangle inequality yields the factor \(2r+2\), also for ties.
* **87–109.** Between two strictly positive bracketing samples, a real analytic function has even total zero multiplicity, with any off-grid zeros included. The bracketing arcs have disjoint interiors even when they share a positive endpoint. The one-positive-sample case uses a full turn. Inside a block of length \(l\), an arbitrary subset has at most \(\lceil l/2\rceil\) runs of consecutive positive entries. Cancellations and missing sites are therefore harmless. The same reasoning holds for the negative entries.
* **110–134.** For a one-sign difference the constant test captures its whole mass. With both signs, the cyclic transition count is positive and even. At \(q=2r\) on a grid with \(N>4r\), each sign has \(r\) runs after deleting zeros. It had at most \(r\) consecutive blocks beforehand, so no run can contain a gap of unoccupied indices. At most \(4r-2r\) internal steps of length \(1/N\) remain. This leaves more than half the circle for transition gaps. The separate arguments for the continuum and \(N\le4r\) also work. The midpoint of the chosen gap has circular distance at least half the gap length from its complement.
* **135–169.** The sine product is periodic because \(q\) is even, has degree \(q/2\), and changes sign at exactly the selected gaps. Its integral against \(\sigma\) captures the weighted variation. The oriented annular contour excludes any Laurent pole at zero. Its two boundary contributions are bounded absolutely. The factor estimate is exactly \(2\pi a/|a^2-1|=\pi/\sinh(1/R)\le\pi R\). Cauchy–Schwarz for two denominators and the supremum bound \(CR\) for the other \(j-1\) produce \(R^j\), including \(j=1\). The frequency shift costs at most \(e^{2r}\).
* **171–196.** The frequencies of the shifted interpolant lie in \([-q/2,q/2-1]\). The product of Newton factors at unit points is bounded by \(2^j\). The remainder identity follows from adjoining the test site, which is distinct from every transition point. Symmetry allows the divided difference to start and end at the separated pair. The chord bound \(2\sin(\pi d)\ge4d\) for circular distance \(d\le1/2\) yields the claimed denominator. The two shorter differences cost order \(2r-1\). The extra factor \(4r\) is absorbed into \(C^r\). Integration and restoration of the uniform component preserve the exponent.
* **198–213.** The zeroth mode controls mass by \(\|y\|_1+\|y-L\nu\|_1\). The fit is continuous in moments, and increasing the uniform component at fixed moments would contradict the second optimization. Feasibility of the truth gives the factor two. The flat operator reproduces the tests. For triangular gains, inversion costs at most \((2r+1)(r+1)\) since each test coefficient has modulus at most one. Dual Fejér tests have supremum at most one on the circle and at most \(1+2/(N+1)\) on grids in the range \(H\le N\), by positivity and translated grid averages. The kernel \(K_{N-1}\) interpolates signs with the mass normalization \(1/N\).
* **214–244.** The finite differences have Fourier coefficients \((1-e(-kh))^j\). For \(H\ge4r\) and **\(H\le N\) on a grid**, one has \(1/H\le h<2/H\) and \(2rh<1\). This gives the low bound from \(2r+1\) modes, and an integer \(k\in[H/8,H/4]\) gives \(kh\in[1/8,1/2]\). Aliased triangular gains on the grid add with the same sign. The odd-order positive part has \(r\) sites and is forced by exact positivity. The even-order positive part has \(r+1\) sites and is an admissible unrestricted minimizer. For \(H/r<4\), the point mass versus zero comparison suffices after adjusting the exponential constant.

**Range clarification.** The upper \(\mathcal E_H\) theorem is valid for all \(H\ge r\). The grid lower construction at lines 215–229 implicitly needs \(H\le N\). At \(H>N\) it can fail as written. For instance \(H=8N\) and \(k=N\) give \(kh=1\). Restrict the displayed grid lower construction to \(H\le N\). For an all-\(H\) grid statement, the sharp factor uses \(\min(H,N)\) in place of \(H\), since for \(H\ge N-1\) the sign interpolant already gives \(\mathcal E_H(\sigma)=\|\sigma\|_{\rm TV}\). One may use the lower example at \(H=N\) throughout that range. No modification is needed to the upper theorem or the quoted direct-grid loss.

## Audit of the Prediction cutoff section

* **1–13.** Replacing \(\kappa\) by \(\min(\kappa,2)\) preserves the occupancy bound. If the original arc length reaches one, the original total-count restriction is retained. The subsequent proof may use the weaker shorter-arc condition.
* **16–24.** The lift size is a multiple of \(r\), satisfies \(b_0T\ge2/\rho\) and is at most \(r+2/\rho\). Since \(\kappa/T<1\) here, a lifted arc of length \(\kappa/(b_0T)\) projects injectively onto a half-open arc of length \(\kappa/T\). A span of \(r\) successive steps shorter than this would place \(r+1\) sites in a forbidden arc. Equality is allowed. Cyclic coloring now works, including a support of size less than \(r\) before lifting. An empty support may be treated separately.
* **26–42.** The two-difference estimate applies to the original band. If \(\rho f\) is small, the same constant can be enlarged using a direct bound since \(f\) is then bounded in terms of \(\kappa\). Only multiples of \(b_0\) have nonzero lifted moments. The budget follows from \(M\le(1/2-\rho)T\) and \(b\le\rho T\), giving \(2rM+b\le(1-\rho)f\) in working dimensions, including \(r=1\).
* **44–56.** Averaging over the fibers keeps exactly the modes \(b_0 j\) with gain \(1-|b_0 j|/(b_0(h+1))\). Jensen's inequality gives the contraction in continuous \(L^p\), and the new ratio is at most \(2H/f\). The grid lift divides each mass among \(b_0\) copies, costing \(b_0^{-1/p'}\), and the push sums them, costing at most \(b_0^{1/p'}\). For \(h<N\) the lifted target stays below \(b_0N\). The endpoint \(h=N\) correctly uses direct error followed by the bounded sampled convolution.
* **60–81.** The singleton regime has at most \(r\) total sites. Full gain inversion has the stated exponential bound. For \(z-t_i=u+iv\), \(|q_i(z)|=e^{-\pi(-1)^i v}|\sin(\pi(u+iv))|\), and the squared sine modulus is \(\sin^2(\pi u)+\sinh^2(\pi v)\). This gives the required uniform lower bound in the strip for \(1\le T\le2\). Alternation gives maximal one-sided frequency \(\lceil j/2\rceil\). Hence the last interpolation term has degree at most \(\lfloor r/2\rfloor\), and the full annihilator has degree at most \(\lceil r/2\rceil\), also for \(r=1\).
* **83–126.** The grid proof uses the short-list estimate on an arbitrary set before invoking consecutive grid differences. Its deletion and weight estimates only require distinct sites and separation within each layer. Starting on the true support yields the claimed linear norm with the same \(rK^{106r+10}\). One small domain clarification is useful. When interpolation is defined only on \(S\), order the actual singleton sites first and stop after the last one. No data at dummy sites are then used. For \(S=\varnothing\) take the zero map. Padding remains valid for globally defined tests and the annihilator decomposition. This makes the line 103 convention unambiguous.
* **128–151.** In the singleton regime the weights and reciprocals are between \(1/4\) and \(4\). The factor lower bound is stronger than \(K^{-8}\min(1,T\operatorname{dist})\). For a near list the inserted-site divided difference has scaled cost \(2/\gamma\) after the weight comparison. The multiplier costs at most \(2K^8/\eta\) on the smaller neighborhood. Cauchy bounds on its scaled derivatives give a geometric series with ratio \(2\gamma/\eta\). The total is at most \(16K^{78}<K^{90}\). The initial analytic strip norm costs \(e^{2\pi\lambda r}\). Each further division costs \(C_\kappa u\) by the boundary estimate and periodic maximum principle. The interpolant uses at most \(r-1\) divisions, the quotient \(r\), and restoring the weight costs at most four.
* **153–175.** The grid block identity needs only \(m+d\le f\), the specified moment identities and the two interpolation bounds. For \(1\le T\le2\), \(\lfloor T/4\rfloor=0\), giving the constant partition. There are one or two cells, and all the comparisons involving \((1+T\operatorname{dist})^2\) hold with absolute constants. The Cauchy bound for the divided differences of the quotient remains valid because the span of the first \(r\) consecutive grid sites is less than \(1/(2T)\). Integration of the occupancy inequality bounds the original count by \(f\) in the larger regime, and \(r\le f\) handles the smaller one. Thus the exact branch and residual floor still apply on the original grid. The enlarged grid length is polynomial for fixed \(\kappa\), and the precision parameter can be enlarged as stated. These checks concern the changes to the earlier algorithm.

If the corollary is intended to import sharpness as well as upper bounds, include a sentence on small targets. For \(H\ge4r\) the original lower example has the needed distinct sites within each copy. When \(H<4r\), use the point mass and zero signal. The low kernel has norm at most \((2f+1)N^{-1/p'}\), and the high Fejér kernel divided by \(N\) has norm at least \(c(H/N)^{1/p'}\) by the main lobe, including the center sample. Since \(f\le H<4r\), the loss and desired power are absorbed by an exponential in \(r\). Direct error follows by the point mass itself in the bounded-ratio case \(N<4r\). This avoids any reliance on a frequency interval containing a positive integer when \(H\) is very small.
