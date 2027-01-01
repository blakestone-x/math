# Failure of the full electronic-black-box steady state with two genuinely coupled absolutely continuous reservoirs

Blake Stone — January 1, 2027

## Abstract

The preceding construction [2] answered negatively the full Cesàro-state existence question for singular continuous coupled electronic-black-box Hamiltonians posed by Bruneau, Jakšić and Pillet [1]. Its reservoirs did not carry absolutely continuous scattering channels. We now give a stronger counterexample in their same rank-two-junction model where both actual cyclic contact spectral measures have strictly positive absolutely continuous density on a common open energy interval. The coupled Hamiltonian has a purely absolutely continuous high-energy sector and a nonzero purely singular continuous low-energy sector. Two subsequences of the full Cesàro state converge to distinct quasi-free states: they share exactly the same absolutely continuous scattering density and differ by the two reservoir Fermi functions on the singular continuous sector. This gives failure of the full limit even with a genuinely coupled open common reservoir band, a one-site sample, no point spectrum, arbitrary prescribed unequal Fermi functions, and bounded variable-hopping Jacobi reservoirs. It does not contradict the Landauer–Büttiker steady-current formula, which concerns only particular observables and has different spectral hypotheses.

## 1. Statement and construction plan

Use the precise one-particle model of [1, Section 1.1, Eq. (1.1)]:
\[
 {\cal H}={\cal H}_l\oplus\mathbb C s\oplus{\cal H}_r,\qquad
 h=h_0+\sum_{j=l,r} t_j(|c_j\rangle\langle s|+|s\rangle\langle c_j|),
 \quad h_0=h_l\oplus h_S\oplus h_r,
 \tag{1}
\]
with unit cyclic reservoir contacts \(c_j\), nonzero real \(t_j\), and the quasi-free initial density
\[
 \rho_0=f_l(h_l)\oplus\rho_S\oplus f_r(h_r),\qquad
 f_j(x)=(1+e^{\beta_j(x-\mu_j)})^{-1}.
\]
Here \(\beta_j>0,\mu_j\in\mathbb R\), and any \(0\leq\rho_S\leq1\) is allowed. The full weak-* Cesàro convergence
\[
 \overline\omega_T(A)=T^{-1}\int_0^T\omega_{\rho_0}(\tau^t(A))\,dt
\]
is Theorem 1.1 of [1] under the no-singular-continuous assumption. The paragraph immediately after the theorem explicitly leaves this convergence problem open with singular continuous spectrum. The later scattering discussion of [1] additionally specifies nonzero absolutely continuous reservoir contact measures; that further feature is included here, not in the earlier counterexample [2].

**Theorem.** For any prescribed two unequal Fermi functions \(f_l,f_r\) as above, there is an EBB (1) with infinite-dimensional cyclic reservoirs such that:

* There is an open interval \(J\) on which both reservoir scalar spectral measures at \(c_l,c_r\) have strictly positive absolutely continuous densities. These are the actual contacts that couple to the sample, not decoupled spectator channels.
* The coupled \(h\) has no point spectrum. It has two disjoint compact spectral regions, of which the lower one is purely singular continuous and the upper one purely absolutely continuous. Both spectral subspaces are nonzero. Let \(Q=P_{\rm sc}(h)\) be the low projection and \(P=P_{\rm ac}(h)=I-Q\) the high projection. The sample vector satisfies \(Qs\ne0\).
* If \(W_-=\mathrm{s}\!-\!\lim_{t\to-\infty}e^{ith}e^{-ith_0}P_{\rm ac}(h_0)\), there are increasing times \(T_n\to\infty\) such that
\[
 \begin{split}
 \overline\omega_{T_{2n-1}}&\xrightarrow{w^*}
   \omega_{\,Q f_l(h) Q + W_-\rho_0 W_-^*},\\
 \overline\omega_{T_{2n}}&\xrightarrow{w^*}
   \omega_{\,Q f_r(h) Q + W_-\rho_0 W_-^*}.
 \end{split}
 \tag{2}
\]
Both limits are on the entire gauge-invariant CAR algebra.
* Choose the labels so that \(f_l>f_r\) on the constructed spectral regions, or reverse labels for the opposite sign. The complete scalar cluster interval for the sample-occupation average is
\[
 \left[
 \langle s,W_-\rho_0 W_-^*s\rangle+\langle Qs,f_r(h)Qs\rangle,\
 \langle s,W_-\rho_0 W_-^*s\rangle+\langle Qs,f_l(h)Qs\rangle
 \right].
 \tag{3}
\]
It has distinct endpoints. Thus the full Cesàro limit does not exist, even under the additional open-common-AC-band condition above.

