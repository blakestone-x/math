# Analytic Newtonian lifetime laws whose local density determines the halting problem

## Abstract

The December 31, 2026 OpenAI Newtonian-gravity family reports a positive-volume explosion threshold of six particles and identifies the standard Gaussian survival probability at a computable positive time with a universal halting probability. We derive an independent downstream fact: the survival function for Gaussian launches is holomorphic on an explicit complex time sector, and in logarithmic time has computably bounded derivatives of every order on a fixed complex strip. It has an explicit real-analytic finite-lifetime density, strictly positive whenever finite lifetimes have positive probability. Nevertheless, conditional on the family’s reported survival theorem, the density restricted to **any** nonempty positive-time interval, or its analytic germ at one time, computes the halting problem; the halting oracle conversely computes the entire density and its derivatives. A short-time ODE bootstrap gives a computable bound $O(t^{2d/3})$ on the lost mass, making the analytic continuation and integration argument effective. Thus exceptional computability behavior cannot be removed by local smoothness, analyticity, or uniform derivative control. The analytic and short-time statements use only classical Newtonian similarity and local ODE theory; the threshold and halting conclusions explicitly depend on the released primary papers and are not reproved here.

## 1. Setting, exact primary inputs, and claim

Fix $N\ge2$ positive computable masses in spatial dimension $d\in\{2,3\}$ and a positive computable gravitational constant. Put $D=dN$ and use laboratory position and velocity coordinates $(x,v)\in\mathbb R^D\times\mathbb R^D$. The initial law is the standard Gaussian in these coordinates, with independent standard normal entries. The collision-free ordinary Newtonian flow is followed until its first singularity. Write $T_+(x,v)\in(0,\infty]$ for its maximal forward lifetime and
$$s(t)=\mathbb P(T_+>t),\qquad t>0.$$
The initial collision set is Lebesgue-null and can be discarded. Lifetimes are measurable: survival to a fixed positive time is open in the collision-free phase space by local ODE continuation and continuous dependence on compact regular trajectories.

