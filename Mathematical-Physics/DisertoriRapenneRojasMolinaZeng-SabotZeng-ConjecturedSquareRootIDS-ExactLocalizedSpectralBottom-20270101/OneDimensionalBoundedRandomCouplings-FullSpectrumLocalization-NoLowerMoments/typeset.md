# Full-spectrum localization for one-dimensional Sabot–Zeng operators with arbitrary bounded-above iid couplings

Blake Stone — January 1, 2027

## Abstract

The entire spectrum of the one-dimensional stationary Sabot–Zeng random Schrödinger operator is localized for every iid law of positive edge couplings bounded above, with no lower ellipticity assumption and no inverse moment requirement. When some inverse moment exists, a variable-conductance inverse-Gaussian gauge produces iid unimodular transfers; all nonzero energies have a strongly irreducible noncompact transfer group, and an independent last edge controls the actual finite-volume Green denominator. When no inverse moment exists, a different argument uses sufficiently weak edges on a sequence of scales, a simultaneous conditional Hölder Wegner estimate for all subintervals, and deterministic resolvent identities. Both cases give initial suitability at every energy, and the discrete bootstrap multiscale theorem yields pure point spectrum, exponential eigenfunctions, and strong averaged dynamical localization on every compact energy interval. The result uses the actual joint conductance and potential law, and does not assume independent site disorder.

## 1. Model and claim

Let \((W_i)_{i\in\mathbb Z}\) be iid with \(0<W_i\le M<\infty\) almost surely; \(W_i\) is the edge weight between \(i\) and \(i+1\). Conditionally on the entire weight field, take the stationary auxiliary Sabot–Zeng potential \((\beta_i)\). We use the unnormalized self-adjoint operator
\[
 (Hf)_i=-W_i f_{i+1}-W_{i-1}f_{i-1}+2\beta_i f_i .
 \tag{1}
\]
There is no deterministic normalization by \(W\) for random weights. Its offdiagonal part is bounded in norm by \(2M\); thus finite-support vectors are an operator core of the self-adjoint realization on the diagonal multiplication domain. It is nonnegative, since every principal finite restriction is positive definite almost surely under the exact conditional law.

**Theorem.** In the above model the spectral measures of \(H\) are almost surely pure point, with exponentially decaying eigenfunctions. For every compact energy interval \(I\subset\mathbb R\), every \(p\ge0\), and every \(x\in\mathbb Z\),
\[
 \mathbb E\left[\sup_{\|g\|_\infty\le1}
 \sum_y(1+|y-x|)^p
  |\langle\delta_y,g(H)1_I(H)\delta_x\rangle|^2\right]<\infty ,
 \tag{2}
\]
where \(g\) ranges over bounded Borel functions. This holds for **every** strictly positive bounded-above iid law, including laws for which \(\mathbb E W_0^{-q}=\infty\) for all \(q>0\). No claim of uniform localization constants across laws or unbounded energy regions is made.

If some inverse moment is finite, the usual appropriately normalized determinant-one Jacobi transfer cocycle has positive Lyapunov exponent at every nonzero real energy; our proof uses a direct finite-volume consequence of its iid realization. If no inverse moment is finite, we do not assert finite Lyapunov exponents or use a transfer moment theorem.

This is a random-weight strengthening of the constant-coupling full-spectrum result [C]. It complements [R], which proves the square-root IDS law in dimension one for *all* positive iid edge weights (even unbounded above), and the associated all-weight zero-energy Green moments. Those zero-energy conclusions do not by themselves imply full-spectrum dynamical localization for general random weights. The present upper boundedness assumption is used in the deterministic hopping-boundary constants of the multiscale theorem.

## 2. Exact iid edge factors and conditional spectral averaging

