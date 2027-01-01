# First-order bifurcation of embedded Schrödinger eigenvalues under weak absorption, without a limiting absorption principle

## Abstract

The 2015 AIM list of non-self-adjoint spectral problems, §7.1(ii), asks what becomes of embedded eigenvalues of a self-adjoint Schrödinger operator under non-self-adjoint perturbations. We give a precise answer for all non-real first-order branches under locally compact factored forms, including the pure absorption or gain case. An embedded eigenvalue \(E\) with spectral projection \(P\) is treated exactly as a spectral atom, without an analytically continued resolvent, a Mourre estimate, a spectral gap, or even a hypothesis on the type of the remaining spectrum. Every nonzero non-real eigenvalue \(\mu\) of the compressed perturbation \(P G^*MG P\), defined as a bounded form on the eigenspace, produces eigenvalues \(E+\epsilon\mu+o(\epsilon)\) with the exact algebraic multiplicity and norm-convergent spectral projections. There are no other eigenvalues on a fixed compact non-real first-order scale. For any real bounded Schrödinger potential in connected Euclidean space, an arbitrarily small imaginary nonnegative nontrivial smooth compact bump moves every finite-multiplicity embedded eigenspace entirely into the corresponding open half-plane with definite linear imaginary slopes. The same sign perturbation has no real point spectrum (for ordinary smooth positive bumps). Invisible states are characterized exactly in the general dissipative form problem. We also give quantitative bounds in terms of local spectral mass and an absolutely continuous rank-one model proving that in the absence of such a modulus no universal improvement of the little-oh error is possible.

This does not address the first nonzero shift when the compression eigenvalue is real; in particular it does not replace second-order resonance or Fermi golden rule theory for self-adjoint perturbations.

## 1. Setup and exact result

Let \(H=H^*\) be bounded below on a complex Hilbert space \(\mathcal H\). Fix \(c\) so \(T=H+cI\ge I\), and put \(\mathcal V=D(T^{1/2})\). Let \(G:\mathcal V\to\mathcal K\) satisfy \(C=GT^{-1/2}\in\mathcal B(\mathcal H,\mathcal K)\); \(M\in\mathcal B(\mathcal K)\). Inner products are linear in the second slot. For \(\epsilon>0\) small the closed sectorial form on \(\mathcal V\)
\[
 h_\epsilon[u,v]=h[u,v]+\epsilon\langle Gu,M Gv\rangle,
\qquad H_\epsilon\text{ its associated operator}
\tag{1}
\]
is well defined. Indeed the real part after adding \(c\) is bounded above and below by \((1\pm\epsilon\|M\|\|C\|^2)\|T^{1/2}u\|^2\); the imaginary part has the corresponding bound. Thus the form representation theorem applies directly.

Let \(E\in\mathbb R\) and \(P=1_{\{E\}}(H)\); take \(P=0\) if there is no such eigenvalue. Let \(Q=I-P\), and for \(\delta>0\) set \(F_\delta=1_{\{0<|H-E|<\delta\}}\). The relevant two assumptions are
\[
 A=G|_{P\mathcal H}=\sqrt{E+c}\, C|_{P\mathcal H}\text{ is compact},\qquad
 m(\delta)=\|C F_\delta\|\longrightarrow0.
\tag{2}
\]
If \(P=0\) the first condition is automatic (and the displayed scalar square-root can simply be omitted). Both hold whenever \(C\) is compact: \(F_\delta\to0\) strongly, and a compact operator times a strongly convergent uniformly bounded sequence of orthogonal projections converges in norm. The local hypothesis (2) need not require compactness on high energy or at spectral points away from \(E\). The compression
\[
 B=A^* M A\quad\text{on }\mathcal H_E=P\mathcal H
\tag{3}
\]
is a bounded compact operator even when \(\dim\mathcal H_E=\infty\). We regard \(\mathcal H_E\) as an actual closed subspace of \(\mathcal H\). For clarity, stars on \(A\) are ordinary bounded Hilbert-space adjoints; no application of an unbounded \(G^*\) to an arbitrary vector is meant in (3). If \(P=0\) then \(\sigma(B)\) may be taken empty for the assertions below.

**Theorem 1.** Under (2), for any non-real eigenvalue \(\mu\) of \(B\) choose a small closed disk \(D\) centered at \(\mu\) that lies in one open half-plane and meets \(\sigma(B)\) only at \(\mu\). For all sufficiently small positive \(\epsilon\), the spectrum of \(H_\epsilon\) inside \(E+\epsilon D\) consists of isolated eigenvalues of total algebraic multiplicity equal to that of \(\mu\). Their scaled displacements converge to \(\mu\). The Riesz projection of this cluster converges in operator norm to the Riesz projection of \(B\) at \(\mu\), extended by zero on \(\mathcal H_E^\perp\). Uniformly on compact subsets of \(\mathbb C\setminus(\mathbb R\cup\sigma(B))\), the corresponding scaled resolvent exists, and its difference from the unperturbed scaled resolvent converges in norm to the difference of the two finite-energy compression resolvents:
\[
\begin{split}
 &\epsilon\big[(E+\epsilon z-H_\epsilon)^{-1}-(E+\epsilon z-H)^{-1}\big]\\
 &\hspace{20mm}\xrightarrow{\|\cdot\|}
 \big[(zI_{\mathcal H_E}-B)^{-1}-z^{-1}I_{\mathcal H_E}\big]P.
\end{split}
\tag{4}
\]
In particular, there are no other spectral points on any fixed compact subset of the non-real first-order scale separated from \(\sigma(B)\). If \(P=0\), the right-hand side vanishes and there is no spectrum on any such compact scale at all.

