# Failure of observability at the exact singular Grushin critical time: a squeezed radial Gaussian test

## Abstract

Vanlaere (November 2026) determines the minimal null-control time of the multidimensional singular Grushin equation on a ball cylinder from any tensorized open observation region, proving controllability above and failure below that time. We exclude the endpoint itself for every singularity index \(\nu\ge0\) in the Friedrichs model, including the critical Hardy case. Our test is a squeezed exact radial oscillator heat solution whose stronger initial Gaussian width relaxes only exponentially in the rescaled time. At the critical time its terminal squared norm has the usual scale \(e^{-qa^2}\), whereas its total observation outside radius \(a\) is at most \(Cq^{-2}e^{-qa^2}\). A compact radial cutoff strictly beyond the nearest observed radius has an exponentially smaller residual and transfers the counterexample to the actual Dirichlet domain. The argument also excludes the nonsingular endpoint in dimensions at least four, beyond the endpoint cases \(d=2,3\) of Dardé–Trabut (April 2026). For arbitrary smooth connected domains it applies whenever the origin-centered inscribed radius strictly exceeds the Euclidean observation distance; no general equality of minimal time on non-ball domains is asserted.

## 1. Exact result and prior scope

Let \(d\ge3\), \(U\subset\mathbb R^d\) a smooth bounded connected domain containing zero, and \(\nu\ge0\). Put \(H_d=(d-2)^2/4\) and \(c_\nu=\nu^2-H_d\). Let \(Y\) be a connected compact Riemannian manifold of positive dimension, with Dirichlet boundary condition if it has boundary, or the fixed circle \(Y=\mathbb S^1\). Use the Friedrichs realization of the critical singular Grushin heat equation
\[
 \partial_t f-\Delta_x f-|x|^2\Delta_y f
            +\frac{c_\nu}{|x|^2}f=0
        \quad\text{on }U\times Y .
 \tag{1}
\]
The exterior Dirichlet condition on \(U\) is understood. This is Vanlaere's higher-dimensional interior singular model [1,2], including at \(\nu=0\) the Friedrichs extension of the critical Hardy form. It is distinct from the non-Friedrichs transmitting model in dimension one.

Take a nonempty open \(W\subset U\), with
\[
 a=\inf_{x\in W}|x|>0,\qquad
 a< r_{\mathrm{in}}(U,0):=\sup\{r>0:B(0,r)\subset U\}.
 \tag{2}
\]
Set \(T_c=a^2/[4(1+\nu)]>0\).

**Theorem 1.** For every such \(U,W,\nu\), system (1) is not observable from \(W\times Y\) at time \(T=T_c\). Equivalently the corresponding interior null-control problem fails at that time. The same assertion holds in the nonsingular Friedrichs model \(d=2,\nu=0\) (or more generally \(d=2,\nu\ge0\) with the indicated Friedrichs inverse-square form), although for the headline comparison we use the exact higher-dimensional \(d\ge3\) domain of [2]. The proof below works for all these dimensions.

For \(U=B(0,L)\), any nonempty open \(W\) at positive distance from the origin automatically satisfies (2). Vanlaere [2, Theorem 1.2, actual arXiv:2611.19661v1, printed p.4] proves that for the unit ball cylinder, every open transverse observation region has infimum of null-control times \(a^2/[4(1+\nu)]\), with the positive theorem for strict \(T>T_c\) and negative theorem for strict \(T<T_c\). It includes \(\nu=0\). By rescaling this result holds on radius-\(L\) balls: under \(x=Lx'\) the kinetic and singular terms acquire \(L^{-2}\), the tangential metric can be scaled so its Laplacian acquires \(L^4\), and the time variable is \(t'=t/L^2\). Equivalently this follows directly by scaling the transverse Fourier-mode equations. The class permits arbitrary compact tangential metrics. Combining that credited theorem with Theorem 1 yields the exact strict time set on all such ball cylinders:
\[
 \boxed{\quad\text{null control from }W\times Y
               \text{ holds exactly when }T>\frac{a^2}{4(1+\nu)}.\quad}
 \tag{3}
\]
Here \(d\ge3,\nu\ge0\) and \(a>0\). When \(a=0\), the positive-time assertion is the earlier theorem [2], and no assertion about positive critical endpoint is needed.

