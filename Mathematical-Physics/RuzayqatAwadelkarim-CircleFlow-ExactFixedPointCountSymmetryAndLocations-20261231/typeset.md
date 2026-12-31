# The exact long-time fixed-point count law for smooth elliptic stochastic flows on the circle

Blake Stone — mathematical research note, 31 December 2026

## Abstract

For every smooth uniformly elliptic time-homogeneous stochastic differential equation on the circle, we classify the long-time law of the number of fixed points of its random time-\(T\) map. After a positive-density coordinate change the forward Itô drift is constant. If the transformed noise vector fields are all constant, the flow consists of random rotations and has no fixed points almost surely. Otherwise their common rotation symmetries have finite order \(m\); the fixed-point count converges to \(2m\) with probability \(1/m\) and zero with probability \(1-1/m\). Its mean tends to two independently of \(m\). On the minimal symmetry quotient the unique attracting and repelling fixed points exist with probability tending to one, and their locations converge jointly to independent variables distributed according to the forward invariant measure and the constant-drift coordinate's uniform measure. The proof combines a one-dimensional Rice formula, a derivative contraction estimate, and an elementary arc-length martingale synchronization argument. Unlike random invariant points in a skew product, these are ordinary fixed points of the actual long random flow map, equivalently periodic solutions with the sampled noise repeated.

## 1. Setting and theorems

