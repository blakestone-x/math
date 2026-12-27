# Independent check of the conditional square argument for almost sure LQG Weyl asymptotics

## Verdict and conditioning

The proposed concentration and transfer to an arbitrary bounded simply connected domain work. One restriction matters. **Condition separately within each color.** The centers in other colors can depend on the fine fields of the color being analyzed. A conditional independence statement given the centers of *all* colors could fail. It is unnecessary. A deterministic power inequality joins the unconditional moment bounds after one has taken expectations in each color. I describe below an exact Gaussian realization and explicit exponents. The conditional concentration is sufficient for almost sure convergence even if the square expectation is known only with a little-oh error.

Take the normalization with generator \(\Delta/2\) before time change, field covariance singularity \(\log(1/|x-y|)\), and chaos \(\lim_{\epsilon\downarrow0}\epsilon^{\gamma^2/2}\exp(\gamma h_\epsilon(x))\,dx\). Write
\[
 d_0=2+\gamma^2/2,\qquad
 \zeta(a)=d_0a-\gamma^2 a^2/2,\qquad 0<\gamma<2.
\]
Let \(S=(-1/2,1/2)^2\), and let \(\nu\) be the chaos of the exact log field on \(S\), so \(\mathbf E\nu(S)=1\). I use the annealed asymptotic
\[
 A(u)=\mathbf E N_S^\nu(u)=c_\gamma u+o(u)
\]
and a count bound \(N_S^\nu(u)\le C_p u^p W^p\) for all \(u>0\), where \(p>1\) can be arbitrarily close to one, and \(\mathbf E W^{pq}<\infty\) for the choices below. For the count bound take \(W\) the subcritical power-mass constant in the separate renewal audit. The variance estimate below needs the moment of \(W\) at **\(pq\)**, so choose the ball exponent for this higher moment at the outset. The same argument works with independent random count constants having finite \(q\)-th moment in place of \(C_p W^p\).

Fix \(q\in(1,\min(2,4/\gamma^2))\). Then \(b=\zeta(q)-2=(q-1)(2-\gamma^2 q/2)>0\). Choose any \(0<\kappa<1/2\) compatible with the deterministic boundary comparison. Choose \(0<\eta<\kappa\) small enough that \(2\eta(q-1)<\kappa b/4\), followed by \(p>1\) sufficiently close to one that \(pq<\min(2,4/\gamma^2)\), \(\zeta(pq)-2>3b/4\) and \(q(p-1)<\kappa b/4\). Thus
\[
 \rho=\kappa(\zeta(pq)-2)-q(p-1)-2\eta(q-1)>0,\quad
 \rho_0=\kappa b-2\eta(q-1)>0.
\]
These are fixed parameters at fixed \(\gamma\), with no uniformity as \(\gamma\uparrow2\) asserted.

## Joint realization for one color

For \(\lambda\) large put \(\ell=\lambda^{-\kappa}\), \(R=\ell\lambda^\eta\), and choose the deterministic grid squares \(Q_i=z_i+\ell S\) at distance of their centers from the complement of \(D\) greater than \(2R\). There are \(O_D(\ell^{-2})\) such squares and \(K\le C(R/\ell)^2\) colors suffice for the radius-\(R\) disks to be pairwise disjoint with disjoint closures in each color. For example use residue classes of both grid indices modulo \(\lceil 3R/\ell\rceil\).

Fix one color. By orthogonal projection in the Dirichlet space the field on its disjoint disks is \(h_i^0+H_i\), where the \(h_i^0\) are independent zero-boundary GFFs and are independent of the entire remaining field. The \(H_i\) are the restrictions of the remainder and are harmonic inside their disks. In particular
\[
 \operatorname{Var} H_i(z_i)=\log(\mathrm{crad}_D(z_i)/R).
\]
At other points of radius at most \(3R/4\) the variance is at most \(C_D+\log(1/R)\), by subtracting the logarithms of the two conformal radii and using the disk formula. For every finite \(s\ge2\), the interior gradient bound for a harmonic function followed by Jensen gives
\[
 \mathbf E\sup_{x\in S}|H_i(z_i+\ell x)-H_i(z_i)|^s
 \le C_{s,D}(\ell/R)^s(1+\log(1/R))^{s/2}.
\]
Indeed one can use \(C(\ell/R)(R^{-2}\int_{B(z_i,3R/4)}|H_i|^2)^{1/2}\) for the supremum.

