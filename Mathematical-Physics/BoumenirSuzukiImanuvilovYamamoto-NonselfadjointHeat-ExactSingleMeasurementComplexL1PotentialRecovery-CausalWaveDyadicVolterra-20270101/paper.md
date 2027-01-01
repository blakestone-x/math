# Exact recovery of an arbitrary complex integrable potential from one finite-window heat flux

## Abstract

Consider the Dirichlet heat equation on a known finite interval with an unknown complex $L^1$ potential and one known initial state. We prove that any continuously differentiable initial profile which is nonzero everywhere on the closed interval, including the constant initial state, determines the entire potential from an exact heat-flux record at only one endpoint on any nonempty open positive-time interval. The initial state need not satisfy the homogeneous boundary values at time zero. The result is not a conditional uniqueness theorem requiring a priori spectral excitation, real potentials, a known portion of the potential, or an actively driven boundary. A positive-time graph-norm Laplace argument converts equal heat records into equal resolvent data. An exact causal d'Alembert construction then reduces this to a one-sided wave equation. The discontinuity at the endpoint under odd reflection creates a characteristic term with the value of the unknown difference at half the current distance. We retain this term rather than suppress it with a compatibility assumption. An integrated dyadic Volterra inequality resolves the critical $L^1$ case. This proves exact potential uniqueness, and thus full operator determination within the stated class, using the same single observation as the universal spectral-observation theorem in the companion. Earlier one-dimensional and general inverse parabolic uniqueness literature is credited; the distinct scope here is arbitrary complex integrable potentials, a boundary-incompatible nonvanishing initial profile, and the direct critical dyadic proof.

## 1. Main theorem

Fix $L>0$. For each $q\in L^1(0,L;\mathbb C)$ define $H_q=-\partial_x^2+q$ with homogeneous Dirichlet conditions by its sectorial form on $H_0^1(0,L)$. For an initial profile $f\in C^1([0,L];\mathbb C)$ let
$$
\omega_q(t)=\partial_x(e^{-tH_q}f)(0),\qquad t>0.                       \tag{1}
$$
The derivative is the inward derivative at the left end. No compatibility at $t=0$ is assumed.

**Theorem 1.** If $\min_{[0,L]}|f|>0$, then for any $q_1,q_2\in L^1(0,L;\mathbb C)$ the equality
$$
\omega_{q_1}(t)=\omega_{q_2}(t)
$$
on any nonempty open subinterval of $(0,\infty)$ implies $q_1=q_2$ almost everywhere on $(0,L)$.

The theorem holds for the single known initial profile $f\equiv1$, or for the exponential $f(x)=e^{-ax}$ with any fixed $a>0$. In the latter case choosing $a$ as in the companion spectral-observation theorem additionally guarantees explicit noncancellation of every Dirichlet eigenvalue pole and its algebraic order uniformly on a prescribed $L^1$ potential ball. The uniqueness theorem itself needs no a priori amplitude bound on the potential and no large $a$.

All time data here are exact continuum data. Equality may be replaced by equality almost everywhere on the open interval, because the flux is analytic for positive time. We do not assert stability of analytic continuation, robust full recovery from noisy data, or recovery of an unknown length or unknown initial profile.

## 2. From heat records to resolvent derivative data

We record the basic operator details in this low-regularity setting. On $H_0^1(0,L)$,
$$
\|v\|_\infty^2\le2\|v\|_2\|v'\|_2,\qquad
\left|\int q|v|^2\right|\le2\|q\|_1\|v\|_2\|v'\|_2 .
$$
Thus the potential form has infinitesimal relative form bound, and the Dirichlet form defines a lower sectorial operator generating an analytic semigroup. The graph domain is
$$
D(H_q)=\{v\in H_0^1(0,L): -v''+qv\in L^2(0,L)\},
$$
where the derivative is initially distributional. Each such $v$ belongs to $W^{2,1}(0,L)$ because $qv\in L^1$. Its endpoint derivative $g(v)=v'(0)$ is bounded for the graph norm. Indeed the form identity and Young's inequality give $\|v'\|_2^2\le C(\|H_qv\|_2\|v\|_2+\|v\|_2^2)$; also $\|v''\|_1\le\|q\|_1\|v\|_\infty+\sqrt L\|H_qv\|_2$. Finally $|v'(0)|\le L^{-1}\|v'\|_1+\|v''\|_1$ by integrating the variation of $v'$. The domain description follows in both directions by weak integration by parts.