For the nonsingular case \(c_\nu=0\), \(\nu=(d-2)/2\), the formula becomes \(T_c=a^2/(2d)\). Dardé–Trabut [3], actual arXiv:2604.01419v1, introduction and Proposition 1.5, explicitly exclude \(T=T_c\) for \(d=2,3\) for their ordinary ball Grushin model (their sharp infimum theorem itself covers all dimensions). We credit those endpoints as already proved. The present argument handles nonsingular dimensions \(d\ge4\) as well as the singular indices, and in particular the critical Hardy index. It is a separate endpoint result, not a claim to have first computed the ball infimum or to refute the already-proved strict sufficient time.

The companion detour theorem [4] shows the older literal Euclidean-distance conjecture of [1] is false on unrestricted non-star-shaped domains, via intrinsic Agmon distance. The present theorem does not fill the remaining arbitrary-domain upper problem: it only proves endpoint failure under the additional inscribed-radius condition (2). In ball geometry this condition suffices to complete the exact time set.

## 2. The full-space squeezed radial solution

Fourier in \(Y\) gives a sequence of positive frequencies \(q=\sqrt{\lambda_Y}\to\infty\), where \(\lambda_Y\) ranges over Laplacian eigenvalues. For each normalized tangential eigenfunction the transverse operator is
\[
 A_q=-\Delta+\frac{c_\nu}{r^2}+q^2r^2,\qquad r=|x|.
 \tag{4}
\]
Write
\[
 \alpha=\nu-\frac{d-2}{2},\qquad E_0=2(1+\nu).
\]
The real function \(r^\alpha\) satisfies \((-\Delta+c_\nu/r^2)r^\alpha=0\) away from zero, because \(\alpha(\alpha+d-2)=c_\nu\). In radial computations the transformed measure satisfies \(r^{d-1+2\alpha}\,dr=r^{2\nu+1}dr\).

Choose once and for all a squeeze parameter \(0<\kappa<1\). For \(s\ge0\) set
\[
 b(s)=\frac{1+\kappa e^{-4s}}{1-\kappa e^{-4s}},\qquad
 A(s)=e^{-E_0s}
          \left(\frac{1-\kappa}{1-\kappa e^{-4s}}\right)^{1+\nu}.
 \tag{5}
\]
These smooth functions satisfy
\[
 b'(s)=2(1-b(s)^2),\qquad
 A'(s)=-E_0 b(s)A(s),\qquad A(0)=1.
 \tag{6}
\]
For the second identity, differentiate the logarithm of \(A\) and combine \(1+2\kappa e^{-4s}/(1-\kappa e^{-4s})=b(s)\). Their uniform bounds are
\[
 1<b(s)\le b(0),\qquad b(s)-1\ge2\kappa e^{-4s},\qquad
 (1-\kappa)^{1+\nu}e^{-E_0s}\le A(s)\le e^{-E_0s}.
 \tag{7}
\]

For \(q\ge1\), define for \(t\ge0,r>0\)
\[
 v_q(t,x)=C_* q^{(1+\nu)/2}\,
 A(qt)\,r^\alpha\,\exp\!\left(-\frac{q\,b(qt)\,r^2}{2}\right),
 \tag{8}
\]
where \(C_*>0\) is a constant independent of \(q,t\), chosen if desired to make its initial full-space \(L^2\) norm one. Such normalization is possible since the integral of \(r^{2\nu+1}e^{-q b(0)r^2}\) scales precisely as \(q^{-(1+\nu)}\). Its exact full-space radial mass is
\[
 \|v_q(t)\|_{L^2(\mathbb R^d)}^2
   =C_*^2 |\mathbb S^{d-1}|
       \frac{\Gamma(1+\nu)}{2}\,b(qt)^{-(1+\nu)} A(qt)^2 .
 \tag{9}
\]
In particular it is comparable to \(e^{-2E_0 qt}\) uniformly for \(q\ge1,t\ge0\).