Put \(a=\ell/R\). The fine field at \(z_i+\ell x\) has covariance
\[
 \log(R/\ell)+\log(1/|x-y|)+\log |1-a^2x\bar y|.
\]
Add an independent centered real harmonic Gaussian field \(J_i\) with covariance \(-\log|1-a^2x\bar y|\). One construction is the real part of
\[
 \sum_{k\ge1} (U_{ik}+\mathrm i V_{ik})(a x)^k/\sqrt{k}
\]
with independent real standard normals, also independent across disks and of the original GFF. For large \(\lambda\), this converges on a neighborhood of the closed unit disk and has supremum \(L^s\) norm \(O_s(a)\) there, by summing the individual norms, for instance on \(|x|\le 3/2\). The corrected field \(h_i^0(z_i+\ell\cdot)+J_i\) splits exactly into an independent constant \(Z_i\sim N(0,\log(R/\ell))\) and an exact log field \(\varphi_i\) on \(S\). One can take \(Z_i\) to be its circle average on \(|x|=1\). The logarithmic potential of this circle vanishes on the closed disk. Its covariance with the field inside is \(\log(R/\ell)\), equal to its own variance. This proves independence by Gaussian orthogonality, using the same probability space. In particular the \(Z_i\) and \(\varphi_i\) are independent of the harmonic remainder of **this color**. The correction \(J_i\) need not be independent of \(\varphi_i\) after the splitting.

With \(\nu_i\) the unit-square chaos of \(\varphi_i\), the exact measure identity on this square is
\[
 \mu_D(z_i+\ell\,dx)
 =Y_i\,e^{\gamma(H_i(z_i+\ell x)-H_i(z_i)-J_i(x))}\nu_i(dx),
 \qquad
 Y_i=\ell^{d_0}e^{\gamma(H_i(z_i)+Z_i)}.
\]
Here the left side denotes pullback. This follows directly from the circle-average regularization. In particular no Wick renormalizing factor may be inserted a second time. The two Gaussian constants are independent with total variance \(\log(\mathrm{crad}_D(z_i)/\ell)\), whence
\[
 \mathbf E Y_i^r=\ell^{\zeta(r)}\mathrm{crad}_D(z_i)^{\gamma^2 r^2/2}
             \le C_{r,D}\ell^{\zeta(r)},\qquad r>0 .
\]
All these constructions may be made simultaneously over a countable sequence of grids by adjoining independent auxiliary normals. There is no requirement of independence across grids or colors.