Consequently (1) is analytic on positive real times by analytic semigroup smoothing into the graph domain. Equality on the observation interval implies equality for all $t>0$. For a positive delay $\tau$ the usual graph-norm Laplace formula of the semigroup restricted to the domain gives
$$
\int_0^\infty e^{-\zeta t}\omega_q(t+\tau)\,dt
=g((\zeta+H_q)^{-1}e^{-\tau H_q}f)                                     \tag{2}
$$
for sufficiently large real $\zeta$, where the integral converges absolutely. The right half-line on which this holds can be chosen independently of $\tau$ for each fixed pair of operators, using their exponential growth bounds. The graph-domain norm of the delayed state may depend on $\tau$, which is harmless.

As $\tau\downarrow0$, $e^{-\tau H_q}f\to f$ strongly in $L^2$, and $g(\zeta+H_q)^{-1}$ is a bounded functional on $L^2$. Therefore equal delayed transforms imply
$$
g((\zeta+H_{q_1})^{-1}f)=g((\zeta+H_{q_2})^{-1}f)
\quad\hbox{for all sufficiently large real }\zeta.                     \tag{3}
$$
This limiting argument specifically avoids assuming that the raw endpoint heat flux is integrable at time zero. In what follows (3), rather than a termwise spectral expansion of the heat record, is the data input.

## 3. Causal wave construction with an incompatible initial state

Extend $q$ evenly from $(0,L)$ to $(-L,L)$ and then $2L$-periodically to $\mathbb R$, denoting the extension by $q_e$. Extend $f$ oddly to $(-L,L)$ and $2L$-periodically, denoting it by $f_o$. Assign zero at reflected seam points for the odd function; pointwise choices on this countable set do not change the integrals. Both extensions are odd/even about zero and about $L$ in the appropriate sense. The function $f_o$ is bounded and piecewise continuously differentiable, with jumps at the reflected endpoints, and $q_e$ is locally integrable. If $Q=\|q\|_{L^1(0,L)}$, every interval of length $2r$ has $q_e$-mass bounded by $C Q(1+r)$, with $C$ depending only on $L$.

On $\mathbb R\times[0,\infty)$ set
$$
U_0(x,t)=\tfrac12\{f_o(x+t)+f_o(x-t)\}.
$$
The causal wave with zero initial velocity is the solution of
$$
U(x,t)=U_0(x,t)-\tfrac12\int_0^t\int_{x-(t-s)}^{x+(t-s)}
q_e(y)U(y,s)\,dy\,ds.                                                   \tag{4}
$$
We construct it without requiring an energy-class initial value or any compatibility at the seam.

For a bounded-on-compact-times measurable function with norm
$\|U\|_b=\operatorname*{ess\,sup}_{x,t\ge0}e^{-bt}|U(x,t)|$,
the integral operator in (4) has norm at most
$$
\tfrac12 C Q\int_0^\infty e^{-br}(1+r)\,dr.
$$
Choose $b$ large enough to make this less than $1/2$. The fixed point theorem gives a unique measurable solution in the exponentially weighted bounded class and a uniform growth estimate
$$
|U(x,t)|\le C_0 e^{bt}                                                  \tag{5}
$$
almost everywhere. Periodicity in $x$ and oddness about zero and $L$ follow by applying these symmetries to (4) and using uniqueness (the potential is invariant under both reflections). The integral term has a continuous representative, so we take $U$ as the sum of this representative and the specified $U_0$. In particular reflection identities hold away from possible free-characteristic jump points and hold distributionally everywhere. Bound (5) can be arranged for all representatives defined this way by increasing the constant.

A useful form of the integral term is
$$
\mathcal A_F(x,t)=-\tfrac12\int_{\mathbb R}
\int_0^{(t-|x-y|)_+} F(y,s)\,ds\,dy,\qquad F(y,s)=q_e(y)U(y,s).           \tag{6}
$$
For $(x,t)$ in a bounded spatial/time rectangle, $F$ is dominated by $C |q_e(y)|$ on a fixed bounded $y$ range. The upper integration limit in (6) is Lipschitz in $(x,t)$, so $\mathcal A_F$ is jointly Lipschitz there: the absolute difference of two inner integrals is bounded by the difference of the upper limits times $C|q_e(y)|$. At each fixed $x$, its $t$ derivative exists almost everywhere and satisfies
$$
|\partial_t\mathcal A_F(x,t)|
\le\tfrac12\int_{|x-y|\le t}C |q_e(y)|\,dy.                             \tag{7}
$$
This can be justified either by the Lipschitz difference estimate or by differentiating the absolutely continuous inner integral using Fubini. The resulting bound holds for almost every $t$ for each $x$, and therefore on the corresponding product region. Similar spatial derivative bounds hold on bounded rectangles. In particular the entire discontinuity of $U$ is that of the free wave $U_0$; the added term is continuous.

