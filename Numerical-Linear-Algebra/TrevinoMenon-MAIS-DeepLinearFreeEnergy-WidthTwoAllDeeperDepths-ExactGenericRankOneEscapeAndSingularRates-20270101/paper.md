# Exact generic escape asymptotics for the deeper two-by-two free-energy completion flow

## From generic unboundedness to divergence, zero loss, rank-one direction and two sharp singular-value scales

**Abstract.** Treviño proved in October 2026 that at every width \(d\ge2\) and depth \(N>2\), almost every full-rank trajectory of the entropy-regularized diagonal-completion flow is unbounded. His §12.4 explicitly leaves open whether the norm actually diverges, whether the loss tends to zero, whether the normalized direction converges, and the possible singular-value escape behavior. We resolve these generic long-time questions at width two for every integer depth \(N>2\). In fact every unbounded full-rank orbit whose initial symmetric and antisymmetric off-diagonal components are nonzero has the conclusions. For every fixed inverse temperature \(\beta>0\) the top singular value satisfies \(\sigma_1(t)\sim [2(N-1)t/(N\beta)]^{N/2}\), while the smaller singular value satisfies \(\sigma_2(t)\sim C(W_0,N,\beta)t^{N/(2(N-1))}\) with a finite strictly positive coefficient. The observed diagonal converges to \((1,1)\), one off-diagonal entry has the top singular-value scale, and the other has the distinct smaller but diverging scale. The normalized limit is an explicitly selected signed off-diagonal matrix unit of rank one, with no large returns. The free energy has a precise logarithmic asymptotic. The proof separates the two planar conformal angles, derives a stable trace-residual equation, and uses a sign-sensitive entropy-ratio estimate including a separate near-collision argument in the negative-determinant chamber. It imports Treviño's generic-unboundedness and forward-completeness theorems rather than claiming them again. Our separate width-two depth-two result has a different linear two-scale-free escape law and is explicitly distinguished. We do not claim analogous asymptotics at arbitrary width or all nongeneric initial conditions.

## 1. Model, source and statements

Throughout this paper the matrix width is **two**, the depth is a fixed integer \(N>2\), and the inverse temperature \(\beta>0\) is fixed. Time is denoted \(t\ge0\). The observed-diagonal loss is
\[
 E(W)=\tfrac12[(W_{11}-1)^2+(W_{22}-1)^2],\qquad
 D(W)=\operatorname{diag}(1-W_{11},1-W_{22}).
\]
For full-rank real \(W\), let \(s_1,s_2\) denote its two positive singular values. Write the depth-\(N\) inverse metric operator
\[
 \mathcal A_W(Z)=\sum_{k=1}^N(WW^T)^{(N-k)/N}Z(W^TW)^{(k-1)/N}.
 \tag{1}
\]
The Menon–Yu fiber entropy, with its additive geometric constant omitted, is
\[
 S_N(W)=\frac12\log\left(\sum_{j=0}^{N-1}s_1^{2(N-1-j)/N}s_2^{2j/N}\right).
 \tag{2}
\]
This is exactly their entropy ratio \(\frac12\log[(s_1^2-s_2^2)/(s_1^{2/N}-s_2^{2/N})]\), continuously expressed at equal singular values by the finite sum. The deterministic free-energy flow is
\[
 F_\beta=E-\beta^{-1}S_N,\qquad
 W'=\mathcal A_W(D+\beta^{-1}\nabla S_N),
 \tag{3}
\]
where \(\nabla\) is the ordinary Frobenius gradient. These are the formulas of Menon [1, Eq. (6.2), §12], Chen–Kotwal–Menon [2], and Treviño [3, Eqs. (3),(5),(10)]; they are not stochastic Langevin dynamics. An additive entropy normalization shifts only the stated constant of the free-energy asymptotic.

Treviño [3, Theorem 1.1] proves in arbitrary width \(d\ge2\) and depth \(N>2\) that every full-rank solution exists globally and stays in the full-rank domain at finite time, that the free energy is unbounded below and all its full-rank critical points are hyperbolic saddles, that no finite rank-deficient limit occurs, and that almost every full-rank initialization has an unbounded forward orbit. His §12.4 explicitly distinguishes this from convergence to infinity, vanishing completion loss, convergence of normalized direction, and classification of singular-value escape. Those are the next questions treated here in width two.

Define for the initial matrix
\[
 Y_0=(W_{21}(0)-W_{12}(0))/2,\qquad V_0=(W_{21}(0)+W_{12}(0))/2 .
\]
Our deterministic hypothesis is that the forward orbit of (3) is unbounded and \(Y_0 V_0\ne0\). By [3, Theorem 1.1] and exclusion of two linear hyperplanes this holds for Lebesgue almost every full-rank initial matrix. In particular it holds almost surely under any absolutely continuous full-rank initialization, including direct end-to-end \(\delta G\) with Gaussian entries at each fixed \(\delta>0\). We do not claim a simultaneous small-\(\delta\) shadow-time theorem for deeper depths here.