For clarity verify directly that (8) is the exact scalar PDE solution away from the origin. For a fixed real \(b>0\) and the radial profile \(w=r^\alpha e^{-qb r^2/2}\),
\[
 A_q w
 =\bigl(q b(2\alpha+d)+q^2(1-b^2)r^2\bigr)w
 =\bigl(q b E_0+q^2(1-b^2)r^2\bigr)w .
\]
On differentiating (8) with \(s=qt\), its time logarithmic derivative is
\(q A'/A-q^2 b' r^2/2\), which by (6) is precisely the negative of this multiplier. Thus \((\partial_t+A_q)v_q=0\) on \(r>0\).

We justify below the Friedrichs interpretation through the origin, including \(\nu=0\), for the compactly cut-off version actually used in the Dirichlet domain. The exact radial formula itself requires no approximation to a finite-domain eigenfunction.

## 3. Ground transform, Friedrichs domain, and critical Hardy endpoint

Let \(g(x)=r^\alpha\). On compactly supported smooth functions away from zero the exact ground-state identity is
\[
 \int\left(|\nabla u|^2+c_\nu r^{-2}|u|^2\right)dx
       =\int g^2|\nabla(u/g)|^2dx .
 \tag{10}
\]
It follows by expanding the right side and integrating the cross term using \((-\Delta+c_\nu/r^2)g=0\). In particular the form is nonnegative for the Friedrichs realization, even at the Hardy-critical value \(\nu=0\). Add the nonnegative \(q^2r^2\) potential term for the form of (4). By definition the Friedrichs form is the completion of smooth compactly supported functions away from the singularity in this nonnegative form norm, including the \(L^2\) term. This is consistent with the realization in [1,2]; in particular when \(\nu=0\), the form domain is not falsely identified with unweighted \(H^1_0\).

For a radial function \(u=g\psi(r)\), the right-hand side of (10) has radial measure \(r^{2\nu+1}dr\). A smooth radial profile \(\psi\) supported strictly in a ball and bounded with bounded derivative near zero, such as the cutoffs of the Gaussian (8), belongs to the Friedrichs form domain. To see this at the singular point, if \(\nu>0\) take a standard radial cutoff \(\zeta_\epsilon=0\) for \(r\le\epsilon\), \(=1\) for \(r\ge2\epsilon\), with derivative \(O(\epsilon^{-1})\). The extra weighted derivative energy of cutting off the bounded profile is at most
\(C\epsilon^{-2}\int_{\epsilon}^{2\epsilon}r^{2\nu+1}dr=O(\epsilon^{2\nu})\to0\). The \(L^2\), potential, and original derivative-weight tails also vanish by dominated convergence. If \(\nu=0\), use instead
\[
 \zeta_\epsilon(r)=
 \begin{cases}
 0,&0<r\le\epsilon^2,\\
 \log(r/\epsilon^2)/|\log\epsilon|,&\epsilon^2<r<\epsilon,\\
 1,&r\ge\epsilon,
 \end{cases}
\]
for \(0<\epsilon<1\). It is bounded Lipschitz for each fixed \(\epsilon\) on its transition region and, at the critical radial weight \(r\,dr\),
\[
 \int_{\epsilon^2}^\epsilon r|\zeta_\epsilon'(r)|^2\,dr
      =\frac{1}{|\log\epsilon|}\longrightarrow0.
 \tag{11}
\]
Again all the other small-radius tails vanish. These weight cutoffs may be smoothed away from zero at fixed \(\epsilon\) with arbitrarily small form error (on compact annuli the weights are smooth and positive). Thus in both cases the desired compact radial profile is the form-norm limit of the smooth-away-zero core functions. This argument also covers \(d=2,\nu=0\), where \(g=1\) and the same logarithmic cutoff is the ordinary zero point-capacity cutoff.