## 4. Laplace transform of the causal wave

For real $\sigma>b$ sufficiently large let
$$
\widehat U(x,\sigma)=\int_0^\infty e^{-\sigma t}U(x,t)\,dt,\qquad
K_\sigma(x)=\frac{e^{-\sigma|x|}}{2\sigma}.
$$
All exchanges below follow from (5), periodic local $L^1$ control of $q_e$, and exponential decay. Integrating the free term in (4) and then using the form (6) gives the identity
$$
\widehat U=\sigma K_\sigma*f_o-K_\sigma*(q_e\widehat U).                 \tag{8}
$$
For example, for the Duhamel term at fixed $y,s$ the admissible times have $t\ge s+|x-y|$, whose weighted integral is $\sigma^{-1}e^{-\sigma(s+|x-y|)}$. This supplies exactly the coefficient in the second term. The first term follows by substituting $y=x\pm t$ in the free wave's two time integrals.

The function $K_\sigma$ solves $(-\partial_x^2+\sigma^2)K_\sigma=\delta_0$ in distributions, so (8) gives
$$
(-\partial_x^2+\sigma^2+q_e)\widehat U=\sigma f_o.                      \tag{9}
$$
The convolution against the locally integrable periodic data is continuous in $x$: on compact intervals the kernel is continuous and bounded, and the integrals over distant periods have uniformly summable exponential tails. Thus $\widehat U$ is a bounded continuous periodic function, odd about both reflected endpoints. Equation (9) further implies $\widehat U\in W^{2,1}_{\mathrm{loc}}(\mathbb R)$, since its second distributional derivative is locally integrable. In particular its restriction to $(0,L)$ belongs to $H_0^1$, with zero values at both endpoints; its full Schrödinger expression is in $L^2$ by (9). The domain identification in §2 now proves the exact resolvent relation
$$
\widehat U|_{(0,L)}=\sigma(\sigma^2+H_q)^{-1}f                           \tag{10}
$$
for sufficiently large real $\sigma$. This constructs the required heat-to-wave Laplace relation directly, without any functional-calculus assumption on an incompatible wave initial state.

For the pair $q_1,q_2$, denote their waves by $U_1,U_2$, put
$$
p=q_1-q_2,\qquad W=U_1-U_2,\qquad
F(y,s)=p_e(y)U_2(y,s)+(q_1)_e(y)W(y,s).
$$
The free term is the same for both waves, and
$$
W(x,t)=\mathcal A_F(x,t).                                               \tag{11}
$$
In particular $W$ is jointly Lipschitz on bounded rectangles and odd about zero. The source $F$ is odd about zero, measurable, and bounded by an integrable periodic function of $y$ times an exponential in $s$. We next identify its boundary wave flux as an honest time function, despite the boundary-incompatible individual waves.

## 5. Boundary derivative trace and its Laplace transform

On every compact time interval the spatial derivative of (11) is, for almost every $(x,t)$,
$$
W_x(x,t)=-\tfrac12\int_0^t
\{F(x+t-s,s)-F(x-t+s,s)\}\,ds.                                         \tag{12}
$$
Indeed (11) in the double-integral form of (4) is the difference of two integrals with moving endpoints. For almost every $(x,t,s)$ the elementary fundamental theorem for a locally integrable function of $y$ gives the derivative; local $L^1$ integrability and Fubini give (12) as a weak derivative and hence the actual almost-everywhere derivative of the Lipschitz function. Equivalently one may first smooth $F$ in $y$, differentiate the smooth formula, and use local $L^1$ convergence and the change of variable $y=x\pm(t-s)$ in the derivative integrals. The identity does not require a pointwise trace of $F$ at a singularity.