**Theorem.** Put
\[
 K=\frac{2(N-1)}{N\beta},\qquad \eta=\operatorname{sgn}V_0,\qquad
 \varepsilon=\operatorname{sgn}\det W_0 .
 \tag{4}
\]
For every unbounded orbit satisfying \(Y_0 V_0\ne0\),
\[
 \begin{split}
 W_{11}(t),W_{22}(t)&\longrightarrow1,\qquad E(W(t))\longrightarrow0,\\
 s_1(t)&\sim (Kt)^{N/2},\\
 s_2(t)&\sim C\,t^{N/[2(N-1)]},\qquad 0<C=C(W_0,N,\beta)<\infty .
 \end{split}                                                     \tag{5}
\]
In particular the two singular values both diverge, but \(s_2/s_1\to0\). If \(Y_0,V_0\) have the same sign, then
\[
 W_{21}(t)\sim\eta\,s_1(t),\qquad
 W_{12}(t)\sim-\eta\varepsilon\,s_2(t),\qquad
 W(t)/\|W(t)\|_F\longrightarrow \eta E_{21}.
 \tag{6}
\]
If they have opposite signs, exchange the positions \(12\) and \(21\) in (6). Here \(E_{ij}\) is the corresponding matrix unit. Consequently the normalized escape direction always has rank one, whereas the actual matrix has rank two at all finite times and both singular values grow without bound. No large returns in norm occur. The free-energy limit is
\[
 F_\beta(W(t))+\frac{N-1}{2\beta}\log t
 \longrightarrow -\frac{N-1}{2\beta}\log K .
 \tag{7}
\]
Changing the entropy constant in (2) only changes the additive constant in (7).

These exact long-time solutions to [3, §12.4] are at fixed width two. The finite-temperature depth-two case, with different asymptotic rates and exceptional rank-boundary phase, is treated in our separate [4]. Menon's broader free-energy questions [1, §14.2] and their explicit Gaussian specialization [5, Problem 1(c)] motivated both. We do not assert classification of all deeper nongeneric initial points or arbitrary widths. In particular the almost-everywhere unboundedness used here is prior [3]; the new result is the deterministic asymptotic upgrade for those unbounded orbits with nonzero off-diagonal components.

## 2. Global signed singular chart and exact angular equations

Express a real two-by-two matrix by its conformal and anticonformal coordinates:
\[
 W=\begin{pmatrix}x+u&v-y\\v+y&x-u\end{pmatrix},\qquad
 z=x+iy,\quad w=u+iv .
 \tag{8}
\]
As a real-linear map of the complex plane it is \(\zeta\mapsto z\zeta+w\bar\zeta\). In particular if \(z,w\ne0\), define
\[
 a=|z|+|w|,\quad b=|z|-|w|,\quad
 s=a+b=2|z|,\quad q=a-b=2|w|,\qquad
 \theta=\arg z,\quad \varphi=\arg w .
 \tag{9}
\]
Then \(a>|b|\), \(a>0\), and \(b\ne0\) on the full-rank domain. The singular values are \(a\) and \(u_*:=|b|\), with \(\operatorname{sgn}b=\varepsilon=\operatorname{sgn}\det W\) because \(\det W=|z|^2-|w|^2=ab\). We use \(u_*\) for the smaller singular value to distinguish it from the real anticonformal coordinate \(u\) in (8).

The chart can be chosen continuously along every trajectory of our theorem. Indeed the vector field (3) is equivariant under \(W\mapsto W^T\), and under conjugation by \(J=\operatorname{diag}(1,-1)\), since both the diagonal loss and the spectral entropy have these symmetries, and formula (1) intertwines them. Hence the hyperplanes \(y=0\) (fixed by transpose) and \(v=0\) (fixed by \(W\mapsto J W^T J\)) are invariant. On the full-rank domain the vector field is smooth, including coinciding singular values (positive matrix powers are smooth and the symmetric spectral entropy can be expressed via positive matrix invariants, or use its smoothness already proved in [3]). Uniqueness, including local backward uniqueness, therefore prevents an orbit with initially nonzero \(y,v\) from meeting either hyperplane at a finite time. The full-rank condition at finite time is supplied by [3]. Thus \(y,v\) preserve their nonzero signs, \(z,w\ne0\) at all finite times, and \(a>|b|>0\) always. This rules out singular-value collisions by actual geometric invariance, not by presuming simple singular values from genericity at time zero.

Choose continuous angle lifts, put \(\alpha=(\theta+\varphi)/2,\ \omega=(\varphi-\theta)/2\), and let \(R_\alpha,R_\omega\) be proper planar rotations. The signed SVD is
\[
 W=R_\alpha\operatorname{diag}(a,b)R_\omega^T .
\]
This follows from the conformal action: the conformal coefficient of this expression is \((a+b)e^{i(\alpha-\omega)}/2=z\), and the anticonformal one is \((a-b)e^{i(\alpha+\omega)}/2=w\).