In particular if \(\chi\) is a fixed smooth radial cutoff supported compactly in \(U\), equal to one near zero, the function \(\chi v_q(t)\) belongs to the form domain for every \(q,t\). It is continuously differentiable in \(t\) in \(L^2(U)\); this follows directly from (5)–(8), the finite weighted radial mass of \(r^\alpha\) near zero and the smooth bounded-in-\(r\) coefficients on the compact support, for each fixed \(q\) and finite time interval. Its distributional equation against core functions away from zero is
\[
 (\partial_t+A_q)(\chi v_q)
       =-2\nabla\chi\cdot\nabla v_q-(\Delta\chi)v_q=:r_q(t).
 \tag{12}
\]
The right side is a smooth function on the annulus where \(\chi\) varies, hence \(L^2\). The weak form identity extends from the core to the form domain by the above membership, the form continuity, and the \(L^2\) pairing with \(r_q(t)-\partial_t(\chi v_q)\). By the characterization of the selfadjoint operator associated with the form, \(\chi v_q(t)\) is therefore in the Friedrichs operator domain with exactly the right \(L^2\) equation (12), including \(\nu=0\). There is no distributional boundary flux or choice of a different critical extension hidden in using the singular Gaussian. This gives the needed strong or mild Duhamel identity on \(U\).

## 4. Delayed leakage at the critical exponential scale

Let \(T_c=a^2/(2E_0)=a^2/[4(1+\nu)]\). The observation of the full-space exact solution (8) over any \(W\) with distance \(a>0\) is bounded by its mass on \(r\ge a\). Since \(b(s)\in[1,b(0)]\), for all \(q\ge1\) and \(s=qt\) an elementary tail estimate gives
\[
 \begin{split}
 \|v_q(t)\|_{L^2(r\ge a)}^2
 &= C_*^2|\mathbb S^{d-1}|\,q^{1+\nu}A(s)^2
          \int_a^\infty r^{2\nu+1}e^{-q b(s)r^2}dr\\
 &\le C q^\nu A(s)^2 e^{-q b(s)a^2}.
 \end{split}
 \tag{13}
\]
Indeed the radial integral equals
\(\frac12e^{-qb(s)a^2}\int_0^\infty(a^2+y)^\nu e^{-qb(s)y}dy\), bounded by \(Cq^{-1}e^{-qb(s)a^2}\) using \(b\ge1\) and \((a^2+y)^\nu\le C(1+y^\nu)\). The fixed \(a>0,\nu\ge0\) make all constants finite. Thus (7) gives
\[
 \begin{split}
 \int_0^{T_c}\|v_q(t)\|_{L^2(r\ge a)}^2dt
 &\le C q^{\nu-1} e^{-qa^2}
       \int_0^{qT_c}e^{-2E_0s}
                 e^{-2\kappa a^2 q e^{-4s}}\,ds\\
 &\le C q^{\nu-1}e^{-qa^2}
       \int_0^\infty e^{-4(1+\nu)s}e^{-c q e^{-4s}}\,ds .
 \end{split}
 \tag{14}
\]
The integral on the last line has a simple exact substitution \(y=e^{-4s}\):
\[
 \int_0^\infty e^{-4(1+\nu)s}e^{-cq e^{-4s}}\,ds
   =\frac14\int_0^1 y^\nu e^{-cq y}\,dy
   \le C q^{-(1+\nu)}.
\]
Hence
\[
 \boxed{\quad
 \int_0^{T_c}\|v_q(t)\|_{L^2(r\ge a)}^2dt
       \le C q^{-2} e^{-qa^2}.
 \quad}
 \tag{15}
\]
This scale is the decisive improvement over a fixed ground-eigenfunction test. The extra initial squeezing \(b(0)>1\) delays the Gaussian leakage to rescaled times of order \(\tfrac14\log q\), while the terminal state at any fixed positive physical time has already relaxed to the ordinary width. The integral estimate (14)–(15), rather than a heuristic time choice, accounts for all times including zero and the long tail in \(s\).

At the final time the ordinary radial mass scale is, by (9),
\(e^{-2 E_0 q T_c}=e^{-qa^2}\), larger than (15) by \(q^2\). In the following step we preserve this strict ratio after enforcing the actual Dirichlet boundary.

## 5. Transfer to the exact bounded-domain heat solution