A sequence of eigenvalues tending to \(E\) tangentially to the real line, or with \(|\lambda-E|/\epsilon\to\infty\), is not controlled by this theorem. This is a statement on actual spectrum of the closed Hilbert-space operator in an explicitly specified scale, not on analytic continuations through the essential spectrum.

## 2. The scaled spectral atom lemma

Write \(s=E+\epsilon z\), \(R(s)=(s-H)^{-1}\), and interpret products with \(G\) by their bounded factorizations:
\[
\begin{array}{ll}
 G R(s)G^*=C T R(s)C^*,&
 R(s)G^*=R(s)T^{1/2}C^*,\\
 G R(s)=C T^{1/2}R(s).&
\end{array}
\tag{5}
\]
These are valid bounded operators for non-real \(s\) by spectral calculus. In the first formula \(T R(s)\) is bounded although \(T\) is unbounded. Equivalently they are the form-dual resolvent extensions \(\mathcal V^*\to\mathcal V\) and their mixed products. Define \(L_\epsilon(z)=\epsilon G R(s)G^*\), \(U_\epsilon(z)=\epsilon R(s)G^*\), and \(V_\epsilon(z)=\epsilon G R(s)\).

**Lemma 2.** On every compact set \(K\subset\mathbb C\setminus\mathbb R\), uniformly in \(z\in K\),
\[
 L_\epsilon(z)\to AA^*/z,\qquad
 U_\epsilon(z)\to \iota A^*/z,\qquad
 V_\epsilon(z)\to A P/z
 \tag{6}
\]
in norm, where \(\iota:\mathcal H_E\hookrightarrow\mathcal H\) is inclusion.

Proof. If \(P\ne0\), the terms with spectral projection \(P\) in (5), multiplied by \(\epsilon\), are exactly the displayed limits. On the other spectral values, let \(Q=I-P\), and choose \(\delta\le1\). For \(z\in K\), \(|\operatorname{Im}z|\ge a>0,\ |z|\le b<\infty\). On \(F_\delta\) the energy \(t\) satisfies \(t+c\le |E+c|+1\), and
\[
 \frac{\epsilon}{|E+\epsilon z-t|}\le 1/a.
\]
The \(F_\delta\) contribution to \(L_\epsilon\) is therefore bounded by \((|E+c|+1)m(\delta)^2/a\), and that to either mixed product by \((|E+c|+1)^{1/2}m(\delta)/a\). On \(Q-F_\delta\), \(|t-E|\ge\delta\). For \(\epsilon b\le\delta/2\) we have
\[
 |E+\epsilon z-t|\ge|t-E|/2,\qquad
 \epsilon (t+c)/|E+\epsilon z-t|
 \le 2\epsilon(1+|E+c|/\delta).
\]
Because \(T\ge I\), the identical bound controls the multiplier with \((t+c)^{1/2}\). Multiplying by \(\|C\|\) or \(\|C\|^2\) proves the far contribution tends to zero for fixed \(\delta\). First take \(\epsilon\downarrow0\), then \(\delta\downarrow0\) using (2). This proves all three limits, including the case \(P=0\). \(\square\)

The key difference from an ordinary degenerate perturbation argument is that no norm convergence of the unweighted scaled complementary resolvent \(\epsilon R(E+\epsilon z)Q\) is asserted. In general it is false. The small spectral-window hypothesis is used exactly where \(G\) or \(G^*\) appears.

## 3. Resolvent and spectrum

For non-real \(s\), the form equation \((s-H_\epsilon)u=f\), \(f\in\mathcal H\), is equivalent to
\[
 u=R(s) f+\epsilon R(s)G^* M y,\qquad
 y=Gu.
\]
Here \(R(s)G^*\) in fact maps into \(\mathcal V\), because \(T^{1/2} R(s)G^*=T R(s)C^*\) is bounded. Applying \(G\) gives
\[
 (I-L_\epsilon(z)M)y=G R(s)f.
 \tag{7}
\]
Conversely, a solution of (7) substituted in the first equation gives a form solution in \(\mathcal V\), hence an operator-domain solution by (1). If \(I-L_\epsilon M\) is invertible we obtain
\[
 \epsilon (s-H_\epsilon)^{-1}
 =\epsilon R(s)+U_\epsilon(z)M(I-L_\epsilon(z)M)^{-1}V_\epsilon(z).
 \tag{8}
\]
If \(y\ne0\) is in the kernel of \(I-L_\epsilon M\), the vector \(u=\epsilon R(s)G^*M y\) satisfies \(Gu=y\), so \(u\ne0\) and \((s-H_\epsilon)u=0\). Thus whenever \(I-L_\epsilon M\) is Fredholm of index zero, invertibility is equivalent to \(s\in\rho(H_\epsilon)\). The local Fredholm property follows from (6): put \(D_\epsilon=L_\epsilon-AA^*/z\). On each fixed compact non-real set we have \(\|D_\epsilon M\|<1/2\) for small enough \(\epsilon\), and
\[
 I-L_\epsilon M=(I-D_\epsilon M)
 \left[I-\frac1z (I-D_\epsilon M)^{-1} A A^*M\right].
 \tag{9}
\]
The final factor is identity minus a compact operator. These factorizations are holomorphic in \(z\) off the real axis.