The reservoir cyclic representations are bounded half-line Jacobi matrices with strictly positive off-diagonal coefficients.

We begin with a permanent high-energy continuum in each reservoir and a small genuinely nonzero connection to the original contact. Then the alternating weak finite spectral-replica extension of [2] is carried out only for the finitely many isolated low eigenvalues of each intermediate operator. A fixed spectral gap separates the two mechanisms. We show the construction is compatible with both spectral types and with the full scattering expression in (2).

## 2. Fixed high channels and uniform spectral separation

Let \(\nu\) be the normalized semicircle density on \([10,11]\):
\[
 \frac{d\nu}{dx}=\frac{2}{\pi r^2}\sqrt{r^2-(x-c)^2}\,1_{[c-r,c+r]}(x),
 \qquad c=10.5,\quad r=0.5.
\]
Take two high tail spaces \({\cal A}_j=L^2(\nu)\), their multiplication Hamiltonians \(A_j=M_x\), and unit vectors \(g_j=1\). Put \({\cal A}={\cal A}_l\oplus{\cal A}_r\), \(A=A_l\oplus A_r\). The original low physical space \(E_0\) consists of left contact \(c_l\), sample \(s\), right contact \(c_r\), with the three-site path matrix \(B_0\) of [2]. Add the fixed coupling
\[
 V_{\rm high}=\epsilon_0\sum_{j=l,r}(
      |c_j\rangle\langle g_j|+|g_j\rangle\langle c_j|).
 \tag{4}
\]
Each summand acts *within* its respective reservoir. Its norm as a sum is \(\epsilon_0\), since the two pairs of orthonormal vectors are disjoint; choose \(0<\epsilon_0<10^{-2}\) sufficiently small for the following finite-rank perturbation property. The initial operator
\[
 H_0=B_0\oplus A+V_{\rm high}
\]
has three simple isolated low eigenvalues near \(-\sqrt2,0,\sqrt2\), with both original contact overlaps nonzero for each low eigenvector. Indeed the rank-one spectral projections of \(B_0\oplus A\) at those eigenvalues persist and converge in norm for small \(\epsilon_0\), by their Riesz contour integrals and the norm resolvent identity. Their unperturbed eigenvectors all have nonzero contact overlaps. This property holds for sufficiently small *strictly positive* \(\epsilon_0\).

We will add finite low physical sites to the reservoir sides, keeping \({\cal A}\) and (4) completely fixed. The intermediate operators have the form
\[
 H_n=B_n\oplus A+V_{\rm high},\qquad
 \mathcal H_n=E_n\oplus{\cal A},
 \tag{5}
\]
where \(E_n\) is finite dimensional, containing the old three sites and all previous replica nodes. We keep the following properties:
\[
 \|B_n\|\leq3,\quad
 \sigma(H_n)\subset[-4,4]\cup[9,12],
 \tag{6}
\]
the low part has exactly \(\dim E_n\) simple eigenvalues with both old contact overlaps nonzero, and all those eigenvalues lie in \([-2.5,2.5]\). These are initially true. The high component can be infinite dimensional; none of its eigenvalues will be replicated.

## 3. Replica extension with a fixed high continuum

We explain the slight but important extension of the finite replica lemma of [2, Lemma 1]. Suppose \(H_{n-1}\) has the low finite simple eigenvalues \(e_i\) with unit real eigenvectors \(v_i\), all with nonzero contacts. Append \(L_n\) finite physical sites per \(e_i\), all in the chosen reservoir, with each group's diagonal equal to \(e_i\). The unperturbed larger operator is \(H_{n-1}\oplus\bigoplus_i e_i I_{L_n}\). Couple these added sites by \(\epsilon_n W_n\), where \(W_n\) is precisely (8) of [2]: for a new path attached to \(e_i\), the first site is coupled to the old chosen contact by the coefficient \(1/\langle c_j,v_i\rangle\), and all internal path coefficients are one. These denominators are nonzero. The low old eigenvectors may have components in the high physical tail spaces, but the interactions themselves involve only the old physical contact and newly added physical sites and remain entirely in their designated reservoir. The fixed high coupling (4) and both junctions in (1) are unchanged.