For the remainder set
\[
 p=2-2/N,\quad h=p-1=1-2/N>0,\quad
 M=\sum_{j=0}^{N-1}a^{2(N-1-j)/N}u_*^{2j/N},
 \quad C=\cos\varphi,\quad c=\cos\theta,\quad e=1-sc/2 .
 \tag{10}
\]
The diagonal trace is \(W_{11}+W_{22}=sc\) and diagonal difference \(W_{11}-W_{22}=qC\). In particular
\[
 E=e^2+(qC/2)^2,\qquad
 D=eI-\tfrac12 qC J,\qquad a^p\le M\le N a^p.
 \tag{11}
\]
The inverse metric in signed SVD coordinates has diagonal coefficients \(N a^p,N u_*^p\) and both off-diagonal coefficients \(M\) (the sum in (1) is symmetric after reversing its index). The entropy gradient is diagonal in these coordinates, with entries \(g_a,\varepsilon g_u\) where
\[
 g_a=\partial_a(\tfrac12\log M),\quad
 g_u=\partial_{u_*}(\tfrac12\log M).
 \tag{12}
\]
In the moving bases the driver \(D\) is \(eR_{-\theta}-(qC/2)R_{-\varphi}J\). Its diagonal entries are \(ec-qC^2/2,\ ec+qC^2/2\). Its off-diagonal entries are \(e\sin\theta+(qC/2)\sin\varphi,\ -e\sin\theta+(qC/2)\sin\varphi\). Matching the differentiated signed SVD (the off-diagonal entries of the derivative are \(-b\alpha'+a\omega'\), \(a\alpha'-b\omega'\)) gives
\[
 \begin{aligned}
 a'&=Na^p(ec-qC^2/2+\beta^{-1}g_a),\\
 b'&=Nu_*^p(ec+qC^2/2+\beta^{-1}\varepsilon g_u),\\
 \theta'&=-2M e\sin\theta/s,\qquad
 \varphi'=M C\sin\varphi .
 \end{aligned}                                                    \tag{13}
\]
For the angular identities subtract and add the off-diagonal equalities, using \(\theta=\alpha-\omega,\varphi=\alpha+\omega\) and \(s,q>0\). The factors of two from the observed trace and difference are as in (11). The entropy affects only the singular magnitudes directly, so these angular equations are exact at every finite time. In particular
\[
 C'=-M(1-C^2)C,\qquad c'=2M e(1-c^2)/s .
 \tag{14}
\]
These scalar angular equations will control the completion loss.

Define further
\[
 r=u_*/a\in(0,1),\quad \xi=r^{2/N},\quad
 B(r)=\frac{\sum_{j=0}^{N-1}j\,\xi^j}{\sum_{j=0}^{N-1}\xi^j},\quad
 A(r)=N-1-B(r).
 \tag{15}
\]
They give the exact entropy derivatives
\[
 g_a=\frac{A(r)}{Na},\qquad
 g_u=\frac{B(r)}{Nu_*}.
\]
The elementary estimates
\[
 0<B(r)<(N-1)/2<A(r)<N-1,\quad B(r)\le C_N r^{2/N},\quad
 B(r)=r^{2/N}+O_N(r^{4/N})\quad(r\to0)
 \tag{16}
\]
follow from summing the geometric weights (the mean is below the uniform mean, by pairing indices equidistant from \((N-1)/2\), or its derivative is positive in \(\xi\)). In particular
\[
 g_a\asymp_N a^{-1},\quad
 u_*^p g_u\le C_N a^{-2/N}u_*\le C_N a^{p-1},\quad
 a^p g_a\le C_N a^{p-1}.
 \tag{17}
\]
All later entropy estimates are consequences of these explicit formulas; no uniform approximation near a vanishing or repeated singular value is assumed.

## 3. Control of the loss and actual divergence

We start with two coarse bounds on \(a\), using the prior full-rank trajectory theorem [3]. The free energy decreases along the Riemannian gradient flow. Since \(E\ge0\), it follows that \(S_N(W(t))\ge-\beta F_\beta(W_0)\). By (2),(10), \(M\le N a^p\), so
\[
 a(t)\ge a_{\min}>0 \quad\text{for all }t\ge0 .
 \tag{18}
\]
The constant may depend on the initial matrix and fixed parameters. We also use the radial metric length estimate [3, Lemmas 9.1–9.2]:
\[
 \sqrt N\, |a(t)^{1/N}-a(0)^{1/N}|
 \le \operatorname{Length}_{g^N}(W|_{[0,t]}),\qquad
 \operatorname{Length}_{g^N}(W|_{[0,t]})^2
 \le t(F_\beta(W_0)-F_\beta(W(t))).
\]
Since \(E\ge0\) and \(S_N\le C_N+(p/2)\log a\), this implies when \(a(t)\) is sufficiently large,
\[
 a(t)^{2/N}\le C t(1+\log a(t)).
\]
Using \(1+\log a\le C_N a^{1/N}\) for \(a\ge1\), and absorbing bounded \(a\) into the constants, gives the crude global polynomial growth bound
\[
 a(t)\le C(1+t)^N .
 \tag{19}
\]
This argument is only an application of the prior radial length bound to a globally defined trajectory; it makes no new completeness claim.