Given \(W_i=w\), let \(A_i\) have density
\[
 \rho_w(a)=\sqrt{\frac{w}{2\pi}}\,
 a^{-3/2}\exp[-\tfrac w2(a+a^{-1}-2)],\qquad a>0 ,
 \tag{3}
\]
and take these variables conditionally independently. Then the pairs \((W_i,A_i)\) are iid. The elementary inverse-Gaussian integral
\[
 \mathbb E[e^{-\frac w2(sA+t/A)}\mid W=w]
  =(1+t)^{-1/2}e^{-w(\sqrt{(1+s)(1+t)}-1)}
 \quad(s,t\ge0)
 \tag{4}
\]
shows the exact representation
\[
       2\beta_i=W_iA_i+W_{i-1}A_{i-1}^{-1}.
 \tag{5}
\]
Indeed multiplying (4) with \(s=\lambda_i,t=\lambda_{i+1}\) for each edge gives, conditionally on the full \(W\), precisely
\[
 \mathbb E[e^{-\sum_i\lambda_i\beta_i}\mid W]
 =\prod_i(1+\lambda_i)^{-1/2}
   \exp[-\sum_i W_i(\sqrt{(1+\lambda_i)(1+\lambda_{i+1})}-1)]
\]
for every finitely supported nonnegative \(\lambda\). This is [SZ, Proposition 1] and [D, Eq. (3)]. Uniqueness of finite-dimensional Laplace transforms proves equality of the entire conditional laws. In particular all joint variables, including the hopping, are stationary, ergodic, and independent as families on finite intervals with disjoint incident edge sets. Intervals separated by at least one unused lattice site have disjoint incident sets. The independent inverse-Gaussian tree construction has classical antecedents [ST]; the stationary oriented representation is verified directly above.

We need a uniform Wegner bound at *every* energy, even conditionally on all weights. For a finite nonempty \(F\subset\mathbb Z\), write \(H_F\) for the principal restriction. Given the full \(W\) and the off-site potentials on \(F\setminus i\), let \(B=H_{F\setminus i}\), let \(w\) be the column of nonnegative internal hopping amplitudes at \(i\), and define
\[
 Y=2\beta_i-w^*B^{-1}w>0 .
\]
The conditional law has density
\[
 p_b(y)=(2\pi y)^{-1/2}\exp[-(y-b)^2/(2y)]
          \le (2\pi y)^{-1/2}\qquad (y>0),
 \tag{6}
\]
where \(b=\eta_i+w^*B^{-1}\eta_{F\setminus i}\ge0\) and \(\eta_j\) is its exterior edge-weight sum. This is the elementary Schur calculation from the exact finite density in [D, Theorem 4 and Lemma 16, Eqs. (69)–(73)]; it holds with arbitrary weights and the explicit exterior term at site \(i\). Positive definiteness and the nonpositive offdiagonals give \(B^{-1}\) entrywise nonnegative, e.g. by the finite nonnegative path series. Empty blocks are assigned zero terms. Thus neither the parameter \(b\) nor constants in (6) require a bound on the weights.

Conditioned on the other variables, \(H_F=D+Y|\delta_i\rangle\langle\delta_i|\) for a fixed real symmetric matrix \(D\). For any interval \(J\) of positive length \(u\), ordinary rank-one spectral averaging gives
\[
 \int_{\mathbb R}\langle\delta_i,1_J(D+y|\delta_i\rangle\langle\delta_i|)
                                        \delta_i\rangle\,dy\le u.
 \tag{7}
\]
Endpoints do not affect the bound. For completeness, for \(z\) in the upper half-plane the diagonal resolvent of the rank-one family has the form \(1/(y-\zeta(z))\) with \(\operatorname{Im}\zeta(z)>0\) by the finite Schur complement. Its imaginary part integrated over \(y\in\mathbb R\) equals \(\pi\). Integrate in the real part of \(z\) over an enlarged interval, apply Tonelli and Fatou to the spectral resolution as the imaginary part goes to zero, then decrease the enlargement to \(J\). This yields (7).

For \(0<y<u\), bound the spectral weight by 1 and integrate (6), giving \(\sqrt{2u/\pi}\). For \(y\ge u\), the density is at most \(1/\sqrt{2\pi u}\), so (7) bounds that part by \(\sqrt{u/(2\pi)}\). Therefore with a universal constant \(C\),
\[
 \mathbb E[\operatorname{Tr}1_J(H_F)\mid W]\le C|F|\sqrt{|J|}.
 \tag{8}
\]
The expectation is over the actual potential conditionally on the given weight field. It follows by the sum over sites and the law of total expectation after each conditional estimate. In particular
\[
 \mathbb P\{\|(H_F-e)^{-1}\|>L^K\mid W\}
       \le C'|F|L^{-K/2}\qquad(L\ge1) .
 \tag{9}
\]
We set the inverse norm to infinity if it fails to exist. For fixed deterministic \(e\) the exceptional event of equality to an eigenvalue has probability zero, either by (8) as the interval shrinks or the conditional absolutely continuous finite density. This bound is uniform over \(e\in\mathbb R\), \(F\), and every weight array. In particular no finite inverse moment is needed for this step.

## 3. Case of some finite inverse moment: iid Jacobi transfers