For each \(e_i\) the unperturbed eigenspace is the finite span of \(v_i\) and its \(L_n\) replicas. The compression of \(W_n\) to this cluster is exactly the adjacency matrix of the path with \(L_n+1\) vertices. Its distinct eigenvalues and endpoint weights are the same as (11) of [2]:
\[
 2\cos(k\pi/(L_n+2)),\qquad
 p_k=\frac{2}{L_n+2}\sin^2(k\pi/(L_n+2)),\quad
 1\leq k\leq L_n+1.
 \tag{7}
\]
There is a strictly positive spectral distance between the old isolated \(e_i\) and the complement of its cluster, including the entire high continuum. For this single finite step, the Riesz contour projection near \(e_i\) for the perturbed operator is norm-close to the unperturbed projection as \(\epsilon_n\to0\), and has the same finite rank \(L_n+1\). The proof of the first-order eigenvector splitting now works exactly as in [2]: the component outside this cluster of any eigenvector with eigenvalue \(e_i+O(\epsilon_n)\) has norm \(O(\epsilon_n)\) by the bounded inverse on the spectral complement. Its projected equation, divided by \(\epsilon_n\), is the compressed path eigenvalue equation up to \(O(\epsilon_n)\). Compactness of that finite-dimensional cluster and orthonormality of the \(L_n+1\) eigenvectors identify their limits as the distinct path eigenvectors. In particular, even though the old Hilbert space is infinite-dimensional, the new low eigenvectors are simple for sufficiently small positive \(\epsilon_n\).

Let \(P_{{\cal H}_{n-1}}\) denote the projection onto the *entire* old space, including the two fixed high tails. In the limiting path eigenvector, its projection there is exactly the first coordinate times \(v_i\). Formula (7) and the nonzero old contact overlaps imply, by choosing sufficiently small positive \(\epsilon_n\),
\[
 \max_{\xi\text{ low eigenvector of }H_n}
      \|P_{{\cal H}_{n-1}}\xi\|^2\leq \frac{3}{L_n+2},
 \tag{8}
\]
and all new low eigenvectors have nonzero overlaps with both old contacts. Thus the induction hypothesis persists. The perturbation can have arbitrarily small norm \(\eta_n=\|\epsilon_nW_n\|\) after \(L_n\) is fixed.

We verify uniform gap and norm conditions without summing any cost from the fixed high contact links at successive stages. The initial low eigenvalues are in \([-2,2]\). For the new step the reference spectrum in the low region is exactly the old finite low spectrum, since only its eigenvalues were replicated. Bounded perturbation moves the spectrum by at most \(\eta_n\), so with \(\sum_n\eta_n\leq1/4\) all subsequent low eigenvalues remain in \([-2.25,2.25]\), in particular separated from the entire high band. Every assigned new physical diagonal entry is an old low eigenvalue, of absolute value at most \(2.25\). The initial \(B_0\) norm is \(\sqrt2\), and the norm budget of all added physical interactions is at most \(1/4\), so \(\|B_n\|\leq2.5<3\). The direct-sum operator \(B_n\oplus A\) then has physical low spectrum in \([-3,3]\) and fixed high spectrum in \([10,11]\); adding the one fixed norm-\(\epsilon_0\) perturbation preserves (6). Thus the low spectrum never collides with the high band. Its total multiplicity remains exactly \(\dim E_n\), by rank stability of the Riesz projection around the low region. This proves all the required induction properties.

Let \(Q_n\) be the low spectral projection of \(H_n\). Restricted to this *finite rank* subspace the time average of \(P_{{\cal H}_{n-1}}\) dephases as in (12) of [2], since all its eigenvalues are simple. The fact that the old projection is not finite rank is irrelevant after the two compressions by \(Q_n\). From (8), for arbitrarily small prescribed \(\delta_n>0\), choose \(L_n\) large, choose the arbitrarily weak perturbation giving the first-order bounds, then take \(T_n\) sufficiently large so that
\[
 \left\|Q_n\left(\frac1{T_n}\int_0^{T_n}
       e^{-itH_n}P_{{\cal H}_{n-1}}e^{itH_n}\,dt\right)Q_n\right\|
 \leq \delta_n.
 \tag{9}
\]
All orders of choices are finite and noncircular. We may require \(T_n>T_{n-1}+1\), and use the same for either time sign by finite spectral dephasing.

## 4. Fixed limit operator, uniform low switching and pure singular-continuous low sector