Define
$$
h(t)=-\int_0^t F(t-s,s)\,ds.                                           \tag{13}
$$
This is a locally integrable function of $t$, since $(t,s)\mapsto(t-s,s)$ is a nonsingular linear change of variables on the triangular region, and $F$ is locally integrable. By oddness of $F$, the right side of (12) with $x=0$ agrees with (13) for almost every $t$.

We show that this is exactly the boundary derivative time trace. For $R>0$, integrate the difference of (12) and (13) in $0<t<R$:
$$
\begin{aligned}
\int_0^R |W_x(x,t)-h(t)|\,dt
&\le\tfrac12\int_0^R\int_0^{R-s}
\big(|F(x+v,s)-F(v,s)|\\
&\hspace{32mm}+|F(x-v,s)-F(-v,s)|\big)\,dv\,ds
\longrightarrow0\quad(x\to0).
\end{aligned}                                                        \tag{14}
$$
The convergence is ordinary spatial translation continuity in local $L^1$ on a fixed slightly enlarged rectangle. Formula (12) may be used at almost every $x$; the bound on its right is uniform as $x\to0$ in that full-measure set. Since $W(0,t)=0$ by continuity and oddness, and since $W$ is spatially Lipschitz for bounded times, integrate $W_x(\xi,t)$ over $0<\xi<x$ and apply (14) to obtain
$$
\frac{W(x,\cdot)}{x}\longrightarrow h
\quad\hbox{in }L^1(0,R)\quad(x\downarrow0).                            \tag{15}
$$
Thus no delta distribution needs to be assigned to the boundary flux of the *difference*. The individual waves can have free jump contributions; these cancel in $W$.

For completeness, the convergence also holds in the exponentially weighted $L^1$ norm over the full half-line for a sufficiently large exponential weight. From (5) and the form of $F$, its integral on any spatial interval of length $2t$ at times $s\le t$ is bounded by $C(1+t)e^{bt}$, with $C,b$ for the fixed pair. For fixed $x,t$ and a small increment in $x$, the difference of the upper limits in (6) is at most the increment; the relevant spatial interval has length at most $2t+2$. Thus $|W(x,t)/x|$ is bounded by $C(1+t)e^{bt}$ for $0<x<1$ using oddness. Formula (13) has the same bound for almost every $t$: substitute $y=t-s$ and estimate $F$ by the periodic integrable coefficients times $e^{bt}$. Hence the weighted tail beyond $R$ is uniformly summable and vanishes as $R\to\infty$, proving the weighted version of (15).

It follows that for all sufficiently large real $\sigma$,
$$
\int_0^\infty e^{-\sigma t}h(t)\,dt
=\partial_x(\widehat U_1-\widehat U_2)(0,\sigma)
=\sigma g\{(\sigma^2+H_{q_1})^{-1}f-(\sigma^2+H_{q_2})^{-1}f\}
=0.                                                                    \tag{16}
$$
The first equality uses (15) and the fact that the Laplace-transformed difference is $W^{2,1}$ and vanishes at the boundary, so its difference quotient converges to its derivative. The second is (10), the last (3). Uniqueness of the Laplace transform for an exponentially integrable function implies $h=0$ almost everywhere. For example the transform is holomorphic on a right half-plane and vanishes there by the identity theorem, and Fourier uniqueness after multiplying by one fixed decaying exponential gives the result. This completes the transfer from exact heat data to the causal difference-wave boundary data.

## 6. One-sided causal estimate

We now work only at times below $L$. On the diamond
$$
\mathcal D_\ell=\{(x,s): |x|+s\le \ell,\ s\ge0\},\qquad 0<\ell\le L,
$$
the even extensions of the potentials involve only $(0,\ell)$ and its reflection, because their backward light cones remain inside this diamond. Let
$$
P(t)=\int_0^t |p(x)|\,dx,\qquad 0\le t\le L.
$$
The uniform bound (5) gives a constant $M$ bounding $U_2$ on $\mathcal D_L$. For fixed $\ell$ and $s\le\ell$ denote by $W_\ell(s)$ the supremum of $|W(x,s)|$ on $|x|+s\le\ell$. Applying the double-integral formula (4) for the source $F$ in (11), and using the cone inclusion, gives
$$
W_\ell(s)\le M P(\ell)s+Q_1\int_0^s W_\ell(v)\,dv,
\qquad Q_1=\|q_1\|_1.                                                 \tag{17}
$$
Indeed the spatial integrals of $|p_e|$ and $|(q_1)_e|$ inside $[-\ell,\ell]$ are $2P(\ell)$ and at most $2Q_1$, canceling the factor $1/2$. The free wave difference is identically zero. Gronwall gives
$$
\sup_{\mathcal D_\ell}|W|\le C P(\ell),                                  \tag{18}
$$
with $C$ finite depending on $L,M,Q_1$ but not on $\ell$. This argument applies to the defined continuous representative of $W$; the estimates initially a.e. extend by continuity.

