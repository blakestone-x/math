# Passage-time moment phases from the variance-versus-mean profile

Blake Stone — mathematical research note, 31 December 2026

## Abstract and theorem

The accompanying joint inverse theorem reconstructs a one-dimensional diffusion with unknown drift and diffusivity from its full mean and variance first-passage profiles. In the mean coordinate \(y\), its generator is
\[
 {\cal{L}}=a(y)\partial_y^2-\partial_y,\qquad
 a=\frac{W'}{W''+2},\quad E_yT=y,\quad E_yT^2=y^2+W(y).
\]
We prove a phase theorem for all real passage-time moments using only the limiting variance ratio, with an exact critical integral. No pointwise asymptotic limit of \(a(y)/y\) is required.

The model is precisely that of the companion joint inverse theorem: regular diffusion on \((0,B_*)\), absorbed at zero without upper escape, with \(W\) continuous at zero, zero there, \(C^3\) in the interior, satisfying \(W'>0,\ W''+2>0\), and the companion's two tail compatibility conditions. In particular \(I(y)=\int_{y_0}^y dt/W'(t)\to\infty\) at the upper endpoint. Define \(m_q(y)=E_yT^q\), for real \(q>0\), allowing infinity.

**Theorem.** For finite \(B_*\), \(m_n(y)\le n! B_*^n\) for every positive integer \(n\), so \(E_y e^{\lambda T}<\infty\) for \(0\le\lambda<1/B_*\).

For \(B_*=\infty\), suppose \(W(y)/y^2\to C\in[0,\infty]\).

(a) If \(C=0\), every positive moment is finite and \(m_q(y)\sim y^q\) as \(y\to\infty\).

(b) If \(0<C<\infty\), put \(\beta=1+1/C,\ q_*=\beta+1=2+1/C\), and \(Q(y)=e^{-2I(y)}/W'(y)\). For every start, \(m_q<\infty\) for \(q<q_*\) and \(m_q=\infty\) for \(q>q_*\). The critical moment is finite for all starts exactly when
\[
                   \int^\infty t^{q_*-2}Q(t)\,dt<\infty .
\tag{1}
\]
For \(q<q_*\), \(m_q(y)\asymp y^q\) at infinity (two-sided positive constant bounds). For every positive integer \(n<q_*\),
\[
 m_n(y)\sim c_n y^n,\qquad c_1=1,\quad
 c_n=\frac{C+1}{1+C(2-n)}c_{n-1}.
\tag{2}
\]
Moreover \(T/y\) converges in law to \(\beta/G_{\beta+1}\), with \(G_k\) unit-rate gamma, and every real subcritical moment converges to the corresponding explicit gamma-ratio constant after normalization by \(y^q\); see (12)–(13). For every fixed start \(y>0\), the survival probability has the exact logarithmic power exponent
\[
             \lim_{t\to\infty}\frac{\log P_y(T>t)}{\log t}=-q_* .
\tag{3}
\]

(c) If \(C=\infty\), precisely the positive orders not exceeding two are finite for every start.

Thus the observable ratio \(V(x)/\tau(x)^2\) in the original coordinate gives the moment phase directly. The critical case in (b) cannot be decided from that ratio alone; below we construct both critical outcomes for the identical limiting ratio. The theorem does not assert a multiplicative survival-tail constant or statistical robustness.

## 1. Exact Green recursion

The companion's scale derivative is \(s'=W'e^{2I}=1/Q\), with \(s(0)=0,\ s(B_*)=\infty\). By differentiation, \((s')'=s'/a\), so \(-Q'=1/(as')>0\) and the speed measure is \(d\mu=-dQ\). Also \(H=e^{-2I}\) satisfies \(H'=-2Q,\ H(B_*)=0\). The positive decreasing \(Q\) has upper limit zero: a positive limit contradicts \(H\ge0\) on an unbounded interval, and on a finite interval it bounds \(s'=1/Q\), contradicting \(s(B_*)=\infty\). Thus
\[
 \mu([z,B_*))=Q(z),\qquad \int_z^{B_*}Q(t)\,dt=H(z)/2.
\tag{4}
\]

The classical Green kernel on an interior interval \((l,R)\) with Dirichlet endpoints, relative to the speed measure, is
\[
 \frac{[s(\min(y,t))-s(l)][s(R)-s(\max(y,t))]}{s(R)-s(l)}.
\]
Let \(l\downarrow0,\ R\uparrow B_*\); monotone convergence of exit times and Green kernel factors gives, for nonnegative measurable \(f\),
\[
 Gf(y)=E_y\int_0^T f(Y_u)\,du
   =\int_0^{B_*}s(\min(y,t))f(t)\,d\mu(t)
   =\int_0^y s'(z)\int_z^{B_*}f(t)\,d\mu(t)\,dz.
\tag{5}
\]
In particular \(G1=y\). For any real \(q>1\), use the deterministic identity \(T^q=q\int_0^T(T-u)^{q-1}du\), conditional strong Markov property and Tonelli to obtain the exact extended-nonnegative recursion
\[
                            m_q=qGm_{q-1}.
\tag{6}
\]
For integer orders this is classical Kac moment recursion. Every \(m_q\) is increasing in the starting point in the weak sense: the higher-start path hits the lower start before absorption and the remaining time has the latter law. If \(m_{q-1}\) is finite at all starts, it is locally bounded including as an upper bound near zero. The integral in (5) against \(m_{q-1}\) is finite at every start iff its upper-tail integral against \(d\mu\) is finite. Indeed, for \(0<z<y\) the integral over \([z,y]\) is bounded by \(m_{q-1}(y)Q(z)\) and the finite tail above \(y\) contributes at most a constant times \(s(y)\). An infinite tail makes (5) infinite at every start. Therefore there is no additional lower-endpoint moment condition when using the recursion on an already finite order.

For finite \(B_*\), \(Gf\le B_*\sup f\) for bounded \(f\ge0\), because \(G1=y\le B_*\). Induction on (6) and the nonnegative exponential series establish the finite-range claim.

## 2. Derivative and speed estimates

The function \(M=W+y^2\) is convex. If \(W(y)/y^2\to C<\infty\), the convex secant inequalities on \([(1-h)y,y]\) and \([y,(1+h)y]\), followed by \(y\to\infty\), then \(h\downarrow0\), give \(M'(y)/y\to2(C+1)\). Thus
\[
                               W'(y)/y\to2C .
\tag{7}
\]
If \(C=\infty\), the inequality \(W''>-2\), integrated backward from \(y\) to a fixed \(u>0\), gives
\(W(y)-W(u)\le(y-u)W'(y)+(y-u)^2\).
Consequently \(W'(y)/y\to\infty\) in that case as well (in the extended sense). No higher derivative asymptotic is invoked.

For \(0<C<\infty\), integrating the uniform tail bounds
\((2C-\epsilon)t\le W'(t)\le (2C+\epsilon)t\) over the interval with endpoints \(y,cy\) shows, for every \(c>0\),
\[
 \frac{H(cy)}{H(y)}\longrightarrow c^{-1/C},\qquad
 \frac{Q(cy)}{Q(y)}\longrightarrow c^{-\beta},\qquad \beta=1+1/C .
\tag{8}
\]
The positive \(Q\) is regularly varying with index \(-\beta\). For every \(p>0\) the layer-cake identity applied to the tail measure is
\[
 \int_z^\infty t^p\,d\mu(t)=z^p Q(z)+p\int_z^\infty t^{p-1}Q(t)dt .
\tag{9}
\]
Karamata's integral theorem implies, if \(p<\beta\),
\[
                 \int_z^\infty t^p\,d\mu(t)
                 \sim \frac{\beta}{\beta-p}z^p Q(z).
\tag{10}
\]
If \(p>\beta\) the integral is infinite, and at \(p=\beta\) convergence is exactly that of the second integral in (9). Alternatively these facts follow from the two-sided power-ratio bounds obtained directly from the uniform tail bounds on \(W'\), then dominated convergence on \(t/z\in[1,\infty)\) for \(p<\beta\).

## 3. Positive finite quadratic variance ratio

Let \(0<C<\infty\). For \(0<r\le1\), Jensen gives \(m_r(y)\le y^r\); Paley–Zygmund yields
\[
 P_y(T\ge y/2)\ge \frac{y^2}{4M(y)},
\]
bounded below by a positive constant for sufficiently large \(y\). So \(m_r(y)\asymp y^r\), and \(m_1(y)=y\) exactly.

For any \(q>0\), begin its induction at the unique \(r\in(0,1]\) with \(q-r\) a nonnegative integer. If \(m_p(y)\asymp y^p\) and finite everywhere, with \(p<\beta\), (9)–(10) and the local boundedness argument imply finite \(m_{p+1}\). The outer integrand in (5) is comparable to \(z^p\) for large \(z\), since \(s'Q=1\). Integrating from a fixed cutoff to \(y\) proves \(m_{p+1}(y)\asymp y^{p+1}\). This establishes finiteness and comparison for all real orders strictly below \(q_*=\beta+1\).

In particular \(m_\beta(y)\asymp y^\beta\); its tail integral in (6) converges exactly when (1) holds. For \(q>q_*\), choose \(q_*<q'<\min(q,q_*+1)\). Then \(p=q'-1\in(\beta,q_*)\) and the proved lower comparison makes the tail integral infinite by (9). Thus \(m_{q'}=\infty\); integrability monotonicity gives \(m_q=\infty\).

For integers \(n<q_*\), if \(m_{n-1}(t)\sim c_{n-1}t^{n-1}\) (true initially for \(n=2\)), the ratio bound is uniform on \(t\ge z\) as \(z\to\infty\). Hence (10) gives
\[
 \int_z^\infty m_{n-1}(t)\,d\mu(t)
  \sim c_{n-1}\frac{\beta}{\beta-n+1}z^{n-1}Q(z).
\]
Multiplying by \(s'=1/Q\) and integrating in (5)–(6) yields (2); as a check \(c_2=C+1\).

For (3), Markov's inequality at any \(q<q_*\) gives the upper logarithmic bound \(-q\), then send \(q\uparrow q_*\). The probability from fixed \(y\) to reach \(2t>y\) before absorption is \(s(y)/s(2t)\). Conditional on such a hit, the remaining time exceeds \(t\) with probability bounded below uniformly in large \(t\) by the strong Markov property and Paley–Zygmund at threshold \(3(2t)/4\). Thus \(P_y(T>t)\ge c s(y)/s(2t)\). The scale derivative \(s'=1/Q\) is regularly varying with index \(\beta\) by (8), so its integral is regularly varying with index \(\beta+1=q_*\) by Karamata. This gives the matching lower logarithmic bound.

## 4. Zero and infinite variance ratios

For \(C=0\), (7) gives \(W'(z)=o(z)\). For any fixed \(A>0\), sufficiently large \(z\) satisfies \(2/W'(u)\ge A/u\) for all \(u\ge z\). Hence \(H(t)\le H(z)(t/z)^{-A}\) for \(t\ge z\). In particular \(H\) decreases faster than any inverse power. For any fixed \(p>0\), integration by parts with \(Q=-H'/2\) and \(A>p\) gives
\[
 \int_z^\infty t^{p-1}Q(t)dt
  =\tfrac12z^{p-1}H(z)+\tfrac12(p-1)\int_z^\infty t^{p-2}H(t)dt
  =O(z^{p-1}H(z)).
\]
For \(p<1\) the integral term is nonpositive, so the bound still holds. Since \(H/Q=W'=o(z)\), this is \(o(z^p Q(z))\). Equation (9) is therefore asymptotic to \(z^p Q(z)\) and finite for every \(p>0\).

Moreover \(T/y\to1\) in probability as \(y\to\infty\), by the variance bound. For \(0<r<1\), the \(r\)-powers of \(T/y\) are uniformly integrable by the bound on their first power before raising to \(r\), namely \(E(T/y)=1\). Thus \(m_r(y)\sim y^r\), and this is exact for \(r=1\). Repeat the induction of Section 3 with the new coefficient one in (9) replacing \(\beta/(\beta-p)\) in (10). This proves all moments finite with \(m_q(y)\sim y^q\).

For \(C=\infty\), the derivative estimate gives \(W'(y)/y\to\infty\). For every \(\epsilon>0\), at sufficiently large \(u\), \(2/W'(u)\le\epsilon/u\). Thus \(H(t)\ge c_\epsilon t^{-\epsilon}\) for all sufficiently large \(t\). For any \(p>1\),
\[
                             \int^\infty t^{p-1}Q(t)dt=\infty.
\tag{11}
\]
Indeed if finite, (4) gives
\(t^{p-1}H(t)/2=t^{p-1}\int_t^\infty Q(u)du\le\int_t^\infty u^{p-1}Q(u)du\to0\), contradicting the lower bound with \(\epsilon<p-1\). For \(2<q<3\), Jensen provides \(m_{q-1}(u)\ge u^{q-1}\), and (9), (11), (6) imply \(m_q=\infty\) everywhere. All larger orders are infinite as well; the given second moment ensures finiteness of all orders at most two. No regular variation of \(W\) is assumed for this case.

## 5. Sharpness of the critical test

Fix \(C>0\), real \(A\). Prescribe, beyond a sufficiently large cutoff,
\[
                       W'(y)=2Cy(1+A/\log y).
\]
There it is smooth, positive and increasing. Extend it smoothly and positively to the origin with nonnegative derivative, for example by multiplying its prescribed strictly positive derivative \(W''\) by a smooth cutoff equal to one above the matching point and zero below a narrow transition interval, integrating backward from the matching point. Choose the interval narrow enough that the decrease of \(W'\) is less than half of its value there. Then integrate the resulting \(W'\) from zero to set \(W(0)=0\). The local compatibility conditions hold, \(W(y)\sim Cy^2\), and \(I(\infty)=\infty\). The companion theorem therefore realizes this profile.

The explicit reciprocal derivative gives
\[
         2I(y)=C^{-1}\log y-(A/C)\log\log y+O(1).
\]
The bounded remainder tends to a constant because the Taylor expansion error is \(O(1/[y(\log y)^2])\), integrable at infinity. Hence \(Q(y)\sim K y^{-\beta}(\log y)^{A/C}\) with \(K>0\). Criterion (1) becomes convergence of \(\int^\infty (\log t)^{A/C}dt/t\), precisely \(A<-C\). Thus the critical moment can either converge or diverge with the identical limit \(C\). The pure quadratic \(W=Cy^2\) gives \(a=Cy/(C+1)\), the classical negative constant drift square-root diffusion with inverse-gamma first passage. That familiar model gives one instance of the threshold; the theorem concerns all compatible profiles with the stated ratio limits, including those without a pointwise diffusivity ratio limit.

## 6. Universal normalized passage-time law in the finite quadratic phase

In the model of case (b), the complete limiting normalized passage law is inverse gamma:
\[
                 T/y\ \Longrightarrow\ \beta/G_{\beta+1}
                            \qquad(y\to\infty),
\tag{12}
\]
where \(G_k\) has the gamma distribution with shape \(k\) and unit rate. In addition, every real \(0<q<q_*=\beta+1\) obeys
\[
         \lim_{y\to\infty} \frac{m_q(y)}{y^q}
           =\beta^q\frac{\Gamma(\beta+1-q)}{\Gamma(\beta+1)}.
\tag{13}
\]
This strengthens the integer formula (2); the proof does not assume that the diffusivity ratio \(a(y)/y\) has a limit.

To establish the distributional claim, start the original diffusion at \(y\) and introduce the scaled process \(U^{(y)}_t=Y_{yt}/y\), starting at 1. Its drift is minus one and its interior generator is \((a(yu)/y)\partial_u^2-\partial_u\). A normalized scale and the corresponding speed measure are
\[
          S_y(u)=\frac{s(yu)}{s(y)},\qquad
          \mu_y(du)=\frac{s(y)}{y}\,\mu(y\,du).
\tag{14}
\]
The measure notation means \(\mu_y(A)=s(y)\mu(yA)/y\). These formulas can be checked either by differentiating the scale and computing the reciprocal speed density, or by transforming the Green occupation identity by time and space. By (8) and Karamata,
\[
  s(y)\sim \frac{y}{(\beta+1)Q(y)},\quad
  S_y(u)\longrightarrow S_0(u)=u^{\beta+1},\quad
  \mu_y([u,\infty))\longrightarrow \frac{u^{-\beta}}{\beta+1}.
\tag{15}
\]
The scale convergence is uniform on every compact positive interval by monotonicity and continuity of the limit. The tail convergence gives vague convergence of the positive measures on \((0,\infty)\), with uniformly bounded mass on compact positive intervals, to the speed measure \(\mu_0(du)=\beta u^{-\beta-1}du/(\beta+1)\). Notice that these are exactly the scale and speed for the diffusion with generator
\[
                          {\cal{L}}_0=(u/\beta)\partial_u^2-\partial_u .
\tag{16}
\]
Indeed \(S'_0=(\beta+1)u^\beta\) and the speed density \(1/[(u/\beta)S'_0]\) has the asserted form.

Here are details transferring (15) to absorption times without any endpoint continuity assumption. Fix \(0<\epsilon<1<R<\infty\), and stop on exiting this interval. In natural scale \(v=S_y(u)\), the speed measure is the pushforward \(\nu_y=(S_y)_*\mu_y\). The preceding local uniform convergence of \(S_y\), vague convergence and local mass bounds imply \(\nu_y\to\nu_0=(S_0)_*\mu_0\) vaguely on \((0,\infty)\). To see this, test against a continuous function with compact support in that interval; the increasing scales and their convergence confine all sufficiently large \(y\) preimages of its support to a common compact positive interval; then use uniform convergence of the composed test functions there. The natural-scale endpoints \(l_y=S_y(\epsilon),r_y=S_y(R)\) converge to \(l_0,r_0\), with \(l_0<1<r_0\).

The classical Brownian time-change construction of a natural-scale regular diffusion identifies its stopped physical exit time with
\[
                 A_y=\int L_{\sigma_y}(v)\,d\nu_y(v),
\]
where a Brownian motion of generator \(\partial_v^2\) starts at 1, \(\sigma_y\) is its first exit time from \((l_y,r_y)\), and \(L_t(v)\) is the jointly continuous occupation density normalized by \(\int_0^t f(B_s)ds=\int f(v)L_t(v)dv\). For the time-change convention just chosen, a speed density \(\rho\) produces generator \(\rho^{-1}\partial_v^2\), exactly the speed convention in (5). This classical representation and its continuity in speed measures go back to Stone (1963); we only use its stopped version and prove the needed convergence directly.

Using the same Brownian motion for all \(y\), \(\sigma_y\to\sigma_0\) almost surely: first exit from the limiting compact interval is finite, paths are continuous, and after any boundary hit Brownian motion enters the exterior immediately almost surely. Bracket the varying endpoints between limiting endpoints shifted inward/outward by any sufficiently small positive amount; continuity from the inward limit and immediate exterior entrance for the outward limit yield the assertion. The exit side is eventually the same, since the two endpoints remain separated and the exit points converge by path continuity. Joint continuity of \(L_t(v)\) gives uniform convergence of \(L_{\sigma_y}\) to \(L_{\sigma_0}\) on a common compact positive interval containing all stopped Brownian ranges (the occupation density vanishes outside the stopped range). With the vague convergence and uniform mass bounds, \(A_y\to A_0\) almost surely. One can apply a fixed continuous compactly supported cutoff identically one on this common interval in all the integrals. Thus the scaled diffusion's physical first exit time and side converge in distribution to those for (16).

The probability to exit at \(R\) rather than \(\epsilon\) is
\[
  \frac{S_y(1)-S_y(\epsilon)}{S_y(R)-S_y(\epsilon)}
      \ \longrightarrow\
  \frac{1-\epsilon^{\beta+1}}{R^{\beta+1}-\epsilon^{\beta+1}}.
\tag{17}
\]
On exiting at \(\epsilon\), the conditional mean remaining scaled time to absorption is exactly \(\epsilon\), by the strong Markov property and \(E_zT=z\). Consequently, for any bounded Lipschitz test function of total scaled absorption time, its expectation differs from the first-exit-time expectation by at most its Lipschitz constant times \(\epsilon\), plus twice its supremum norm times (17)'s prelimit probability. The limiting model (16) likewise has mean absorption time \(u\): it is the compatible exact quadratic profile \(W(u)=Cu^2\) in the joint inverse theorem, since \(1/\beta=C/(C+1)\). The same bound therefore applies to the limiting model. First take \(y\to\infty\) at fixed \(\epsilon,R\), then send \(\epsilon\downarrow0,\ R\uparrow\infty\); this proves convergence to the absorption law of (16) started at one.

For completeness the latter law can be identified without any continuity of generator coefficients at zero. For \(u>0,\ \lambda>0\), define the bounded smooth function
\[
 F_\lambda(u)=\frac1{\Gamma(\beta+1)}
                \int_0^\infty e^{-\lambda\beta u/g}g^\beta e^{-g}\,dg .
\]
It tends to one at zero by dominated convergence. Differentiate inside the integral for \(u>0\). The equation \({\cal{L}}_0F_\lambda=\lambda F_\lambda\) follows by integrating the derivative of \(g^\beta e^{-g-\lambda\beta u/g}\) over \(g>0\): its integral is zero because both endpoint values vanish, and its logarithmic derivative is \(\beta/g-1+\lambda\beta u/g^2\). Multiplying the resulting identity by \(\lambda\) yields the desired equation. Applying the stopped martingale identity to \(e^{-\lambda t}F_\lambda(U_t)\), first on interior compact intervals and then exhausting them and sending time to infinity, proves \(F_\lambda(u)=E_u e^{-\lambda T_0}\). The passage time is almost surely finite with mean \(u\), there is no upper escape, and the bounded function has the required zero-endpoint value, so bounded convergence justifies these limits. By uniqueness of Laplace transforms this is the law \(\beta u/G_{\beta+1}\); at \(u=1\) it proves (12). The exact square-root-diffusion absorption law itself is classical.

Finally for any \(0<q<q_*\), pick \(q<q'<q_*\). The established moment comparison bounds \(E_y(T/y)^{q'}\) uniformly at large initial scales. Uniform integrability of \((T/y)^q\), (12), and the gamma integral give (13). This includes every subcritical fractional order. At and above the critical order the earlier exact integrability statements remain unchanged; we do not assert finite asymptotic constants there.

## 7. Scope and primary antecedents

Tommer D. Keidar, Shlomi Reuveni and Igor M. Sokolov, *The Inverse Mean First-Passage Time Problem*, arXiv:2611.03831v1, https://arxiv.org/abs/2611.03831v1 . Actual Eq. (5), (7) treat constant diffusivity and a global inverse mean criterion. The companion joint theorem extends this to unknown drift and diffusivity from two full moment profiles; this note derives its higher-moment consequences.

P. J. Fitzsimmons and Jim Pitman, *Kac's moment formula and the Feynman-Kac formula for additive functionals of a Markov process*, Stochastic Processes and their Applications 79 (1999), 117–134, actual author text https://mathweb.ucsd.edu/~pfitz/downloads/kac/kac.html . The Green recursion for integer moments is classical.

Oleg Loukianov, Dasha Loukianova and Shiqi Song, *Spectral gaps and exponential integrability of hitting times for linear diffusions*, Annales de l’Institut Henri Poincaré B 47 (2011), 679–698, DOI 10.1214/10-AIHP380, https://www.numdam.org/articles/10.1214/10-AIHP380/ . Actual Section 1 gives the classical scale-speed hitting-time Green kernel and Kac recursion; their primary focus is exponential moments and spectral gap equivalence. Karamata integral estimates and elementary moment inequalities are classical as well.

Eva Löcherbach, Dasha Loukianova and Oleg Loukianov, *Polynomial bounds in the Ergodic theorem for one-dimensional diffusions and integrability of hitting times*, Annales de l’Institut Henri Poincaré B 47 (2011), 425–449, DOI 10.1214/10-AIHP359, https://arxiv.org/abs/0903.2405 . Actual Theorem 4.1 gives generalized Kac for differentiable functions of a hitting time, including noninteger powers; §5 gives moment criteria under coefficient assumptions. We do not claim novelty of the fractional Kac step.

Charles Stone, *Limit theorems for random walks, birth and death processes, and diffusion processes*, Illinois J. Math. 7 (1963), 638–660; David Criens, *On the Relation of One-Dimensional Diffusions on Natural Scale and Their Speed Measures*, J. Theoret. Probab. 36 (2023), 2339–2358, DOI 10.1007/s10959-023-01247-8, https://doi.org/10.1007/s10959-023-01247-8 . The continuity of natural-scale diffusions under speed-measure convergence and Brownian time-change construction are classical. Section 6 verifies explicitly the relevant scale-speed convergence and controls the absorption endpoint by the known exact mean; the inverse-gamma law of the limit square-root diffusion is classical.

Xuyan Xiang, Jieming Zhou and Beilin Xiang, *Moment-Based Identification of Diffusion Generators via First Hitting Times*, Mathematics 14(14), 2586 (2026), DOI 10.3390/math14142586, https://doi.org/10.3390/math14142586 . Their actual Theorem 1 provides arithmetic/geometric Brownian motion parameter identification from two hitting moments.

We claim the explicit phase, sharp critical integral and asymptotic conclusions in terms of the variance-versus-mean profile, not the invention of general diffusion moment or scale criteria, exact linear square-root diffusion passage laws, or regular-variation theory. No inference from approximate data or general survival-tail prefactor is claimed.