Alternate the two choices of reservoir by stage, as in [2]. Put \(\delta_n=2^{-n-3}\). Require \(\eta_1\leq1/8\) and at stage \(n+1\), after \(T_n,E_n\) are fixed, choose the perturbation norm bound so that
\[
 \eta_{n+1}\leq\min\left\{\eta_n/2,\ \frac{\delta_n}{4(1+T_n)},
                   \frac{2^{-n-4}}{\dim E_n}\right\}.
 \tag{10}
\]
Thus the total added norm is at most \(1/4\). Define \(b_n=\sum_{k>n}\eta_k\leq2\eta_{n+1}\).

As in [2], every physical replica site gets its permanent assigned diagonal value when introduced, all values uniformly bounded by the low spectral bound above. The fixed initial block \(B_0\), the assigned diagonal operator on future physical sites, and the norm-summable series of added physical \(V_n\) define a single bounded real operator \(B\) on \(E=\overline{\bigcup E_n}\). Its norm is at most \(3\), and the full completed Hamiltonian
\[
 H=B\oplus A+V_{\rm high}
 \tag{11}
\]
is a single static selfadjoint operator on \(\mathcal H=E\oplus{\cal A}\). In particular the only original sample links are exactly those of \(B_0\), and (4) belongs to the two reservoirs. Put \(\widehat H_n=H_n\oplus D_{\rm future}\) on this full space, with all future low physical replica sites isolated. Then
\[
 \|H-\widehat H_n\|\leq b_n,\qquad
 \|e^{itH}-e^{it\widehat H_n}\|\leq |t|b_n .
 \tag{12}
\]
The spectral separation in (6) passes to the limit.

Let \(Q\) be the spectral projection of \(H\) onto its low region; it is the Riesz projection on the circle \(|z|=5\), using the fixed gap in (6). On this same contour \(\widehat Q_n=Q_n\oplus I_{\rm future}\) is the corresponding low projection of \(\widehat H_n\), since all isolated future sites are low. The resolvent identity on the common contour implies
\[
 \|\widehat Q_n-Q\|\leq C b_n\longrightarrow0.
 \tag{13}
\]
Here the resolvent norms are uniformly bounded by the reciprocal of the distance to the separated spectra, so the contour estimate has a fixed constant. Let \(P_n=P_{{\cal H}_n}\) be projection onto \(E_n\oplus{\cal A}\) within the full space. Then \(P_n\uparrow I\) strongly. For every fixed \(v\in Q{\cal H}\), define \(v_n=Q_n P_n v\in Q_n{\cal H}_n\). We have
\[
 \|v-v_n\|\leq\|Qv-\widehat Q_n v\|+\|(I-P_n)v\|\to0.
 \tag{14}
\]
It is important that \(Q_n\) alone is finite rank; we used \(\widehat Q_n\) for the operator-norm limit, then the increasing physical subspace to approximate individual vectors by the genuine finite low eigenspace.

For a vector \(v_n\) from (14), (9) bounds its time-averaged mass in \(P_{n-1}\) under \(\widehat H_n\) by \(\delta_n\|v_n\|^2\), and it evolves entirely inside \(P_n{\cal H}\). The complement of the old space within \(P_n\) consists of the new physical nodes, all in the chosen reservoir \(j_n\). Hence the average mass outside reservoir \(j_n\) obeys the same bound. Transfer the two quadratic estimates at \(T_n\) to \(H\) using (12): the difference in averaged squared projection norms is at most \(T_nb_n\|v_n\|^2\), which tends to zero by (10). Substitute \(v\) for \(v_n\) using their norm difference (14); the error tends to zero uniformly in time because all evolutions are unitary and projections contractive. We obtain, for every \(v\in Q{\cal H}\),
\[
 \begin{split}
 \frac1{T_n}\int_0^{T_n}\|P_{n-1}e^{itH}v\|^2dt&\longrightarrow0,\\
 \frac1{T_n}\int_0^{T_n}\|(I-P_{j_n})e^{itH}v\|^2dt&\longrightarrow0.
 \end{split}
 \tag{15}
\]
These are only assertions on the low spectral subspace, not on the high ac space.