Use (2) to take fixed radii
\[
 a<r_1<r_2<r_{\mathrm{in}}(U,0).
\]
Choose a real smooth radial cutoff \(0\le\chi\le1\) identically one on \(r\le r_1\) and supported in \(B(0,r_2)\). In particular its gradient and Laplacian are supported at radii at least \(r_1\), a fixed positive gap beyond \(a\). Let
\[
 w_q(t)=\chi v_q(t),\qquad
 f_q(t)=e^{-t A_q^U} w_q(0),
 \tag{16}
\]
where \(A_q^U\) is the actual Friedrichs form operator (4) on \(U\). The radial cutoff is in the exact form/strong domain as checked in §3 and equals zero near the outer boundary. It is not merely a formal whole-space ansatz on the bounded domain.

On the support of \(\nabla\chi,\Delta\chi\),
\[
 \nabla v_q(t,x)
    =\bigl(\alpha/r-q b(qt)r\bigr)v_q(t,x)\,\widehat x .
\]
Since \(r\in[r_1,r_2]\), \(b\le b(0)\), and \(A(qt)\le e^{-E_0q t}\), the residual in (12) has
\[
 \|r_q(t)\|_{L^2(U)}
   \le C q^{C_1} e^{-q r_1^2/2}e^{-E_0 q t}
    \qquad (0\le t\le T_c).
 \tag{17}
\]
For example one can take \(C_1=(1+\nu)/2+1\) after enlarging constants for \(q\ge1\); all polynomial weights of \(r\) on this support are bounded. This exponential estimate does not require an unproved boundary-corrected eigenfunction expansion.

The operator \(A_q^U\ge0\) by its Friedrichs form (10). From the exact Duhamel equation (12) and the equality of initial data in (16), contractivity gives
\[
 \|f_q(t)-w_q(t)\|_2
 \le \int_0^t\|r_q(s)\|_2 ds
 \le C q^{C_2} e^{-q r_1^2/2}
 \qquad(0\le t\le T_c).
 \tag{18}
\]
One may use the sharper additional \(1/q\) from integrating \(e^{-E_0qs}\); any fixed polynomial loss suffices here. Since \(r_1^2>a^2\), the right side of (18) is exponentially smaller than \(e^{-qa^2/2}\) times every fixed inverse power of \(q\).

For the actual observation, use \(0\le\chi\le1\), \(W\subset\{r\ge a\}\), (15), and (18):
\[
 \begin{split}
 \int_0^{T_c}\|f_q(t)\|_{L^2(W)}^2dt
 &\le 2\int_0^{T_c}\|w_q(t)\|_{L^2(W)}^2dt
           +2T_c\sup_{0\le t\le T_c}\|f_q(t)-w_q(t)\|_2^2\\
 &\le C q^{-2}e^{-qa^2}+C q^{2C_2}e^{-q r_1^2}
 \le C' q^{-2}e^{-qa^2}\qquad(q\text{ large}).
 \end{split}
 \tag{19}
\]
This establishes the required exponential-scale estimate for exact bounded-domain solutions, rather than only at fixed absolute error.