Suppose \(\mathbb E W_0^{-q_0}<\infty\) for some \(q_0>0\). For a real solution \(Hu=eu\), the gauge
\[
 v_{i-1}=W_{i-1}(A_{i-1}^{-1}u_i-u_{i-1})
\]
satisfies
\[
 \binom{u_{i+1}}{v_i}
 =M_{W_i,A_i}(e)\binom{u_i}{v_{i-1}},
 \quad
 M_{w,a}(e)=\begin{pmatrix}a-e/w&1/w\\-e/a&1/a\end{pmatrix},
 \qquad\det M_{w,a}(e)=1 .
 \tag{10}
\]
This follows by substituting (5) into (1); the second coordinate is \(v_i=W_i(u_{i+1}/A_i-u_i)\). In the conventional determinant-one Jacobi coordinates \((u_i,W_{i-1}u_{i-1})\), the transition is conjugate via endpoint matrices \(\left(\begin{smallmatrix}1&0\\ W_{i-1}/A_{i-1}&-1\end{smallmatrix}\right)\), which are their own inverses.

Here the transfer matrices are iid at each fixed \(e\). They have some positive norm moment. To verify this precisely, substitute \(a=wt\) into (3):
\[
 \rho_w(wt)w=(2\pi)^{-1/2}t^{-3/2}
       e^{-1/(2t)-w^2t/2+w}.
 \tag{11}
\]
For every \(q\ge0\), it follows from \(0<w\le M\) that
\[
 \mathbb E[A^{-q}\mid W=w]\le C_{M,q} w^{-q}.
\]
The remaining integral \(\int_0^\infty t^{-q-3/2}e^{-1/(2t)}dt\) is finite. For \(0<q\le1\), strict Jensen or concavity gives \(\mathbb E[A^q\mid W=w]\le1\) because \(\mathbb E[A\mid W=w]=1\). Choosing \(0<q\le\min(1,q_0)\) therefore bounds \(\mathbb E\|M_{W,A}(e)\|^q\) by a finite constant. The inverse norm is equal to the norm in dimension two with Euclidean norm, since the determinant is one. Endpoint gauges have finite positive moments as well; their log-norm correction divided by length tends to zero almost surely by exponential log tails and Borel–Cantelli.

Fix \(e\ne0\). Choose any support point \(w>0\) of the weight distribution. For this fixed \(w\), every \(a>0\) is in the corresponding pair support because the conditional density (3) is jointly continuous and strictly positive at \((w,a)\); every sufficiently small neighborhood of \(w\) has positive probability. Thus the matrix support contains all \(M_{w,a}(e)\), \(a>0\), for this fixed \(w\). The subgroup generated by it is noncompact since their norms are unbounded as \(a\to\infty\). Any finite invariant projective set would have a constant image as \(a\) varies through this connected interval. Writing \(z=y-ex\), the image of the line representative \((x,y)\) is \((ax+z/w,z/a)\). If \(z\ne0\), the ratio of the first to second coordinates is \(a^2x/z+a/w\), nonconstant. If \(z=0\), the image is \([1:0]\) and this latter line has \(z=-e\ne0\). No finite set is invariant. Proximality also follows from trace \(a-e/w+1/a>2\) for large \(a\). Furstenberg's theorem therefore gives a positive exponent and unique projective stationary law.

The argument of [C, §4] for uniform directional growth applies under some finite positive norm moment, not only all moments: in its Taylor step choose the initial admissible tilt smaller than half of that moment so that \(X^2e^{s|X|}\) is uniformly integrable over a fixed block of length \(N\). To recall the complete mechanism, the projective transition is Feller, its norm cocycle mean is continuous by integrable log-norm domination, and the uniform Cesàro time average of that mean converges to the positive Furstenberg integral; otherwise a weak limit of the empirical projective measures would be a different stationary law. For a sufficiently large fixed \(N\), the infimum over starting unit vectors of the expected block log-growth is strictly positive. Taylor's inequality for the negative power of that norm, with the just verified moment, gives a uniform strict upper bound \(r<1\) for the expected negative power. Conditioning and iterating iid blocks, and bounding a bounded remaining number of factors by their inverse norm moments, proves constants \(\kappa,c,C>0\) with
\[
 \sup_{\|z\|=1}\mathbb P\{\|M_n\cdots M_1 z\|<e^{\kappa n}\}
        \le Ce^{-cn}.
 \tag{12}
\]
Here \(M_j\) are iid with law (10) at the chosen energy. All constants may depend on \(e\) and the weight distribution.