We use the following **reported results** of OpenAI family 391, released in the repository on December 31, 2026 (the papers are dated December 29, 2026; repository commit [a2bbc6fd79ca59f967fa6599169d1e688ca75185](https://github.com/openai/math/tree/a2bbc6fd79ca59f967fa6599169d1e688ca75185)):

- Paper I, *Sharp phase-volume thresholds for Newtonian explosion and superhyperbolic escape*, actual Theorem 1.1(i): almost every solution is complete through five bodies, while for $N\ge6$ finite-time noncollision singularity has positive phase volume (indeed before any positive prescribed time), for arbitrary positive masses in the plane and space. [Primary PDF](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Sharp-phase-volume-thresholds-for-Newtonian-explosion-and-superhyperbolic-escape-December-29-2026/paper.pdf).
- Paper IV, *Universal computation and algorithmic randomness in Newtonian gravity*, Theorem 1.1 and Corollary 1.2: for a launch distribution with computable strictly positive continuous density, at a positive computable time the survival probability for $N\ge6$ equals the halting probability of a universal prefix-free machine (relative to the mass-ratio oracle if noncomputable). For computable masses this has ordinary halting Turing degree. [Primary PDF](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Universal-computation-and-algorithmic-randomness-in-Newtonian-gravity-December-29-2026/paper.pdf). Its Section 13 studies prescribed lifetime measure classes, and Corollary 18.1 gives detector-radius moduli; those statements are distinct from the analytic density and local-function computability below.
- Paper V, *Newtonian explosions and superlinear escape in the semiclassical limit*, Theorem 1.1 and the detector-modulus statements of Section 13: survival is the semiclassical tight-window limiting probability, with the defect at infinity. [Primary PDF](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Newtonian-explosions-and-superlinear-escape-in-the-semiclassical-limit-December-29-2026/paper.pdf). This gives an operational statistical interpretation of $s(t)$ in its stated mathematical limit, not additional assumptions in our classical proof.

**Theorem 1 (analyticity and density, unconditional).** For every such Newtonian Gaussian launch law, $s$ extends holomorphically to the sector $|\arg t|<3\pi/8$, with a fixed complex-power branch. Put $F(u)=s(e^u)$ on the real line. It extends holomorphically to $|\operatorname{Im}u|<3\pi/8$. For each fixed $0<b<3\pi/8$,
$$
\sup_{|\operatorname{Im}u|\le b}|F(u)|
\le C_b:=\big[\cos(4b/3)\cos(2b/3)\big]^{-D/2}. \tag{1}
$$
In particular all log-time derivatives have explicit effective Cauchy bounds. The finite lifetime law has a real-analytic density $f(t)=-s'(t)$ on $(0,\infty)$, with a scale-disintegration formula given in (4) below. If finite lifetimes have positive probability, $f(t)>0$ for every $t>0$. There is an explicit computable constant $C$ such that, for all sufficiently small $t>0$,
$$1-s(t)\le C t^{2d/3}+C e^{-c t^{-2/3}} \tag{2}$$
with explicit computable $c>0$. This is an upper bound, not claimed a sharp small-time asymptotic.

**Theorem 2 (conditional local computability dichotomy).** Define the log-time density $g(u)=e^u f(e^u)=-F'(u)$. Assuming the reported Paper I and Paper IV results above:
- For $N\le5$, $F\equiv1$ and $g\equiv0$.
- For $N\ge6$, $f(t)>0$ at every $t>0$, and the function $g$ has exactly the halting Turing degree: an oracle providing arbitrary-precision values on any nonempty rational open interval in log time computes the halting problem, and the halting oracle computes $g$ on the whole real line, including its derivatives uniformly. Equivalently, the physical-time density $f$ restricted to any nonempty rational open subinterval of $(0,\infty)$ has that degree. The complete Taylor coefficient sequence of $g$ at any fixed computable real log time has the same degree, when supplied with uniform arbitrary-precision access.
- The statements concern a function oracle on an interval or a complete analytic germ. They do **not** assert that one density value at one prescribed time is itself halting-hard, or a particular derivative is a Martin-Löf random number.

No new proof of Papers I, IV or V is asserted, and no Lean formalization of those foundations or of this downstream analytic/computability statement is asserted.

## 2. Similarity gives a holomorphic survival law

The Newtonian similarity of the ordinary equations is
$$
(x(t),v(t))\mapsto (a\,x(t/a^{3/2}),a^{-1/2}v(t/a^{3/2})),\qquad a>0.
$$
This follows directly from the inverse-square force: two derivatives of the scaled position contribute a factor $a^{-2}$, the same as the force. It preserves the occurrence of a first singularity and scales the forward lifetime by $a^{3/2}$, including infinity. Let $\mathcal A=\{(x,v):T_+(x,v)>1\}$. Making the change of variables with $a=t^{2/3}$ in the Gaussian survival integral gives exactly
$$
s(t)=(2\pi)^{-D}t^{D/3}
\int_{\mathcal A}\exp\!\left[-\frac12t^{4/3}|x|^2-\frac12t^{-2/3}|v|^2\right]dx\,dv. \tag{3}
$$
Indeed the position-volume factor is $t^{2D/3}$ and the velocity-volume factor $t^{-D/3}$, giving the prefactor $t^{D/3}$. The set $\mathcal A$ is fixed, independent of $t$.

Use the principal complex powers on $|\arg t|<3\pi/8$. Both $\operatorname{Re}(t^{4/3})$ and $\operatorname{Re}(t^{-2/3})$ are positive there, since $|4\arg t/3|<\pi/2$ and $|2\arg t/3|<\pi/4$. Thus the integral (3) is locally dominated on each compact subregion by an integrable Gaussian on all phase space; its integrand is holomorphic in $t$. This proves holomorphy (for example by integrating over a contour and using Fubini and Morera). Set $t=e^u$ on the log strip and bound the absolute value of (3) by integrating the absolute Gaussian over the entire phase space, not merely $\mathcal A$. The integral of the two factors is
$$ (2\pi)^D
  \big(e^{(4/3)\operatorname{Re}u}\cos((4/3)\operatorname{Im}u)\big)^{-D/2}
  \big(e^{-(2/3)\operatorname{Re}u}\cos((2/3)\operatorname{Im}u)\big)^{-D/2}.$$
The real exponential factors cancel $|e^{Du/3}|$, and this gives (1). In particular for real $u$,
$$|F^{(k)}(u)|\le k!C_b/b^k,\qquad k=0,1,\ldots.$$
By Cauchy again, for any $0<b'<b$ the holomorphic derivative $g=-F'$ is bounded on $|\operatorname{Im}u|\le b'$ by $C_b/(b-b')$. These are effective constants from the dimension alone; the unknown survival set does not enter the bounds.

For $t>0$, $s(t)$ is nonincreasing by its probabilistic definition and now analytic. Therefore its negative derivative is a nonnegative analytic finite lifetime density on each positive compact interval, and hence on $(0,\infty)$ by monotone exhaustion. The possible missing mass is the survival probability at infinity; there is no atom at any finite positive time. There is no atom at time zero for a Gaussian launch since the collision-free open region has full measure and local existence gives a positive lifetime there.

## 3. Positive density formula by radial scale disintegration

Except for the null set $x=0$, use
$$x=r\omega,\quad v=r^{-1/2}w,\quad r>0,\quad \omega\in S^{D-1},\quad w\in\mathbb R^D.$$
The phase-volume element is $r^{D/2-1}dr\,d\omega\,dw$, where $d\omega$ is ordinary surface measure: this follows from polar coordinates for $x$ and the linear change of velocities at each $r$. Let $\tau(\omega,w)=T_+(\omega,w)$. Similarity gives $T_+(r\omega,r^{-1/2}w)=r^{3/2}\tau$. For finite $\tau$, define $r_t=(t/\tau)^{2/3}$. The exact density formula is
$$
f(t)=\frac{2(2\pi)^{-D}}{3t}
\int_{\{\tau<\infty\}}
r_t^{D/2}\exp\left[-\frac12r_t^2-\frac{|w|^2}{2r_t}\right]d\omega\,dw.\tag{4}
$$
Here collision directions may be removed, and all finite $\tau$ on the remaining domain are strictly positive.

For a rigorous derivation valid at every $t>0$, rewrite (3) in these coordinates. In the fixed set $\mathcal A$, the radial integration starts at $a=\tau^{-2/3}$ for finite $\tau$, and at zero for $\tau=\infty$. The radial integrand without its global constant is
$$J_t(r,w)=t^{D/3} r^{D/2-1}
\exp[-t^{4/3}r^2/2-t^{-2/3}|w|^2/(2r)].$$
Its derivative satisfies the exact equality
$$\partial_t J_t(r,w)=\frac{2}{3t}\,\partial_r(rJ_t(r,w)).$$
Differentiation in (3) is justified on every compact positive time interval by a polynomial times Gaussian dominating function in the original $x,v$ coordinates; both times and the transformed radial Jacobian are fixed changes of variables for the integration and the differentiated integral remains absolutely integrable. Fubini therefore allows the radial integral of the derivative for almost every $\omega,w$. Integration by parts gives the upper-boundary value zero and lower boundary $-(2/(3t))aJ_t(a,w)$; if $a=0$ it is zero because $D/2>0$. Substituting $r_t=t^{2/3}a$ yields exactly (4), with a finite integral since the differentiated integral was finite. This also explicitly proves nonnegativity.

If finite lifetimes have positive Gaussian probability, the set of base coordinates $\{(\omega,w):\tau<\infty\}$ must have positive product surface/Lebesgue measure, by the radial Gaussian Fubini formula. On this set the integrand in (4) is strictly positive for every $t>0$. Thus $f(t)>0$ for every $t>0$, irrespective of how the finite lifetime set is distributed. In particular Paper I's reported positive-volume threshold gives this strict positivity for $N\ge6$, whereas its reported almost-everywhere global motion for $N\le5$ makes $\mathcal A$ full measure and $f\equiv0$.

## 4. Effective short-time endpoint control

Let $\mathsf G$ be the gravitational constant and $M$ the total mass. Fix a positive computable $K$ with $K^3>32\mathsf G M$. For time $t>0$ put
$$\delta=K t^{2/3},\qquad b=\delta/(8t).$$
Consider initial configurations satisfying minimum pair separation at least $\delta$ and each particle's initial speed at most $b$. As long as each particle moves less than $\delta/4$ from its initial position, every pair separation is at least $\delta/2$, and each acceleration is bounded in magnitude by
$$4\mathsf GM/\delta^2.$$
For elapsed time $\tau\le t$ on such a regular interval, its displacement is therefore bounded by
$$ b t+2\mathsf GM t^2/\delta^2
=\delta/8+(2\mathsf GM/K^3)\delta
<3\delta/16<\delta/4.$$
By continuity the bootstrap cannot fail before $t$. Positions and velocities remain bounded and separations bounded away from zero, so ordinary local continuation extends across the whole interval. Hence any loss of survival by time $t$ lies in the union of the initial small-separation and large-speed events.

For independent standard Gaussian positions, the difference of any two is $N(0,2I_d)$, so its density is bounded by $(4\pi)^{-d/2}$. The small-separation union probability is at most
$$\binom N2(4\pi)^{-d/2}\operatorname{vol}(B_d(1))K^d t^{2d/3}.$$
For a standard Gaussian velocity the event of norm exceeding $b$ implies some coordinate exceeds $b/\sqrt d$ in absolute value. The ordinary Gaussian tail bound and union bound give
$$\mathbb P(\max_j|v_j|>b)\le 2Nd\exp[-K^2 t^{-2/3}/(128d)].$$
Together these estimates prove (2) with computable constants. In particular $F(u)\to1$ as $u\to-\infty$ with a computable modulus, independent of any claimed explosion or simulation construction. It provides the endpoint needed for effective recovery of $F$ from its derivative.

## 5. Effective analytic continuation from a local density oracle

Fix a nonempty rational open interval $J$ in log time and suppose an oracle gives arbitrary-precision values of $g$ at rational points of $J$. Choose rational constants $0<b'<b<3\pi/8$, giving a computable uniform bound $M_*=C_b/(b-b')$ for $g$ on the smaller strip. At any real center $u_0$, Cauchy's estimates therefore bound its Taylor coefficients in magnitude by $M_*/r^k$ for any fixed rational $0<r<b'$. We describe effective continuation in detail.