The low spectrum has zero Lebesgue measure. The same spectral cover proof as in [2] applies after excluding the fixed high band by the common gap: each subsequent low spectrum moves from the prior finite low spectrum by at most the successive perturbation norm. Thus the low spectrum of \(\widehat H_n\), including all assigned future diagonal values, lies within \(b_n\) of the finite low eigenvalue set of \(H_n\); adding the final tail perturbation enlarges this at most to \(2b_n\). The cover of \(\sigma(H)\cap[-4,4]\) has total length at most \(4b_n\dim E_n\to0\) by (10). No point spectrum occurs on \(Q{\cal H}\): for fixed \(v\in Q{\cal H}\),
\[
 |\langle v,e^{itH}v\rangle|
   \leq \|v\|\|P_{n-1}e^{itH}v\|
       +\|(I-P_{n-1})v\|\|v\|.
\]
Square and average at \(T_n\); (15) and strong convergence \(P_{n-1}\uparrow I\) force this to zero along the sequence. The elementary spectral product-measure/Wiener argument of [2] identifies its full time-average limit as the sum of squares of atomic spectral masses. Hence every low vector has atomless spectral measure. The low sector is purely singular continuous.

It is nonzero and contains a nonzero component of the sample vector. In fact compare \(H=B\oplus A+V_{\rm high}\) to \(B\oplus A\). On the circle \(|z|=5\), \(\|(B\oplus A-z)^{-1}\|\leq1/2\) and \(\|(H-z)^{-1}\|\leq 1/(2-\epsilon_0)\), since \(\|B\|\leq3\), \(\sigma(A)\subset[10,11]\). The Riesz resolvent identity gives
\[
 \|Q-P_E\|\leq
   \frac{5\epsilon_0}{2(2-\epsilon_0)}<1/10
 \tag{16}
\]
with our small \(\epsilon_0\). Thus \(\|Qs\|\geq9/10\), since \(s\in E\).

## 5. Purely absolutely continuous high sector and genuine AC contacts

We verify directly the high spectral type and overlap of reservoir contact measures, rather than assume that adding ac tails necessarily gives ac contact weight.

For the high multiplication operator \(A_j\), the scalar Stieltjes transform at \(g_j=1\) is the semicircle transform
\[
 F_A(z)=\int\frac{d\nu(x)}{x-z}
       =\frac{2}{r^2}\left(-(z-c)+\sqrt{(z-c)^2-r^2}\right),
 \tag{17}
\]
with the branch \(\sqrt{(z-c)^2-r^2}\sim z-c\) at infinity. This elementary Cauchy transform follows, for example, by substituting \(x=c+r\cos\theta\) in the integral. Its modulus is uniformly bounded by \(2/r=4\) off the real cut: on the two banks of the cut the modulus equals \(2/r\), on the real exterior it is at most \(2/r\), and the branch is analytic in each open half-plane and decays at infinity, giving the same bound by the maximum-modulus principle. On the upper boundary \(x\in(10,11)\), \(\operatorname{Im}F_A(x+i0)>0\) by (17).

Let \(C:\mathbb C^2\to E\) and \(G:\mathbb C^2\to{\cal A}\) denote the isometries with columns \(c_l,c_r\) and \(g_l,g_r\). In the decomposition \(E\oplus{\cal A}\), \(V_{\rm high}=\epsilon_0(CG^*+GC^*)\), and \(G^*(A-z)^{-1}G=F_A(z)I_2\). For nonreal \(z\) with \(8<\operatorname{Re}z<13\), \(|\operatorname{Im}z|\leq1\), the bare low resolvent \((B-z)^{-1}\) has norm at most \(1/5\). Its Schur complement inverse in the full resolvent is
\[
 S(z)=\big(B-z-\epsilon_0^2 C F_A(z) C^*\big)^{-1}.
 \tag{18}
\]
This is uniformly bounded (say by 1), by the Neumann series since \(4\epsilon_0^2/5<1/2\). General block inverse multiplication gives the remaining resolvent entries:
\[
 \begin{split}
 R_{EE}&=S(z),\\
 R_{E{\cal A}}&=-\epsilon_0 S(z)C G^*(A-z)^{-1},\\
 R_{{\cal A}E}&=-\epsilon_0(A-z)^{-1}G C^* S(z),\\
 R_{{\cal A}{\cal A}}&=(A-z)^{-1}
 +\epsilon_0^2(A-z)^{-1}G C^*S(z)C G^*(A-z)^{-1}.
 \end{split}
 \tag{19}
\]
These hold as bounded operators for each nonreal \(z\); only the compressed quantities are asserted to be bounded uniformly as \(\operatorname{Im}z\downarrow0\).