The variable hopping in the endpoint Green denominator also requires independent control. Let \(X=WA\). Uniformly in real unit vectors \((x,y)\), there exist \(\alpha>0,C_e<\infty\) depending on the inverse moment and \(e,M\) such that
\[
 \mathbb P(|Xx+y-ex|\le\varepsilon)\le C_e\varepsilon^\alpha,\qquad
 0<\varepsilon\le1.
 \tag{13}
\]
Indeed \(\mathbb E X=\mathbb E W\le M\). On the branch \(|x|<\sqrt\varepsilon/8\), the event is impossible for sufficiently small \(\varepsilon\) when \(X\le\varepsilon^{-1/2}\), since \(|y|>3/4\), \(|Xx|\le1/8\) and \(|ex|\le1/8\). Markov bounds the excluded event by \(M\sqrt\varepsilon\). On the other branch, condition on \(W=w\ge\varepsilon^{1/8}\). Equation (11) implies the conditional density of \(X=wA=w^2t\) is bounded by \(C_M w^{-2}\), since the displayed \(t\)-density is uniformly bounded in \(w\le M\). Thus its density on this branch is at most \(C_M\varepsilon^{-1/4}\), and the small interval of length \(2\varepsilon/|x|\le16\sqrt\varepsilon\) has probability at most \(16C_M\varepsilon^{1/4}\). Finally \(\mathbb P(W<\varepsilon^{1/8})\le\mathbb E W^{-q_0}\varepsilon^{q_0/8}\). Take \(\alpha=\min(1/4,q_0/8)\) and enlarge the constant for all \(0<\varepsilon\le1\).

Let \([a,b]\) be a finite integer interval. The left Dirichlet solution \(u_{a-1}=0,u_a=1\) computed from (1),(5) has at \(x\in[a,b]\) nonzero state \(z_x=(u_x,v_{x-1})\) measurable in the pairs from index \(a-1\) through \(x-1\); all pairs from \(x\) onward are independent of it. The exact endpoint identity is
\[
 (H_{[a,b]}-e)^{-1}(x,b)=\frac{u_x}{W_b u_{b+1}} .
 \tag{14}
\]
Substituting this column into the matrix yields zero residual at sites \(<b\) and unit residual at \(b\), because the removed outside hopping term was \(-W_bu_{b+1}\). It is therefore the actual principal Green entry. The event that this denominator vanishes for deterministic \(e\) has probability zero by (8).

Let \(n=b-x\). Apply (12) to the \(n\) factors through index \(b-1\), independently of \(z_x\), to get \(\|z_b\|\ge e^{\kappa n}\|z_x\|\) except with exponentially small probability. The last pair is independent of \(z_b\), and (10) gives \(W_bu_{b+1}=W_b A_b u_b+v_{b-1}-e u_b\). Equation (13), with \(\varepsilon=e^{-\kappa n/2}\), shows \(|W_bu_{b+1}|\ge e^{-\kappa n/2}\|z_b\|\) except with exponentially small probability. Since \(|u_x|\le\|z_x\|\), we obtain
\[
 \mathbb P\{|(H_{[a,b]}-e)^{-1}(x,b)|>e^{-\kappa n/2}\}
       \le Ce^{-cn}.
 \tag{15}
\]
The corresponding left-end estimate follows by reflection invariance of the *joint* stationary weight-potential law: the coupling law is iid, and its exact conditional Laplace transform is invariant under simultaneous reflection of the vertices and corresponding edge indices. This does not assume independence of the two reflected representations.

For a box of sufficiently large length, a union bound over all inner-third sites and both endpoint choices proves arbitrary polynomial suitability power, with probability tending to one, at every fixed \(e\ne0\).

At zero energy, [R, §6] gives the exact tree representation of the infinite zero Green column for arbitrary positive iid weights. In particular its normalized ratios are iid inverse-Gaussian on each arm, the root diagonal inverse is an independent Gamma source, and for \(0<s<1/2\),
\[
 \mathbb E\widehat G(x,y)^s
       =C_s(\mathbb E A_0^s)^{|x-y|}
\]
with \(\mathbb E A_0^s<1\) by strict conditional Jensen, integrated over \(W\). Finite principal inverse entries are dominated entrywise by the infinite zero Green via the positive path series and exhaustion. Thus the zero-energy estimate gives the same polynomial suitability by Markov and the union bound. This source input does not require the inverse moment used in the positive-energy transfer argument.

## 4. No finite inverse moment: use weak edges instead

