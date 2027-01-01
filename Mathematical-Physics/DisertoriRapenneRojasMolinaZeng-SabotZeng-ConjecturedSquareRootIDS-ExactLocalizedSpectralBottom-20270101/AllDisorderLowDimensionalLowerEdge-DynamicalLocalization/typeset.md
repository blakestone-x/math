# Strong dynamical localization at the spectral bottom for every coupling in one and two dimensions

Blake Stone — January 1, 2027.

## Abstract

Wang and Zeng (October 2026) prove exponential fractional-moment decay at exactly zero energy for the two-dimensional supersymmetric random Schrödinger operator at every constant coupling \(W>0\). We combine their new finite-volume estimate with the Hölder Wegner bound of Disertori, Rapenne, Rojas-Molina and Zeng (2025) and the Germinet–Klein bootstrap multiscale criterion to obtain strong dynamical localization on a nonzero spectral interval starting at zero, for every \(W>0\) in dimension two. The same conclusion in dimension one follows from the older wired Green-function ratio estimate. In addition to exponentially decaying eigenfunctions and pure-point spectrum, the result gives the usual averaged, full Borel-functional-calculus, all-polynomial-moment localization. This settles the lower-edge dynamical-localization question in these dimensions. The conclusion is a transfer of existing deep inputs, not a new proof of the Wang–Zeng estimates or of the multiscale theorem. It concerns the correlated supersymmetric model only, not the independent-potential Anderson localization conjecture for arbitrary two-dimensional weak disorder.

## 1. Statement and source question

For each \(W>0\), let \(\beta\) have the stationary one-dependent law of the VRJP potential on \(\mathbb Z^d\) at constant nearest-neighbor weight \(W\). We use the normalized operator of Disertori–Rapenne–Rojas-Molina–Zeng ([D], equation (10)),
\[
 H_\beta=2\beta/W-A,
\]
where \(A\) is nearest-neighbor adjacency with unit hopping. The operator is self-adjoint on the diagonal multiplication domain and is nonnegative. Its almost sure spectrum is \([0,\infty)\), as recorded in [D, §1, p.4]. Their Open Question 3 asks about dynamical localization at the band edges for any disorder parameter, especially at weak disorder, in contrast to the usual Lifshitz-tail mechanism; actual arXiv:2211.10268v4 p.11, published Journal of Spectral Theory 15 (2025), p.496. Sabot and Zeng's older question [SZ, §2.6, p.10] connects VRJP recurrence/transience with the corresponding spectral localization or extended states at the bottom.

**Theorem 1.** Let \(d\in\{1,2\}\). For every fixed \(W>0\) there is a deterministic \(\epsilon_W>0\) such that \(H_\beta\) has almost surely pure-point spectrum on \([0,\epsilon_W]\), with exponentially decaying eigenfunctions there. Moreover, for every \(0<\zeta<1\) there is \(C_{W,\zeta}<\infty\) such that
\[
 \mathbb E\left[
   \sup_{\substack{f:\mathbb R\to\mathbb C\ {\rm Borel}\\ \|f\|_\infty\le1}}
   \left|\langle\delta_x,1_{[0,\epsilon_W]}(H_\beta)
                    f(H_\beta)\delta_y\rangle\right|^2
 \right]\le C_{W,\zeta}\exp(-|x-y|_\infty^\zeta)
 \quad(x,y\in\mathbb Z^d).                                           \tag{1}
\]
In particular every finite spatial polynomial moment is strongly dynamically localized, in the averaged sense: for every \(p>0\) and initial site \(y\),
\[
 \mathbb E\left[\sup_{t\in\mathbb R}
  \sum_x(1+|x-y|_1)^p
  |\langle\delta_x,e^{-itH_\beta}
                1_{[0,\epsilon_W]}(H_\beta)\delta_y\rangle|^2
 \right]<\infty.                                                    \tag{2}
\]
The same holds with the time supremum replaced by the full bounded Borel family in (1). Constants and interval width may depend on \(W\); there is no lower bound uniform as \(W\to\infty\), and no whole-spectrum assertion.

The main new consequence is the \(d=2\) result without any small-\(W\) restriction, unlocked by [WZ, Theorem 2]. The one-dimensional argument is a related application of older estimates; no first-priority claim is made for that simpler case.

## 2. A finite-volume zero-energy criterion