The elementary bounded-operator \(XY\)-\(YX\) identity states that for \(z\ne0\),
\[
 I-z^{-1}AA^*M\text{ invertible }
 \iff zI_{\mathcal H_E}-A^*MA\text{ invertible}.
\tag{10}
\]
For example \(X=A,\ Y=A^*M\), and \((I-XY/z)^{-1}=I+X(zI-YX)^{-1}Y\). Equation (6), this identity and the Neumann lemma imply uniform invertibility of (7) on all compact non-real \(K\) disjoint from \(\sigma(B)\). From (8) the norm limit of the correction is
\[
 \frac{\iota A^*M}{z}(I-AA^*M/z)^{-1}\frac{AP}{z}
 =\iota\frac{B}{z}(zI-B)^{-1}P
 =\iota[(zI-B)^{-1}-I/z]P .
\tag{11}
\]
The middle equality follows by \((I-AA^*M/z)^{-1}A=A(I-B/z)^{-1}\). Formula (4) follows.

For a disk \(D\) in the theorem, fix a slightly larger open disk with compact closure lying in the same half-plane and no other point of \(\sigma(B)\); the factorization (9) works uniformly there. Its boundary points are invertible when \(\epsilon\) is small, so analytic Fredholm theory on the larger connected disk gives a meromorphic inverse and only discrete finite algebraic-multiplicity poles in \(D\). More explicitly, the inverse has finite-rank principal parts at all poles and (8) transfers this property to the operator resolvent. A failure of invertibility is an eigenvalue by (7). Conversely the operator-domain homogeneous form equation forces (7), so no hidden solutions are lost. Meromorphicity and compactness of the closed disk give finitely many eigenvalues inside, not accumulating at its boundary where uniform invertibility holds.

The positive-oriented contour integral over \(\partial D\) of the left side of (4), divided by \(2\pi i\), is exactly the Riesz projection of \(H_\epsilon\) inside \(E+\epsilon D\). The unperturbed term integrates to zero because that disk is off the real line; the factor \(ds=\epsilon dz\) is included. The limit of the integral is precisely the extended compression Riesz projection since \(z^{-1}\) has no pole inside \(D\). Norm convergence of projections to a finite-rank projection implies equal ranks eventually: when \(\|P_1-P_2\|<1\), both restrictions \(P_2|_{\operatorname{Ran}P_1}\) and \(P_1|_{\operatorname{Ran}P_2}\) are injective. This proves the algebraic multiplicity assertion directly without an eigenvector count or an unstated multiplicity version of the Birman–Schwinger principle. Repeating on every smaller concentric disk shows all the scaled displacements converge to \(\mu\), with multiplicity. This completes Theorem 1.

**Local reduced eigen-equation.** A useful equivalent formulation of (9), via the same identity on \(\mathcal H_E\), is
\[
 z\in\sigma(B_\epsilon(z)),\qquad
 B_\epsilon(z)=A^*M(I-D_\epsilon(z)M)^{-1}A.
 \tag{12}
\]
The operator \(B_\epsilon(z)\) is compact for each \(z\), and
\[
 \|B_\epsilon(z)-B\|
 \le 2\|A\|^2\|M\|^2\|D_\epsilon(z)\|.
\tag{13}
\]
It need not equal a fixed matrix independent of \(z\); (12) is a nonlinear eigen-equation and is used only as such.

## 4. Dissipative forms and actual Schrödinger eigenvalues

Take \(M=iN\) with \(N=N^*\ge0\). Put \(D=N^{1/2}G\) (not the disk \(D\) of Theorem 1). On the eigenspace \(\mathcal H_E\), define \(S=(D|_{\mathcal H_E})^*(D|_{\mathcal H_E})\) so \(B=iS\). The nonzero eigenvalues of \(S\) are positive, possibly repeated. If these eigenvalues are \(\nu_j>0\), then the cluster formula is
\[
 \lambda_j(\epsilon)=E+i\epsilon\nu_j+o(\epsilon).
 \tag{14}
\]
Repeated \(\nu_j\) produce a group of actual eigenvalues with total multiplicity exactly equal to the multiplicity of \(\nu_j\), and their Riesz projections converge in norm to the corresponding orthogonal eigenspace projection of \(S\). Changing the sign to \(M=-iN\) reflects the statement into the lower half-plane.