For $(x,s)\in\mathcal D_\ell$, the representation (6) further bounds the $s$ derivative of $W$ by $C P(\ell)$ almost everywhere, because its source satisfies $|F(y,v)|\le M|p_e(y)|+C P(\ell)|(q_1)_e(y)|$ throughout the backward diamond. More explicitly at each fixed $x$ and any interval of time arguments with $|x|+s\le\ell$, the change of the inner upper limits in (6) gives a Lipschitz constant at most $M P(\ell)+C Q_1 P(\ell)$. We therefore have
$$
|\partial_s W(x,s)|\le C P(t)
\quad\text{for a.e. }(x,s)\in\mathcal D_t,\quad 0<t\le L.                \tag{19}
$$
To use the bound with $t=|x|+s$ at varying arguments one may take a countable decreasing sequence of rational larger diamonds and use continuity of $P$; this removes any exceptional-set dependence. Likewise the correction $A_2=U_2-U_0$ from (6) and (7) obeys
$$
|\partial_s A_2(x,s)|\le C\quad\hbox{on }\mathcal D_L                    \tag{20}
$$
almost everywhere, and $A_2(x,0)=W(x,0)=0$. Statements (19)–(20) need no differentiability of the potential.

Equation (13) with $h=0$ becomes
$$
0=I(t):=\int_0^t p(x)U_2(x,t-x)\,dx+
\int_0^t q_1(x)W(x,t-x)\,dx,\qquad 0<t<L,                              \tag{21}
$$
for almost every $t$. We now differentiate this equation, retaining the contribution of the free jump at $x=t/2$.

## 7. The characteristic half-distance term

When $0<x<t<L$,
$$
U_0(x,t-x)=\tfrac12\{f(t)+f_o(2x-t)\}.
$$
Therefore the free part of (21) is exactly
$$
\begin{aligned}
I_0(t)&=\tfrac12 f(t)\int_0^t p(x)\,dx
-\tfrac12\int_0^{t/2} p(x)f(t-2x)\,dx\\
&\quad+\tfrac12\int_{t/2}^t p(x)f(2x-t)\,dx .
\end{aligned}                                                        \tag{22}
$$
This uses only the odd reflection of the initial profile about zero; the reflected right endpoint cannot occur for $t<L$. Since $p\in L^1$ and $f\in C^1$, all three terms are absolutely continuous in $t$. Differentiation at almost every $t$ gives
$$
I_0'(t)=f(t)p(t)-\tfrac12 f(0)p(t/2)+R_0(t),\qquad
|R_0(t)|\le C P(t),                                                     \tag{23}
$$
where the remainder consists of the three integrals involving $f'$ and has total bound at most $\|f'\|_\infty P(t)$ up to an inessential fixed factor. The boundary at $x=t$ in the first and third terms produces $f(t)p(t)$; the two moving endpoints at $x=t/2$ each produce $-f(0)p(t/2)/4$. This is the exact sign and coefficient of the reflected jump. Omitting it would give an incorrect direct Gronwall proof for incompatible initial profiles.

The remaining terms in (21) are
$$
I_1(t)=\int_0^t p(x)A_2(x,t-x)\,dx+
       \int_0^t q_1(x)W(x,t-x)\,dx .
$$
They are absolutely continuous by the time-Lipschitz bounds for $A_2$ and $W$ at fixed $x$, local integrability of the coefficients, and Fubini. The terms at the moving upper endpoint vanish because $A_2(x,0)=W(x,0)=0$. More explicitly, write each correction as the integral of its time derivative from zero up to $t-x$; change the order of integration by Fubini in the triangular region to see that the derivative of $I_1$ is the integral over $0<x<t$ of the corresponding time derivatives at $t-x$. This derivation is valid a.e. and does not select exceptional time values on characteristics arbitrarily. By (19)–(20),
$$
|I_1'(t)|\le C P(t)+C Q_1 P(t)\le C'P(t).                              \tag{24}
$$
Here the linear change $(x,t)\mapsto(x,t-x)$ preserves null sets in the product plane.