By (14), \(|C(0)|<1\) because \(v(0)\ne0\). Its magnitude is nonincreasing, and \(M\ge a_{\min}^p\). Integration of the scalar equation gives
\[
 |C(t)|\le C_0\exp(-c_0 t)
 \tag{20}
\]
for finite constants \(C_0,c_0>0\) (with \(C_0=0\) if \(C=0\) initially). Indeed \(1-C^2\ge1-C(0)^2>0\). Since \(q\le2a\) and (19) is polynomial, \(qC\to0\) exponentially times a polynomial. Thus the difference of the observed diagonal entries tends to zero already, and \(q C^2\) is negligible compared with any polynomial negative power of \(a\) or \(t\).

To control the trace, differentiate \(sc\) using (13)–(14). One obtains
\[
 (sc)'=Q e+J,\quad
 Q=N(a^p+u_*^p)c^2+2M(1-c^2)\ge c_N a^p ,
 \quad
 J=Nc\left[-\tfrac12 q C^2(a^p-u_*^p)+
               \beta^{-1}(a^p g_a+\varepsilon u_*^p g_u)\right].
 \tag{21}
\]
The coefficient bound follows because \(N(a^p+u_*^p)\ge N a^p\), \(2M\ge2 a^p\), and \(c^2+(1-c^2)=1\). From (17) and \(q\le2a\),
\[
 |J|/Q\le C |c|(a C^2+1/a)\le C(a C^2+1/a).
 \tag{22}
\]
Here and below constants may depend on \(N,\beta,W_0\) and are finite. Since \(e=1-sc/2\), its exact scalar evolution is \(e'=-Q e/2-J/2\). The ratio in (22) is bounded uniformly by (18)–(20), and \(Q\) is bounded below by a positive constant. A comparison or variation-of-constants argument shows \(e\) stays bounded. Explicitly for \(|J|/Q\le B_0\), the forcing in the equation with coefficient \(Q/2\) has magnitude at most \((Q/2)B_0\), so \(|e(t)|\le\max(|e(0)|,B_0)\). Together with (11),(19),(20), this proves \(E(W(t))\) is bounded on the entire orbit.

The orbit is unbounded by our deterministic hypothesis. Hence a sequence of times has \(a\to\infty\). Along such a sequence \(S_N=\tfrac12\log M\ge(p/2)\log a\to\infty\), since \(M\ge a^p\), while \(E\) is bounded. Thus \(F_\beta\to-\infty\) along the sequence. Monotone decrease of \(F_\beta\) implies \(F_\beta(W(t))\to-\infty\) along the full time axis. But its lower bound \(F_\beta\ge-\beta^{-1}(C_N+(p/2)\log a)\) shows that necessarily
\[
 a(t)\longrightarrow+\infty .
 \tag{23}
\]
Unboundedness has thereby become actual divergence without returns. Now the ratio bound (22) tends to zero. The same scalar stability estimate for \(e'=-Qe/2-J/2\), starting at arbitrarily late times with forcing ratio uniformly small and \(Q\) bounded below, gives \(e(t)\to0\). For any tolerance choose a time after which \(|J|/Q\) is within it, and the transient is exponentially decreasing by the lower coefficient bound. Thus
\[
 sc\to2,\qquad qC\to0,\qquad E(W(t))\to0 .
 \tag{24}
\]
This proves the divergence and loss portions without any assumption on the eventual singular-value ratio.

We need a sharper trace bound for subsequent asymptotics. From the first equation (13), the already established boundedness of \(e\), the exponentially small \(qC^2\) and (17), we have \(|a'/a|\le C a^{p-1}\) for all sufficiently late times. Set \(z_e=a e\). Then
\[
 z_e'=(a'/a-Q/2)z_e-aJ/2 .
\]
As \(a\to\infty\), \(|a'/a|\le C a^{p-1}\) is at most \(Q/4\) eventually because \(Q\ge c_N a^p\). Also \(|aJ|/Q\le C(a^2 C^2+1)\) by (22), bounded uniformly. Applying the same stable scalar comparison to \(z_e\), with damping at least \(Q/4\) and forcing bounded by a constant times \(Q/4\), yields
\[
 |e(t)|\le C/a(t) \quad\text{for all sufficiently late }t .
 \tag{25}
\]
It follows from (13), \(qC^2=O(1/a)\) by (19)–(20), and (17) that \(|a'|\le C a^{p-1}\). Integration of the derivative of \(a^{2/N}\) gives the improved polynomial bound
\[
 a(t)\le C(1+t)^{N/2},\qquad
 \int^\infty a(t)^{-2/N}\,dt=\infty .
 \tag{26}
\]
For the integral use the upper bound \(a^{-2/N}\ge c/(1+t)\). Neither bound supposes monotonicity of the top singular value. Both will be used to exclude the almost-colliding signed singular branch in the negative determinant component.

## 4. The signed sum \(s=a+b\) must diverge

When \(\varepsilon=+1\) this is immediate from \(s=a+u_*\ge a\to\infty\). The negative-determinant case \(\varepsilon=-1\) has \(s=a-u_*>0\) and requires a separate argument because a large norm does not imply a large signed sum. This is also the branch where the coefficient in the conformal angle equation could otherwise become problematic.

Recall \(y=(s/2)\sin\theta\ne0\) for all finite times by §2. Logarithmically differentiating its magnitude and using (13) gives, for \(\varepsilon=-1\),
\[
 \begin{split}
 (\log|y|)'={}&\frac{N(a^p+u_*^p)-2M}{s}\,ec
 -\frac{Nq C^2(a^p-u_*^p)}{2s}\\
 &+\frac{N}{\beta s}(a^p g_a-u_*^p g_u).
 \end{split}                                                     \tag{27}
\]
Indeed \(s'=a'+b'\), and the angular contribution to \((\log|y|)'\) is \(\theta'\cot\theta=-2M ec/s\). This identity holds on the entire negative chamber, including when \(c=0\), since \(\sin\theta\ne0\).

There is a uniform positive entropy lower bound in (27):
\[
 a^p g_a-u_*^p g_u
 =\frac{a^{p-1}}N(A-r^{p-1}B)
 \ge c_N a^{p-1}(1-r)=c_N s\,a^{p-2}.
 \tag{28}
\]
To prove it note \(A\ge B\) and \(A\ge(N-1)/2\), so
\(A-r^h B\ge A(1-r^h)\ge (N-1)h(1-r)/2\)
as \(h=p-1\in(0,1)\), since concavity gives \(r^h\le1+h(r-1)\). This also proves strict positivity arbitrarily near \(r=1\).

We compare the other coefficients at near-equal singular values. On \(r\in[1/2,1]\), by smoothness the functions
\[
 f(r)=N(1+r^p)-2\sum_{j=0}^{N-1}r^{2j/N},\qquad 1-r^p
\]
satisfy \(|f(r)|\le C_N(1-r)^2\) and \(0\le1-r^p\le C_N(1-r)\). The first statement follows because \(f(1)=0\) and \(f'(1)=Np-2\sum_j2j/N= 2(N-1)-2(N-1)=0\), then Taylor's theorem on the compact interval. Multiplying by \(a^p\) in the negative determinant case gives
\[
 |N(a^p+u_*^p)-2M|\le C a^{p-2}s^2,\qquad
 0\le a^p-u_*^p\le C a^{p-1}s,\quad r\ge1/2 .
 \tag{29}
\]

Fix any \(R>0\). Wherever \(|y|\le R\) sufficiently late, \(|x|\) is bounded (indeed \(2x=sc\to2\) by (24)), so \(s=2\sqrt{x^2+y^2}\le R'\) for a fixed \(R'\) depending on \(R\). With \(a\to\infty\), this implies \(r=1-s/a\ge1/2\). In (27) the first term has absolute value at most \(C a^{p-2}s\,|e|\le C_R a^{p-3}\) by (25),(29). The second is at most \(C a^p C^2\) in magnitude, which is \(o(a^{p-2})\) by (19),(20). The last term, by (28), is at least \(c a^{p-2}\). Therefore for all sufficiently late times at which \(|y|\le R\),
\[
 (\log|y|)'\ge c_R a^{-2/N}>0 .
 \tag{30}
\]
The constants may depend on \(R\), but the lower bound holds throughout that region. This implies \(|y|\to\infty\): after the indicated time a downward crossing of the boundary \(|y|=R\) is impossible by the strict positive derivative. If the trajectory stays inside that region forever, integrating (30) contradicts boundedness by the divergence in (26). Thus it must leave in finite time and cannot re-enter; as \(R\) was arbitrary, \(|y|\to\infty\). Since \(s\ge2|y|\), this proves the desired signed-sum divergence for \(\varepsilon=-1\) as well.

In particular in either determinant chamber, (24),(25) imply the sharpened estimate
\[
 s\to\infty,\qquad |c|\le C/s,\qquad |ec|\le C/(a s)=o(1/a).
 \tag{31}
\]
Together with \(q C^2=o(1/a)\) from the exponentially small term, the first equation (13) now has a positive entropy-dominated leading rate: \(g_a\ge c/a\) by (17), so
\[
 c_1 a^{p-1}\le a'\le c_2 a^{p-1}\quad\text{eventually}.
 \tag{32}
\]
In particular \(a^{2/N}\asymp t\). The detailed constant will follow after proving the singular-value ratio tends to zero.

## 5. The singular-value ratio tends to zero, including the near-collision branch

By differentiating the logarithm of \(r=u_*/a\) in (13), with \(u_*'=\varepsilon b'\), we obtain the exact equation
\[
 (\log r)'=
 \frac{a^{p-2}}{\beta}\left(\frac{B(r)}{r^{2/N}}-A(r)\right)
 +N a^{p-1}\left[(\varepsilon r^h-1)ec
                  +(\varepsilon r^h+1)\tfrac12 q C^2\right].
 \tag{33}
\]
The entropy coefficient is strictly negative for every \(0<r<1\) when \(N>2\), and there is a uniform quantitative gap
\[
 \Psi(r):=\frac{B(r)}{r^{2/N}}-A(r)\le-c_N(1-r).
 \tag{34}
\]
Indeed with \(\xi=r^{2/N}\) its numerator over \(\sum_{j=0}^{N-1}\xi^j\) is
\[
 Q_N(\xi)=\sum_{j=0}^{N-2}(2j+2-N)\xi^j .
\]
Pairing indices \(j,N-2-j\), their coefficients are opposites, with the earlier strictly negative except a possible zero center. For \(0\le\xi<1\) the earlier monomial is greater than the later. At least one pair is nonzero for \(N>2\). Thus \(Q_N(\xi)<0\) for \(0\le\xi<1\). At \(\xi=1\) it is zero and its derivative is strictly positive: each paired derivative sum at 1 is the positive coefficient times their positive index difference. Consequently \(-\Psi(r)/(1-r)\) extends to a continuous strictly positive function on \([0,1]\) (at zero the numerator tends \(2-N\); at one use \(d\xi/dr=2/N\)). Its positive minimum proves (34).

### Positive determinant

Here \(s=a+u_*,q=a(1-r)\), \(|r^h-1|\le1-r\) since \(r^h\ge r\). By (31),(20) the absolute second term of (33) is at most
\[
 C a^{p-2}(1-r)[1/s+a^2 C^2]=o(a^{p-2}(1-r)).
\]
Hence for all sufficiently late times
\((\log r)'\le-c a^{p-2}(1-r)\).
The ratio is then nonincreasing, and since it was strictly below one at that starting time it is thereafter bounded away from one. The inequality and the divergent integral in (26) imply \(r\to0\).

### Negative determinant: exclusion of near equality

Here \(s=a(1-r)\to\infty,\ q=a+u_*\), and the perturbation in (33) no longer necessarily carries a factor \(1-r\). For any fixed small \(\delta>0\), in the region \(r\le1-\delta\) the entropy gap (34) is bounded below in absolute size by \(c_N\delta\). By (31),(20) the perturbation there is \(o(a^{p-2})\), so for all sufficiently late times \((\log r)'\le-c_\delta a^{p-2}\) on that region. Thus once \(r\) enters it at such a late time, it cannot exit across the boundary upwards, and integration implies \(r\to0\). What remains is to show it cannot stay arbitrarily late near \(r=1\).

We prove that when \(r\) is sufficiently close to one at any large time, the relative conformal magnitude \(|y|/a\) increases in logarithm at a uniform positive multiple of \(a^{p-2}\). Subtract \(a'/a\) from (27). Its entropy contribution is exactly
\[
 \frac{a^{p-2}}{\beta}
 \left[\frac{A(r)-r^h B(r)}{1-r}-A(r)\right].
 \tag{35}
\]
In contrast to (33), the coefficient in brackets has a strictly **positive** limit as \(r\uparrow1\):
\[
 \lim_{r\uparrow1}
 \left[\frac{A-r^h B}{1-r}-A\right]
   =\frac{(N-1)(N-2)}{3N}>0 .
 \tag{36}
\]
To compute it, \(A(1)=B(1)=(N-1)/2\). Differentiating the weighted mean in (15) yields
\(B'(r)= (2/(Nr))\operatorname{Var}_\xi(j)\), whose limit at one is \((N^2-1)/(6N)\) because the uniform variance on \(0,\ldots,N-1\) is \((N^2-1)/12\). Therefore the limit of the difference quotient is \(2B'(1)+h B(1)\); subtract \(A(1)\) to obtain exactly (36). Only ordinary finite polynomials in \(\xi\) occur, so this extension to \(r=1\) is analytic near one. Choose a fixed \(0<\delta<1/2\) small enough that (35)'s coefficient on \(r\in[1-\delta,1)\) stays bounded below by some positive constant.

We check every nonentropy term of \((\log(|y|/a))'\) on this same region. The first term of (27), by (29) and (31), is bounded in magnitude by
\[
 C a^{p-2}s\,|ec|\le C a^{p-3}=o(a^{p-2}).
\]
The trace-residual term of \(a'/a\) has magnitude at most \(C a^{p-1}|ec|\le C a^{p-2}/s=o(a^{p-2})\). The two terms in \(C^2\) from (27) and \(a'/a\) are \(O(a^p C^2)=o(a^{p-2})\), by (29),(19),(20). These estimates are uniform throughout the indicated near-one region, including arbitrarily tiny \(1-r\), because cancellation of \(s\) has been accounted for in (29), and we already proved \(s\to\infty\). Thus (35)–(36) give eventually
\[
 (\log(|y|/a))'\ge c\,a^{p-2}
 \quad\text{whenever } r\ge1-\delta .
 \tag{37}
\]
If the trajectory stayed forever in this region after sufficiently late time, the divergent integral in (26) would force \(|y|/a\to\infty\), impossible since \(|y|\le|z|\le a\). Therefore it must enter \(r\le1-\delta\) at a late time. The boundary sign of (33) noted above prevents re-entry into the near-one region, and then \(r\to0\). This completes the ratio proof in both determinant signs with no assumption on the rate at which a near-collision might have been approached.

There is also a useful polynomial decay bound. Once \(r\le r_0<1\) permanently, (34) is bounded away from zero, and all the perturbation terms of (33) are \(o(a^{p-2})\) by (31),(20). Hence eventually
\((\log r)'\le-c a^{p-2}\le-c'/(1+t)\) by the upper bound in (26). Integrating yields
\[
 r(t)\le C(1+t)^{-\gamma},\qquad \gamma>0 .
 \tag{38}
\]
This holds for both signs, with constants allowed to depend on the trajectory. It supplies an integrable error refinement for the exact magnitude constants, rather than just the growth exponents.

## 6. Sharp singular-value constants and the normalized escape direction

Since \(r\to0\), the two signed combinations \(s,q\) are each asymptotic to \(a\). Thus (31),(25) improve to \(c=O(1/a),\ e=O(1/a)\), so \(ec=O(a^{-2})\). Because \(A(r)=N-1+O(r^{2/N})\) by (16), the first equation of (13) gives
\[
 (a^{2/N})'=\frac{2A(r)}{N\beta}+2a\,ec-aq C^2
 =K+O(r^{2/N})+O(a^{-1})+O(a^2C^2),
 \qquad K=\frac{2(N-1)}{N\beta}.
 \tag{39}
\]
This uses the exponent identity \((2/N)a^{2/N-1}Na^p=2a\). By (32),(38),(20) there exists \(\epsilon_0>0\) such that the error in (39) is \(O(t^{-\epsilon_0})\) for large time. For example the terms are bounded respectively by \(C t^{-2\gamma/N},C t^{-N/2}\), and an exponential times a polynomial. Integrating and taking a possibly smaller \(\epsilon_0\in(0,1)\) gives
\[
 a^{2/N}=Kt+O(t^{1-\epsilon_0}),
 \qquad a(t)\sim (Kt)^{N/2}.
 \tag{40}
\]
This is the exact top singular-value scale and coefficient, independent of the initial matrix within the stated deterministic class.

For the smaller singular value, differentiate \(\log u_*\) in (13):
\[
 (\log u_*)'
 =\beta^{-1} u_*^{-2/N} B(r)
    +N u_*^h\varepsilon(ec+q C^2/2).
 \tag{41}
\]
Since \(B(r)=r^{2/N}+O(r^{4/N})\), the first term is
\(\beta^{-1}a^{-2/N}(1+O(r^{2/N}))\).
The other terms are bounded in magnitude by
\(C a^{h-2}+C a^{h+1}C^2\), using \(u_*\le a\), \(ec=O(a^{-2})\), and \(q\le2a\). The first of these is \(O(t^{-1-N/2})\) by (40), and the second exponentially small times a polynomial. Also \(a^{-2/N}=(Kt)^{-1}+O(t^{-1-\epsilon_0})\) by (40), and (38) makes the relative \(O(r^{2/N})\) term integrable after the \(t^{-1}\) factor. We conclude for some \(\epsilon_1>0\) that
\[
 (\log u_*)'=\frac1{\beta K t}+O(t^{-1-\epsilon_1}).
 \tag{42}
\]
Integrating this absolutely integrable error proves that
\(\log u_*-(\beta K)^{-1}\log t\) converges to a finite real constant. Its exponential is a finite strictly positive \(C(W_0,N,\beta)\). Since \(1/(\beta K)=N/[2(N-1)]\), this gives
\[
 u_*(t)\sim C(W_0,N,\beta)t^{N/[2(N-1)]}.
 \tag{43}
\]
One can specify the constant by exponentiating the initial value plus the convergent integral of the difference in (42) starting at any sufficiently late fixed time. In particular \(u_*\to\infty\); it grows at a strictly smaller polynomial rate than \(a\) since \(N>2\). These results distinguish true singular escape from a finite singular terminal, which was ruled out separately by Treviño [3]. We have not used a finite-singular-limit exclusion as if it controlled the behavior at infinity.

To obtain the escape direction, recall \(x=sc/2\to1,\ u=qC/2\to0\) in the conformal coordinates (8), while \(s,q\sim a\). Hence
\[
 |y|=\sqrt{(s/2)^2-x^2}=s/2+O(1/a),\qquad
 |v|=\sqrt{(q/2)^2-u^2}=q/2+O(1/a).
\]
Their signs are exactly their initial signs by §2. If these signs agree and equal \(\eta\), then \(W_{21}=v+y=\eta a+O(1/a)\) and \(W_{12}=v-y=-\eta b+O(1/a)\); if opposite, the two positions exchange. Since \(b=\varepsilon u_*\) and \(u_*\to\infty\), these are exactly the asymptotics (6). Also \(\|W\|_F=\sqrt{a^2+u_*^2}\sim a\), so the normalized limit is the stated signed off-diagonal matrix unit. The rank is one, with orientation fixed by the initial signs of the two off-diagonal combinations; their preservation also confirms the determinant sign in (6).

Finally \(M=a^p\sum_{j=0}^{N-1} r^{2j/N}=a^p(1+o(1))\), so (2),(40) give
\[
 S_N(W(t))=\tfrac p2\log a+o(1)
          =\tfrac{N-1}{2}\log(Kt)+o(1).
\]
Together with \(E(W(t))\to0\) from (24), this proves the precise free-energy asymptotic (7). All stated limits are along the full trajectory, not just subsequences of large norm. This completes the proof of the theorem.

## 7. Source relation and remaining questions

The paper of Treviño [3] is the direct antecedent, with its full width/depth dynamical theorem proved in October 2026. We explicitly use its full-rank global-forward existence, almost-everywhere unboundedness for \(N>2\), and radial metric length estimate. Its §12.4 states that generic unboundedness does not yet determine whether the norm tends to infinity, whether loss tends to zero, convergence/rank/sign of the normalized escape, or rates at infinity. Our theorem resolves those issues in width two for almost every initial matrix and, more precisely, for every unbounded orbit with both off-diagonal symmetry components nonzero. The stationary-point classification and finite-boundary repulsion for \(N>2\) remain prior, not proved again here.

At depth two the present near-one entropy coefficient (36) becomes zero and the strict ratio polynomial used here degenerates, so this proof does not assert the same behavior there. The separate width-two depth-two theorem [4] proves generic linear full-direction escape and complete exceptional phase portrait, with exact small-init slow shadow time. In deeper depth our theorem proves the actual late-time asymptotic at each fixed initial matrix and fixed temperature, not the temperature-dependent shadow duration of the ordinary fitting trajectory. That time-scale problem at \(N>2\), nongeneric deeper trajectories near critical stable sets, and arbitrary width escape ranks/rates remain outside the result. Nor is any claim made about stochastic dynamics.

[1] G. Menon, *The geometry of the deep linear network*, arXiv:2411.09004v1 (2024), actual Theorem 10 Eq. (6.2), §12 and §14.2, https://arxiv.org/html/2411.09004v1 . Entropy, metric and free-energy source framework credited.

[2] A. Chen, T. Kotwal, G. Menon, *Entropic regularization in the Deep Linear Network*, arXiv:2512.06137v1 (December 2025), https://arxiv.org/html/2512.06137v1 . Spectral-energy results, exact metric flow and entropy derivative framework prior; this diagonal-completion loss is not spectral.

[3] R. Treviño, *Failure of entropic selection for diagonal matrix completion in deep linear networks*, arXiv:2610.05551v1, October 4, 2026, actual Theorem 1.1, Lemmas 9.1–9.2 and §12.4, https://arxiv.org/html/2610.05551v1 . Generic unboundedness and full-rank global existence, no finite rank-deficient limit and radial metric length estimate are imported. Section 12.4 explicitly states the stronger divergence/loss/direction/singular-escape questions left open. Restricted ordinary endpoint formulas in §11 and other earlier results are not part of the present novelty claim.

[4] Companion, *Complete width-two finite-temperature depth-two matrix-completion dynamics: generic linear escape, exceptional temperature transition, and exact slow shadow time* (2027), [immutable published manuscript](https://github.com/blakestone-x/math/blob/e55a57f1d832e846264fdfe4734097d726ad97ea/Numerical-Linear-Algebra/MenonTrevino-MAIS-DepthTwoFreeEnergyMatrixCompletion-CompleteWidthTwoPhasePortrait-ExactEscapeShadowTime-20270101/paper.md). Its depth-two classification is separate; the new proof here requires \(N>2\) at (34),(36).

[5] garry-gum, *Two open problems from Menon, "The geometry of the deep linear network"*, Math-for-AI-Safety/MAIS issue 32 (August 31, 2026), actual Problem 1(c), https://github.com/Math-for-AI-Safety/MAIS/issues/32 . The free-energy nonattainment observation is prior; the dynamical questions are explicit.

Targeted current and raw prior searches retrieve the stated Treviño theorem and its explicitly open asymptotic directions, rather than the width-two quantitative asymptotic upgrade above. Our separate zero-entropy RA68 and finite-temperature depth-two companion are credited, not repeated. Fresh own-tree and independent cold proof gates requested.


## Final independent review and prior gate

The mathematical manuscript of 32,610 bytes was independently cold-reconstructed by three reviewers (root and two peers), each finding no mathematical gap. They checked the signed conformal SVD equations and invariance of the nonzero symmetry coordinates, entropy exact coefficient, trace-residual stabilization, improved polynomial bound, negative-determinant near-collision double cancellation and first-exit barrier, ratio polynomial and strict relative-magnitude inequality, and integrable errors yielding the exact asymptotic constants. Only the immutable depth-two companion attribution and this audit receipt were added afterward. Prior screen: actual October 2026 Treviño arXiv:2610.05551v1 Theorem 1.1 and §12.4 explicitly leave the four stronger asymptotic directions open; targeted current and raw WRS 14,045/AIRR 5,252 title-and-abstract screens yielded no matching width-two all-deeper-depth rate theorem. Fresh untruncated normalized own-tree snapshot 9c68ddfc1a0fe1615a1c7017ee6a5bfe45d7b1c9 (87,536 paths, 18:14 UTC) before publication of the separate depth-two companion returned only distinct RA68 and gas studies under Menon/Treviño aliases. The depth-two result is now credited at the published immutable link [4]. Scope is every fixed inverse temperature, width two, integer depth N>2, and the deterministic generic class precisely described in the theorem. No claim for arbitrary width or nongeneric deeper orbits.