There is also an exact, non-perturbative characterization of every real eigenvalue of \(H_\epsilon\) for which the form construction is valid:
\[
 \ker(H_\epsilon-\lambda)=\ker(H-\lambda)\cap\ker D,\qquad\lambda\in\mathbb R.
 \tag{15}
\]
Indeed \(h_\epsilon[u,u]=\lambda\|u\|^2\) has imaginary part \(\epsilon\|Du\|^2\), which must vanish. Thus the perturbation vanishes in the weak equation for all test vectors by \(Du=0\), and the original form representation implies \(u\in D(H)\) and \(Hu=\lambda u\). The converse is immediate. Also \(u\) is an eigenvector of \(H_\epsilon^*\) at the same real eigenvalue (the conjugate form). Consequently no nontrivial Jordan chain at a real eigenvalue can start there: if \((H_\epsilon-\lambda)v=u\ne0\) then inner product against \(u\in\ker(H_\epsilon^*-\lambda)\) gives \(0=\|u\|^2\). This assertion concerns generalized eigenvectors, even when a real eigenvalue is not isolated.

For a finite-dimensional \(\mathcal H_E\) of dimension \(m\), precisely \(\operatorname{rank} S\) of its first-order algebraic multiplicity is found in the non-real clusters (14), while the invisible eigenspace of dimension \(m-\operatorname{rank}S\) remains exactly at \(E\) for all allowed \(\epsilon\). No additional non-real eigenvalues can occur in a fixed compact non-real scaled region away from these slopes. We do not exclude other eigenvalues on tangential scales near \(E\).

In particular take
\[
 H=-\Delta+V_0,\quad V_0\in L^\infty(\mathbb R^d;\mathbb R),\qquad
 H_\epsilon=H+i\epsilon W,\quad W\in C_c^\infty(\mathbb R^d),\ W\ge0,\ W\not\equiv0 .
 \tag{16}
\]
Here \(G=W^{1/2}\), \(N=I\). The form domain is \(H^1(\mathbb R^d)\), with equivalent graph norm for \(T^{1/2}\). Multiplication by \(W^{1/2}\) maps this space compactly to \(L^2\): cut off on a fixed bounded open neighborhood of its support, use Rellich's theorem there, then bounded multiplication. Thus (2) holds at every real \(E\).

For every nonzero eigenfunction \(u\) of \(H\), \(\int W|u|^2>0\): otherwise \(u\) vanishes on a nonempty open ball on which \(W>0\), contradicting weak unique continuation for Schrödinger equations with bounded potential. This classical unique continuation result is used explicitly here, not proved by the abstract perturbation argument. It follows that a finite-dimensional eigenspace has \(PWP>0\) on it. Thus all its multiplicity produces the off-real first-order eigenvalues (14). On a single eigenfunction normalized in \(L^2\), the formula simplifies to
\[
 \lambda_\epsilon=E+i\epsilon\int W(x)|u(x)|^2\,dx+o(\epsilon).
\tag{17}
\]
It is a simple isolated eigenvalue for every sufficiently small \(\epsilon>0\), and its Riesz projection converges in norm to \(|u\rangle\langle u|\). By (15) and unique continuation, there is no real point spectrum at all for any \(\epsilon>0\) in (16); since this is an ordinary bounded perturbation, the domain is unchanged and this last assertion needs no smallness restriction.

The same theorem works in one dimension on a half-line with self-adjoint separated boundary condition and bounded real \(V_0\): compactness is again local Rellich, and unique continuation on an open interval follows just from uniqueness of the second-order initial-value problem. It also works for bounded real potentials on connected domains with self-adjoint Dirichlet or Neumann form, where local Rellich and interior unique continuation apply for a bump supported strictly inside the domain. For a bounded real periodic background plus any bounded real perturbation admitting embedded eigenvalues, all the hypotheses are automatic. There is no required spatial decay of \(V_0\).

For finitely many distinct embedded eigenvalues, their neighborhoods can be chosen disjoint, and all their respective cluster counts hold simultaneously for one sufficiently small \(\epsilon\). For a countable set of distinct embedded energies, every fixed finite sublist has this conclusion for all sufficiently small \(\epsilon\); we do not assert uniform \(\epsilon\) over a countable list. This distinction is essential because the smallest visible slope and the isolation of slopes in the compression can degenerate along the list.

## 5. Genuine form perturbations

