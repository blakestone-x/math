# The sharp local binary K8 deficit coefficient is 9/7

Use the original 149 Walsh rows and weights of [3690](https://github.com/blakestone-x/math/blob/ce76c82ce39b4ca34fdd9854c8641cf19b7a06fa/Katz-Tao/sharp-cubical-entropy-k8-3690/theorem.md). Let \(\nu\) be uniform on \(\mathbb F_2^{36}\), denote by \(\mu\) a data law, and let \(f\in[-1,1]\) be any conditional anchor bias. With \(d(x)=1-H_2((1+x)/2)\), write
\[
 \mathcal E(\mu,f)=\sum_a w_a d(\mathbb E_\mu[f\chi_a])-\mathbb E_\mu d(f).
\]
Then
\[
 \limsup_{\mu\to\nu,\ \mu\ne\nu}\ \sup_{|f|\le1}
 \frac{\mathcal E(\mu,f)}{D_2(\mu\|\nu)}=\frac97.
\]
Here the weights are the original ones (core pairs weight \(6/7\), the other rows unit weight). Thus every coefficient larger than \(9/7\) bounds the extra deficit in some neighbourhood of uniform, whereas every smaller coefficient fails arbitrarily near uniform. The coefficient \(9/7\) itself fails in every neighbourhood of uniform. Thus the local threshold is an infimum, not an attained bound. The full K8 budget is 4 times data deficiency; no unrestricted K8 or nonbinary claim.

## A local variational reduction for unit-weight labels

The following argument applies to any fixed family of distinct Walsh rows with weights in \((0,1]\), with at least two unit labels. Use uniform expectation \(E\) and for Fourier coefficients write \(\hat a_\chi=E(a\chi)\). Let \(P\) be orthogonal projection onto the unit-weight rows. For \(a\in\operatorname{im} P\), set
\[
 R(a)=(Ea^2)^2-\sum_\chi\hat a_\chi^4,\qquad
 V(a)=\operatorname{Var}(a^2).
\]
If \(V(a)\le q_0 R(a)\) for all such \(a\), the local limsup is at most \(\max\{1,3q_0/[2(q_0+1)]\}\). Any nonzero \(a\) with \(V(a)>0\) gives a local lower bound \(3 V(a)/[2(V(a)+R(a))]\).

Here is a proof with explicit control near zero anchor bias, where a bare \(O(\|f\|_\infty^6)\) error would not suffice. If \(\mu\to\nu\), pass to a subsequence of biases \(f\) on the fixed finite space. A sequence with positive excess has a limiting equality case of the uniform Walsh deficit inequality. By [3750](https://github.com/blakestone-x/math/blob/8c2876854f2efd5b93ae8eb0b6ae08a14540e74b/Katz-Tao/binary-k8-walsh-haar-spectral-3750/theorem.md) and the positive fourth-power term, this is zero or a multiple of one unit character. The nonzero case has limsup at most 1 by the single-mode variance/Jensen argument of [3754](https://github.com/blakestone-x/math/blob/02b3987e38f282e7ae041147efe1045872593c0b/Katz-Tao/binary-k8-near-uniform-anchor-stability-3754/theorem.md), including the deterministic endpoints. We treat the zero case.

Write the density \(p=1+h\), \(\delta=\|h\|_2\), and use the signed joint function \(g=p f\), so \(\eta=\|g\|_\infty=o(1)\). Then the excess decomposes exactly as
\[
 \sum_\chi w_\chi d(\hat g_\chi)-Ed(g)
 +E[d(g)-p d(g/p)].
\]
In the first bracket all even-power contributions are nonpositive by Parseval and Jensen. In the second bracket Taylor expansion in \(p\) at 1 gives
\[
 E[h(gd'(g)-d(g))]+O(\eta^2\delta^2).
\]
Indeed the second derivative of \(p d(g/p)\) with respect to \(p\) is \(g^2d''(g/p)/p^3=O(\eta^2)\). Put \(S=\|g^2-Eg^2\|_2\). As a function of \(g^2\), the remainder in \(gd'(g)-d(g)-g^2/(2\ln2)\) has Lipschitz constant \(O(\eta^2)\). Since \(Eh=0\), its pairing with \(h\) is \(O(\eta^2\delta S)\). Consequently, after multiplication by \(2\ln2\), the measure-change contribution is at most \((1+o(1))\delta S+o(\delta^2)\).

Write \(a=Pg,\ b=g-a,\ L=\|b\|_2^2\). The quadratic uniform loss is at least \(\kappa L/(2\ln2)\) for fixed \(\kappa=1-\max_{\mathrm{nonunit}} w_a>0\), including absent Walsh labels with weight zero. If the unit set is complete, \(L=0\). The uniform fourth-power loss is \((S^2+C)/(12\ln2)\), where \(C=(Eg^2)^2-\sum w_\chi\hat g_\chi^4\ge R(a)\) by disjoint Fourier supports and \(\sum\widehat b_\chi^4\le L^2\). All higher losses may be dropped, with no remainder. Since \(\|a\|_\infty=O(\eta)\) in this fixed space, \(\|g^2-a^2\|_2=O(\eta\sqrt L)\), so \(S\le\sqrt{q_0 C}+O(\eta\sqrt L)\). Squaring with Young's inequality at parameter \(\eta\) gives \(S^2\le(q_0+o(1))C+O(\eta)L\). The fourth loss therefore includes \(S^2(1+1/(q_0+o(1)))/(12\ln2)\), with only \(o(L)\) absorbed by the quadratic loss. Optimizing the remaining linear-quadratic expression in \(S\) and using \(D_2(\mu\|\nu)=(1+o(1))\delta^2/(2\ln2)\) proves the upper bound.

For the lower bound take \(f=\tau a\), \(p=1+c\tau^2(a^2-Ea^2)\), which is positive for sufficiently small \(\tau\). Because \(a\) uses only unit labels, expansion through degree four gives
\[
 2\ln 2\,\mathcal E=\tau^4[c V-(V+R)/6]+O(\tau^6),\qquad
 2\ln 2\,D_2=\tau^4 c^2 V+O(\tau^6).
\]
Optimize at \(c=(V+R)/(3V)\) to get \(3V/[2(V+R)]\).

## Exact quartic ratio for the K8 unit-label span

An element of this span is \(a=A(Y)+\sum_e \tau_e B_e(Y_i,Y_j)\), where \(Y_i,\tau_e\) are independent uniform Rademacher characters, \(A\) is affine in the eight vertex characters, and \(B_e\) is any function of its two endpoints \(e=\{i,j\}\). Put \(\alpha=EA^2,\ b_e=EB_e^2,\ b=\sum b_e,\ s=\sum R(B_e)\), and \(P_2=\sum_{e<f} b_e b_f\). The affine block has \(V(A)=2R(A)\). For a four-character function \(B_e\), the fourth moment expansion gives \(V(B_e)\le4R(B_e)\): its one product of four distinct coefficients has absolute value bounded by the average of their six pair products of squares. For distinct edges, conditional on their shared endpoint if any gives \(E B_e^2 B_f^2\le2 b_e b_f\); with disjoint edges the product expectation is exact. The variance of the satellite sum squared is therefore at most \(4s+10P_2\), using the cross terms \(6EB_e^2 B_f^2-2b_e b_f\). Its \(R\) is \(s+2P_2\).

Let \(C_{\rm ov}=\sum_e\operatorname{Cov}(A^2,B_e^2)\). Conditioning on the two endpoints gives \(E[A^2\mid Y_i,Y_j]\le3\alpha\), so \(C_{\rm ov}\le2\alpha b\). Also each Fourier vector of \(B_e^2-b_e\) uses just the coordinates \(Y_i,Y_j,Y_iY_j\), and each coefficient has magnitude at most \(b_e\). Distinct edges share at most one such coordinate. Thus
\[
 C_{\rm ov}\le\sqrt{2R(A)(4s+2P_2)}
\]
by Cauchy–Schwarz. The \(A\)-satellite cross terms in the total \(V\) are \(4\alpha b+6C_{\rm ov}\); the cross term in the total \(R\) is \(2\alpha b\). Hence their excess over \(6R\) is \(6C_{\rm ov}-8\alpha b\le2C_{\rm ov}\). The separate blocks leave a reserve at least \(4R(A)+2s+2P_2\) below \(6R\). By AM–GM this reserve is at least \(2\sqrt{2R(A)(4s+2P_2)}\), so \(V(a)\le6R(a)\) exactly.

Equality is attained using just one edge \(e=\{i,j\}\), with \(A=(1+Y_i+Y_j)/2\) and \(B_e=(1+Y_i)(1+Y_j)/2\), all other satellite terms zero. Their squared means are \(3/4,1\), their \(R\) values \(3/8,3/4\), and \(C_{\rm ov}=3/2\). Thus the total \(R=21/8\), \(V=63/4=6R\). The variational bounds coincide at \(3\cdot6/[2(6+1)]=9/7\).

The result gives a sharp local entropy comparison at the original row weights. It does not assign a usable numerical neighbourhood radius or imply a full nonlinear arithmetic Kakeya inequality. The Walsh and K8 row inputs are those of the pinned proof packets; no priority or external peer review is asserted.


## Failure at the exact coefficient

Use the equality example \(F=A+\tau_e B_e\), let \(W=F^2-7/4\), and choose \(f=tF\), \(p=1+kt^2W\), with \(k=7/18\). The example depends on just three independent bits. In the signed joint function \(p f=t F+k t^3 W F\), the seven unit rows have Fourier coefficients of \(F\) equal to \(1/2\) and of \(WF\) equal to \(9/2\). The sole remaining nonzero row in \(WF\) is \(Y_iY_j\), with coefficient \(21/4\) and weight \(6/7\); its \(F\)-coefficient vanishes. All other coefficients vanish by independence. The biases and density are admissible for sufficiently small \(t\).

In units of \(2\ln 2\), the \(t^6\) coefficient of the weighted row deficit is \(24997/960\); the corresponding coefficients for \(E_p d(f)\) and \(D_2(\mu\|\nu)\) are \(26957/960\) and \(-2401/864\). These follow by using \(2\ln2\,d(x)=x^2+x^4/6+x^6/15+O(x^8)\) and \(2\ln2\,D_2=E[(p-1)^2-(p-1)^3/3]+O(t^8)\). Accordingly, the \(t^4\) terms cancel and
\[
 2\ln2\left(\mathcal E-\tfrac97 D_2\right)=\tfrac{49}{32}t^6+O(t^8)>0
\]
for all sufficiently small nonzero \(t\). The exact three-bit computations can be replayed with `python3 check.py`. This does not contradict the original budget of 4.
