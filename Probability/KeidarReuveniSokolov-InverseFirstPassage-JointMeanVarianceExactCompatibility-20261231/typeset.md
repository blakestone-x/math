# Exact inverse mean-and-variance first-passage profiles for an unknown one-dimensional diffusion

Blake Stone — mathematical research note, 31 December 2026

## Abstract

Recent work of Keidar, Reuveni and Sokolov reconstructs a one-dimensional constant-diffusivity potential from its mean first-passage time and gives an exact admissibility criterion. We solve a joint inverse problem when both the spatially varying diffusion coefficient and the drift are unknown. Given smooth mean and variance profiles \(\tau(x)\) and \(V(x)\), use the mean itself as the coordinate \(y=\tau(x)\) and write \(W(y)=V(\tau^{-1}(y))\). If the mean is unbounded, the exact conditions for realization by a regular diffusion absorbed at zero, without explosion at infinity, are
\[
 W'(y)>0,\qquad W''(y)+2>0,\qquad
             \int^\infty\frac{dy}{W'(y)}=\infty ,
\]
together with the stated smoothness and boundary values. The transformed generator is uniquely \(a(y)\partial_y^2-\partial_y\), with \(a=W'/(W''+2)\); the original drift and diffusivity are explicit. If the mean has a finite upper range, a further explicit scale-divergence condition is necessary and sufficient. The global conditions distinguish true first-passage moments from spurious solutions of their backward equations. In particular the variance cannot have a superquadratic log-log growth exponent relative to the mean coordinate, and a sharp integral criterion classifies regularly varying critical variance profiles. The result concerns mathematical identifiability and compatibility with exact moment profiles, not experimental inference stability.

## 1. Model, hypotheses, and exact theorem

We consider one-dimensional time-homogeneous Itô diffusions on \((0,\infty)\) of the form
\[
          dX_t=b(X_t)\,dt+\sqrt{2D(X_t)}\,dB_t ,
 \tag{1}
\]
where \(D(x)>0\) and \(b,D\) are \(C^1\) on the open interval. Local existence and pathwise uniqueness hold there; coefficients may be singular at the endpoints, and no global linear-growth condition is imposed. The process is absorbed upon reaching the endpoint zero, using its continuous extension to that endpoint if necessary. We require no finite-time escape at \(+\infty\) before absorption. Write \(T=\inf\{t\ge0:X_t=0\}\) for its absorption time, with infinite value if it never occurs. All moment assertions below are for deterministic starting points \(x>0\).

Suppose candidate functions \(\tau,V:[0,\infty)\to\mathbb{R}\) are continuous at zero and \(C^3\) on \((0,\infty)\), with
\[
          \tau(0)=V(0)=0,\qquad \tau'(x)>0 .
 \tag{2}
\]
The assumed regularity makes the reconstructed coefficients below locally \(C^1\), without requiring endpoint derivatives. Set \(B_*=\lim_{x\to\infty}\tau(x)\in(0,\infty]\) (we use \(B_*\) for the range endpoint, not Brownian motion). Then \(x\mapsto y=\tau(x)\) is a smooth increasing bijection of \((0,\infty)\) onto \((0,B_*)\), extending by zero at the lower endpoint. Define the variance as a function of the proposed mean coordinate by
\[
                    W(y)=V(\tau^{-1}(y)),\qquad 0<y<B_* ,
 \tag{3}
\]
and \(W(0)=0\) by continuity. Let \(y_0\) be any fixed interior point in this range.

**Theorem (joint inverse moment problem).** There exists a diffusion (1) in the stated class with
\[
              E_x T=\tau(x),\qquad \operatorname{Var}_x(T)=V(x)
                            \quad\text{for all }x>0
 \tag{4}
\]
if and only if all of the following conditions hold:

(i) On \(0<y<B_*\),
\[
                         W'(y)>0,\qquad W''(y)+2>0 .
 \tag{5}
\]

(ii) The upper-tail reciprocal derivative integral diverges:
\[
                         \int_{y_0}^{B_*}\frac{dy}{W'(y)}=\infty .
 \tag{6}
\]

(iii) If \(B_*<\infty\), the additional scale integral diverges:
\[
  \int_{y_0}^{B_*}
       W'(z)\exp\!\left(2\int_{y_0}^{z}\frac{dt}{W'(t)}\right)\,dz
                    =\infty .
 \tag{7}
\]
When \(B_*=\infty\), condition (7) is automatic from (5)–(6) and may be omitted.

When these conditions hold, the realizing pair \((D,b)\) is unique in (1). Define
\[
                  a(y)=\frac{W'(y)}{W''(y)+2} .
 \tag{8}
\]
Then its coefficients are
\[
        D(x)=\frac{a(\tau(x))}{(\tau'(x))^2},
       \qquad
        b(x)=\frac{-1-D(x)\tau''(x)}{\tau'(x)} .
 \tag{9}
\]
In the mean coordinate \(Y_t=\tau(X_t)\), the diffusion has the especially simple generator \(a(y)\partial_y^2-\partial_y\) and is absorbed at zero without reaching its upper endpoint before absorption.

Equivalently, with \(V\) regarded directly as a function of \(x\), (9) reads
\[
 D(x)=
  \frac{V'(x)/\tau'(x)}
       {V''(x)-V'(x)\tau''(x)/\tau'(x)+2(\tau'(x))^2},
 \qquad
 b(x)=\frac{-1-D(x)\tau''(x)}{\tau'(x)} .
 \tag{10}
\]
Indeed \(W'(\tau(x))=V'(x)/\tau'(x)\) and
\(W''(\tau(x))=(V''(x)-V'(x)\tau''(x)/\tau'(x))/(\tau'(x))^2\);
substitution in (8)–(9) gives (10). 

The source Keidar–Reuveni–Sokolov [KRS], *The Inverse Mean First-Passage Time Problem*, arXiv:2611.03831v1 (2 November 2026, title page dated November 4), fixes the diffusivity to one and reconstructs the conservative drift from the mean alone. Their Eq. (5) solves the backward equation pointwise and their Eq. (7) imposes the global reciprocal-derivative integral condition to ensure the solution is the true mean. They also discuss how full passage-time statistics diagnose a static potential. The extension considered here is a genuinely unknown diffusivity and drift, prescribed mean and variance profiles, and their exact compatibility conditions. The local two-moment backward equations and elementary scale theory are classical; the global necessity and sufficiency, including the bounded mean range, are the focus of this note.

## 2. Necessity of the local equations and monotonicity

Assume a diffusion (1) satisfies (4). Let \(\mathcal{L}=D(x)\partial_x^2+b(x)\partial_x\) be its generator on the open interval. Its first and second raw moment functions \(\tau(x)\), \(m_2(x)=V(x)+\tau(x)^2\) satisfy
\[
                \mathcal{L}\tau=-1,\qquad
                \mathcal Lm_2=-2\tau
                    \qquad(x>0).
 \tag{12}
\]
These are standard backward moment identities, but here is a local proof with no unstated boundary condition. Fix an interior starting point \(x\) and a compact interior interval containing it with \(x\) strictly inside. Let \(\sigma\) be the first exit of that interval. The path must exit the interval before absorption at zero, so \(0<\sigma\le T\) almost surely, and \(E T^2<\infty\) by (4). The strong Markov property gives
\(\tau(x)=E_x[\sigma+\tau(X_\sigma)]\). Dynkin's formula applied to the smooth bounded-on-this-interval function \(\tau\), first stopped at \(t\wedge\sigma\) and then \(t\to\infty\), gives
\(E_x\int_0^\sigma(\mathcal{L}\tau+1)(X_u)du=0\).
Continuity of \(\mathcal{L}\tau+1\) and the possibility of choosing an arbitrarily small interval show that it vanishes at \(x\): if it retained a strict sign, the expectation over a positive exit time would have that sign.

Similarly, by the strong Markov property at \(\sigma\),
\[
 m_2(x)=E_x[m_2(X_\sigma)+\sigma^2+2\sigma\tau(X_\sigma)].
\]
On the other hand the strong Markov conditional remaining mean at any deterministic \(t<T\) is \(\tau(X_t)\). Tonelli and conditioning give
\[
    E_x\!\int_0^\sigma 2\tau(X_t)dt
      =2E_x\!\int_0^\sigma(T-t)dt
      =E_x[2\sigma T-\sigma^2]
      =E_x[\sigma^2+2\sigma\tau(X_\sigma)].
\]
All quantities are integrable because \(\sigma\le T\) and \(T^2\) is integrable. Applying Dynkin's formula to \(m_2\) and the same sign argument proves its equation in (12). On compact interior intervals the generator and derivatives are bounded, so the stopped formulas and their limits are justified. Subtracting \(\mathcal{L}(\tau^2)=2\tau\mathcal{L}\tau+2D(\tau')^2\) now gives
\[
                  \mathcal LV=-2D(\tau')^2.
 \tag{13}
\]

Under Itô's formula \(Y=\tau(X)\) has generator
\[
                       \mathcal{A}=a(y)\partial_y^2-\partial_y,
                \qquad a(\tau(x))=D(x)(\tau'(x))^2 .
 \tag{14}
\]
Here the drift equals \(\mathcal{L}\tau=-1\). Its absorption time at zero is the same \(T\), its mean at \(y\) is exactly \(y\), and its variance is \(W(y)\) from (3). Equation (13) becomes
\[
                         a(y)W''(y)-W'(y)=-2a(y).
 \tag{15}
\]

We must check strict positivity of \(W'\), not infer it from mere strict monotonicity. For \(0<y_1<y_2<B_*\), a continuous path from \(y_2\) to zero first hits \(y_1\). The absorption time from \(y_2\) decomposes as that first passage to \(y_1\) plus an independent absorption time starting from \(y_1\), by the strong Markov property. Both summands have finite second moment because their nonnegative sum does. Thus \(W(y_2)=W(y_1)+\operatorname{Var}_{y_2}(T_{y_1})\ge W(y_1)\). As \(W\) is differentiable, \(W'\ge0\). If \(W'=0\) at some interior point, its differentiable derivative \(W'\) would attain a local minimum there, so \(W''=0\) there. Equation (15) would give \(0=-2a\), impossible because \(a>0\). Hence \(W'>0\), and (15) then yields \(W''+2=W'/a>0\). This proves (5) and forces (8), (9), giving uniqueness if realizable.

The same monotonicity idea for the mean is the source's observation: skip-free paths give monotonicity of \(\tau\); a zero derivative would give a zero second derivative at an interior minimum of \(\tau'\), contradicting \(\mathcal{L}\tau=-1\). We assumed \(\tau'>0\) in (2) because it is the natural necessary sign condition and is needed to set up the mean coordinate. No differentiability at the absorbing endpoint is required.

## 3. Scale and stopped interval formulas in the mean coordinate

Now suppose (5), without yet imposing the global tail conditions (6)–(7). Define \(a\) by (8) and consider the minimal local diffusion
\[
                         dY_t=-dt+\sqrt{2a(Y_t)}\,dB_t,
            \qquad 0<Y_t<B_* ,
 \tag{16}
\]
with absorption at the lower endpoint and no specified behavior after a possible escape at the upper endpoint. Since \(W\in C^3\), \(a>0\) is \(C^1\) locally, so this diffusion is well-defined uniquely up to its lifetime.

Let
\[
             I(y)=\int_{y_0}^{y}\frac{dt}{W'(t)},\qquad
       S(y)=\int_0^y W'(z)e^{2I(z)}\,dz .
 \tag{17}
\]
Here \(I\) is finite at every interior \(y\), is increasing, and may diverge at endpoints. The scale integral at zero is finite: for \(z\le y_0\), \(e^{2I(z)}\le1\), while \(\int_0^{y_0}W'(z)dz=W(y_0)-W(0)<\infty\) by (5) and continuity at zero. Thus \(S(0)=0\), and \(S'>0\) and \(S''=(W''+2)e^{2I}=S'/a>0\) on the open interval. In particular \(\mathcal{A} S=0\). This is the ordinary increasing scale function for (16), obtained explicitly from the forced coefficient \(a\). A change of reference \(y_0\) only multiplies \(S\) by a positive constant.

Let \(0<\varepsilon<y<R<B_*\), and let \(T_{\varepsilon,R}\) be the first exit of \((\varepsilon,R)\) in (16) from \(y\). On this compact interval the diffusion is regular; optional stopping of its coordinate at \(t\wedge T_{\varepsilon,R}\) gives
\[
             E_y[t\wedge T_{\varepsilon,R}]
                        =y-E_y[Y_{t\wedge T_{\varepsilon,R}}]
                        \le y-\varepsilon .
\]
The stochastic integral has zero expectation because \(a\) is bounded on the compact interval and the time cutoff is bounded. Monotone convergence gives \(E T_{\varepsilon,R}\le y-\varepsilon\), so the exit is finite almost surely. Continuity and dominated convergence for the stopped coordinate then give
\[
       E_y T_{\varepsilon,R}
             = y-\varepsilon
                  -(R-\varepsilon)P_y(Y_{T_{\varepsilon,R}}=R).
\]
Similarly \(S(Y)\) is a bounded stopped martingale in this interval, giving the exact exit probability
\[
          P_y(Y_{T_{\varepsilon,R}}=R)
                   =\frac{S(y)-S(\varepsilon)}
                          {S(R)-S(\varepsilon)} .
 \tag{18}
\]

Let \(\varepsilon\downarrow0\) for fixed \(R\). The increasing exit times converge to the first exit from \((0,R)\), interpreted on paths which approach zero in finite time as the absorption time there. This limit is finite almost surely because the above uniform expectation bound is finite. On paths not exiting at \(R\), the lower exit levels tend to zero; local continuation on compact interior subsets and continuity of diffusion paths at finite times identify the exiting endpoint as zero. One can alternatively construct the process by adjoining a cemetery at this lower-limit time; adjoining zero there gives its usual continuous endpoint extension. A standard elementary justification that the path cannot oscillate between levels approaching zero and a fixed interior level infinitely often in a finite time is as follows. Crossings of a compact interval \([a,b]\subset(0,R)\) have a uniform positive probability of lasting at least some fixed time \(t_0>0\) when started at \(a\) or \(b\) and required to cross to the other; bounded coefficients on a slightly larger compact interval give this via the martingale maximal inequality for the stopped diffusion. By the strong Markov property, infinitely many such crossings would almost surely require infinite elapsed time (apply the conditional bound repeatedly, or the conditional Borel–Cantelli lemma). This rules out such finite-time interior oscillation, so the approach to zero has limit zero. The same argument applies to a finite upper endpoint if it is reached as a limit.

The events of reaching \(R\) before \(\varepsilon\) increase as \(\varepsilon\downarrow0\); their limit is reaching \(R\) before absorption at zero. A path reaching \(R\) before that absorption remains bounded away from zero until reaching \(R\), by continuity on its compact time interval. Hence by (18), monotone convergence and \(S(0)=0\), the exact formulas for \(T_{0,R}\) are
\[
 P_y(T_R<T_0)=\frac{S(y)}{S(R)},\qquad
                 E_y T_{0,R}=y-R\frac{S(y)}{S(R)}.
 \tag{19}
\]

Let \(R\uparrow B_*\). The times \(T_{0,R}\) increase, with expectations bounded by \(y\), to a finite lifetime almost surely. On the event of reaching every increasing upper level before reaching zero, this lifetime is escape at the upper endpoint. Indeed a path reaching these levels at a finite limiting time cannot remain in a compact subinterval (local existence and continuity); for finite \(B_*\) the compact-crossing argument above also identifies its limit as that endpoint. For \(B_*=\infty\) this is upper explosion. By (19), the probability of this event is
\[
                         S(y)/S(B_*),
           \qquad S(B_*)=\lim_{R\uparrow B_*}S(R),
 \tag{20}
\]
interpreted as zero if \(S(B_*)=\infty\). Therefore a diffusion in the required nonexplosive class, absorbed at zero in finite time, occurs exactly when \(S(B_*)=\infty\). When \(B_*=\infty\) this upper scale divergence is automatic from \(S''>0,S'>0\); when \(B_*<\infty\) it is an additional boundary test. In the original coordinate a finite \(B_*\) represents \(X\to+\infty\), so preventing escape there is exactly the required physical upper nonexplosion. Condition (7) is precisely \(S(B_*)=\infty\), since the difference of \(S\) and the integral from \(y_0\) is only a finite constant.

When this upper nonexplosion holds, \(T_{0,R}\uparrow T_0\) almost surely and (19) gives the actual mean
\[
            E_y T_0= y-S(y)\lim_{R\uparrow B_*}\frac{R}{S(R)} .
 \tag{21}
\]
The limit exists: for finite \(B_*\) it is zero if \(S(B_*)=\infty\); for infinite \(B_*\), \(S(0)=0\) and convexity imply that \(S(R)/R\) is increasing. Equivalently its limit existence follows from monotonicity of the left stopped-time expectation and (19). In particular the solution \(y\) of the local backward mean equation is not automatically the true mean; the boundary term matters.

For the second moment define the proposed raw profile \(M(y)=W(y)+y^2\), continuous with \(M(0)=0\), positive on the interior. Equation (15) holds by construction of \(a\), so
\[
                     \mathcal{A} M=-2y,
\]
using \(\mathcal{A}(y^2)=2a-2y\). On \((\varepsilon,R)\), Dynkin's formula stopped at \(T_{\varepsilon,R}\) gives
\[
       E_y\int_0^{T_{\varepsilon,R}}2Y_t\,dt
                        =M(y)-E_yM(Y_{T_{\varepsilon,R}}).
\]
This formula is justified on the compact interval by truncating at bounded times, then taking limits with integrable exit time. Let \(\varepsilon\downarrow0\), using nonnegative integrands, continuity \(M(\varepsilon)\to0\), and (18). We obtain
\[
       E_y\int_0^{T_{0,R}}2Y_t\,dt
                       =M(y)-M(R) S(y)/S(R).
 \tag{22}
\]
If the mean is exactly \(E_y T_0=y\) for all starting points, the strong Markov property at every deterministic \(t<T_0\) gives \(E[T_0-t\mid\mathcal F_t]=Y_t\) on that event. Tonelli then gives, allowing infinite second moment initially,
\[
        E_y T_0^2=
          E_y\int_0^{T_0}2(T_0-t)dt
             =E_y\int_0^{T_0}2Y_tdt .
\]
With upper nonexplosion, take \(R\uparrow B_*\) in (22) by monotone convergence to obtain
\[
             E_y T_0^2=M(y)-S(y)
                             \lim_{R\uparrow B_*}M(R)/S(R).
 \tag{23}
\]
The limit in (23) exists and is nonnegative: (22) expresses it through an increasing, nonnegative and bounded-above expectation (at most \(M(y)\)), so the limit is finite for each fixed \(y\). Thus, given (5) and the correct upper-boundary/mean conditions, the second moment is automatically finite and the proposed second moment matches it exactly if and only if this additional boundary term vanishes. These formulas also apply to the necessity direction once the local coordinate reconstruction is established.

## 4. Exact reduction of both moment conditions to a reciprocal derivative integral

We now characterize which proposed \(W\) makes the two boundary terms in (21) and (23) vanish.

First suppose the required true moments exist. Then the preceding derivation shows (5), upper nonexplosion \(S(B_*)=\infty\), and
\[
                         \lim_{R\uparrow B_*}M(R)/S(R)=0
\]
by (23) and the actual equality \(E_yT_0^2=M(y)\). If the reciprocal derivative integral in (6) were finite, \(I(y)\) would remain bounded above as \(y\uparrow B_*\), and (17) would give
\[
                     S(y)\le C(1+W(y)).
\]
If the increasing function \(W\ge0\) has a finite limit at the upper endpoint, this contradicts \(S(B_*)=\infty\). Otherwise \(W(y)\to\infty\) there, so \(M(y)/S(y)\ge W(y)/[C(1+W(y))]\) has positive liminf, contradicting the required zero limit. Thus (6) is necessary. Condition (7) was already shown necessary when the range is finite.

Conversely assume (5), (6), and (7) if \(B_*<\infty\). In particular \(I(y)\to\infty\) at the upper endpoint. If \(B_*=\infty\), we have a useful strengthened scale bound. Fix \(z\ge y_0\), and for \(y>z\) use Cauchy–Schwarz:
\[
 \begin{split}
 (y-z)^2
  &=\left(\int_z^y
       \big[W'(t)e^{2I(t)}\big]^{1/2}
       \big[e^{-2I(t)}/W'(t)\big]^{1/2}\,dt\right)^2\\
  &\le (S(y)-S(z))\int_z^y e^{-2I(t)}\,\frac{dt}{W'(t)}\\
  &=\tfrac12(S(y)-S(z))
                       \big(e^{-2I(z)}-e^{-2I(y)}\big)
   \le\tfrac12 S(y)e^{-2I(z)} .
 \end{split}
 \tag{24}
\]
The equality in the second line uses \(I'=1/W'\), and all integrals are over interior compact intervals for \(z,y\) fixed. Taking \(y\to\infty\) at each fixed \(z\) gives \(\liminf S(y)/y^2\ge2 e^{2I(z)}\). Then \(z\to\infty\) and (6) imply
\[
                              S(y)/y^2\longrightarrow\infty .
 \tag{25}
\]
In particular \(S(B_*)=\infty\), so the extra scale condition is automatic in the unbounded-range case, and the mean boundary term \(y/S(y)\to0\).

For finite \(B_*\), (7) directly gives \(S(B_*)=\infty\), so \(y/S(y)\to0\) as well. In either case the diffusion (16) has no upper explosion and finite absorption time, and (21) now proves \(E_yT_0=y\).

It remains to ensure the variance. If \(W(y)\) is bounded towards its upper endpoint, \(S(B_*)=\infty\) immediately gives \(W(y)/S(y)\to0\). If it is unbounded, fix \(z\ge y_0\); for \(y>z\),
\[
        S(y)\ge\int_z^y W'(t)e^{2I(t)}dt
                     \ge e^{2I(z)}(W(y)-W(z)).
\]
Divide by \(W(y)\) and let \(y\uparrow B_*\). The liminf of \(S(y)/W(y)\) is at least \(e^{2I(z)}\) for every fixed \(z\). By (6), sending \(z\uparrow B_*\) yields
\[
                            W(y)/S(y)\longrightarrow0 .
 \tag{26}
\]
For infinite range, (25) also gives \(y^2/S(y)\to0\); for finite range this follows from \(S(B_*)=\infty\) and boundedness of \(y\). Thus \(M(y)/S(y)\to0\). Applying (23) now proves \(E_y T_0^2=M(y)\) and \(\operatorname{Var}_y(T_0)=W(y)\).

This constructs the realizing mean-coordinate process (16). Its inverse transform \(X_t=\tau^{-1}(Y_t)\) before absorption, extended by zero at absorption, is a solution to (1) with (9), by the inverse function Itô formula. For example differentiating \(x=\tau^{-1}(y)\) gives first derivative \(1/\tau'(x)\) and second derivative \(-\tau''(x)/(\tau'(x))^3\). The resulting diffusion coefficient is \(a(\tau(x))/(\tau'(x))^2\) and the drift is \(-1/\tau'(x)-a(\tau(x))\tau''(x)/(\tau'(x))^3\), exactly (9). Its coefficients are locally \(C^1\) and \(D>0\) by the hypotheses. The transformed upper inaccessible endpoint corresponds to no finite-time escape to \(+\infty\) in \(X\), and its absorption time at zero is unchanged. The equality of its prescribed moments (4) follows by (3). The local uniqueness already proved in Section 2 completes the proof of the theorem.

In particular, unlike a local inversion that merely solves the two second-order differential equations, this characterization explicitly removes the growing scale-harmonic modes in both moments.

## 5. Consequences for variance growth relative to the mean

Assume the mean has unbounded range \(B_*=\infty\), and \(W\) satisfies the local sign and boundary hypotheses (5). Theorem (6) is a scalar exact admissibility test on the variance as a function of the mean, regardless of the shape of the unknown diffusivity or drift. It has a sharp quadratic growth consequence.

**Corollary 1 (no superquadratic log-log variance).** There is no realizable \(W\) with a log-log exponent \(p>2\), in the precise sense
\[
                         \lim_{y\to\infty}\frac{\log W(y)}{\log y}=p
                         \quad\text{finite}.
\]
Indeed choose \(0<\epsilon<p-2\) sufficiently small, and \(0<q<1\) so that \(q(p+\epsilon)<p-\epsilon\). For all sufficiently large \(y\), the log-log condition gives \(W(y)\ge y^{p-\epsilon}\) and \(W(y^q)\le y^{q(p+\epsilon)}=o(y^{p-\epsilon})\). Since \(W''>-2\), for \(y^q\le t\le y\),
\(W'(t)\le W'(y)+2(y-t)\).
Integrating yields
\[
        W(y)-W(y^q)\le (y-y^q)W'(y)+(y-y^q)^2
                  \le y W'(y)+y^2 .
\]
So for all sufficiently large \(y\) one has \(W'(y)\ge c y^{p-\epsilon-1}\). Its reciprocal is integrable at infinity because \(p-\epsilon-1>1\), contradicting (6). This is a constraint on the variance as a function of **mean time**, not on its power as a function of physical starting distance \(x\). It is different from the source's observation that superquadratic mean growth versus distance can be produced by irregular potential wells.

A more detailed sharp criterion is available for regularly varying \(W\). Here a positive increasing function is regularly varying at infinity with exponent \(p\ge0\) if \(W(cy)/W(y)\to c^p\) for each fixed \(c>0\).

**Corollary 2 (regularly varying variance profiles).** Under the local conditions (5), if \(W\) is regularly varying of exponent \(p\), the upper-tail condition (6), and hence realizability in the unbounded mean range, holds for \(0\le p<2\) and fails for \(p>2\). For \(p=2\), writing \(W(y)=y^2 L(y)\) with slowly varying positive \(L\), condition (6) holds if and only if
\[
                         \int^\infty \frac{dy}{yL(y)}=\infty .
 \tag{27}
\]

Proof. By the usual Cauchy–Schwarz estimate on a dyadic interval,
\[
           \int_r^{2r}\frac{dy}{W'(y)}
                      \ge \frac{r^2}{W(2r)-W(r)}
                      \ge \frac{r^2}{W(2r)} .
 \tag{28}
\]
It follows for any increasing \(W>0\) that if \(\int^\infty y/W(y)\,dy\) diverges, then (6) holds: on the same interval \(\int_r^{2r} y/W(y)\,dy \le 2r^2/W(r)\). Hence divergence of the integral forces divergence of the dyadic sum of \(r^2/W(r)\). Shifting its index by one gives divergence of the dyadic sum on the right of (28).

If \(W\) is regularly varying with \(p<2\), the dyadic ratios of \(W(2r)/(r^2)\) are eventually bounded by a fixed factor \(<1\) relative to \(W(r)/r^2\), since \(W(2r)/W(r)\to2^p<4\). Thus \(r^2/W(2r)\to\infty\) along dyadic \(r\), and (28) proves divergence. For \(p>2\), regular variation implies the finite log-log exponent \(p>2\) under monotonicity (this also follows directly from the two-sided dyadic ratio bounds), so Corollary 1 already gives nonrealizability.

At \(p=2\) the sufficiency of (27) is (28), because \(y/W(y)=1/(yL(y))\). For necessity suppose \(\int y/W(y)\,dy<\infty\). Then \(W(y)/y^2\to\infty\). To see this, if \(W(y_n)/y_n^2\le C\) on a sequence \(y_n\to\infty\), regular variation gives \(W(2y_n)/W(y_n)\to4\), so the integral over each \([y_n,2y_n]\) is at least \(y_n^2/W(2y_n)\ge c>0\). A disjoint subsequence would contradict convergence. With \(W(y)/y^2\to\infty\) and \(W(y/2)/W(y)\to1/4\), use \(W''>-2\) again on \([y/2,y]\) to get
\[
      W'(y)\ge \frac{2}{y}\big(W(y)-W(y/2)\big)-\frac y2
                 \ge c\frac{W(y)}y
\]
for all sufficiently large \(y\). Thus \(\int^\infty 1/W'(y)\,dy\le C\int^\infty y/W(y)\,dy<\infty\). This proves (27).

For example, \(W(y)=C y^p\) with \(C>0\), \(1\le p\le2\), is locally admissible everywhere on the positive half-line and passes the integral test. Smaller exponents \(0<p<1\) may be realized with a smooth origin shift such as \(W(y)=C((1+y)^p-1)\) with \(C>0\) so small that \(C p(1-p)<2\). At critical growth, for \(a_0\ge e\) and \(r\ge0\), the family
\[
             W(y)=(a_0+y)^2(\log(a_0+y))^r-a_0^2(\log a_0)^r
\]
satisfies \(W'>0\) and \(W''+2>0\). Its second derivative is positive, since for \(t=a_0+y\) the derivative of \(t^2(\log t)^r\) twice is
\(2(\log t)^r+3r(\log t)^{r-1}+r(r-1)(\log t)^{r-2}\);
the expression is positive for \(\log t\ge1\), both for \(r\ge1\) and \(0\le r\le1\). Criterion (27) gives realization exactly for \(r\le1\). Thus variance growth can exceed \(y^2\) by certain slowly varying factors; the corollary forbids a strictly larger regular power, not every superquadratic ratio.

## 6. A sharp illustration of the bounded mean-range boundary condition

For a finite endpoint \(B_*=L>0\), let
\[
                 W(y)=c(Ly-y^2/2), \qquad 0\le y<L ,
                          \qquad 0<c<2 .
\]
It satisfies (5) since \(W'=c(L-y)>0\) and \(W''+2=2-c>0\). Its reciprocal derivative integral diverges at \(L\) for every such \(c\). But the scale derivative from (17) is, up to a positive constant,
\[
                        S'(y)=(L-y)^{1-2/c}.
\]
It integrates to infinity at \(L\) if and only if \(1-2/c\le-1\), equivalently \(c\le1\). Hence the variance profile is jointly realizable with this bounded mean range exactly for \(0<c\le1\). For \(1<c<2\) the moment equation would give the locally smooth positive diffusion coefficient \(a(y)=c(L-y)/(2-c)\) but the upper scale integral is finite: there is positive probability of upper escape before absorption. This example shows why (7) cannot be omitted when the range of the mean coordinate is finite.

For an original coordinate with any smooth admissible \(\tau(x)\) increasing from zero to \(L\), e.g. \(\tau(x)=L(1-e^{-x})\), formula (9) constructs the coefficients when \(c\le1\). No assumption of regularity at the artificial endpoint \(y=L\) is needed beyond not escaping there. The model remains a regular positive diffusion in the open original interval.

## 7. Interpretation, primary sources, and scope

[KRS] Tommer D. Keidar, Shlomi Reuveni and Igor M. Sokolov, *The Inverse Mean First-Passage Time Problem*, arXiv:2611.03831v1, https://arxiv.org/abs/2611.03831v1 . We directly checked the actual Eq. (1)–(7), the constant-diffusivity assumption, the potential reconstruction and reciprocal derivative criterion, and their discussion of using mean profiles to predict the full first-passage statistics. Their result is an exact inverse problem in its own constant-diffusivity setting. Here the additional variance profile serves as the second function needed for identification when both generator coefficients are unknown. The exact integral conditions and finite mean-range boundary are the global compatibility distinctions.

Xuyan Xiang, Jieming Zhou and Beilin Xiang, *Moment-Based Identification of Diffusion Generators via First Hitting Times*, Mathematics 14(14), 2586 (17 July 2026), DOI 10.3390/math14142586, https://doi.org/10.3390/math14142586 . Their actual Theorem 1 and §3.1 identify the parameters of arithmetic and geometric Brownian motion from the first two moments at a fixed initial point/boundary. This is a recent direct conceptual antecedent to two-moment identification, not a general functional inverse theorem for arbitrary unknown \(D(x),b(x)\) or its global boundary criteria.

Guillaume Bal and Tom Chou, *On the reconstruction of diffusions from first-exit time distributions*, Inverse Problems 20 (2004), 1053, DOI 10.1088/0266-5611/20/4/004, https://doi.org/10.1088/0266-5611/20/4/004 . Their first-exit distribution inverse problem from a fixed start is a related earlier inverse-diffusion problem with different data and identifiability limitations. Classical first-passage moment equations, diffusion scale, stopped Itô/Dynkin identities, and the regular-variation dyadic estimates used here are standard tools. No claim is made to originate local backward generator equations or moment-based parameter identification in arithmetic/geometric Brownian motion.

The proposed extension is the exact smooth profile-pair realization criterion and unique coefficient reconstruction in (5)–(9), the necessity of the finite mean-range scale test, and the variance-versus-mean growth consequences. It supplies a consistency check for an idealized one-dimensional time-homogeneous diffusion model from first two moment functions across starting positions. It is not a statistical estimation method from finite or noisy samples, a claim of robustness to hidden states or memory, or an engineering measurement validation. Higher moments or the full law are mathematically fixed once the coefficients are determined, but no formula or stability claim for their recovery from approximate moment data is made here.