Now suppose \(\mathbb E W^{-q}=\infty\) for every \(q>0\). For every \(\varepsilon>0\) there are arbitrarily small \(\delta>0\) with
\[
 p_\delta=\mathbb P(W\le\delta)\ge\delta^\varepsilon .
 \tag{16}
\]
Otherwise \(p_t<t^\varepsilon\) for all sufficiently small \(t>0\); integration of the tail \(\mathbb P(W^{-\varepsilon/2}>s)=\mathbb P(W<s^{-2/\varepsilon})\le s^{-2}\) for all sufficiently large \(s\) would give \(\mathbb EW^{-\varepsilon/2}<\infty\), a contradiction. This uses a subsequence of scales, not a uniform lower bound on the small-coupling tail.

Fix a deterministic energy \(e\in\mathbb R\) and prescribed suitability power \(\theta>0\). Choose a fixed \(K>8\), and then a sufficiently small \(\varepsilon>0\) such that \(2\varepsilon(2K+\theta+2)<1\). Along a sequence \(\delta\downarrow0\) satisfying (16), choose admissible geometric length \(L\in6\mathbb N\) with \(L\sim\delta^{-2\varepsilon}\). Take its centered principal box (there are \(L-1\) lattice sites). Between its inner third and each of its two outer endpoints is a strip of at least \(c_0L\) distinct edges for a universal \(c_0>0\), for all sufficiently large \(L\). The probability the strip contains no edge with \(W\le\delta\) is \((1-p_\delta)^{\lfloor c_0L\rfloor}\le e^{-c_0 Lp_\delta/2}\to0\), because \(Lp_\delta\gtrsim\delta^{-\varepsilon}\).

There are at most \(L^2\) nonempty contiguous subintervals of the box. By (9) and a union bound, the probability that any principal subinterval has resolvent norm greater than \(L^K\) is at most \(C L^{3-K/2}=o(1)\). No conditioning on the randomly chosen weak edges is necessary here; the event controls all possible cuts simultaneously. Hence with probability tending to one the box contains the two weak edges and all its subinterval resolvents obey the bound.

On this event choose a weak edge \((j,j+1)\) in the right strip. For any \(x\) in the inner third, \(x\le j\), and the right endpoint \(b\) satisfies \(b\ge j+1\). Let \(G\) denote the full-interval resolvent and \(G^\ell\) the resolvent of the left part created by deleting the connecting edge. The ordinary geometric resolvent identity gives
\[
 |G(x,b)|=|G^\ell(x,j)\, W_j\, G(j+1,b)|
          \le \delta L^{2K}.
 \tag{17}
\]
In the left strip use the reflected argument and its chosen weak edge. All inner sites and both boundary entries are controlled simultaneously, since the same selected cut separates the entire inner third from the endpoint. The norm of the finite boundary-by-inner array is therefore at most \(2L \delta L^{2K}\). By our choice of \(\varepsilon\),
\[
 2\delta L^{2K+1}=o(L^{-\theta}).
 \tag{18}
\]
Thus with probability tending to one on these arbitrarily large admissible scales the principal interval is \(\theta\)-suitable at \(e\). This proves the required initial estimate even when the usual integrable transfer log-norm hypotheses might fail. It is valid at zero as well as positive energies and uses no infinite-volume Green moment.

The two cases exhaust all positive random variables. In the no-moment argument only the *existence* of a sufficiently large scale is needed for bootstrap MSA, so a sequence of large scales with gaps of arbitrary size is sufficient. We do not conclude a fixed-rate suitability bound on every length from (16).

## 5. Multiscale conclusion and scope

The verification of the discrete bootstrap assumptions is the same as in [C, §6], except for the bounded random hopping and the conditional Wegner proof we have made explicit here. More precisely:

* The actual random matrix restrictions on intervals at distance at least two are independent by the iid pairs (5), and are stationary under translations.
* The deterministic Simon–Lieb and eigenfunction decay inequalities are the nearest-neighbor resolvent identities with boundary hopping norm at most \(2M\). This bound is uniform in the environment by the theorem's assumption \(W_i\le M\). They do not require a positive lower bound on hopping or a bounded diagonal potential.
* Finite principal matrix eigenvalue counts are bounded by their number of sites.
* Equation (8) gives the Hölder Wegner estimate with exponent \(1/2\) on every deterministic compact energy interval, uniformly in finite volume, hence the required event estimate. Klein's actual survey [K, Remark 4.6] explicitly allows \(Q\eta^\alpha L^d\), \(0<\alpha<1\), as the Wegner hypothesis.
* The ordinary generalized eigenfunction expansion and its strengthened trace bound are verified on the finitely supported operator core, using multiplier \(T=(1+|x|^2)^\nu,\nu>1/4\); \(T^{-1}\) is Hilbert–Schmidt, and the weighted trace of any spectral projection is bounded by the deterministic \(\operatorname{Tr}T^{-2}<\infty\). These are [K, Eqs. (4.4)–(4.5),(4.14)].