The form setup is not restricted to bounded potentials. For example, if \(d\ge3\), \(W\ge0\) is compactly supported in \(L^{d/2}(\mathbb R^d)\), the map \(G=W^{1/2}:H^1\to L^2\) is compact. Hölder and the Sobolev embedding give
\[
 \|W^{1/2}u\|_2\le\|W\|_{d/2}^{1/2}\|u\|_{2d/(d-2)}.
\]
Approximate \(W\) by bounded compactly supported truncations. The same bound for the difference of the square roots (use \(|\sqrt a-\sqrt b|^2\le |a-b|\)) proves compactness in operator norm. For \(d=2\) the identical proof uses \(W\in L^p,\ p>1\), and the finite Sobolev exponent \(2p/(p-1)\); for \(d=1\) it uses compactly supported \(W\in L^1\) and \(H^1\hookrightarrow L^\infty\). Theorem 1 applies. Strict slopes for every eigenfunction follow whenever \(W\) is positive almost everywhere on some open ball or interval. A bounded complex perturbation with arbitrary sign can likewise be factored \(G=|W|^{1/2}\), \(M=W/|W|\) as a multiplication operator (zero at zeros). Its non-real compression eigenvalues are described exactly by Theorem 1 without a sign assumption.

As a second example, on a compact smooth embedded hypersurface \(\Sigma\subset\mathbb R^d\), \(d\ge2\), the trace \(G:H^1\to L^2(\Sigma)\) is compact: local trace maps into \(H^{1/2}(\Sigma)\), and this embeds compactly into \(L^2(\Sigma)\). An imaginary surface interaction \(i\epsilon\int_\Sigma w\,\overline{u}v\), \(w\) bounded and nonnegative, fits (1) with \(M=iw\). Here one should **not** apply the open-set unique continuation argument to a zero trace on a hypersurface. Instead (15) gives exactly which old eigenstates remain real, and (14) gives precisely the visible first-order surface-damped modes, with slopes given by the Gram matrix of weighted traces. This includes states that are invisible at a nodal surface.

This follows from the actual form-domain compactness rather than formal manipulation of a distributional potential.

## 6. A local rate and the effect of Jordan blocks

The preceding theorem is qualitative as regards the remainder. A quantitative form does not require a density of the spectral measure, only a norm estimate on local weighted spectral mass. Define
\[
 b(\delta)=\|C F_\delta\|^2=\|C F_\delta C^*\|.
\]
For \(K\subset\mathbb C\setminus\mathbb R\) compact as in Lemma 2, assume
\[
 b(\delta)\le L \delta^\beta\quad(0<\delta\le1),\qquad \beta>0.
\tag{18}
\]
Then uniformly for \(z\in K\),
\[
 \|D_\epsilon(z)\|\le C_K
 \begin{cases}
 \epsilon^\beta,&0<\beta<1,\\
 \epsilon\log(1/\epsilon),&\beta=1,\\
 \epsilon,&\beta>1
 \end{cases}
 =:C_K r_\beta(\epsilon).
\tag{19}
\]
Here and below constants may also depend on \(E,c,\|C\|,L,\beta\). To verify (19), choose \(a_0=2\max(1,\sup_{K}|z|)\). The region \(0<|t-E|<a_0\epsilon\) contributes at most \(C_K b(a_0\epsilon)\). On disjoint dyadic shells \(2^j a_0\epsilon\le|t-E|<2^{j+1}a_0\epsilon\le1\), the norm of the multiplier \(\epsilon(t+c)/(E+\epsilon z-t)\) is at most \(C_K 2^{-j}\). Hence each contribution is bounded by
\[
 C_K 2^{-j} b(2^{j+1}a_0\epsilon)
 \le C'_K \epsilon^\beta 2^{j(\beta-1)} .
\]
The potentially remaining shell between the final radius and 1 has lower radius at least \(1/2\) for small \(\epsilon\), and all \(|t-E|\ge1\) are \(O(\epsilon)\) by Lemma 2. Sum the finite geometric (or constant) series. For any \(\beta>0\) the mixed products similarly admit bounds with \(\beta/2\) and one power of \(\|C F_\delta\|\) in place of its square. Those mixed bounds are unnecessary for the eigenvalue location rate.

If \(\mu\ne0\) is non-real and is an isolated eigenvalue of \(B\), let \(k\) denote its largest Jordan-block length (the nilpotency index of \(B-\mu I\) on its finite generalized eigenspace). Then every offspring eigenvalue in its small fixed scaled disk satisfies
\[
 |\lambda_\epsilon-(E+\epsilon\mu)|
 \le C \epsilon\,r_\beta(\epsilon)^{1/k}.
\tag{20}
\]
Indeed, away from \(\mu\) in that disk,
\(\|(zI-B)^{-1}\|\le C|z-\mu|^{-k}\); this follows by the finite Jordan resolvent on its spectral subspace and the bounded holomorphic complementary resolvent. By (12)–(13), any offspring with \(z\ne\mu\) obeys
\[
 1\le\|(zI-B)^{-1}\|\,\|B_\epsilon(z)-B\|
 \le C |z-\mu|^{-k}r_\beta(\epsilon).
\]
If \(z=\mu\), (20) is automatic. In the dissipative case \(B=iS\) is normal, so \(k=1\). This yields a genuine second-order error \(O(\epsilon^2)\) when the local weighted mass has exponent \(\beta>1\), and fractional/logarithmic rates in the other regimes.