First choose a rational center strictly inside $J$. Given an integer $k$ and desired derivative precision, compute $g^{(k)}(u_0)$ by a rational forward difference with step $\eta>0$ and all $k+1$ sample points inside $J$. The iterated integral formula for a finite difference divided by $\eta^k$ is an average of $g^{(k)}$ over points between $u_0$ and $u_0+k\eta$. Its error from $g^{(k)}(u_0)$ is at most $k\eta$ times the uniform Cauchy bound on the next derivative on the real axis. Choose $\eta$ effectively small and the input oracle accuracies sufficiently fine to account for the finite coefficients and $\eta^{-k}$. The Taylor coefficients at the center are therefore computable relative to the oracle.

For any fixed $0<\rho<r$, the Taylor series evaluates $g$ on the real interval of radius $\rho$ about the center with computable tail bound
$$M_*\frac{(\rho/r)^{K+1}}{1-\rho/r}$$
after degree $K$. This extends the function oracle to that interval. Step along the real line by rational increments smaller than $\rho/2$, each next center lying inside the previously accessible interval. Repeat the finite-difference and Taylor evaluation procedure to extend the oracle. Any fixed real compact interval is reached in finitely many steps. At irrational computable points, use the same effective derivative bound to approximate rational evaluations. The same argument works if one begins with the complete coefficient oracle at any computable center instead of function values on $J$; no difference-quotient step is needed there initially. This proves effective continuation of $g$ along the whole real line. It uses the uniform strip radius and bound, not an assumed oracle for the unknown survival set.