Consider the dense subspace of vectors \(\phi\) consisting of arbitrary physical \(E\) components and polynomial functions of the energy in each \(L^2(\nu)\) tail. It is dense because ordinary polynomials are dense on the compact interval for this finite measure. All scalar matrix elements of the bare tail resolvent between any two fixed polynomial vectors, or one such vector and \(g_j\), are uniformly bounded in the displayed strip. Indeed their integrals have polynomial numerator \(p(x)\); polynomial division \(p(x)=p(z)+(x-z)q(x,z)\) makes them the sum of \(p(z)F_A(z)\) and an integral of the bounded polynomial \(q\) on the fixed compact sets. Complex conjugates of coefficients do not change this argument. Consequently (18),(19) give a uniform bound on the scalar \(\langle\phi,(H-z)^{-1}\phi\rangle\) in this strip for every such fixed vector \(\phi\).

This implies the spectral measure of each such vector on the high strip is absolutely continuous. For example its Poisson integral \(\operatorname{Im}\langle\phi,(H-x-i\varepsilon)^{-1}\phi\rangle\) is bounded uniformly for \(x\in(8,13)\), \(0<\varepsilon\leq1\). Integrating over any interval with closure in \((8,13)\) and letting \(\varepsilon\downarrow0\), the spectral theorem's Poisson kernel and Fatou's lemma show that its spectral mass on the open interval is at most a constant times interval length. This gives absolute continuity there, and includes the spectral edges since the entire high region \([9,12]\) lies strictly within \((8,13)\). The dense-subspace property gives absence of any singular spectral subspace there (a nonzero singular projection could not annihilate a dense set). Since there is no spectrum between the prescribed low and high regions, Section 4 and this argument show that \(H\) has no atoms anywhere and its high projection \(I-Q\) is purely absolutely continuous.

We also check the contact spectral measures of the *decoupled reservoirs*, which are the ones in [1]. The restriction to reservoir \(j\) before cyclic reduction is \(H_j=B_j\oplus A_j+\epsilon_0(|c_j\rangle\langle g_j|+|g_j\rangle\langle c_j|)\), where \(B_j\) is the physical-low compression of \(B\) to that reservoir, with norm at most 3. For \(x\in(10,11)\), \(F_j^0(x)=\langle c_j,(B_j-x)^{-1}c_j\rangle\) is strictly negative real, because the spectrum of \(B_j\) lies strictly below \(x\) and \(c_j\ne0\). The rank-one Schur formula (18) in this reservoir gives the exact contact transform
\[
 F_j(z)=\frac{F_j^0(z)}{1-\epsilon_0^2 F_j^0(z)F_A(z)}.
 \tag{20}
\]
All quantities have continuous upper-boundary limits in the open band and the denominator stays nonzero by the above small coupling estimate. Therefore
\[
 \operatorname{Im}F_j(x+i0)=
 \frac{\epsilon_0^2 (F_j^0(x))^2\,\operatorname{Im}F_A(x+i0)}
 {|1-\epsilon_0^2 F_j^0(x)F_A(x+i0)|^2}>0
 \quad (10<x<11).
 \tag{21}
\]
By Stieltjes inversion, the contact spectral measure has strictly positive ac density there. Hence the AC channels are not decoupled spectators: they are present in each actual sample-contact spectral measure. In particular the coupled high ac sector is nonzero, also directly from unitary equivalence of ac spaces under the finite-rank perturbation linking the sample and reservoirs, or from high components of (19).

## 6. Cyclic restriction and prescribed temperatures

As in [2], replace each reservoir by the cyclic subspace generated by its contact and restrict \(H\) to their sum with the sample. That is a reducing subspace for the full operator, because all sample links use the contacts. Every spectral statement and (15) on its low spectral subspace remains valid. The nonzero low component of the sample in (16) remains since the low spectral projection commutes with this reducing projection. The contact spectral transforms (20),(21) are unchanged by cyclic restriction. Each reservoir is infinite-dimensional (indeed its cyclic contact already has an ac spectral interval), and the cyclic bounded spectral representation gives a half-line Jacobi matrix with positive off-diagonals. This is an actual one-dimensional hopping reservoir representation, not a claim about constant hopping.

As \(f_l\ne f_r\), choose a bounded open energy interval \(I\) where their difference has fixed sign bounded strictly away from zero. Apply a common affine transformation \(h=E_* I+\lambda H\) with sufficiently small \(\lambda>0\), shifting \(E_*\) into this interval and fitting the entire bounded construction and the decoupled operators within \(I\). This preserves the rank-two-junction form, spectral types, both nonzero links, strictly positive common reservoir ac contact interval (transformed from \((10,11)\)), and (15) after time rescaling by \(1/\lambda\). Write \(Q,P=I-Q\) for the low SC and high AC projections of the scaled and reduced \(h\), respectively. We have \(Qs\ne0\), and the Fermi functions are now strictly ordered throughout both spectra. The upper and lower spectral regions remain separated.

