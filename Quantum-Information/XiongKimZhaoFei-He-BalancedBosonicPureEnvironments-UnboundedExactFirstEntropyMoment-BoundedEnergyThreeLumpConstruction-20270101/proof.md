# No uniform finite entropy-expansion order detects balanced bosonic quantum-capacity positivity, even at bounded environmental energy

## Abstract

The exact balanced-bosonic pure-environment capacity classification relates zero quantum capacity to displaced parity and proves the converse by tracial Weyl entropy moments. We show that the use of arbitrarily high moments is genuinely necessary for this approach. For every integer \(K\geq3\) and every positive environmental mean photon-number bound, we construct a smooth compactly supported one-mode pure environment with strictly positive quantum capacity at balanced transmissivity, such that every tracial Weyl moment comparison of degrees \(2,\ldots,K-1\) between receiver and complement is an equality, but some comparison of degree \(K\) is strict. The first distinguishing degree can thus be arbitrary, even at a fixed energy bound. A three-lump position wave function has a characteristic function supported in separated displacement strips with a constant phase character on each strip. Short zero-sum tuples must balance the strip indices, while a single remote label and repeated small collinear labels give the exact first obstruction. This is a statement about the cutoff-limit tracial entropy-expansion mechanism, not about equality of actual finite-cutoff coherent informations or a bound on the capacity rate.

## 1. Moment comparisons and the main result

Use the one-mode Weyl convention \(W(q,p)\) on \(L^2(\mathbb R)\),
\[
(W(q,p)f)(x)=e^{ip(x-q/2)}f(x-q),\qquad
W(z)W(z')=e^{-i\omega(z,z')/2}W(z+z'),
\quad \omega((q,p),(q',p'))=qp'-pq'.
\tag{1}
\]
For a state \(\sigma\) let \(\chi_\sigma(z)=\operatorname{Tr}\sigma W(-z)\), and let \(\sigma^-=\Pi\sigma\Pi\) where \((\Pi f)(x)=f(-x)\). For the balanced attenuation map and parity-corrected complementary map of the accompanying classification theorem [1], the unitalized bounded-operator Weyl actions are
\[
\mathcal L_\sigma(W(z))=\chi_\sigma(z)W(\sqrt2 z),
\qquad
\mathcal L_{\sigma^-}(W(z))=\overline{\chi_\sigma(z)}W(\sqrt2 z).
\tag{2}
\]
For a finite linear combination of Weyl operators \(F=\sum_z f_zW(z)\) with grouped labels, write \(t(F)=f_0\). This identity coefficient is the tracial cutoff limit of [1]. For selfadjoint finite Weyl polynomials \(H\) with \(t(H)=0\), define the degree-\(k\) comparison
\[
\Delta_k(H;\sigma)
=t((\mathcal L_\sigma H)^k)-t((\mathcal L_{\sigma^-}H)^k),
\qquad k\geq2.
\tag{3}
\]
The tracial entropy expansions in [1] identify all \(\Delta_k\), with nonzero scalar coefficients, from the response under affine Weyl perturbations at a broad photon cutoff. In particular, identity of (3) for *all* \(k,H\) is equivalent to displaced parity of the environment. Our result establishes that no uniform finite degree suffices, even with an environmental energy bound.

**Theorem.** Let \(K\geq3\) be an integer and \(C>0\). There exists a normalized \(\psi\in C_c^\infty(\mathbb R)\) with \(\sigma=|\psi\rangle\langle\psi|\) satisfying
\[
\langle\psi,N\psi\rangle\leq C,\qquad N=(x^2-\partial_x^2-1)/2,
\tag{4}
\]
such that:
1. \(\sigma\) is not invariant under displaced parity, so its balanced bosonic channel has strictly positive single-use coherent information for some finite-photon-support input, and strictly positive quantum capacity at every positive mean signal-energy budget, by [1].
2. For every selfadjoint finite Weyl polynomial \(H\) with \(t(H)=0\), \(\Delta_k(H;\sigma)=0\) for every \(2\leq k<K\).
3. There exists such an \(H\) with \(\Delta_K(H;\sigma)\neq0\).

Thus \(K\) is exactly the first degree at which the tracial Weyl entropy-moment comparison can distinguish the receiver from its parity-corrected complement. This is not an estimate on the Taylor expansion of a single fixed finite-cutoff probe; it concerns the exact limiting tracial comparison common to the finite-energy and all-normal proofs in [1].

## 2. Characteristic support and phase strips