For a physical-time density oracle on a rational interval $I\subset(0,\infty)$, choose a nonempty rational log-time interval inside $\log I$ and use $g(u)=e^u f(e^u)$, evaluating through rational approximations as needed. The same uniform derivative bounds on compact time intervals follow from the log strip and multiplication by $e^{-u}$, so those approximations have effective errors. The two local-oracle formulations are equivalent for this purpose.

We now recover $s(1)=F(0)$:
$$F(0)=1-\int_{-\infty}^0 g(u)\,du.$$
By (2), the omitted mass $\int_{-\infty}^{-A}g(u)\,du=1-F(-A)$ has a computable upper bound tending to zero, of order $e^{-2dA/3}$ with an additional faster term. Given a precision, choose a computable finite cutoff and then integrate $g$ on the remaining compact interval with the continued function oracle and effective first derivative bound, using ordinary rational Riemann sums. Thus **any** local density or analytic germ oracle computes $s(1)$. Assuming the reported Paper IV Corollary 1.2, $s(1)$ is the halting probability of a universal prefix-free machine for $N\ge6$, so this oracle computes the ordinary halting set (the machine may be fixed for a given experiment). This is the lower Turing-degree claim.

## 6. The halting oracle computes the entire analytic law

For completeness the converse can be established without differentiating a non-effective approximation. Given computable positive masses and any positive computable time $t$, the event $\{T_+>t\}$ is effectively open. Indeed away from collisions the finite-dimensional ODE vector field is computable and has explicit local Lipschitz bounds on rational compact boxes. One can enumerate rational initial boxes and rational time-step enclosure certificates for existence beyond $t$, by Picard-type local bounds and finite iteration on boxes with positive pair separations. Every regular trajectory on a compact time interval strictly beyond $t$ is covered by some such validated finite chain, since its pair separations have a positive minimum and its positions and velocities finite maxima there; continuity gives an initial box. This enumerates precisely the survival event as a union of certified boxes. The computable Gaussian measure of this effectively open event is uniformly approximable from below, for rational or computable $t$. This last fact follows directly by computing increasing masses of finite unions of rational boxes.