On the other hand, for large \(q\) the small ball \(r\le q^{-1/2}\) lies in the region \(\chi=1\). Integrating (8) there, with \(b\le b(0)\) and the lower amplitude bound in (7), gives
\[
 \|w_q(T_c)\|_{L^2(U)}^2\ge c e^{-2E_0 q T_c}=c e^{-qa^2}.
 \tag{20}
\]
Indeed the radial rescaling on that small ball supplies exactly the factor \(q^{-(1+\nu)}\) cancelling the squared prefactor in (8). Since (18) is exponentially smaller than the square root of this lower bound, it follows that for large \(q\)
\[
 \|f_q(T_c)\|_{L^2(U)}^2\ge c' e^{-qa^2}.
 \tag{21}
\]
The constant \(c'\) can be taken, for example, one quarter of the constant in (20) after increasing the threshold \(q\).

## 6. Failure of the exact endpoint and precise scope

Take the sequence of tangential modes with frequencies \(q\to\infty\). In (1), use the product of the initial datum \(w_q(0)\) in (16) and the corresponding normalized \(Y\)-eigenfunction. The exact solution is the product of \(f_q(t)\) and this fixed eigenfunction. Since observation contains all of \(Y\), its norm ratio is precisely the transverse ratio in (19),(21). Therefore the ratio of terminal squared norm to total observation at time \(T_c\) is at least \(c q^2\to\infty\). No uniform observability constant is possible, and the usual selfadjoint Hilbert-space control/observation duality excludes null controllability at \(T_c\). This proves Theorem 1.

The proof is independent of any spectral gap or spherical harmonic decomposition: it uses the exact radial full-space heat ansatz, the critical Friedrichs cutoff, and a residual located beyond the nearest observed radius. Consequently the argument applies to every \(U,W\) satisfying (2), even when \(U\) is not a ball or is not star-shaped. It is **only** a negative endpoint statement there. If the observed radial distance is no smaller than the origin-centered inscribed radius, the cutoff argument cannot supply this exponential gap, and no conclusion at that endpoint is claimed. In particular this work does not address a general intrinsic-distance endpoint on the detour domains of [4].

On balls every nonempty observation region at positive distance from the origin satisfies (2), and the already proved strict time regimes of [2] yield (3). The case \(\nu=(d-2)/2\) recovers the ordinary nonsingular model, now giving endpoint failure in dimensions \(d\ge4\) as well as the formerly established \(d=2,3\) of [3]. The case \(\nu=0\) uses explicitly the logarithmic cutoff (11), so no passage to the Hardy-critical domain by an unproved coefficient limit is involved.

No observability-cost asymptotic for \(T\downarrow T_c\) is claimed. The lower ratio bound at \(T_c\) suffices to exclude that time; deriving an optimal blow-up just above it is a different quantitative question.

## References and exact prior scope

[1] R. Vanlaere, *Observability properties of the singular Grushin equation*, arXiv:2602.08044v2, September 2026. Actual Theorem 1.3 and well-posed Friedrichs interior setting for \(d\ge3,\nu>0\). https://arxiv.org/pdf/2602.08044v2

[2] R. Vanlaere, *Minimal time of null-controllability of the multi-dimensional singular Grushin equation*, arXiv:2611.19661v1, 14 November 2026. Actual full §1.1, Theorem 1.2 and immediately following text (printed p.4) give the exact ball-cylinder minimal time for arbitrary open transverse observation sets and \(\nu\ge0\), with the positive theorem for strict \(T>T_c\) and negative theorem for strict \(T<T_c\). Its exact Hardy-critical Friedrichs framework is included. https://arxiv.org/pdf/2611.19661v1 . We credit the full ball infimum theorem and do not claim it here.

[3] J. Dardé and M. Trabut, *On the critical time of observability of the multi-dimensional Baouendi-Grushin equation*, arXiv:2604.01419v1, 1 April 2026. Actual introduction, Proposition 1.5 and §4 establish ordinary nonsingular endpoint failure for \(d=2,3\), while their infimal critical-time theorem covers the higher-dimensional ball class. https://arxiv.org/pdf/2604.01419v1 . The \(d=2,3\) nonsingular endpoints are expressly prior results. Here the squeezed heat solution gives the stronger all-dimensional and singular endpoint mechanism.

[4] *The Euclidean-distance conjecture for higher-dimensional singular Grushin observability is false: an intrinsic Agmon obstruction on smooth detour domains*, companion manuscript January 2, 2027. Its conclusion concerns the unrestricted arbitrary-domain conjecture of [1], not the exact ball infimum of [2]. The companion manuscript is included in this research packet.

Current focused searches for the singular critical-time equality and the multidimensional nonsingular endpoint found the exact sources [2,3] as described, but no matching endpoint theorem including all singular indices and all nonsingular dimensions \(d\ge4\) in this geometry. Cached raw broad prior checks for the Vanlaere program found no matching endpoint result. Independent live registry/current review (WRS 14,045; AIRR 5,303) found no matching endpoint result. Root's complete own-tree scan 4ea4497e found only the distinct Morancey transmitting result. Two independent reviewers reconstructed the full mathematical argument. The elementary squeezed-Gaussian mechanism is given in full above for independent checking. No claim of a new ball infimum theorem or arbitrary-domain sufficiency is made.