For any fixed \(0<\eta'<\eta\), the probability that the maximum over all retained squares of the absolute exponent in the preceding identity exceeds \(\lambda^{-\eta'}\) is at most \(C_{s,D}\lambda^{2\kappa-s(\eta-\eta')}(1+\log \lambda)^{s/2}\). By choosing \(s\) large this decays faster than any prescribed power. This estimate is unconditional. Conditioning on the event that all corrections are small before using independence would require a new argument and is unnecessary.

## Fluctuations and summation

For a deterministic \(a_\lambda\in[1/2,2]\) set \(X_i=N_S^{\nu_i}(a_\lambda\lambda Y_i)\). Condition within one color on its harmonic centers and scale constants \(Z_i\). The \(\nu_i\) are then independent with unchanged common law, so the \(X_i\) have respective means \(A(a_\lambda\lambda Y_i)\). A measurable version of the counting function can be obtained by the variational principle over a countable dense family of smooth tests, using one-sided limits for inclusive counts. By the independent centered moment inequality of von Bahr and Esseen, or directly by symmetrizing with independent copies, putting in independent signs and using their second moment with \(q\le2\),
\[
 \mathbf E\Big|\sum_{i\text{ in color}}(X_i-A(a_\lambda\lambda Y_i))\Big|^q
 \le C_q\sum_{i\text{ in color}}\mathbf E X_i^q
 \le C\lambda^{pq}\sum_{i\text{ in color}}\mathbf E Y_i^{pq}.
\]
The last inequality uses the finite \(pq\)-moment of the square power-mass constant, with independence of the \(Y_i\) and the corresponding fine fields within this color. The random differences of the color sums need not be independent. Apply the deterministic inequality \(|\sum_{c=1}^K u_c|^q\le K^{q-1}\sum_c|u_c|^q\) to obtain
\[
 \mathbf E\left|\lambda^{-1}\sum_i(X_i-A(a_\lambda\lambda Y_i))\right|^q
 \le C\lambda^{2\eta(q-1)+q(p-1)}\ell^{\zeta(pq)-2}
 \le C\lambda^{-\rho}.
\]
The very same proof with \(Y_i(\nu_i(S)-1)\) gives
\[
 \mathbf E\left|\sum_iY_i(\nu_i(S)-1)\right|^q
 \le C\lambda^{-\rho_0}.
\]
A useful alternative if only a finite \(q\)-th mass moment is known is the direct deterministic bound
\(N(u)\le C u \nu(S)(1+\log^+(uW))\)
from heat-kernel truncation. It leads to the same estimates by bounding logarithms with an arbitrarily small extra power.

Take \(\lambda_j=\exp(\sqrt j)\), for instance. The two estimates and Markov's inequality are summable even at any error threshold \(\lambda_j^{-b'}\) with \(0<b'<\min(\rho,\rho_0)/q\). Apply the first estimate to a finite number of deterministic \(a_{\lambda_j}\), in particular \(e^{\pm\lambda_j^{-\eta'}}\) and the factors for a small spectral shift in the deterministic upper bound. Simultaneously the comparison exponents are eventually uniformly small by Borel–Cantelli. The actual mass of the retained squares tends to \(\mu_D(D)\) since their complement is contained up to grid boundaries in a boundary neighborhood of radius \(3R\) and \(\mu_D\) is finite. The countably many grid boundaries have zero mass by the absolutely continuous first moment. The relative comparison of masses gives \(\sum_iY_i\nu_i(S)\to\mu_D(D)\). Hence \(\sum_iY_i\to\mu_D(D)\) almost surely.

Only \(A(u)/u\to c_\gamma\) is needed to get the leading coefficient. For every \(\epsilon>0\) use \(|A(u)-c_\gamma u|\le\epsilon u+C_\epsilon\) on \(u\ge0\), by monotonicity and finiteness of \(A\). Summing and dividing by \(\lambda\) costs at most \(2\epsilon\sum Y_i+O_\epsilon(\lambda^{2\kappa-1})\). Thus for \(a_\lambda\to1\) each normalized sum of counts converges almost surely to \(c_\gamma\mu_D(D)\). No lower bound on the smallest scale factor is needed. With a power remainder \(O(1+u^{1-b})\) for \(0<b<1\), the cost is
\[
 O\big(\lambda^{2\kappa-1}+\lambda^{-b(1-2\kappa)}
                       (\textstyle\sum_iY_i)^{1-b}\big)
\]
by concavity. Almost sure power accuracy on this sequence follows for the conditional step. For a global power remainder use instead a polynomial grid \(\lambda_j=j^m\), taking \(m\) large so all exceptional probabilities at the desired thresholds are summable. Neighboring relative gaps are then \(O(\lambda_j^{-1/m})\), which yields some power accuracy by monotonicity.