Even without (18), the proof of Lemma 2 gives an explicit (nonoptimal but general) bound
\[
 \sup_{z\in K}\|D_\epsilon(z)\|
 \le C_K\inf_{2b\epsilon<\delta\le1}
 \left[m(\delta)^2+\epsilon(1+1/\delta)\right]
 \tag{21}
\]
with \(b=\sup_K |z|\), and (20) holds with this expression substituted for \(r_\beta\). Thus the local concentration itself is the quantitative datum needed.

## 7. Sharpness: no universal remainder improvement even with a rank-one perturbation and absolutely continuous continuum

We construct a single bounded self-adjoint model, with one simple embedded eigenvalue, that violates any prescribed universal improvement of the little-oh in (17) (with multiplication by a rank-one positive operator instead of a spatial potential).

Let \(\nu\) be a finite nonnegative non-atomic even measure on \([-1,1]\), absolutely continuous with respect to Lebesgue measure and with \(0\) in its support. On \(\mathcal H=\mathbb C\oplus L^2(\nu)\), set
\[
 H=0\oplus M_x,\qquad g=(\sqrt a,1),\ a>0,\qquad
 H_\epsilon=H+i\epsilon |g\rangle\langle g|.
\]
The eigenvalue \(E=0\) of \(H\) is simple and embedded in the essential spectrum. The rank-one positive perturbation is compact, with compressed slope \(i a\). The eigen-equation at \(\lambda=iy\), \(y>0\), is the scalar equation
\[
 1=i\epsilon\langle g,(iy-H)^{-1}g\rangle
 =\epsilon\left(\frac{a}{y}+\int\frac{y}{x^2+y^2}\,d\nu(x)\right),
\]
where the odd real part of the integral vanishes by evenness. Thus equivalently
\[
 y=\epsilon\left(a+\int\frac{y^2}{x^2+y^2}\,d\nu(x)\right).
\tag{22}
\]
For each \(\epsilon>0\) a solution \(y\) exists in \([\epsilon a,\epsilon(a+\nu([-1,1]))]\) by continuity and opposite signs of the two sides at those endpoints (strict unless the continuum mass is zero). For \(\epsilon\downarrow0\), any such solution has \(y/\epsilon\to a\) by dominated convergence since \(\nu(\{0\})=0\). Theorem 1 implies there is a unique simple root in a fixed small scaled disk about \(ia\) for all sufficiently small \(\epsilon\), hence this is that eigenvalue. Alternatively, uniqueness of the actual off-real cluster follows already by the rank-one scalar analytic equation and a simple contour.

For this branch
\[
 \frac{y-\epsilon a}{\epsilon}
 =\int\frac{y^2}{x^2+y^2}\,d\nu(x)
 \ge\frac12 \nu([-\epsilon a,\epsilon a]).
\tag{23}
\]
The inequality follows from \(y\ge\epsilon a\) and the integrand being at least \(1/2\) when \(|x|\le\epsilon a\).

Given any specified positive function \(\omega(\epsilon)\to0\) as \(\epsilon\downarrow0\), take \(a=1\). Choose a decreasing sequence \(t_n\downarrow0\), \(t_1<1,\ t_{n+1}<t_n/4\), with \(\omega(t_n)\le 2^{-2n}\). Put an even absolutely continuous nonnegative measure of total mass \(2^{-n}\) on the two intervals \([t_n/2,t_n]\) and \([-t_n,-t_n/2]\), for example the constant density on each with half this mass. These intervals are disjoint across \(n\). Their sum has total mass 1, no atom at 0, and \(0\) lies in the support. In fact \(\nu([-t_n,t_n])\ge 2^{-n}\), giving
\[
 \frac{|\lambda_{t_n}-i t_n|}{t_n\omega(t_n)}
 \ge 2^{n-1}\longrightarrow\infty.
\tag{24}
\]
One may add a fixed even positive bounded density on the whole interval to obtain a continuum containing the full interval in its support; this only increases the lower bound and keeps the perturbation norm bounded by a fixed constant. Thus no prescribed modulus \(o(1)\) can improve the coefficient remainder for all such models, even with purely absolutely continuous complementary spectral measure, normalized embedded eigenfunction, fixed slope, rank-one positive perturbation, and uniformly bounded data. The individual model still has its own \(o(\epsilon)\) rate.