Klein's geometric convention for discrete boxes of even side \(L\) has the internal boundary belt at distance \(L/2-1\), consisting of the two lattice endpoints in dimension one ([K, Eqs. (4.21)–(4.23)]). The estimates (15) or (17) thus bound its actual inner-to-boundary norm. For every fixed \(e\ge0\), Sections 3 or 4 supply the initial suitability in [K, Theorem 5.4] at a sufficiently large multiple of 6, with any sufficiently high polynomial power and probability exceeding the required \(1-1/841\). For \(e<0\) there is no spectrum. Theorems 6.1 and 6.5 of [K] give spectral localization and the averaged Borel-functional estimate on compact intervals of the multiscale region, which now contains every spectral energy. As in [C], finite covers and the triangle inequality for weighted \(\ell^2\) norms imply (2) on every compact interval, and countable exhaustion establishes the full almost sure conclusion. This proves the theorem for all bounded-above iid positive coupling laws, including the extreme no-inverse-moment case.

No first claim is made for independent inverse-Gaussian edge laws, Furstenberg theory, spectral averaging, weak-bond estimates, or the general discrete bootstrap theorem. The distinctive content is their combined role for the correlated random-weight Sabot–Zeng potential, including the removal of **any** inverse-moment hypothesis by the second mechanism. We do not use the constant-coupling result as if it covered random hopping, and we do not transfer the deterministic Simon–Lieb constants to unbounded-above hopping. Full-spectrum localization for arbitrary positive iid couplings unbounded above is not asserted here, even though their one-dimensional zero-energy Green localization and square-root IDS are covered by [R].

## References

[SZ] C. Sabot and X. Zeng, *A random Schrödinger operator associated with the Vertex Reinforced Jump Process on infinite graphs*, J. Amer. Math. Soc. 32 (2019), 311–349. https://arxiv.org/pdf/1507.07944v4 .

[D] M. Disertori, V. Rapenne, C. Rojas-Molina and X. Zeng, *Phase transition in the integrated density of states of the Anderson model arising from a supersymmetric sigma model*, J. Spectr. Theory 15 (2025), 487–531. https://arxiv.org/pdf/2211.10268v4 . The finite potential law, conditional Schur density and original Open Question 3.

[ST] C. Sabot and P. Tarrès, *Edge-reinforced random walk, vertex-reinforced jump process and the supersymmetric hyperbolic sigma model*, J. Eur. Math. Soc. 17 (2015), 2353–2378, remark after Theorem 2, p.2358, the independent inverse-Gaussian tree law.

[K] A. Klein, *Multiscale analysis and localization of random operators*, author revised lecture notes mp_arc 04-1, https://web.ma.utexas.edu/mp_arc/c/04/04-1.pdf . Remark 4.6 and Theorems 5.4, 6.1, 6.5.

[C] B. Stone, *Full-spectrum localization of the one-dimensional Sabot–Zeng operator by independent inverse-Gaussian transfer matrices*, January 1, 2027. https://github.com/blakestone-x/math/blob/da725ec7a8979c19fb174698fd3022a0f434bd31/Mathematical-Physics/DisertoriRapenneRojasMolinaZeng-SabotZeng-ConjecturedSquareRootIDS-ExactLocalizedSpectralBottom-20270101/OneDimensionalFullSpectrumLocalization-IidInverseGaussianTransfers/paper.md . §§3–6. The stationary constant-coupling gauge, uniform directional-growth proof and exact multiscale hypotheses are antecedents.

[R] B. Stone, *Exact square-root IDS criterion for the Sabot–Zeng random potential with arbitrary iid couplings*, January 1, 2027. https://github.com/blakestone-x/math/blob/446857cf84cb5e593051db1c871395e7f29602c2/Mathematical-Physics/DisertoriRapenneRojasMolinaZeng-SabotZeng-ConjecturedSquareRootIDS-ExactLocalizedSpectralBottom-20270101/ArbitraryIidCouplings-ExactSquareRootIDS-Criterion/paper.md . §6 moment-free one-dimensional normalized column and independent Gamma root.