## 7. Low subsequential equilibrium and common high scattering density

We prove the full state assertion (2). Because \(h-h_0\) in (1) is finite rank, the trace-class scattering theorem (Kato–Rosenblum) gives complete wave operators \(W_\pm\) from the absolutely continuous subspace of \(h_0\) onto that of \(h\). This is precisely the wave operator already used in [1, after Theorem 1.1]; its existence and completeness are valid without the no-singular-continuous hypothesis. With the sign convention of the statement, for each \(v\in P{\cal H}\), \(v_0=W_-^*v\),
\[
 \|e^{ith}v-e^{ith_0}v_0\|\longrightarrow0
 \qquad(t\to+\infty).
 \tag{23}
\]
Indeed this is the defining strong limit at negative time, multiplied by \(e^{ith}\), and completeness supplies every \(v\) in \(P{\cal H}\).

The actual initial \(\rho_0\) commutes with \(h_0\) (including the one-dimensional sample) and preserves \(P_{\rm ac}(h_0)\). Thus (23) applied to both vectors gives, for \(v,w\in P{\cal H}\),
\[
 \langle e^{ith}v,\rho_0 e^{ith}w\rangle
 \longrightarrow
 \langle v,W_-\rho_0W_-^*w\rangle .
 \tag{24}
\]
There is also pointwise vanishing for the mixed two-point entries between \(P{\cal H}\) and \(Q{\cal H}\). For \(v\in P{\cal H},w\in Q{\cal H}\), replace \(e^{ith}v\) by \(e^{ith_0}v_0\) in the bounded inner product, their difference tends to zero by (23). Move \(\rho_0\) to the first vector and commute with \(e^{ith_0}\). The resulting first vector is \(e^{ith_0}\rho_0 v_0\), which is again within \(o(1)\) of \(e^{ith}W_-\rho_0v_0\), by (23) and the ac-preservation property. The latter is orthogonal to \(e^{ith}w\), as it belongs to \(P{\cal H}\) and \(w\) to \(Q{\cal H}\). Consequently all these mixed entries vanish in the limit, as do their adjoints. No Rajchman property of the low spectral measures is needed.

For low vectors \(v,w\in Q{\cal H}\), (15) on the alternating times gives the same mean concentration into the respective reservoir that [2] used. The compact functional-calculus difference \(f_j(h_0)-f_j(h)\) holds as before by polynomial approximation and the finite-rank tunneling perturbation. For these low vectors its absolute time-averaged two-point contribution tends to zero, since the low spectrum is purely continuous; approximate the compact operator by finite rank and use the spectral Fourier product-measure argument of [2, Section 6]. The same is true even for arbitrary vectors here since the full \(h\) has no atoms. Also \(\rho_0-f_j(h_0)\) vanishes on reservoir \(j\) and is block diagonal. Cauchy–Schwarz and (15) then give, along the times belonging to reservoir \(j\),
\[
 \frac1{T_n}\int_0^{T_n}
  |\langle e^{ith}v,\rho_0e^{ith}w\rangle
   -\langle v,f_j(h)w\rangle|\,dt\to0
 \qquad(v,w\in Q{\cal H}).
 \tag{25}
\]
This is the same absolute mean convergence as in [2], now restricted to the low spectral subspace.

Decomposing arbitrary fixed test vectors into their \(Q,P\) parts, and combining (24),(25) with the pointwise mixed-entry vanishing, shows absolute mean convergence of every two-point entry on the respective subsequence to that of density
\[
 R_j=Qf_j(h)Q+W_-\rho_0W_-^* .
 \tag{26}
\]
These are positive contractions because the two terms act on orthogonal spectral subspaces and are respectively positive contractions there. They commute with \(h\): the first is a function of its low part and the second commutes by the intertwining property of \(W_-\) and \([\rho_0,h_0]=0\). Thus they define stationary quasi-free states.

As in [2], at each finite time the gauge-invariant CAR expectation is a determinant of finitely many bounded two-point entries. The determinant is uniformly Lipschitz in the entries on their fixed bounded ranges, so the absolute mean convergence of those entries gives convergence of the mean of every such determinant. Extend by norm density and boundedness of states. This proves (2) on the entire gauge-invariant CAR algebra. Notice that the high scattering part of both subsequential states is *identical*. The switch is entirely in the singular continuous sector.