Fix \(a>0\) and a normalized real even \(\phi\in C_c^\infty(\mathbb R)\) with support \([-a,a]\), strictly positive on \((-a,a)\). Fix \(D>4a\), a real phase \(\theta\notin\pi\mathbb Z\), and \(0<b<1/\sqrt2\). Set \(b_{-1}=b_1=b\), \(b_0=\sqrt{1-2b^2}\), and \(b_n=0\) for all other integers. Define
\[
\psi(x)=\sum_{n=-1}^1 b_n e^{in\theta}\phi(x-nD).
\tag{5}
\]
The three supports are disjoint, so the norm is one; the state is smooth and compactly supported. Directly from (1),
\[
\chi_\sigma(q,p)=\int_{\mathbb R}\overline{\psi(y-q/2)}\psi(y+q/2)e^{-ipy}\,dy.
\tag{6}
\]
For a pair of indices \(n,m\), put \(j=m-n\) and change variables \(y=u+(n+m)D/2\). The pair contributes
\[
b_n b_m e^{ij\theta} e^{-ip(n+m)D/2}\,
F_\phi(q-jD,p),
\quad
F_\phi(v,p)=\int_{\mathbb R}\phi(u-v/2)\phi(u+v/2)e^{-ipu}\,du.
\]
The function \(F_\phi\) is real because its integrand amplitude is even in \(u\); it vanishes for \(|v|\geq2a\), and \(F_\phi(v,0)>0\) for \(|v|<2a\), by positivity of \(\phi\) on the nonempty overlapping open supports. Summing the pairs with common \(j\),
\[
\chi_\sigma(q,p)
=\sum_{j=-2}^2 e^{ij\theta}F_\phi(q-jD,p)\,T_j(p),\qquad
T_j(p)=\sum_n b_n b_{n+j}e^{-ip(n+j/2)D}.
\tag{7}
\]
The coefficient \(T_j(p)\) is real: the reflection \(n\mapsto-n-j\) preserves the real weights, since \(b_n=b_{-n}\), and conjugates the exponential. Also \(T_j(0)>0\) for each \(j\in\{-2,-1,0,1,2\}\), because each allowed difference occurs with positive weights.

The strips
\[
\mathcal S_j=\{(q,p):|q-jD|<2a\},\qquad -2\leq j\leq2,
\tag{8}
\]
are mutually disjoint since \(D>4a\). It follows from (7) that \(\chi_\sigma=0\) outside their union (including the strip-edge lines); at every point of \(\mathcal S_j\) where \(\chi_\sigma\neq0\),
\[
r(q,p):=\frac{\overline{\chi_\sigma(q,p)}}{\chi_\sigma(q,p)}=e^{-2ij\theta}.
\tag{9}
\]
Equation (9) holds even where the real factor in (7) is negative; where it is zero no ratio is needed. In particular \(r=1\) on a neighborhood of zero because \(\chi_\sigma(0,0)=1\) and the characteristic is continuous, whereas \(r(D,0)=e^{-2i\theta}\neq1\) since the \(j=1\) strip has strictly positive real amplitude there.

Displaced parity is equivalent to the existence of a continuous phase-space character \(r(z)=e^{2i\omega(c,z)}\) on every nonzero characteristic label, as proved in [1] and directly from Weyl conjugation. Such a character equal to 1 throughout a neighborhood of zero must have \(c=0\), by nondegeneracy of \(\omega\) and linearity in \(z\). The nontrivial ratio at \((D,0)\) rules this out. Therefore (5) is not displaced-parity invariant and is a positive-capacity environment by the established classification.

## 3. Exact first distinguishing degree

Let
\[
R=\frac{D}{2a}>2,\qquad K_*=\lfloor R\rfloor+1.
\tag{10}
\]
Consider an arbitrary finite Weyl polynomial \(H=\sum_{z\in F}h_zW(z)\) with zero constant coefficient. By (1),(2), \(t((\mathcal L_\sigma H)^k)\) is the sum over ordered \(k\)-tuples of labels \((z_1,\ldots,z_k)\in F^k\) whose sum is zero, of
\[
\left(\prod_{\ell=1}^k h_{z_\ell}\chi_\sigma(z_\ell)\right)
\exp\left(-i\sum_{u<v}\omega(z_u,z_v)\right).
\tag{11}
\]
For the complement, replace the characteristic factors by their conjugates, leaving the Weyl phase and the \(H\) coefficients unchanged. A tuple containing a zero characteristic contributes zero on both sides.