We first specify the standard criterion used. Let \(H=V-A\) be a stationary ergodic nonnegative discrete Schrödinger operator on \(\ell^2(\mathbb Z^d)\) with finite diagonal potential and deterministic nearest-neighbor adjacency, and suppose \(0\) belongs to its almost sure spectrum. Use finite-volume restrictions \(H_\Lambda=1_\Lambda H1_\Lambda\) acting on \(\ell^2(\Lambda)\), i.e. restriction by deleting edges leaving \(\Lambda\). This is the principal compression, with no added boundary diagonal. Assume:

* The restrictions in sets separated by a fixed positive distance are independent (IAD).
* For some \(a>0\), \(C<\infty\), all centered cubes, \(E\) in a neighborhood of zero and \(0<\eta\le1\),
\[
 \mathbb P\big\{\operatorname{dist}(\sigma(H_\Lambda),E)\le\eta\big\}
 \le C|\Lambda|\eta^a.                                               \tag{3}
\]
* The finite-volume compressions are almost surely positive definite, and for some \(s>0,\ m>0,\ C'<\infty\),
\[
 \mathbb E|H_\Lambda^{-1}(u,v)|^s\le C'e^{-m|u-v|_1}
 \quad (u,v\in\Lambda)                                               \tag{4}
\]
uniformly in cubes.

**Proposition 2.** Under these conditions the conclusion in Theorem 1 holds, with some \(\epsilon>0\).

**Proof.** This is a direct framework-level application of the bootstrap multiscale theorem of Germinet and Klein ([GK, Theorem 3.4 and Corollary 3.10]), in the formulation and permitted Wegner variants given by Klein [K, §4.2 Remark 4.6, Theorems 5.4 and 6.1]. We check the additional structural requirements explicitly.

The finite-volume matrix is measurable, self-adjoint, translation covariant and finite dimensional, hence standard in the terminology of [K, Definition 4.3]. IAD is assumed. The Simon–Lieb inequality and generalized eigenfunction decay inequality are the elementary discrete geometric resolvent and boundary equations; their coupling constants can be bounded by the norm \(2d\) of nearest-neighbor adjacency. In detail, for nested finite boxes \(B\subset\Lambda\), use the block-diagonal operator \(H_B\oplus H_{\Lambda\setminus B}\) and the coupling \(T_B\) consisting of hopping across the boundary. Whenever the relevant resolvents exist, multiplying the resolvent identity between a source in the interior of \(B\) and an observation outside \(B\) gives a product of a resolvent from the interior to the inner vertex boundary of \(B\), the bounded boundary coupling, and the large-box resolvent from the outer vertex boundary of \(B\) to the observation. This is precisely the lattice version of SLI, with the boundary belt enlarged by one site to contain both boundaries. Similarly if \((H-E)u=0\) pointwise, then \((H_B-E)u|_B=-T_Bu|_{B^c\cap B^+}\) with the exterior-neighbor values on the right (equivalently use the whole lattice); multiplication by the local resolvent gives EDI. More explicitly the right side is supported on the inner boundary and is the hopping from the exterior of \(B\), regardless of the choice of a larger box \(\Lambda\). These inequalities depend only on bounded off-diagonal hopping, not upper boundedness or independence of the diagonal potential. They are the lattice modifications expressly discussed in [K, §4.2, pp. 11–13]. The deterministic eigenvalue-counting bound is \(|\Lambda|\), giving NE.

For the stronger generalized eigenfunction expansion hypothesis SGEE of [K, equations (4.4)–(4.5) and (4.14)], choose a multiplication weight \(T(x)=\langle x\rangle^{2\nu}\) for any \(\nu>d/4\). Finitely supported vectors lie in the weighted-domain core of (4.4), are dense in that weighted space, and are an operator core of \(H\) because \(A\) is bounded and \(V\) is diagonal. The trace requirement with \(f=1\) follows deterministically from
\[
 \operatorname{Tr}(T^{-1}1_I(H)T^{-1})
       \le\operatorname{Tr}(T^{-2})
       =\sum_{x\in\mathbb Z^d}\langle x\rangle^{-4\nu}<\infty .
\]
Its square expectation is also finite. Generalized eigenfunctions in that expansion obey the pointwise equation by testing the single-site vectors, so the EDI just checked applies to them.

The Wegner input required in [K, equation (4.37)] is satisfied in the generalized power form (3): Remark 4.6, printed p.14, explicitly permits a right side \(Q_{a,I}\eta^a L^d\) for \(0<a<1\), and states that the proof modifications for such a bound are immediate. We use this explicit variant, not the linear-\(\eta\) statement alone. If necessary an exponent bigger than or equal to one can be decreased. In the inductive probability estimates a polynomial resonance window \(L^{-q}\) then contributes \(CL^{d-aq}\), and a subexponential window \(e^{-L^\kappa}\) contributes \(CL^d e^{-a L^\kappa}\). For any prescribed polynomial bad-event exponent choose \(q\) larger; for any prescribed stretched-exponential bad-event power smaller than \(\kappa\) the fixed coefficient \(a\) is immaterial at large \(L\). These are exactly the types of resonance choices in the bootstrap proof, as described in [K, Theorems 5.6–5.9 and §7]. We do not replace Hölder regularity by a false linear estimate. We also do not use conditional independence between abutting boxes: the theorem uses IAD for separated boxes, together with the finite-volume Wegner estimate, including for its random two-box energy comparison by conditioning on the other *separated* box, for which IAD supplies the independence.

It remains to check initial suitability at the single energy \(E_0=0\). For cube side \(L\in6\mathbb N\), take the inner cube of side \(L/3\) and the finite inner boundary belt (one lattice layer, or a fixed enlargement if needed). Each inner-to-belt pair has \(|u-v|_1\ge cL\) for all large \(L\), for a dimensional \(c>0\). The total number of pairs is at most \(CL^{2d}\). For any desired finite \(\theta>0\), by Markov's inequality and (4), the probability that any such matrix entry exceeds \(L^{-\theta-d-2}\) is at most
\[
 C'L^{2d+s(\theta+d+2)}e^{-cmL}\longrightarrow0.                     \tag{5}
\]
On the complementary event the operator norm of the inner-to-belt block is at most its Hilbert–Schmidt norm, bounded by \(CL^d L^{-\theta-d-2}<L^{-\theta}\) for all sufficiently large \(L\). Zero is outside the finite-volume spectrum almost surely. Thus the probability of \((\theta,0)\)-suitability [K, Definition 5.1 and equation (5.2)] tends to one, at any polynomial exponent \(\theta\), not just a particular exponent. Choose the sufficiently large exponent and sufficiently large cube required in the Hölder variant of [K, Theorem 5.4 and Remark 4.6], then (5) is eventually smaller than \(1/841^d\). The bootstrap theorem places zero in the open multiscale localization region. In particular its variable-energy conclusion [K, Definition 5.3] applies on an open interval containing zero; no claim that the zero-energy fractional moment estimate itself holds at every nearby energy has been made.

Finally [K, Theorem 6.1], with EDI and SGEE already checked, places zero in the exponential-localization and strong subexponential Hilbert–Schmidt kernel-decay regions. By their definitions [K, Definition 3.1, equation (3.5)], after shrinking the resulting open interval to a compact \([0,\epsilon]\) we have (1) for every \(\zeta\in(0,1)\). The interval can be chosen before \(\zeta\): this follows from the open-region definition and bootstrap conclusion in [K, Definition 5.3 and Theorem 5.4]. Pure-point spectrum and exponential eigenfunction decay follow from the same theorem. To obtain (2), sum (1) against the polynomial weight; the sum of the stretched-exponential bound is finite. The supremum of a sum of nonnegative terms is bounded by the sum of their suprema, and the unitary time family is included among the bounded Borel functions. This also establishes the stronger full functional-calculus version. \(\square\)

## 3. The exact inputs for the supersymmetric operator

Here the finite-volume conventions must be distinguished. In [D, equations (7)–(9), (11)] the principal compression of \(2\beta-P^W\) is called the *simple* operator \(H^S_{\beta,\Lambda}\); their term "Dirichlet" \(H^D_{\beta,\Lambda}\) adds a nonnegative deterministic boundary diagonal. In [WZ, equation (2)] the finite-volume Green matrix is the inverse of the *principal compression* with the unnormalized hopping \(W\). That is exactly the simple matrix in [D]. In the normalized convention of this note it is \(W^{-1}H^S_{\beta,\Lambda}\), so its inverse is \(W\) times the Green matrix of [WZ]. We use the same actual finite-volume restriction in every input.

Stationarity, ergodicity and 1-dependence follow from the beta field Laplace transform [D, equation (3)] and [SZ, Proposition 3]. In particular for any two finite sets without an edge between them their joint Laplace transform factors: all edge terms linking the sets are absent. Uniqueness of Laplace transforms gives independence of their beta vectors, not just pairwise independence of single sites. It similarly gives independence of a finite family of mutually separated sets. The finite-volume eigenvalue and resolvent events depend only on their local beta variables, giving exactly IAD in §2 above. The almost sure nonnegative spectrum and fixed lower endpoint are part of [D, §1], with [SZ, Theorem 2] giving the nonnegativity. Strict positivity of each finite principal compression is given by the finite marginal density support displayed in [D, equation (5)]. All of these properties are for the actual random marginal law from the infinite lattice, corresponding to the wired boundary *law* \(\nu^{W,\eta^w}_\Lambda\), not a separately independent sampling of boxes or a change to wired hopping in the principal matrix.

For the Wegner estimate use [D, Theorem 2, equation (17)] **in its simple-boundary version**, which states that for every \(W>0\) the averaged finite-volume normalized IDS has increments bounded by
\[
 \mathbb E\big[N_\Lambda(E+\eta)-N_\Lambda(E-\eta)\big]
       \le4\sqrt{W/(2\pi)}\,\sqrt{\eta}
\]
uniformly in cube, center energy and \(\eta>0\). The normalized trace definition of \(N_\Lambda\) in [D, equation (13)] implies (3), by bounding the probability of at least one eigenvalue in the window by the expected number. If the interval is closed on both ends instead of half-open, enlarge \(\eta\) by a factor of two, with no change of exponent. The criterion uses translated cubes of odd integer cardinality per side (the open side-\(L\) cube with even \(L\)); these are exactly covered by the centered cubes of odd side in [D] after translation and the harmless change of side convention.

For \(d=2\), [WZ, Theorem 2, first estimate] asserts, for every fixed \(W>0,\ 0<s<1/2\), and every finite region \(\Lambda\) with this wired marginal law,
\[
 \mathbb E\left[((2\beta-P^W)_\Lambda^{-1})(u,v)^s\right]
     \le C_{W,s}e^{-c_{W,s}|u-v|_1},\quad u,v\in\Lambda .             \tag{6}
\]
Their displayed matrices [WZ, equations (2), (94)] are the positive principal inverses. Multiplying by \(W^s\) gives exactly (4) for the normalized operator. This verifies every assumption of Proposition 2 throughout the two-dimensional coupling range. No smallness hypothesis remains. This is the principal new application.

For \(d=1\), [D, Theorem 7, equation (39)] gives the ratio bound
\[
 \mathbb E\sqrt{\frac{G_\Lambda(u,v)}{G_\Lambda(u,u)}}
 \le C_W e^{-c_W|u-v|},\qquad W>0 ,
\]
where \(G_\Lambda\) is the unnormalized positive principal inverse and \(W_c(1)=\infty\) in that theorem. To pass to a fractional moment of the Green matrix itself, the diagonal bound \(\sup_\Lambda\mathbb E G_\Lambda(u,u)^q<\infty\) for \(0<q<1/2\) follows directly from the one-site conditional Schur density [D, Lemma 16, equations (69)–(73)]: for \(Y=G_\Lambda(u,u)^{-1}\), conditionally on all other site potentials,
\[
 p_a(y)=\frac{1}{\sqrt{2\pi y}}\exp[-(y-a)^2/(2y)],\quad y>0,\ a\ge0.
\]
For an arbitrary site \(u\), let \(C\) be the principal matrix on \(\Lambda\setminus\{u\}\), \(w\) the column of hopping weights from \(u\) into that complement, and \(\eta\) the wired boundary vector. The parameter is \(a=\eta_u+w^\top C^{-1}\eta_{\Lambda\setminus\{u\}}\ge0\). The nonnegativity follows from the positive M-matrix inverse. The published Lemma 16 specializes to an interior site with \(\eta_u=0\); its proof by Schur complementation gives this same expression without that restriction, since \(\det H=Y\det C\) and \(\eta^\top H^{-1}\eta=\eta_{\Lambda\setminus\{u\}}^\top C^{-1}\eta_{\Lambda\setminus\{u\}}+a^2/Y\). The remaining linear exponent in [D, equation (5)] is \(-Y/2\) up to terms independent of \(Y\); normalizing gives the displayed density, including \(a=0\). Thus the estimate holds equally at a boundary site and uniformly over all finite cubes. Hence \(p_a(y)\le(2\pi y)^{-1/2}\) uniformly; this bounds \(\int_0^1y^{-q}p_a(y)\,dy\), and the remaining integral is at most one. In particular with \(q=1/4\), Cauchy–Schwarz and the preceding ratio estimate give
\[
\begin{aligned}
 \mathbb E G_\Lambda(u,v)^{1/8}
 &\le
   (\mathbb E[(G_\Lambda(u,v)/G_\Lambda(u,u))^{1/4}])^{1/2}
   (\mathbb E G_\Lambda(u,u)^{1/4})^{1/2}\\
 &\le C_W'\exp(-c_W|u-v|/4).
\end{aligned}
\]
Thus (4) holds with \(s=1/8\), at every fixed \(W>0\) in dimension one. The same Wegner bound and general argument prove Theorem 1 there. \(\square\)

## 4. Scope

The new result supplies the positive, low-dimensional side of the lower-edge part of [D, Open Question 3]. In contrast, the separate deterministic harmonic conservation argument in the all-transient companion disproves strong lower-edge dynamical localization for every coupling in the transient VRJP regime. Together these results establish strong localization at the bottom for all couplings in dimensions one and two, and its failure at every transient coupling. They do not decide the entire recurrent phase in \(d\ge3\), the status at an unknown critical parameter, the spectral type in the transient phase, or any assertion at large energies away from the bottom. There is no reliance on a Lifshitz tail; the role of such tails as an initial-scale input is replaced by (6).

The older strong-disorder spectral localization of Collevecchio and Zeng [CZ, §6 Theorem 6.1] is explicitly credited and not claimed as new. Wang and Zeng's October 2026 paper proves zero-energy exponential Green decay, not a variable-energy spectral or dynamical localization theorem; the actual v2 contains neither the phrase "spectral localization" nor "dynamical localization". Its abstract and Theorems 1–2 confine their stated estimates to zero energy. The present application relies on those authors' substantial theorem and the independent classical multiscale machinery. Targeted current searches, own repository queries (which returned only our earlier IDS and LERRW work, not this spectral statement), and raw WRS/AIRR indices (14,045 and 5,021 records, exact source IDs and semantic scope zero) found no exact subsequent all-\(W\) low-dimensional *spectral interval* conclusion for this correlated operator. This is a scoped source-connected corollary rather than a priority claim about MSA or two-dimensional localization generally.

## References

[D] M. Disertori, V. Rapenne, C. Rojas-Molina, X. Zeng, *Phase transition in the integrated density of states of the Anderson model arising from a supersymmetric sigma model*, J. Spectr. Theory 15 (2025), 487–531, https://ems.press/journals/jst/articles/14298632; https://arxiv.org/pdf/2211.10268v4 . Actual Theorem 2 (17), Theorem 7 (39), equations (5)–(11), Lemma 16 (69)–(73), Open Question 3.

[WZ] J. Wang and X. Zeng, *Exponential decay of fractional moments in the H^{2|2} model on Z^2*, arXiv:2610.10982v2, 22 October 2026, https://arxiv.org/pdf/2610.10982v2 . Actual finite-volume Theorem 2 first estimate and equations (2), (94).

[GK] F. Germinet and A. Klein, *Bootstrap multiscale analysis and localization in random media*, Commun. Math. Phys. 222 (2001), 415–448, https://doi.org/10.1007/s002200100518 . Theorem 3.4 and Corollary 3.10; the original author restatement below specifies the power-Wegner variant.

[K] A. Klein, *Multiscale analysis and localization*, mp_arc 04-1 author lecture manuscript, https://web.ma.utexas.edu/mp_arc/c/04/04-1.pdf . Actual §4.1 GEE/SGEE equations (4.4), (4.5), (4.14); §4.2 Definition 4.3, IAD, SLI, EDI, NE, **Remark 4.6 printed p.14** explicitly permitting power Wegner estimates; §5 Definition 5.1, Theorem 5.4; §6 Theorem 6.1; §3 Definition 3.1 and equation (3.5). This primary account expressly covers the discrete modifications as well.

[SZ] C. Sabot and X. Zeng, *A random Schrödinger operator associated with the vertex reinforced jump process on infinite graphs*, JAMS 32 (2019), 311–349, https://arxiv.org/pdf/1507.07944v4 . Proposition 3, Theorem 2, §2.6.

[CZ] A. Collevecchio and X. Zeng, *A note on recurrence of the vertex reinforced jump process and fractional moments localization*, EJP 26 (2021), https://arxiv.org/pdf/1804.02739 . §6 Theorem 6.1 strong-disorder prior.