Finally Dirichlet energy in dimension two is invariant under translating and dilating a cell, and multiplying the speed measure by \(Y_i\) evaluates the model count at \(\lambda Y_i\). On the event of simultaneous small exponents the two deterministic choices \(a_\lambda=e^{\pm\lambda^{-\eta'}}\) bound the actual sum of cell counts by monotonicity. This proves the conditional comparison for inclusive thresholds as well. Any event expressed only through the original field which follows almost surely on the enlarged space holds almost surely for the original field.

## An independent global comparison check

There is a short way to bound the discarded directions using the same deterministic heat argument as in the square count. Let \(T:H_0^1(D)\to L^2(\mu_D)\) denote the embedding with Brownian energy norm. The orthogonal complement of \(\bigoplus_iH_0^1(Q_i)\) consists of inputs harmonic in every retained square. The lower bound on the global count follows by restriction to the direct sum. For an upper comparison remove from observation the uncovered portion and all strips of width \(h=\ell\lambda^{-a}\) along cell boundaries, where \(a>0\) and \(2(\kappa+a)<1\). Their total expected mass is bounded by
\[
 C_D(R^{\gamma^2/2}+\lambda^{-a})
\]
by the identity \(\mathbf E\mu_D(dx)=\mathrm{crad}_D(x)^{\gamma^2/2}dx\), Koebe's estimate on the boundary neighborhood, and the total strip area. The positive exponent \(\gamma^2/2\) is used here. For a fixed power-mass constant on the whole domain, the count on the discarded measure at spectral scale \(u\) is at most \(C u\mu_{\mathrm{bad}}(D)(1+\log^+(uW))\) by the heat-operator truncation. Boundary restrictions can only reduce the power-mass constant. Thus at spectral scale \(u=\lambda^{1+2b}\) this count is \(o(\lambda)\) almost surely on the grid for sufficiently small fixed \(b>0\). The power-mass constant follows by comparison to a larger encompassing disk on a compact subset, or by the usual subcritical moment estimates.

On the rest of each square, cover by \(O((\ell/h)^2)\) balls of radius \(h/8\) whose doubles remain inside. On each such ball approximate the harmonic complement by harmonic polynomials of degree \(C\log\lambda\) using concentric Taylor expansion. The error on the energy unit ball is bounded uniformly by \(C_D h^{-1}2^{-C\log\lambda}\), by interior estimates and Poincaré in a fixed encompassing disk. Use disjoint measurable pieces of the covering for evaluation. The rank is \(O(\lambda^{2(\kappa+a)}\log\lambda)=o(\lambda)\) and the operator norm of the remainder is \(o(\lambda^{-1/2-b})\) for \(C\) large. This gives the upper comparison by the singular value addition inequality for the embedding. One convenient choice of thresholds for the direct sum and the two errors is \((1-3\lambda^{-b})\lambda^{-1/2}\) and twice \(\lambda^{-1/2-b}\). Their sum is strictly below \(\lambda^{-1/2}\), avoiding any ambiguity at equality. For leading-order convergence, pass between neighboring grid values using monotonicity of the original count.

## Prior results and an alternative check of the annealed coefficient

* N. Berestycki, [arXiv:2512.02538v1](https://arxiv.org/abs/2512.02538), Theorem 3.2 and Problem 4.5, explicitly asks for almost sure convergence in the bounded simply connected domain setting. N. Berestycki and M. D. Wong, [arXiv:2307.05407v3](https://arxiv.org/abs/2307.05407), Theorems 1.1 and 1.2 give the in-probability asymptotic and its explicit constant. Their Theorem 1.6 proves \(L^1\) convergence for an integrated quantity. That alone supplies no summability rate for an almost sure statement.
* N. Berestycki and J. Klein, [arXiv:2606.26958v1](https://arxiv.org/abs/2606.26958), p. 2, describe the earlier work using the words “an (almost sure) Weyl law.” This wording must be acknowledged. Their detailed statement at (1.2)–(1.3) on p. 3 uses convergence in probability and cites BW. Their Theorem 1.2 addresses the **expectation** of the heat trace, with a subleading boundary term. I found no proof there of the almost sure upgrade. This is relevant to the claim of novelty. The leading term of their Theorem 1.2 on the centered unit square with the whole-plane field normalized by its unit circle average would also supply \(A(u)\sim c_\gamma u\) via classical Laplace Tauberian theory, since the square has inner boundary exponent \(1/2\). The argument in this report needs no specified annealed rate for the leading almost sure conclusion.
* M. D. Wong, [arXiv:2609.35681v1](https://arxiv.org/abs/2609.35681), treats **critical** chaos and nonempty essential spectrum, corresponding to a different question, Problem 4.4. The estimates here rely essentially on \(q>1\) with \(\zeta(q)>2\), unavailable at \(\gamma=2\). Recent works found in targeted arXiv and Crossref searches for LQG spectra, spectral response, Liouville Brownian motion, heat trace and Krein–Feller operators did not reveal a prior proof of Problem 4.5. This search cannot establish worldwide priority.

A useful direct check on the renewal coefficient needs only finite integrated forcing. For the square exact log model, set \(a(t)=e^{-t}A(e^t)\) and split into four half squares. The renewal equation is
\(a(t)=b(t)+\mathbf E a(t-X)\)
with \(X\) Gaussian of mean \((2-\gamma^2/2)\log2\) and variance \(\gamma^2\log2\), after size-biasing the scale factors. Dirichlet restriction gives \(b\ge0\). The integral of \(b\) is the expectation of the trace of the difference of the Brownian Green operator on the square and the direct sum on the children. Indeed for each pair of ordered spectra, integrate the difference of counts over \(d\lambda/\lambda^2\). The result is the sum of eigenvalue differences, equal to that trace for a positive trace-class difference. This last identity follows by sandwiching the partial sums by traces of the difference on top spectral projections of the two operators, using the upper projection of the smaller operator for the lower bound and exhausting its kernel if needed. In this setting the smaller operator is injective on the \(L^2\) of the measure since smooth compactly supported tests on the open child squares are dense and the internal grid has zero mass.

The trace itself can be calculated on the harmonic complement of the direct sum, where point evaluation is bounded at each interior point of a child. The squared evaluation norm with Brownian energy is \(\pi^{-1}\log(\mathrm{crad}_S(x)/\mathrm{crad}_{S_i}(x))\) by subtracting Green functions, or by applying the projection formula to averages in small interior disks then taking radii to zero. The mean value property on this harmonic complement makes those averages exactly point evaluations. Integrating diagonals by a basis and taking expectation gives \(\pi^{-1}\log 2\) by the unit Lebesgue mean and scaling. The logarithms are integrable near the square boundaries by the distance comparison.

For clarity, a power remainder is unnecessary even in this derivation. The bound \(A(u)\le C_p u^p\) with \(p>1\) sufficiently close to one ensures the iterated renewal remainder tends to zero since \(\mathbf E e^{-(p-1)X}<1\). The renewal density \(\sum_{n\ge1}p_{nX}(t)\), where the summands denote the densities of independent-increment Gaussian sums, is bounded and tends to \(1/\mathbf E X\) as \(t\to+\infty\). This follows by the Gaussian formula, restricting \(n\) to a window of width \(O(\sqrt t)\) about \(t/\mathbf E X\), using a Gaussian Riemann sum and then letting the window constant grow. Thus \(a(t)-b(t)\to(\int b)/\mathbf E X\) by dominated convergence. Since \(b\in L^1\), this also gives the limit for averages of \(a\) over intervals of either fixed small positive length to the left or the right of \(t\). Monotonicity of \(e^t a(t)\) squeezes \(a(t)\) itself by these averages with factors tending to one as the length tends to zero. The resulting value is \(1/(\pi(2-\gamma^2/2))\). This route uses no implication from the earlier in-probability Weyl theorem.

## Audit of the written argument

After the independent derivation I checked the 167-line cells.tex (SHA-256 prefix e7c8e92f5eb6c0e6), together with the inputs from tools.tex and renewal.tex. I found no gap in this version. The manuscript notation \(W_Q\) corresponds to \(Y_i\) above. The manuscript combines mass and count errors before centering, which is valid and convenient for the \(L^1\) rate.

* Lines 3–36 correctly use \(\kappa=1/32\) and condition within each color. The union of radius-\(R\) disks has disjoint components for this color. The grid can be chosen deterministically for each real \(\lambda\). The expectation bound need only hold separately at each such \(\lambda\).
* Lines 38–73 correctly implement the covariance subtraction, the independent centered circle-average splitting and the square scale factor. The conditional law of the unit fields is unchanged by knowing this color's entire vector of weights. The variance of the total scalar shift is exactly \(\log(r_D(z_Q)/\ell)\).
* Lines 75–98 use the harmonic interior estimate with the correct factor \(\ell/R\). The auxiliary field is harmonic with zero value at the center, so its own gradient estimate has the same scale factor. The exceptional probability bound absorbs the polynomial number of squares and the moments of order \(p\) in this paragraph are unrestricted Gaussian moments, independent of the later use of the letter \(p\).
* Lines 102–123. The renewal error applies at all positive shifted arguments \(LW_Q\), including shifts below one. The mean of \(\nu_Q(S)\) is one. Consequently the conditional discrepancy is bounded by \(C(LW_Q)^{1-\theta}\), and \(\zeta(1-\theta)-2=-b\theta-\gamma^2\theta^2/2\) as written. For \(0<\theta<1\), \(b+\gamma^2\theta/2\le2\). This proves the conditional mean power estimate uniformly over deterministic \(L\) in the displayed range.
* Lines 125–149. The power count bound and the \(pq\) Frostman moment suffice by the estimates above. Dependence between a single model count and its model mass has no effect, since one bounds the \(q\)-th power of their discrepancy by the sum of the two \(q\)-th powers times \(2^{q-1}\). The conditional variables are centered independently in the required sense. The two exponents in the last display are strictly negative for the indicated choice of parameters. The \(L^q\) saving implies the claimed \(L^1\) saving by taking the \(q\)-th root.
* Lines 151–167. On the simultaneous good event the two shifted thresholds remain in the enlarged deterministic range, and the mass correction is bounded by \((e^{2\varepsilon}-1)\mu(V)\) times the deterministic leading factor. The expectations of the absolute replacement discrepancies restricted to this event are bounded by the unconditional estimates, so no independence of this event is needed. The original count bound applies with the same Frostman constant in all cells, with their restricted masses summing to \(\mu(V)\). Hölder absorbs both this count and the original linear term on the bad event with any desired power saving.
* The transfer comparison implicit in the earlier section of this audit is an alternative to the harmonic Gram projection of tools.tex. The manuscript's splitting also works. For sampling mesh \(u^2/4\), points at distance at least \(u\) from the cell boundaries and in the same sampling square necessarily belong to the same original cell. Projection error for the harmonic Gram vectors on these segments costs \(O(u^2\log(C/u))\) squared, and the complementary strips cost \(O((u/\ell)\log(C/u))\) in expected trace. In the renewal argument the finite-trace identity is valid even when the smaller Green operator has kernel, by adjoining finitely many kernel directions as done in renewal.tex. Poisson summation on the one-sided Gaussian renewal summand gives the stated exponentially small remainder. The one-sided average in the unsmoothing step handles spikes of the nonnegative defect. No assumption of a density, or of a power rate in an earlier probabilistic Weyl law, is made there.
* Finally I checked transfer.tex. The uncovered area need not be small, since the conformal radius bound gives the required power in its **expected chaos mass**. The mixed moment estimate follows from \(M\le A_\mu\) and \(p'-1=(s_0-1)v\), then Hölder with exponents \(1/(1-v)\) and \(1/v\). Taking \(p'\downarrow1\) and \(\tau\downarrow0\) gives a strict saving since \(d_2>0\). The two upper thresholds add to \((1-\epsilon)/\lambda\), and the measure split reserves the missing \(\epsilon/\lambda\). The choice \(u=\lambda^{-1/8}\) gives rank \(O(\lambda^{1/2})\) and expected trace cost \(O(\lambda^{1+\tau-1/8+\kappa}\log\lambda)\) after thresholding. The lower and upper estimates squeeze both signs of the discrepancy in expected absolute value. The shift of the main term costs \(O(\lambda^{-\tau})\) after normalization. Borel–Cantelli on the polynomial grid with \(kd_3/2>1\), followed by monotonicity of the original count, gives the claimed almost sure power saving. No comparison between the auxiliary fields at successive grid points is needed.