If all characteristic factors are nonzero, write each \(q_\ell=j_\ell D+u_\ell\), where \(-2\leq j_\ell\leq2\) is an integer and \(|u_\ell|<2a\) by (8). If the tuple sums to zero, then
\[
D\left|\sum_{\ell=1}^k j_\ell\right|
=\left|\sum_{\ell=1}^k u_\ell\right|<2ak .
\tag{12}
\]
For \(k\leq R\), the right side is at most \(D\) (strict inequality in (12) also when \(R\) is integral). Since the strip-index sum is an integer it must be zero. From (9),
\[
\prod_{\ell=1}^k r(z_\ell)
=e^{-2i\theta\sum j_\ell}=1.
\]
Hence each individual ordered tuple (11) contributes identically for both channels, not merely after symmetrization. Thus
\[
\Delta_k(H;\sigma)=0
\quad\text{for every }H,\quad 2\leq k\leq\lfloor R\rfloor=K_*-1.
\tag{13}
\]

For \(k=K_*\), write \(m=K_*-1=\lfloor R\rfloor\geq2\). Since \(D-2am\in[0,2a)\), choose a real \(v\) with
\[
D-2am < v < 2a,\qquad v>0.
\tag{14}
\]
Put \(q=D-v>0\), \(q'=-q/m<0\), and \(z=(q,0)\), \(w=(q',0)\). Then \(0<|q'|<2a\) and \(q\in(D-2a,D)\). Thus \(w\) lies in the central strip, \(z\) lies in strip 1, and both have nonzero characteristic values by (7) at \(p=0\):
\[
\chi_\sigma(z)=e^{i\theta}F_\phi(-v,0)T_1(0),\qquad
\chi_\sigma(w)=F_\phi(q',0)T_0(0)>0.
\tag{15}
\]
All their real amplitude factors are strictly positive. Moreover \(z+mw=0\), and the two labels are collinear, so every Weyl phase in the tuple consisting of \(z\) and \(m\) copies of \(w\) is 1. Because \(m\geq2\), the labels \(z,w,-z,-w\) are all distinct.

For arbitrary complex coefficients \(\alpha,\beta\), the polynomial
\[
H_{\alpha,\beta}
=\alpha W(z)+\overline{\alpha}W(-z)
+\beta W(w)+\overline{\beta}W(-w)
\]
is selfadjoint and has zero constant coefficient. By (11), the coefficient of the formal monomial \(\alpha\beta^m\) in \(\Delta_{m+1}\) equals
\[
(m+1)\left[
\chi_\sigma(z)\chi_\sigma(w)^m-
\overline{\chi_\sigma(z)}\,\overline{\chi_\sigma(w)}^{\,m}
\right].
\tag{16}
\]
There are exactly \(m+1\) placements of the one \(z\) label, with no phase factors. By (15) the bracket equals \(2i\sin\theta\) times a strictly positive real number, so is nonzero. Monomials in \(\alpha,\bar\alpha,\beta,\bar\beta\) are independent as complex polynomials of the four real and imaginary variables, since the underlying linear change of variables is invertible over \(\mathbb C\). Therefore (16) proves that for some \((\alpha,\beta)\in\mathbb C^2\) the real-valued comparison \(\Delta_{K_*}(H_{\alpha,\beta};\sigma)\) is nonzero; the conjugate monomial cannot cancel it identically. Combining this with (13) establishes the exact first degree \(K_*\).

There is also an explicit witness, avoiding any choice by polynomial nonvanishing. Take \(\alpha=i\), \(\beta=1\). For any zero-sum tuple of length \(m+1\) supported on \(\{\pm z,\pm w\}\), its signed multiplicities satisfy \(n_w-n_{-w}=m(n_z-n_{-z})\), since \(w=-z/m\). If \(n_z-n_{-z}=0\), both signed multiplicities vanish and its characteristic-factor product agrees with its conjugate. Otherwise the minimal possible tuple length is \(1+m\); equality forces exactly one \(z\) and \(m\) copies of \(w\), or their simultaneously negated tuple. There are no additional pairs. The first contributes \(i\) times the bracket in (16) at each of \(m+1\) positions, and the negated tuple contributes \(-i\) times its conjugate. Their total is
\[
\Delta_{K_*}(H_{i,1};\sigma)=-4K_* A\sin\theta\neq0,\qquad
A=F_\phi(-v,0)T_1(0)\big[F_\phi(q',0)T_0(0)\big]^m>0.
\tag{16a}
\]


To attain any prescribed integer \(K\geq3\), choose \(D=2a(K-\tfrac12)\), so \(R=K-\tfrac12>2\), \(D>4a\), and \(K_*=\lfloor R\rfloor+1=K\).

## 4. Holding the environmental energy bound fixed

For the one-mode oscillator convention in (4), the vacuum wave function is \(\pi^{-1/4}e^{-x^2/2}\), of zero mean photon number. For any prescribed \(C>0\), there exists an even real normalized \(\phi\in C_c^\infty([-a,a])\) strictly positive on \((-a,a)\) and with \(E_\phi=\langle\phi,N\phi\rangle<C\). Indeed multiply the vacuum by a smooth even cutoff positive in \((-a,a)\), equal to 1 on \([-a/2,a/2]\), of derivative bounded by \(O(1/a)\) as \(a\to\infty\), and normalize. The truncated functions converge to the vacuum in \(H^1\) and with the additional \(x\)-weighted \(L^2\) norm, by ordinary Gaussian domination and the cutoff derivative estimate. Thus their oscillator form energies tend to zero.

Using such a fixed \(\phi\) and the separated state (5), the kinetic and potential cross terms vanish exactly since the three translated supports, including their derivatives, are disjoint. Evenness of \(\phi\) gives \(\langle x\rangle_\phi=0\), so
\[
\begin{aligned}
\|\psi'\|_2^2&=\|\phi'\|_2^2,\\
\|x\psi\|_2^2&=\|x\phi\|_2^2+2b^2D^2,\qquad
E_\psi=E_\phi+b^2D^2.
\end{aligned}
\tag{17}
\]
After choosing \(D\) for the desired first degree \(K\), take any
\[
0<b<\min\{1/(2\sqrt2),\,\sqrt{C-E_\phi}/D\}.
\]
All three weights remain positive, the exact strip-ratio and exact first-degree proofs are unchanged, and (17) gives \(E_\psi<C\). This completes the theorem at any fixed environmental energy bound, even arbitrarily small positive bounds.

The weights of the distant lobes can tend to zero as their support separation increases. This is why the result does not contradict the compact separated-parity uniform witness corollary: no uniform positive distance away from the parity-invariant class is claimed, and neither is a uniform positive rate independent of \(K\).

## 5. Scope and references

The exact discrete antecedent is stronger than merely a finite bound: Xiong–Kim–Zhao–Fei [2], Appendix A, prove that for their two-level environment phase family in odd-prime dimension \(d\), all comparisons through degree \(d-1\) are equal and degree \(d\) is the sharp first distinguishing order when the inversion symmetry is broken. We credit that precise finite-dimensional high-order obstruction. Here even a *fixed one-mode* continuous oscillator with a fixed arbitrarily small positive energy budget does not have a uniform finite order for the limiting comparison, and every integer first degree \(K\geq3\) occurs. The mechanism uses separated continuous displacement strips rather than finite-field wraparound. The construction is not a counterexample to the main positivity classification: all the constructed states have positive capacity, as demonstrated by the main theorem. Nor does it show that actual finite-cutoff entropy derivatives below \(K\) vanish, since the cutoff errors need not vanish identically at finite size. It specifically shows that the exact tracial moment test needs unbounded order across this class, including after passing to the finite-label expansion.

[1] Accompanying established balanced-bosonic pure-environment classification, *Exact single-use quantum-capacity classification at balanced bosonic attenuation with arbitrary normal pure environments*, Weyl action (7), tracial moment identity and phase recovery. Immutable verified publication: https://github.com/blakestone-x/math/blob/cf8f73e5886e96389c74cefd12924f7cc4590226/Quantum-Information/XiongKimZhaoFei-LamiPlenioGiovannettiHolevo-He-BalancedBosonicAttenuation-ArbitraryNormalPureEnvironment-ExactSingleUseQuantumCapacityParityClassification-20270101/paper.pdf .

[2] C. Xiong, S. Kim, H. Zhao, S.-M. Fei, *A single-use criterion for positive quantum capacity in discrete quantum convolution with pure environments*, arXiv:2612.30073v2 (31 December 2026), https://arxiv.org/abs/2612.30073v2 .

[3] Z. He, *A universal purity law for balanced bosonic channels and their full complements*, WRS-P001512 v1, https://worldresearchstate.com/research/papers/WRS-P001512/v/1/paper.pdf . The prior equality of receiver and complementary purity for pure environments is credited; the new assertion concerns arbitrarily prescribed exact first distinguishing tracial entropy moment beyond quadratic purity.

Two independent cold mathematical reviews reconstructed the full strip, zero-sum, first-moment and bounded-energy arguments; the explicit witness (16a) was separately checked. The direct current search and live WRS 14,045/AIRR 5,293 scoped registry review identified the discrete sharp-order antecedent [2], He’s purity and antidegradability results, and related general beam-splitter analysis, but no exact continuous fixed-energy arbitrary distinguishing-order theorem. The main classification dependency [1] is pinned above.