For explicit rates, take \(d\nu(x)=c_\beta |x|^{\beta-1}\,dx\) on \([-1,1]\), \(0<\beta<2\), with \(c_\beta>0\). In this case (22) gives \(y/\epsilon\to a\), and by substitution \(x=yt\),
\[
 \frac{y-\epsilon a}{\epsilon}
 =2c_\beta y^\beta\int_0^{1/y}\frac{t^{\beta-1}}{1+t^2}\,dt
 \sim \frac{\pi c_\beta}{\sin(\pi\beta/2)}a^\beta\epsilon^\beta .
\tag{25}
\]
Hence for \(0<\beta<1\) the exponent in (19)–(20), in the dissipative case, is attained already by a rank-one example. The logarithmic and Lipschitz endpoints in (19)–(20) are attained by asymmetric absolutely continuous continua. In the same rank-one model now drop evenness of \(\nu\) and keep \(0\) in the interior of its support. Theorem 1 still gives one simple eigenvalue \(\lambda_\epsilon\) near \(i\epsilon a\), and its exact scalar equation is
\[
 \lambda_\epsilon=i\epsilon a+i\epsilon\lambda_\epsilon I(\lambda_\epsilon),
 \qquad I(\lambda)=\int_{-1}^1(\lambda-x)^{-1}\,d\nu(x).
 \tag{26}
\]
For \(\beta=1\) use densities \(c_+>0\) on \((0,1)\), \(c_->0\) on \((-1,0)\), \(c_+\ne c_-\). Direct integration with the analytic logarithm on the upper half-plane gives
\[
 I(\lambda)=(c_+-c_-)\log\lambda-c_+\log(\lambda-1)
                  +c_-\log(\lambda+1).
\]
Consequently \(I(\lambda_\epsilon)=-(c_+-c_-)\log(1/\epsilon)+O(1)\), since \(\lambda_\epsilon/\epsilon\to ia\). Equation (26) gives
\[
 \lambda_\epsilon-i\epsilon a
 =a(c_+-c_-)\epsilon^2\log(1/\epsilon)(1+o(1)).
 \tag{27}
\]
For any \(\beta>1\), take the same unequal coefficients but densities \(c_\pm|x|^{\beta-1}\) on the respective intervals. The convergence \(\lambda_\epsilon/\epsilon\to ia\) ensures \(|\lambda_\epsilon-x|\ge C^{-1} (|\lambda_\epsilon|+|x|)\) for real \(x\) (uniform positive angle from the real line), hence dominated convergence gives \(I(\lambda_\epsilon)\to -(c_+-c_-)/(\beta-1)\). The correction is therefore
\[
 \lambda_\epsilon-i\epsilon a=a(c_+-c_-)\epsilon^2/(\beta-1)+o(\epsilon^2).
 \tag{28}
\]
For these models \(m(\delta)^2=O(\delta^\beta)\): take the rank-one factor \(G u=\langle g,u\rangle\) and \(C=G T^{-1/2}\), so \(\|CF_\delta\|^2=\int_{0<|x|<\delta}(x+c)^{-1}d\nu(x)\). Thus the three orders in the dissipative rate (19) are all attained, with sharp orders understood up to model-dependent constants. These are abstract rank-one examples, not claims that specific differential multiplication perturbations attain every rate.

## 8. Why some localization is necessary

Condition (2) cannot be replaced simply by boundedness of the perturbation, even when \(\mathcal H_E\) is one dimensional and the compression is strictly imaginary. For example on \(\mathcal H=\mathbb C\oplus L^2((-1,1),dx)\) with \(H=0\oplus M_x\), take \(G=I,\ M=iI\). Then \(H_\epsilon=H+i\epsilon I\), so the entire continuous essential spectrum is translated to the line \([-1,1]+i\epsilon\). The point \(i\epsilon\) is still an eigenvalue, but is embedded in this line and has no isolated Riesz projection. The local mass condition fails because \(\|F_\delta\|=1\) for all \(\delta>0\). The example explains why the theorem gives genuine isolated eigenvalues rather than simply shifting an embedded atom together with surrounding spectrum.

The local condition is also strictly weaker than global compactness. On the same Hilbert space take \(C=I\) on \(\mathbb C\) and multiplication by \(|x|^\gamma\) on the continuum, \(\gamma>0\). Then \(CF_\delta\) has norm at most \(\delta^\gamma\), and \(A\) is rank one, but \(C\) is not compact on any interval away from zero with positive measure. The theorem applies to \(G=CT^{1/2}\) and every bounded \(M\). For instance \(M=iI\), the scaled complex-essential curve in a fixed compact non-real first-order region is absent for small enough \(\epsilon\), even though far-away essential spectrum can be non-real. The conclusion is local, as it must be.

## 9. Relation to the question and prior work

The primary AIM source is the list of open problems from the June 8–12, 2015 workshop *Mathematical aspects of physics with non-self-adjoint operators*, §7.1(ii) p. 4, condensed statement asking the fate of embedded self-adjoint Schrödinger eigenvalues under non-self-adjoint perturbations. Its workshop report specifically identifies dissipative perturbations as a possible approach; the present result answers the first-order genuinely non-real case and the complete first-order pure absorption/gain case for locally compact forms, including ordinary positive smooth bumps. No general conclusion for real compressed slopes or for arbitrary noncompact or tangential perturbations is claimed.

Classical methods credited: spectral theorem; closed sectorial form representation (Kato); form-dual resolvent factorization and analytic Fredholm/Riesz projections; weak unique continuation for bounded Schrödinger potentials (classical Aronszajn-type theorem). The argument differs from the traditional perturbation of embedded eigenvalues via analytic continuation of resolvents or spectral deformation, and from gap-eigenvalue or finite-interval numerical perturbation. Howland's Livsic matrix is a direct compression-method antecedent and must be credited. Neither the compression philosophy nor the usual isolated-eigenvalue first-order formula is claimed new.