Finally take the sample vector \(s\). Its low part \(Qs\) is nonzero by (16), so the two sample occupation limits differ by
\(\langle Qs,(f_l(h)-f_r(h))Qs\rangle\), strictly nonzero by the choice of \(I\). The full Cesàro limit therefore fails even on this single gauge-invariant quadratic observable.

## 8. Exact cluster interval

The high part of the sample occupation has the same full limit \(\langle s,W_-\rho_0W_-^*s\rangle\) by (24), and its mixed low-high entries have vanishing time averages by the pointwise argument above. On the low part use the block ordering
\[
 f_r(h_0)-P_S\leq \rho_0\leq f_l(h_0)+P_S
\]
after choosing the increasing labels as in the theorem. It holds because the Fermi functions are ordered on the whole decoupled spectrum and the sample density lies in \([0,1]\); the sample projection \(P_S\) accounts for its arbitrary initial value. Apply the inequalities to \(e^{ith}Qs\), average, and use the compact differences \(f_j(h_0)-f_j(h)\) and compact \(P_S\), whose time-averaged expectations vanish on this continuous spectral vector. Thus every subsequential limit lies in (3); both endpoints are attained by (2). The sample average is a continuous real function of \(T>0\), so the alternating endpoint subsequences and intermediate-value theorem give every point in the interval as a cluster value. This proves (3) and completes the theorem.

## References and scope

[1] L. Bruneau, V. Jakšić and C.-A. Pillet, *Landauer–Büttiker formula and Schrödinger conjecture*, arXiv:1201.3190, actual Section 1.1 Eq. (1.1), Theorem 1.1 and the following explicit question (PDF page 5) about existence of the full Cesàro state if the coupled Hamiltonian has singular continuous spectrum. https://arxiv.org/pdf/1201.3190 . The later scattering discussion assumes nonzero absolutely continuous reservoir spectral components and gives an open-channel interpretation of their overlap. The present construction includes the overlap of the actual contact measures by (21). It does not purport to alter their scattering or current formula.

[2] B. Stone, *Nonexistence of the Cesàro steady state in the electronic black box model with purely singular continuous spectrum*, companion manuscript, January 1, 2027. Its negative result for the general bounded reservoir model, and in particular its finite spectral-replica path lemma and compact/Wick subsequence mechanism, are direct antecedents. The new elements here are the fixed genuinely connected high AC tails, the replica construction with an infinite separated spectral complement, the exact high AC/no-atom proof and nonzero contact density, and the common scattering part of the two subsequential states. Immutable parent proof: https://github.com/blakestone-x/math/blob/a890241827c7ba0670b9251b2eb495c10b1dedb0/Mathematical-Physics/BruneauJaksicPillet-ElectronicBlackBox-SingularContinuousNESS-ExactNonexistenceAlternatingThermalStates-20270101/paper.md .

[3] W. Aschbacher, V. Jakšić, Y. Pautrat and C.-A. Pillet, *Transport properties of quasi-free Fermions*, J. Math. Phys. 48, 032101 (2007), https://web.ma.utexas.edu/mp_arc/c/06/06-300.pdf , actual Theorem 3.2 and Section 3.1. The uniqueness theorem assumes absence of singular continuous spectrum. The convention of NESS as a weak-* cluster state rather than a unique full limit is retained: there are at least two distinct actual steady states in our example.

[4] H. Cornean, H. Neidhardt, L. Wilhelm and V. Zagrebnov, *The Cayley transform applied to non-interacting quantum transport*, J. Funct. Anal. 266 (2014), 1421–1475; WIAS preprint 1876 (2013), DOI 10.20347/WIAS.PREPRINT.1876. The adjacent result studies noncontribution of pure point and singular continuous subspaces of the decoupled operator to steady currents, not a guarantee of full Cesàro convergence of every CAR observable. The distinction between current formulas and full state uniqueness is essential here.

The semicircular Stieltjes transform, Schur complement, isolated finite-multiplicity spectral perturbation, Kato–Rosenblum completeness, cyclic Jacobi realization and determinant formula are standard. The theorem concerns the original fixed rank-two sample junctions with both contacts carrying overlapping AC spectral measures, and proves nonuniqueness even though there is no point spectrum. It does not give a nonconvergence result with constant-hopping Schrödinger leads, a prescribed reservoir potential, or identical Fermi functions. No claim is made about a failure of a Landauer–Büttiker steady-current formula or about experimentally realizing the constructed reservoirs.