Since $I=I_0+I_1$ is absolutely continuous and zero almost everywhere, its derivative is zero almost everywhere. Equations (23)–(24) give the fundamental inequality
$$
|f(t)p(t)-\tfrac12 f(0)p(t/2)|\le C P(t),\qquad\text{a.e. }0<t<L.        \tag{25}
$$

## 8. Critical $L^1$ uniqueness

The hypothesis $\min|f|>0$ gives a finite global reciprocal bound. Since $f$ is Lipschitz and $f(0)\ne0$, for sufficiently small $t$,
$$
\frac{|f(0)|}{|f(t)|}\le1+C_1t.
$$
Consequently (25) implies
$$
|p(t)|\le\tfrac12(1+C_1t)|p(t/2)|+C_2P(t)
$$
for almost every sufficiently small $t$. Integrating from zero to $t$ and substituting $u=v/2$ in the first integral yields
$$
P(t)\le (1+C_1t)P(t/2)+C_2t P(t).                                    \tag{26}
$$
For $t$ restricted further so that $C_2t\le1/2$, rearrange to obtain
$$
P(t)\le(1+C_3t)P(t/2).
$$
Iterating,
$$
P(t)\le\left[\prod_{j=0}^{n-1}(1+C_3t2^{-j})\right]P(t2^{-n})
\le e^{2C_3t}P(t2^{-n})\longrightarrow0 .
$$
The last limit holds because $p\in L^1$. Thus $p=0$ almost everywhere on a nonzero initial segment.

This dyadic step is essential at the critical integrability exponent: the factor $1/2$ in (25) is exactly canceled by the Jacobian in (26). We do not treat it as a strict $L^1$ contraction. Instead the finite product of the slow factors $1+C_3t2^{-j}$ and absolute continuity of the integral finish the argument.

To extend the zero interval, suppose $p=0$ almost everywhere on $(0,\ell)$ with $\ell>0$. For $t<\min(2\ell,L)$ the delayed term $p(t/2)$ in (25) vanishes almost everywhere. Dividing by $\min|f|$ gives $|p(t)|\le C P(t)$ almost everywhere on this longer interval. Since $P(0)=0$ and $P'(t)=|p(t)|$ a.e., the elementary differential Gronwall inequality gives $P(t)=0$ there. Repeating finitely many doublings reaches all of $(0,L)$, proving Theorem 1.

## 9. Consequences and limitations

For the chosen exponential initial profile, this theorem and the companion spectral-observation theorem give both exact full operator uniqueness and an explicit independent noncancellation certificate for the scalar resolvent poles, including defective eigenvalues and their exact algebraic multiplicities. Operator uniqueness holds for the constant initial profile as well, although that simpler profile need not excite every eigenmode in the companion's spectral sense. In particular the mechanism is not predicated on observing every eigenvalue: field-specific time structure and the spatial ODE/wave relation supply more than the pole list.

The theorem is exact for arbitrary complex $L^1$ potentials and does not require a prior upper bound on their norms. The causal estimate's constants can of course depend on both unknown potentials in a uniqueness proof. The same method adapts to $W^{1,\infty}$ initial profiles with a strictly positive lower modulus, but the stated $C^1$ class suffices. If $f$ vanishes at interior points, the division and propagation argument need not apply; no claim is made in that setting. The time variable on the auxiliary wave is an analytic device, not an additional measurement. The heat record may be taken on an arbitrarily short open interval of positive times; exact analytic continuation and Laplace inversion are not stable numerical operations, and no finite-noise or finite-sample reconstruction claim is made.

## 10. Historical and current scope

Boumenir [1] asks in his 2015 AIM problem for identification of operators or spectra from evolution observations, with specific questions about initial conditions, observation functionals, spectral modes, algebraic multiplicities and minimizing the number of measurements. The present theorem gives full potential uniqueness for the fixed one-dimensional complex Dirichlet Schrödinger family with a single prescribed initial profile and one endpoint flux, while the companion gives the explicit universal spectral-pole certificate. It does not assert that generic abstract non-self-adjoint operators are identified from one observation or that an unknown initial state can simultaneously be recovered.