[1] R. L. Frank, question §7.1(ii), *List of open problems*, AIM workshop *Mathematical aspects of physics with non-self-adjoint operators*, 8–12 June 2015, https://aimath.org/pastworkshops/nonselfadjointproblems.pdf#page=4 . Actual independent primary problem PDF downloaded from the problem registry: https://nsa.fjfi.cvut.cz/problems/04_AIM_2015/2015-12/2015-12_AIM_Frank.pdf , p. 1, item ii). Workshop report p. 3, explicitly mentioning the dissipative special case: https://aimath.org/pastworkshops/nonselfadjointrep.pdf#page=3 .

[2] J. S. Howland, *The Livsic matrix in perturbation theory*, J. Math. Anal. Appl. 50 (1975), 415–437, https://doi.org/10.1016/0022-247X(75)90032-3 . Explicit antecedent for resolvent compression and regular embedded perturbation theory. The primary first page distinguishes regular continuation and resonances from ordinary isolated perturbation. His earlier *Perturbation of embedded eigenvalues by operators of finite rank*, J. Math. Anal. Appl. 23 (1968), 575–584, doi:10.1016/0022-247X(68)90138-8, and *Embedded eigenvalues and virtual poles*, Pacific J. Math. 29 (1969), 565–584, https://msp.org/pjm/1969/29-3/pjm-v29-n3-p07-p.pdf, concern spectral concentration and continuation. Actual Howland 1975 §2 regularity definition assumes a holomorphic continuation of the compressed Livsic matrix for jointly varying parameter and spectral variable. Simon's 2018 review of Kato's work, Part 1, https://doi.org/10.1007/s13373-018-0118-0, explicitly credits Howland with the observation that under suitable complex perturbation parameters the pole may be an actual discrete eigenvalue instead of a second-sheet resonance. No first claim to that phenomenon, finite-rank compression, or the ordinary slope formula is made here; no regularity of analytic continuation is used here.

[3] S. Aljawi and M. Marletta, *On the eigenvalues of spectral gaps of matrix-valued Schrödinger operators*, Numer. Algorithms 86 (2021), 637–657, https://doi.org/10.1007/s11075-020-00904-x . Actual §2 summary assumes an isolated eigenvalue and gives linear dissipative-barrier approximation estimates in that case; an embedded example appears among numerical examples. The paper's actual conclusion distinguishes its isolated-eigenvalue theoretical estimates. This is direct prior for the strategy of lifting eigenvalues using imaginary localized perturbations, not a first claim to that idea.

[4] S. Agmon, I. Herbst and S. Maad Sasane, *Persistence of embedded eigenvalues*, J. Funct. Anal. 261 (2011), doi:10.1016/j.jfa.2010.09.005, author manuscript arXiv:1008.2099, https://arxiv.org/abs/1008.2099 . Related real/self-adjoint persistence problem and smooth submanifolds of perturbations; this is not the first-order non-real bifurcation theorem.

[5] T. Kato, *Perturbation Theory for Linear Operators*, Springer, form representation and analytic Fredholm perturbation background.

[6] Classical unique continuation for \(-\Delta+V_0\) with locally bounded potential, e.g. N. Aronszajn, *A unique continuation theorem for solutions of elliptic partial differential equations or inequalities of second order*, J. Math. Pures Appl. 36 (1957), 235–249.

The primary problem registry also lists related advances on the complex-potential eigenvalue-bound question (i). S. Bögli, *Schrödinger operator with non-zero accumulation points of complex eigenvalues*, Commun. Math. Phys. 352 (2017), 629–639, doi:10.1007/s00220-016-2806-5, constructs non-real eigenvalues accumulating at all points of the essential spectrum. J.-C. Cuenin, *Improved Eigenvalue Bounds for Schrödinger Operators with Slowly Decaying Potentials*, Commun. Math. Phys. 376 (2020), 2147–2160, doi:10.1007/s00220-019-03635-w, concerns such location bounds; S. Bögli and J.-C. Cuenin, *Counterexample to the Laptev–Safronov conjecture*, arXiv:2109.06135, doi:10.1007/s00220-022-04546-z, settle the failed range of the original bound. These are credited for the adjacent location and construction issues, not claimed here. The present theorem follows a specified old spectral atom and its exact first-order norm Riesz limit.

The final scoped primary-current search, fresh raw WRS 14,045 / AIRR 5,298 gate, and fresh full own-tree check at 6b7afd12 found no matching local first-order form theorem with norm Riesz convergence and sharp error modulus. Three independent cold mathematical reconstructions of the exact mathematical core (33,903 bytes) checked the local window and form-dual identities, analytic Fredholm reduction, norm contour projection and multiplicity, invisible states, weighted mass bounds and all sharp rank-one examples without finding a blocking gap. The cited classical and adjacent results remain explicitly separate. 