Let \(L_0>0\) and \(\mathbb{T}_{L_0}=\mathbb{R}/L_0\mathbb{Z}\). Consider the time-homogeneous smooth Stratonovich SDE on its lift
\[
 dX_t=a(X_t)\,dt+\sum_{j=1}^n \sigma_j(X_t)\circ dW_j(t)
 \tag{1}
\]
with periodic \(C^\infty\) real coefficients of period \(L_0\), where the \(W_j\) are independent standard Brownian motions, \(n\ge1\), and
\[
 A(x):=\sum_j \sigma_j(x)^2\ge\epsilon>0
 \quad\text{for all }x .
\]
All derivatives of the coefficients are bounded since they are smooth and periodic. The lift has a stochastic flow of smooth increasing diffeomorphisms \(\phi_{s,t}\) satisfying the periodic lift relation, inducing smooth orientation-preserving circle diffeomorphisms \(\bar\phi_{s,t}\). We write \(\bar\phi_t=\bar\phi_{0,t}\) and
\[
 N(T)=\#\operatorname{Fix}(\bar\phi_T).
\]
These are the ordinary fixed points for the single sampled long time map, not random invariant fixed points of the two-sided driving-noise shift. By Ruzayqat–Awadelkarim [RA, Proposition 4.17 and Corollary 4.18, after a harmless rescaling of the circle], at every deterministic \(T>0\) this count is almost surely finite and every fixed point is nondegenerate (\(\bar\phi_T'(x)\ne1\)). We use their Rice formula, not assert a new one. In [RA, Theorem 4.19 and its discussion for \(d=1\)] the corresponding growth-rate result only gives order-one lower/upper bounds on the expected count under additional hypotheses; their typical exponential-count Theorem 4.20 assumes dimension at least two and further conditions. The precise result below is for dimension one with just the smooth uniform ellipticity of (1).

Define the original Itô drift \(B(x)=a(x)+\tfrac12\sum_j \sigma_j(x)\sigma_j'(x)=a(x)+A'(x)/4\). The following auxiliary uniformly elliptic diffusion on the original circle has a unique positive smooth stationary probability density \(r(x)\):
\[
 \mathcal{L}_{\rm aux}u=\tfrac12 A(x)u''+\bigl(\tfrac12 A'(x)-B(x)\bigr)u' .
 \tag{2}
\]
Set the increasing coordinate
\[
 h(x)=\int_0^x r(z)\,dz,\quad h(x+L_0)=h(x)+1 ,
 \tag{3}
\]
with the periodic lift of \(r\). In this normalized circle coordinate \(y=h(x)\), define
\[
 s_j(y)=r(h^{-1}(y))\sigma_j(h^{-1}(y)),\qquad
 \boldsymbol s(y)=(s_1(y),\ldots,s_n(y)).
\]
Let the **common period group** be
\[
 \mathcal{G}=\{\theta\in\mathbb{R}/\mathbb{Z}:\ 
         \boldsymbol s(y+\theta)=\boldsymbol s(y)\text{ for every }y\}.
 \tag{4}
\]
This is a closed subgroup of the circle and thus either the full circle or a finite cyclic subgroup. In the latter case write \(m=|\mathcal{G}|\), so its least positive period on the lift is \(l=1/m\) (when \(m=1\), \(l=1\)).

**Theorem 1 (complete fixed-count phase).** If \(\boldsymbol s\) is constant, equivalently \(\mathcal{G}=\mathbb{T}_1\), then \(N(T)=0\) almost surely at every deterministic \(T>0\). In every other case \(\mathcal{G}\) has finite order \(m\ge1\), and
\[
 E N(T)\longrightarrow2,\qquad
 P(N(T)=2m)\longrightarrow1/m,\qquad
 P(N(T)=0)\longrightarrow1-1/m,\qquad
 P(N(T)\notin\{0,2m\})\longrightarrow0 .
 \tag{5}
\]
In particular for \(m=1\) there are exactly two ordinary fixed points with probability tending to one, one attracting and one repelling. For all \(m\) the statement determines the limiting count distribution (indeed convergence in total variation of these integer distributions). Every hypothesis is at fixed smooth coefficients; no uniform statement as the coefficients approach a rigid rotation is asserted.

**Theorem 2 (fixed locations on the minimal quotient).** In the nonconstant case, the normalized flow descends to the circle \(\mathbb{T}_l=\mathbb{R}/l\mathbb{Z}\). Its quotient map has exactly one attracting and one repelling fixed point with probability tending to one. On this event denote their locations by \(S_T,U_T\) respectively; define them arbitrarily otherwise. Let \(\pi_l\) be the unique stationary law of the transformed forward diffusion on \(\mathbb{T}_l\), and \(u_l\) the uniform probability on that circle. Then
\[
 (S_T,U_T)\Longrightarrow \pi_l\otimes u_l .
 \tag{6}
\]
That is, the two limiting positions are independent. When \(m=1\), transforming back by \(h^{-1}\) gives the original forward stationary law for the attracting fixed point and the density \(r(x)\,dx\) for the repeller. For \(m>1\) (6) concerns only the quotient locations, not a new conditional law for original fixed points on the separate symmetry branches.

The symmetry dichotomy and synchronization mechanism have substantial classical antecedents (Antonov-type circle random dynamical systems, e.g. [GS], [Mal]); the new asserted result is the exact count law (5) for actual long flow maps, and their quotient fixed-location law (6), utilizing the Rice count. No priority is asserted for generic random synchronization or the existence of a finite symmetry factor.

## 2. Positive-density coordinate with constant Itô drift

The auxiliary diffusion (2) is smooth and uniformly elliptic on a compact connected circle. Its unique invariant law has a strictly positive smooth density \(r\), integrating to one on one period, by the standard elliptic diffusion theorem (strictly positive heat kernel, invariant density regularity, and Doeblin uniqueness). Integrating its stationary forward equation once yields
\[
 \tfrac12(Ar)'-(A'/2-B)r=c,\qquad
 \tfrac12 A r'+B r=c
 \tag{7}
\]
for a real constant \(c\): the derivative of the first expression is zero by stationarity. This proves directly the equation we need from the auxiliary density. In particular we do not require a separate assertion about the full time-reversed stochastic flow to motivate or justify (2).

The map \(h\) in (3) is a smooth increasing diffeomorphism of the lifts and an orientation-preserving diffeomorphism from \(\mathbb{T}_{L_0}\) to \(\mathbb{T}_1\). Its derivative is the bounded strictly positive periodic function \(r\). Itô's formula for \(Y_t=h(X_t)\), using (7), gives the transformed Itô equation
\[
 dY_t=c\,dt+\sum_j s_j(Y_t)\,dW_j(t).
 \tag{8}
\]
Thus the Itô drift is constant. The normalized noise coefficients are smooth and periodic of period one, and \(\widetilde A(y)=\sum s_j(y)^2\) is bounded below by a strictly positive constant since \(r\) is. For later use, the construction is invariant in the required sense: fixed-point counts and attracting/repelling character are preserved under the deterministic diffeomorphism \(h\), since at a fixed point the conjugate derivative equals the original derivative.

The common period group in (4) is closed by continuity and is a subgroup by periodicity. A closed subgroup of \(\mathbb{R}/\mathbb{Z}\) is either the full group or \(\{0,1/m,\ldots,(m-1)/m\}\): an infinite subgroup contains arbitrarily small nonzero representatives and hence, by taking multiples, is dense; a finite subgroup is cyclic with least positive representative dividing one. If the full group occurs, every coefficient is constant, and the lift solution of (8) is
\[
 Y_T(y)=y+cT+\sum_j s_j W_j(T).
\]
The displacement modulo one has an absolutely continuous nondegenerate Gaussian-derived distribution, so is not zero modulo one almost surely for every fixed \(T>0\). This proves the constant case. Otherwise \(l=1/m\) is a genuine period of all coefficients. The constant drift and this same periodicity imply that the lifted flow maps obey \(Y_{s,t}(y+l)=Y_{s,t}(y)+l\) pathwise by uniqueness, so the quotient circle is well-defined. On that quotient no nontrivial shift is a common period, by minimality of \(l\).

We now work primarily with (8) on a circle of length \(l_0>0\) which is any common period of its nonconstant coefficients (in particular the length one or \(l\)). Write \(F_t(y)\) for its lifted flow at time \(t\) and \(J_t(y)=\partial_y F_t(y)>0\) for its positive derivative. All coefficients in what follows are on this circle; its transition density is denoted \(p_t(y,z)\) with respect to ordinary Lebesgue length measure.

## 3. The expected count tends to two

We first show derivative contraction at any fixed input of the nonconstant transformed flow. Differentiating (8) with respect to the initial coordinate gives the scalar Itô equation
\[
 dJ_t(y)=J_t(y)\sum_j s_j'(F_t(y))\,dW_j(t),\qquad J_0(y)=1,
\]
since the derivative of the constant drift is zero. It follows by the stochastic exponential formula that
\[
 \log J_t(y)=\sum_j\int_0^t s_j'(F_u(y))\,dW_j(u)
             -\tfrac12\int_0^t\sum_j|s_j'(F_u(y))|^2\,du .
 \tag{9}
\]
The martingale divided by \(t\) tends to zero a.s., since its quadratic variation is bounded by a constant times \(t\) (standard continuous-martingale strong law). The time average of the integrand in the second term converges almost surely to its integral under the unique stationary forward law \(\pi_{l_0}\), for every deterministic initial point, by ergodicity of the smooth elliptic one-point diffusion on a compact circle. This integrand is nonnegative and not identically zero because the noise vector is nonconstant; the stationary density is positive everywhere, so its integral is strictly positive. Thus for each fixed \(y\),
\[
 J_t(y)\longrightarrow0\quad\text{almost surely}.
 \tag{10}
\]
Only this pointwise-in-input statement is required; there is no uniform contraction claim for the entire circle.

Let \(N_s(T)\) be the number of fixed points of the random time-\(T\) circle map with derivative less than one. Almost surely every fixed point is nondegenerate by the source [RA] applied to the smooth uniformly elliptic transformed diffusion, and rescaling the circle if necessary. Each fixed point is either attracting (\(J<1\)) or repelling (\(J>1\)). The two counts agree pathwise. For detail, a lift displacement \(D(y)=F_T(y)-y\) is periodic with period \(l_0\). All fixed points correspond to zeros of \(D-kl_0\) for integers \(k\); for each integer, a finite set of nondegenerate zeros of this periodic real function has equally many upward and downward crossings. These correspond respectively to derivative \(J>1\) and \(J<1\). Summing gives \(N(T)=2N_s(T)\). One may also note that two distinct points within a period have displacement difference of absolute value less than \(l_0\), by strictly increasing \(F_T\) with the period relation; hence at most one integer level occurs, but this is not needed for the count equality.

The source's periodic Rice formula [RA, Proposition 4.17(ii), Corollary 4.18 Eq. (32)] applied to the nonnegative weight indicating \(J<1\) gives
\[
 E N_s(T)=\int_{\mathbb{T}_{l_0}} p_T(y,y)
        E_{y\to y;T}\big[(1-J_T)_+\big]\,dy .
\]
Here \(E_{y\to y;T}\) denotes the whole-flow conditional law with circle endpoint \(y\) (a sum over lifts of the source's bridges). It is not a bridge of the Jacobian alone. Since \(J_T>0\), expand
\[
 E N_s(T)=\int p_T(y,y)\,dy-
 \int p_T(y,y)E_{y\to y;T}\big[\min(1,J_T)\big]\,dy .
 \tag{11}
\]
The first integral tends to one: the transition kernel converges uniformly to the strictly positive stationary density on the compact circle. For clarity, ellipticity and compactness give upper and positive lower bounds on the time-one transition density, Doeblin contraction gives convergence in total variation uniformly over initial states, and convolution against a bounded time-one kernel gives uniform density convergence for large times. Thus the trace converges to the integral of a probability density.

For \(T\ge2\), use the bridge decomposition at time \(T-1\), the independence of the final unit interval of noise, and the chain rule
\(J_T(y)=J_{T-1}(y)\,J_{T-1,T}(F_{T-1}(y))\). For positive \(u,v\), \(\min(1,uv)\le\min(1,u)\max(1,v)\), so the second integral in (11) is bounded by
\[
 C_1\int_{\mathbb{T}_{l_0}} E[\min(1,J_{T-1}(y))]\,dy
 \tag{12}
\]
where \(C_1=\sup_{x,z}p_1(x,z)E_{x\to z;1}[\max(1,J_1)]<\infty\).
Here the bridge-decomposition identity is precisely the one used to obtain [RA, Eq. (35)] from its Rice expectation, and the boundedness of the last-interval weighted kernel is the source's bound on \(\Upsilon\) just above that equation, in dimension one where its \(e(J)=\max(1,J)\). That upper bound uses only the smooth elliptic bounded-coefficient and bridge/derivative moment hypotheses, not the additional joint-Jacobian Hörmander assumption used later for their lower bound. For additional verification in the present constant-drift model, (9) makes \(J_t\) a true martingale stochastic exponential on bounded horizons because all \(s_j'\) are bounded. Weighting paths from \(x\) by \(J_1\), Girsanov gives the uniformly elliptic one-point diffusion with the same noise and drift \(c+\sum_j s_j s_j'=c+\widetilde A'/2\). Its time-one transition density is bounded on the compact circle. Thus \(p_1(x,z)E_{x\to z;1}[J_1]\) has this bounded density version; the source bridge weak continuity and Fatou for the positive continuous derivative functional give a lower-semicontinuous version in the endpoint, so an a.e. bound extends to all endpoints. Together with the ordinary bounded transition density and \(\max(1,J)\le1+J\), this supplies the same uniform \(C_1\). One may use the source's established bound directly instead.

By (10) the integrand in (12) tends to zero for each fixed \(y\) and is at most one. Two dominated convergence applications (expectation and spatial integration) show that (12) tends to zero. Thus (11) yields \(E N_s(T)\to1\), and the crossing count equality gives
\[
 E N(T)\longrightarrow2
 \tag{13}
\]
on every period circle of the nonconstant transformed coefficients. This holds without a two-point Hörmander condition or assumption of ergodic spatial derivative fields. The argument uses only the one-point uniformly elliptic diffusion, ordinary derivative equation, and the exact source Rice identity.

## 4. Pairwise synchronization on the minimal symmetry quotient

Now use the minimal period \(l=1/m\). For deterministic lifted inputs \(x<y<x+l\), pathwise orientation preservation and the lift periodicity ensure
\[
 D_t=F_t(y)-F_t(x)\in(0,l)\quad\text{for all }t\ge0.
\]
Subtracting the two Itô equations (8), the constant drifts cancel:
\[
 dD_t=\sum_j\big(s_j(F_t(x)+D_t)-s_j(F_t(x))\big)dW_j(t).
 \tag{14}
\]
The bounded continuous martingale \(D_t\) therefore has constant expectation \(ED_t=y-x\), converges almost surely to some \(D_\infty\in[0,l]\), and its quadratic variation is a.s. finite. For the latter, the martingale is bounded in \(L^2\), so \(E\langle D\rangle_t=E D_t^2-D_0^2\le l^2\); monotone convergence gives finite quadratic variation almost surely. These arguments use fixed inputs, not a comparison of all points simultaneously.

Define the uniformly continuous bounded function
\[
 g(z,\theta)=|\boldsymbol s(z+\theta)-\boldsymbol s(z)|^2,
 \qquad z\in\mathbb{T}_l,\quad 0\le\theta\le l.
\]
Then \(\langle D\rangle_t=\int_0^t g(F_u(x),D_u)\,du\). The mean per unit time tends to zero by finiteness of the quadratic variation. On a common probability-one event the time averages of \(g(F_u(x),\theta)\) converge to \(\int g(z,\theta)\pi_l(dz)\) for all rational \(\theta\) in the interval (the one-point ergodic theorem used above), and hence for all \(\theta\in[0,l]\) simultaneously via a finite-net approximation and uniform continuity. Because \(D_u\to D_\infty\), uniform continuity and the Cesàro mean show that replacing \(D_u\) in the time average by \(D_\infty\) changes its limit by zero. Thus
\[
 0=\int_{\mathbb{T}_l} |\boldsymbol s(z+D_\infty)-\boldsymbol s(z)|^2\,\pi_l(dz)
\quad\text{almost surely}.
\]
The invariant density is positive everywhere. By continuity, the integral can be zero only if the noise vector has period \(D_\infty\). Minimality of \(l\) now forces \(D_\infty=0\) or \(l\). Therefore the circular distance between the two quotient flow trajectories tends to zero a.s. For any finite deterministic set of input points this synchronization holds for every distinct pair simultaneously.

Equation (14) also shows for any deterministic oriented arc \(C\subset\mathbb{T}_l\) that the expected oriented length of its image under a flow of any deterministic duration equals \(|C|\). The arc length is just the difference of the corresponding ordered lifts, in \([0,l]\), with endpoints interpreted modulo their chosen period. This observation also applies conditionally to a random arc independent of the future noise. It will allow us to split a long map into two long independent maps without any bound on how their Lipschitz constants grow.

Classical antecedents for the synchronization/finite-factor phenomenon include Antonov's theorem and Gelfert–Stenflo [GS, Corollary 1], which give synchronization, finite cyclic factor, or common isometry conjugacy under their minimal iid circle-iteration hypotheses, and Malicet [Mal]. We give the direct diffusion proof here to identify the factor explicitly by (4), not to claim a first synchronization theorem.

## 5. High probability of two fixed points on the minimal quotient

All remaining flow maps in Sections 5–6 are on \(\mathbb{T}_l\). For \(T>0\) split the long flow into its first and second halves, \(f_T=F_{0,T/2}\) and \(g_T=F_{T/2,T}\) as circle maps. They are independent and identically distributed time-\(T/2\) maps. Fix an integer \(n\ge3\), and let grid vertices be \(x_i=i l/n\) modulo \(l\), \(0\le i<n\). Let \(I_i\) be the closed oriented grid arc from \(x_i\) to \(x_{i+1}\) with indices cyclic; it has length \(l/n\). By the synchronization established in Section 4, all finitely many images \(f_T(x_i)\) cluster in a circular arc of length tending to zero in probability (indeed on a common flow as \(T\to\infty\) they do a.s.). The images are always distinct and preserve cyclic order. Write \(L_i(T)=|f_T(I_i)|\) for their successive oriented arc lengths, summing to \(l\). Choose \(i_T\) as the index of a largest such arc (tie-break deterministically). Clustering forces its length to converge in probability to \(l\), because the circular gap complementary to an arc containing all images is contained in one consecutive-image gap. Let
\[
 C_T=f_T(\mathbb{T}_l\setminus\operatorname{int} I_{i_T})
\]
be the closed complementary image arc. It contains all images of the grid vertices and has length \(|C_T|=l-L_{i_T}(T)\to0\) in probability and expectation (bounded by \(l\)).

Let \(A_T=g_T(C_T)\) be its image under the future half flow, a connected oriented arc. The conditional arc-length martingale property at the end of Section 4 gives
\[
 E[\,|A_T|\,|\,f_T]=|C_T|,\qquad E|A_T|\longrightarrow0 .
 \tag{15}
\]
Hence the **entire** original grid complement remains mapped to an arc with length tending to zero in probability even after the second long half map. This avoids any assumption of a Lipschitz bound uniform in the duration of the second flow.

Set \(y_T=g_T(f_T(x_0))\), a grid image in \(A_T\). Given \(f_T\), the law of \(y_T\) is the transition density over time \(T/2\) from the given input \(f_T(x_0)\). For \(T/2\ge1\) this density has a uniform finite bound \(C_2\), independent of that starting point and \(T\), by the bounded time-one kernel and Markov convolution. Fix \(\delta>0\) small relative to the grid spacing. The conditional probability that \(y_T\) belongs to the exceptional input cell \(I_{i_T}\) or to the union of circular \(\delta\)-neighborhoods of the grid vertices is no larger than
\[
 C_2(l/n+2n\delta).
 \tag{16}
\]
This uses only the independent future diffusion density and the Lebesgue length of those sets, even though the exceptional index depends on \(f_T\).

On the event that \(|A_T|<\delta\) and \(y_T\) avoids the set in (16), the arc \(A_T\), which contains \(y_T\), lies entirely in the interior of a grid cell \(I_j\) with \(j\ne i_T\). The full flow map \(g_T\circ f_T\) takes every point of the grid complement \(\mathbb{T}_l\setminus\operatorname{int} I_{i_T}\) into \(A_T\); in particular it maps all of \(I_j\) into its own interior. In a real coordinate on \(I_j\), choose the lift of this image inside the same interval. The difference of the map and identity is positive at the left endpoint, negative at the right. By continuity this gives a fixed point on the circle, and by nondegeneracy at least one such crossing is downward (attracting). Thus, using (15),(16) and letting \(T\to\infty\) at fixed \(n,\delta\),
\[
 \limsup_{T\to\infty}P(N_l(T)=0)\le C_2(l/n+2n\delta).
\]
Here \(N_l(T)\) is the fixed-point count on the minimal quotient. First let \(\delta\downarrow0\), then \(n\to\infty\). This proves \(P(N_l(T)>0)\to1\). Nondegenerate fixed points on the circle occur in balanced attracting/repelling pairs, so \(P(N_l(T)\ge2)\to1\).

On this same quotient the expectation tends to two by (13). Since the count is nonnegative and even, one has
\[
 2P(N_l(T)\ge4)\le E N_l(T)-2P(N_l(T)\ge2)\longrightarrow0.
\]
It follows \(P(N_l(T)=2)\to1\), and then the two consist of one attracting and one repelling point. We also record the exact tail control needed later:
\[
 E[N_l(T);\,N_l(T)\ne2]=E N_l(T)-2P(N_l(T)=2)\longrightarrow0.
 \tag{17}
\]
Thus rare extra-fixed-point events contribute vanishing expected count; no unsupported uniform-integrability inference is needed.

## 6. Independent quotient fixed-location limit

The grid proof also identifies the limiting locations, but a further independence argument is necessary. For each fixed grid, the image-arc length martingale gives \(E L_i(T)=l/n\) exactly for every \(i\). Since \(i_T\) is the largest image gap index and \(l-L_{i_T}(T)\to0\) in mean, for every \(i\)
\[
 E|L_i(T)-l\,1\{i_T=i\}|
 \le E[l-L_{i_T}(T)]\longrightarrow0.
\]
Indeed if \(i=i_T\) the left-hand difference is \(l-L_{i_T}\); otherwise \(L_i\le l-L_{i_T}\). Hence
\[
 P(i_T=i)\longrightarrow1/n\qquad(i=0,\ldots,n-1).
 \tag{18}
\]
This identifies the asymptotic distribution of the exceptional *input cell*, not just of the image cluster.

Let \(x_*\) be any fixed point on \(\mathbb{T}_l\). The endpoint \(g_T(x_*)\) depends only on the second-half noise, so it is independent of \(i_T\), and its law converges to \(\pi_l\). Moreover
\[
 \operatorname{dist}_{\mathbb{T}_l}(y_T,g_T(x_*))\longrightarrow0
 \quad\text{in probability}.
 \tag{19}
\]
For every \(\epsilon>0\), condition on the independent first-half input \(f_T(x_0)\); for \(T/2\ge1\) its law has a uniformly bounded density. The probability of distance exceeding \(\epsilon\) is bounded by that density bound times
\(\int_{\mathbb{T}_l} P(\operatorname{dist}(g_T(y),g_T(x_*))>\epsilon)\,dy\). For every fixed \(y\) the integrand tends to zero by pairwise synchronization on the minimal quotient; bounded convergence gives (19). Importantly this does not assume a uniform-in-initial-point synchronization estimate.

Define \(c_i\) as the midpoint of the grid cell \(I_i\). On the good event used in Section 5, additionally intersected with \(N_l(T)=2\), all fixed points outside the interior of \(I_{i_T}\) must belong to the arc \(A_T\subset\operatorname{int} I_j\). The displacement from the selected lift of the full map on \(I_j\) is positive at the left endpoint and negative at the right. The two possible nondegenerate fixed points cannot both be in \(I_j\): the number of simple sign-changing zeros between endpoints of opposite signs is odd, and in \(I_j\) any fixed point is a zero of that one lift displacement. There is at least one, a downward crossing. Thus the unique attracting fixed point \(S_T\) is in \(A_T\), and the unique repeller \(U_T\) is in \(\operatorname{int}I_{i_T}\) (its endpoints are mapped into the interior of the disjoint cell \(I_j\), so are not fixed). Consequently on this good event
\[
 \operatorname{dist}(S_T,y_T)\le |A_T|,\qquad
 \operatorname{dist}(U_T,c_{i_T})\le l/n .
 \tag{20}
\]
The complement of this good event at fixed \(n,\delta\) has limsup probability at most \(C_2(l/n+2n\delta)\), by (15)–(16) and \(P(N_l(T)=2)\to1\). For each fixed \(n\), (18) and independence of the two half flows show
\[
 (g_T(x_*),c_{i_T})\Longrightarrow
       \pi_l\otimes\left(n^{-1}\sum_{i=0}^{n-1}\delta_{c_i}\right).
 \tag{21}
\]
To pass to the true locations, take any bounded Lipschitz function of two circle points. On the good event (19)–(20) bound the difference of its values at \((S_T,U_T)\) and \((g_T(x_*),c_{i_T})\) by its Lipschitz constant times the sum of the first-location distance errors and \(l/n\). Boundedness of the metric and convergence in probability of first-location errors give convergence of their expectations to zero, except for the bad-event error already bounded by twice the supremum norm times its probability. First let \(T\to\infty\), then \(\delta\downarrow0\), and finally \(n\to\infty\). The uniform midpoint measures in (21) converge weakly to uniform length probability \(u_l\). The error tends to zero, yielding for every such test function the limit expectation under \(\pi_l\otimes u_l\). These tests determine weak convergence on the compact product, proving (6).

For any arbitrary convention for the points when \(N_l(T)\ne2\), this final event has probability tending to zero, so the convention does not affect the limit. No assertion about a limit of the whole trajectory is made; the limiting locations here belong to the two ordinary fixed points of each finite long time map.

## 7. Lifting the minimal quotient count

For nonconstant coefficients on the normalized original circle of length one, let \(l=1/m\). The lift obeys \(F_T(y+l)=F_T(y)+l\). A fixed point of the quotient map means \(F_T(y)-y=k l\) for an integer \(k\). All quotient fixed points correspond to the same integer for any chosen real lift of the time map: for \(y<z<y+l\), by increasing order and period relation,
\[
 0<F_T(z)-F_T(y)<l,\qquad
 -l<(F_T(z)-z)-(F_T(y)-y)<l.
\]
If both are quotient-fixed, their displacement difference is an integer multiple of \(l\), hence must be zero. Periodicity of the displacement extends the same value to all representatives of each quotient fixed point. Therefore if no quotient fixed point exists, neither does an original one; otherwise exactly one of the following occurs:
- if \(k\) is divisible by \(m\), every quotient fixed point has \(m\) distinct corresponding fixed points of the original circle;
- otherwise none of the quotient fixed points has any fixed lift on the original circle.

In particular \(N(T)\le m N_l(T)\) always, and on the event \(N_l(T)=2\) the only possible values of \(N(T)\) are 0 and \(2m\). On its complement, (17) implies
\[
 E[N(T);N_l(T)\ne2]\le mE[N_l(T);N_l(T)\ne2]\to0 .
\]
The mean of the original count tends to two by Section 3 applied with period one. Hence
\[
 2= \lim_{T\to\infty} E N(T)
 =\lim_{T\to\infty}2m\,P(N(T)=2m,\ N_l(T)=2),
\]
where the second limit exists because the rare-event expected contribution vanishes. Thus \(P(N(T)=2m)\to1/m\), removing the quotient event at vanishing probability cost. The complementary probability of \(N(T)=0\) tends to \(1-1/m\), and all other possibilities have total probability tending to zero. Along with the constant case this proves Theorem 1, including (5). Since the limiting measure is supported on two points, convergence of these atom probabilities and the vanishing complement gives total variation convergence.

## 8. Examples and interpretation

The law depends on the spatial noise vector of the flow and is not determined by its one-point generator alone. On the unit-length circle, take any integer \(m\ge1\) and the Itô SDE
\[
 dY=c\,dt+\cos(2\pi mY)\,dW_1+\sin(2\pi mY)\,dW_2 .
\]
Its point diffusion is simply Brownian motion with constant drift \(c\): the one-point covariance is identically one. The coordinates in (8) are already normalized, the invariant auxiliary density is uniform, and the common period group has order \(m\). Thus its long-map fixed-point count has the limiting law (5), with mean two. In contrast take \(s_1\equiv1,s_2\equiv0\), with the same drift and exactly the same one-point generator \(\tfrac12\partial_y^2+c\partial_y\). This is the rotation case and has zero ordinary fixed points almost surely at each deterministic \(T>0\). Therefore even the entire one-point transition law for all times does not determine the limiting fixed-point count law. The distinction comes from common-noise geometry of the flow, not from the scalar diffusion generator.

These conclusions are about each deterministic long observation time and convergence in probability/distribution (and the stated limiting first moment). They do not assert eventual almost sure equality of counts along all times, exact finite-\(T\) count probabilities, or an analogous classification in dimensions two and higher. For finite \(m>1\), the joint fixed-location result pertains to the synchronization quotient; no claim about their conditional distribution on the original \(m\) branches given a nonzero fixed count is made.

## References and exact scope

[RA] Hamza Ruzayqat and Elsiddig Awadelkarim, *Stochastic differential equations with coupled boundary conditions: solution paths, conditioned laws and their simulation*, arXiv:2612.48303v1, 30 December 2026. https://arxiv.org/abs/2612.48303v1 . Actual Proposition 4.1(i), Proposition 4.17, Corollary 4.18 Eq. (32), Theorem 4.19 and its one-dimensional comment, and the Eq. (35) transition-derivative bridge estimate are direct antecedents. Their one-dimensional expected-count order bounds and higher-dimensional typical exponent are not the exact circle law above. No novelty is claimed for the underlying Rice formula or source bridge construction.

[GS] Katrin Gelfert and Örjan Stenflo, *Random iterations of homeomorphisms on the circle*, Modern Stochastics: Theory and Applications 4 (2017), 253–271, https://arxiv.org/abs/1710.00565v2 . Actual Corollary 1 gives the Antonov-type synchronization, finite cyclic factor or common isometry trichotomy in the iid minimal setting, a direct conceptual antecedent. They explicitly credit Antonov and Malicet for the earlier trichotomy. Our transformed arc-length martingale and factor argument is the direct diffusion proof needed here, not a generic first synchronization claim.

[Mal] Dominique Malicet, *Random walks on Homeo(S1)*, https://arxiv.org/abs/1412.8618 . Related random-circle contraction, synchronization, attraction-domain and semigroup fixed-point statements (including existence of a semigroup element with one attractor/repeller under appropriate conditions) are classical antecedents. These concern random trajectory convergence, contraction and semigroup maps, not the exact distribution proved here for the number of ordinary fixed points of a single long random diffusion map. Generic random invariant/cocycle fixed points are also distinct from the ordinary fixed points of the sampled finite map considered here.

Classical smooth compact elliptic diffusion theory, the stochastic exponential/Girsanov formula, one-point ergodicity, and martingale convergence and strong laws are used with the stated hypotheses. Targeted historical and rolling-current searches for long random-time-map circle fixed-point counts, finite symmetry and synchronization located the above related results and source one-dimensional order bounds, but no exact general count mixture (5) and independent quotient ordinary-fixed-location law (6). The precision is the concrete smooth uniformly elliptic one-dimensional flow, not arbitrary random diffeomorphism laws, and the proposed novelty is the explicit count distribution and joint location conclusion.