Single-measurement inverse coefficients are a longstanding subject, not introduced here. Suzuki [2,3] and Suzuki–Murayama [4] established early one-dimensional parabolic coefficient identification results via inverse spectral methods; actual [3], p. 39, starts from real $C^1$ coefficients, Robin parameters and two point observations, with unknown initial state. These prior one-dimensional results are credited. Klibanov's Carleman and hyperbolic-reduction techniques [5] are major prior developments; the use of heat-to-wave translation itself is not claimed as new. Imanuvilov–Yamamoto [6] prove a modern multidimensional single-initial-value uniqueness theorem with homogeneous Neumann boundary and subboundary Dirichlet observation, continuous coefficients, and an explicit initial spectral-smoothness condition (their Theorem 1, (1.7)). Their result is distinct in boundary conditions, dimension and regularity; we do not extend it to arbitrary multidimensional rough potentials. Boumenir–Tuan [7] recover a one-dimensional heat potential from a single actively imposed nonzero boundary drive and flux with zero initial state, whereas the present theorem is passive after one fixed nonzero initial state. Feizmohammadi [8] considers the substantially different problem of simultaneous recovery of unknown initial data and coefficients from one passive observation.

The exact contribution here is the stated complex $L^1$ Dirichlet model, with boundary-incompatible known nonvanishing initial profiles, using explicit causal convolution and the characteristic half-distance term, whose critical $L^1$ dyadic estimate does not rely on any spectral simplicity or smooth initial compatibility. Scoped prior checks for the original source and closely related one-measurement inverse coefficient literature found the credited results, not an exact theorem for this entire class under these hypotheses. Independent cold mathematical reconstructions checked the heat graph-norm delay, global causal wave and Laplace kernel, boundary derivative trace by local translation continuity, diamond derivative estimates, exact characteristic half-distance coefficient, critical dyadic $L^1$ product and continuation. Direct current and historical source checks confirm the stated scope distinction; no first general one-measurement uniqueness claim is made.

## References

[1] A. Boumenir, Non-self-adjoint inverse problems, AIM 2015, [original problem](https://nsa.fjfi.cvut.cz/problems/04_AIM_2015/2015-05/2015-05_AIM_Boumenir.pdf), especially pp. 1–2.

[2] T. Suzuki, Gel'fand–Levitan's theory, deformation formulas and inverse problems, Journal of the Faculty of Science, University of Tokyo, Section IA Mathematics 32 (1985), 223–271.

[3] T. Suzuki, Inverse problems for heat equations on compact intervals and on circles, I, Journal of the Mathematical Society of Japan 38 (1986), 39 ff. [Primary PDF](https://www.jstage.jst.go.jp/article/jmath1948/38/1/38_1_39/_pdf).

[4] T. Suzuki and R. Murayama, A uniqueness theorem in an identification problem for coefficient of parabolic equation, Proceedings of the Japan Academy, Series A, 56 (1980), 259–263.

[5] M. V. Klibanov, Inverse problems and Carleman estimates, Inverse Problems 8 (1992), 575–596, [DOI 10.1088/0266-5611/8/4/009](https://doi.org/10.1088/0266-5611/8/4/009).

[6] O. Y. Imanuvilov and M. Yamamoto, Inverse parabolic problem with initial data by a single measurement, [arXiv:2305.04901](https://arxiv.org/abs/2305.04901), Inverse Problems and Imaging (2023), [DOI 10.3934/ipi.2023048](https://doi.org/10.3934/ipi.2023048). Actual introduction and Theorem 1, condition (1.7), inspected.

[7] A. Boumenir and V. K. Tuan, Recovery of the heat equation from a single boundary measurement, Applicable Analysis 97 (2018), [DOI 10.1080/00036811.2017.1332760](https://doi.org/10.1080/00036811.2017.1332760); [author's lecture abstract with exact boundary model](https://fami.hust.edu.vn/wp-content/uploads/BachKhoa2016-1.pdf).

[8] A. Feizmohammadi, Reconstruction of 1D evolution equations and their initial data from one passive measurement, SIAM Journal on Mathematical Analysis (2025), [DOI 10.1137/25M1728533](https://doi.org/10.1137/25M1728533). Different unknown-data problem.

[9] Companion: Universal one-datum spectral observation for one-dimensional non-self-adjoint heat equations (2027). [Companion paper](../Boumenir-NonselfadjointHeat-UniversalSingleInitialDatum-ExactSpectralMultiplicityObservation-20270101/paper.md).