A real with a computable increasing rational approximation is computable in the halting oracle: compare its value to rationals by deciding whether the enumeration ever exceeds the rational, then bisection. Thus $s(t)$ is computable uniformly in that oracle at positive computable times. In particular $F$ is computable there on real rational log-time inputs, and on arbitrary real inputs in the usual function-oracle sense by the explicit uniform derivative bound and rational approximations. Applying the finite-difference derivative method of Section 5 with the Cauchy bounds to $F$ gives $g=-F'$ and any derivative uniformly in the same oracle. The halting oracle also gives Taylor coefficients at any computable center. This completes the upper Turing-degree claim. The $N\le5$ conditional case is simply $F=1$ by the reported global-motion theorem.

## 7. Mathematical and physical meaning

These analytic statements are exact consequences of the Newtonian similarity and Gaussian scaling, not a numerical simulation of singular trajectories. The conditional computability result shows that even perfect local analytic regularity and explicit universal derivative bounds cannot turn the density into a computable function without halting information. In the setting of the reported semiclassical Paper V, the complementary finite-time mass escaping every fixed detector has survival curve $1-s(t)$; the same analytic law describes its time derivative in the limit, but no finite-$\hbar$ convergence rate, detector resolution guarantee, or practical physical computation is asserted.

The argument is deliberately separated from the family’s difficult phase-volume and universality constructions, including their companion scattering inputs and computer checks. It neither validates nor relies on details beyond the explicitly quoted theorem statements, and makes no claim of a new proof of Simon’s conjecture, the survival-halting theorem, or the quantum detector-modulus theorem.
