# Compact Witten resolvent and Poincaré inequality do not force kinetic relaxation: an exact analytic logarithmic-depth phase diagram

## Abstract

For every \(a>0\) consider the real analytic coercive potential
\[
 V_a(x)=x^2+a\log(1+x^2)\sin(x^2).
\]
Its scalar Witten Laplacian has compact resolvent and a positive spectral gap above its simple zero eigenvalue if and only if \(a\le1/2\), equivalently its spatial Gibbs measure satisfies a Poincaré inequality exactly in that range. The critical endpoint follows from a two-sided Hardy-product computation with a logarithmic gain. In contrast, for every \(a>0\), the zero eigenvalue of its associated Kramers–Fokker–Planck operator is in the Fredholm essential spectrum, and the contraction semigroup has norm exactly one on the orthogonal complement of its Maxwellian equilibrium at every finite time. The proof uses a weighted Gaussian form-tail estimate for Witten compactness and sharply localized Maxwellian energy cutoffs in remote wells of logarithmically increasing barrier height. The Hamiltonian transport annihilates those functions exactly and the kinetic velocity diffusion produces only exponentially small normalized remainders. This strengthens the bounded-amplitude compactness counterexample of Zixuan He [2]; it does not rely on any claim that zero is essential spectrum in the bounded-amplitude model. The example extends to every dimension by adding independent quadratic directions.

## 1. Operators and statement

In the conventions of Helffer–Nier [1], with \(h=1\),
\[
 W_V=-\partial_x^2+\tfrac14(V')^2-\tfrac12 V'',\qquad
 K_V=v\partial_x-V'(x)\partial_v-\partial_v^2+v^2/4-1/2.
                                                                    \tag{1}
\]
We use the nonnegative Witten realization defined by the square form
\[
 Q_V[u]=\int|u'+V'u/2|^2dx
\]
and the maximal accretive kinetic realization from [1]. The full phase-space Witten operator adds the independent velocity oscillator; its gap and compactness are therefore equivalent to those of the spatial Witten operator for the purposes at hand. Under the unitary map \(f\mapsto e^{-V/2}f\) from \(L^2(e^{-V}dx)\) to ordinary \(L^2\), the Witten form is exactly the weighted Dirichlet form
\[
 \mathcal E_V[f]=\int|f'|^2e^{-V}dx.
                                                                    \tag{2}
\]
These equalities extend from \(C_c^\infty\) to the closed form domains by completion.

Zixuan He [2] already gives the bounded analytic potential \(V=|x|^2+A\sin(x_1^3)\) for every \(A>0\), whose Witten resolvent is compact but whose kinetic resolvent is not compact. Its proof only requires a uniformly graph-bounded orthonormal sequence. Here the objective is stronger: an orthonormal sequence in the kinetic core on which \(K_V\) converges to zero in norm. This places zero itself in the Fredholm essential spectrum and rules out uniform norm relaxation to equilibrium, even with an arbitrary fixed multiplicative prefactor.

**Theorem.** For \(a>0\) let
\[
 V_a(x)=x^2+a\ell(x^2)\sin(x^2),\qquad \ell(t)=\log(1+t).
                                                                    \tag{3}
\]
Then:
1. \(W_{V_a}\) has compact resolvent if and only if \(a\le1/2\). Its zero eigenspace is one dimensional for all \(a>0\); it is separated by a positive spectral gap from the rest of the spectrum exactly when \(a\le1/2\), equivalently the spatial Gibbs measure satisfies a Poincaré inequality.
2. There exist orthonormal \(\psi_n\in C_c^\infty(\mathbb R^2)\) with \(\|K_{V_a}\psi_n\|_2\to0\). Thus \(K_{V_a}\) is not Fredholm at zero.
3. Writing \(M=c e^{-(v^2/2+V_a(x))/2}\) for its normalized equilibrium and \(\Pi\) for orthogonal projection onto \(M\), one has
\[
 \|e^{-tK_{V_a}}-\Pi\|_{L^2\to L^2}=1\qquad (t\ge0).                \tag{4}
\]
Consequently there are no constants \(C<\infty,\gamma>0\) with \(\|e^{-tK_{V_a}}-\Pi\|\le C e^{-\gamma t}\) for all \(t\ge0\).
4. The same statements hold in every spatial dimension after replacing (3) by \(V_{a,d}(x)=V_a(x_1)+\sum_{j=2}^dx_j^2\).

The potential is real analytic on the entire real line, tends quadratically to infinity up to a logarithmic error, and all derivatives have polynomial growth. The amplitude is unbounded but its coefficient \(a\) can be chosen arbitrarily small. The proof is entirely at the fixed temperature in (1); no temperature limit is taken.

## 2. Witten compactness under the logarithmic perturbation

First suppose \(0<a<1/2\). This short direct estimate demonstrates the core mechanism. The next subsection supplies the exact threshold, including the critical endpoint and the converse.

We give a form-domain tail estimate that is not implied by the bounded-perturbation equivalence in [2]. From (3),
\[
 (1+x^2)^{-a}e^{-x^2}\le e^{-V_a(x)}
            \le(1+x^2)^ae^{-x^2}.                                \tag{5}
\]
For a compactly supported smooth \(f\) set \(w=(1+x^2)^{-a/2}f\). The elementary Gaussian form identity gives
\[
 \int |(e^{-x^2/2}w)'|^2dx+\int x^2|w|^2e^{-x^2}dx
   =\int|w'|^2e^{-x^2}dx+\int|w|^2e^{-x^2}dx.                     \tag{6}
\]
Indeed, it is obtained by expanding \(\|u'+xu\|_2^2\) for \(u=e^{-x^2/2}w\), using the cross-term integral \(\int x(|u|^2)'=-\int|u|^2\).

By the product rule and \(|a x/(1+x^2)|\le a/2\),
\[
 |w'|^2\le 2(1+x^2)^{-a}|f'|^2
          +\tfrac{a^2}{2}(1+x^2)^{-a}|f|^2.
\]
Consequently the right side of (6) is bounded by
\[
 2\mathcal E_{V_a}[f]+(1+a^2/2)\|f\|_{L^2(e^{-V_a})}^2.
\]
The second term on the left side of (6) and (5) give the tail estimate
\[
 \int x^2(1+x^2)^{-2a}|f(x)|^2 e^{-V_a(x)}dx
 \le 2\mathcal E_{V_a}[f]+(1+a^2/2)\|f\|_{L^2(e^{-V_a})}^2.       \tag{7}
\]
To see the direction of comparison, the pointwise integrand on the left is at most
\(x^2(1+x^2)^{-a}|f|^2e^{-x^2}=x^2 |w|^2e^{-x^2}\).
Identity (7) holds on the completed form domain by core approximation and lower semicontinuity of the nonnegative integral. The weight on the left tends to infinity as \(|x|\to\infty\) because \(2-4a>0\).

A bounded sequence in the weighted form domain therefore has uniformly vanishing \(L^2(e^{-V_a})\) tails. On every compact interval the smooth, strictly positive density \(e^{-V_a}\) has finite positive lower and upper bounds, so the same sequence is bounded in ordinary local \(H^1\). Rellich compactness on compact intervals, a diagonal subsequence, and the tail estimate yield convergence in the full weighted \(L^2\) norm. Thus the form-domain embedding is compact. Via (2) and compactness of \((1+W_{V_a})^{-1/2}\), the Witten resolvent is compact.

The function \(e^{-V_a/2}\) belongs to \(L^2\) by (5), lies in the closed form domain, and has zero energy. For the latter statements, approximate the constant \(f=1\) in the weighted form by smooth compactly supported spatial cutoffs equal to one on \([-j,j]\), with derivatives bounded by \(C/j\); both the \(L^2\) error and the form error tend to zero because \(e^{-V_a}\) is integrable. Any function of zero form energy has weighted weak derivative zero and is constant, by ordinary local \(H^1\) and connectedness. It follows that the zero eigenspace is exactly \(\mathbb C e^{-V_a/2}\). Nonnegativity and compact resolvent now give a positive next eigenvalue, which is precisely the spatial Gibbs Poincaré inequality under (2).

## 2A. Exact logarithmic-amplitude threshold

The following calculation gives the full phase diagram for all \(a>0\), improving the direct form estimate above. The arguments in §§3–6 hold for every fixed positive \(a\).

### 2A.1. Exact two-sided Hardy-product order

Let \(w(x)=e^{-V_a(x)}\) and define, for \(x\ge0\),
\[
 M(x)=\int_x^\infty w(y)dy,\qquad I(x)=\int_0^x w(y)^{-1}dy .
\]
We prove, with constants depending only on the fixed parameter \(a>0\), as \(x\to\infty\) and with \(T=x^2\),
\[
 M(x)\asymp\frac{e^{-T}T^{\,a-1/2}}{\sqrt{\log T}},\qquad
 I(x)\asymp\frac{e^{T}T^{\,a-1/2}}{\sqrt{\log T}},\qquad
 M(x)I(x)\asymp\frac{T^{\,2a-1}}{\log T}.                         \tag{D1}
\]
The comparison is uniform over the phase \(T\bmod 2\pi\); no pointwise asymptotic constant is asserted.

After \(t=y^2\) on the positive half-line,
\[
 M(x)=\tfrac12\int_T^\infty t^{-1/2}e^{-t}(1+t)^{-a\sin t}dt,\qquad
 I(x)=\tfrac12\int_0^T t^{-1/2}e^{t}(1+t)^{a\sin t}dt.            \tag{D2}
\]
For any full period \([S,S+2\pi]\) with \(S\) sufficiently large, the factor \((1+t)^{\pm a\sin t}\) is comparable there to \((1+S)^{\pm a\sin t}\). Indeed their ratio lies between \(((1+S+2\pi)/(1+S))^{-a}\) and its reciprocal. The integral of the frozen factor over one full period is independent of the initial phase and is the same for either sign:
\[
 \int_S^{S+2\pi}(1+S)^{\pm a\sin t}dt
  =(1+S)^a\int_{-\pi}^{\pi}e^{-a\log(1+S)(1-\cos u)}\,du
  \asymp \frac{S^a}{\sqrt{\log S}}.                             \tag{D3}
\]
To verify the last comparison, write \(A=a\log(1+S)\ge1\). On \(|u|\le\pi\),
\(1-\cos u=2\sin^2(u/2)\ge 2u^2/\pi^2\), so the integral is at most \(C/\sqrt A\); on \(|u|\le A^{-1/2}\), \(1-\cos u\le u^2/2\), so it is at least \(2e^{-1/2}/\sqrt A\). All constants may depend on the fixed \(a\); no uniformity as \(a\downarrow0\) is needed.

Both \(t^{-1/2}\) and \(e^{\pm t}\) are comparable to their values at \(S\) on this fixed-length period, uniformly in large \(S\). Consequently each period integral in (D2), using the appropriate signs, is comparable to
\[
 e^{\pm S} S^{a-1/2}/\sqrt{\log S}.                              \tag{D4}
\]
For the tail \(M\), take consecutive full periods with left endpoints \(S=T+2\pi j\), \(j\ge0\). The first gives the lower bound. The ratio of the \(j\)-th comparison expression to the first is at most
\[
 e^{-2\pi j}(1+2\pi j)^{|a-1/2|}
\]
for \(T\ge1\), since the logarithmic denominator is nondecreasing. This is summable, giving the uniform upper bound.

For the head \(I\), take consecutive backward full periods \([T-2\pi(j+1),T-2\pi j]\) whose left endpoints are at least \(T/2\); the first exists for large \(T\). On these periods the power and logarithmic factors in (D4) are comparable to those at \(T\), uniformly in the index, while the exponentials have a summable geometric ratio. The first period gives the lower bound. The remaining interval has upper endpoint at most \(T/2+2\pi\). Its contribution is bounded by
\[
 \tfrac12 e^{T/2+2\pi}
 \int_0^{T/2+2\pi}t^{-1/2}(1+t)^a\,dt
 \le C_a e^{T/2}T^{a+1/2},
\]
which is negligible compared with \(e^TT^{a-1/2}/\sqrt{\log T}\). Thus (D1) follows.

### 2A.2. Compactness when \(0<a\le1/2\)

For completeness, derive the needed one-sided weighted Hardy estimate directly, in its classical Muckenhoupt form [4]. For \(R\ge0\) write
\[
 S_R(x)=\int_R^x\frac{dy}{w(y)},\qquad
 B_R=\sup_{x>R} M(x)S_R(x).
\]
For any continuously differentiable compactly supported \(f\) on \([R,\infty)\) with \(f(R)=0\), weighted Cauchy–Schwarz gives
\[
 |f(x)|^2\le
 \left(\int_R^x |f'(y)|^2 w(y)\sqrt{S_R(y)}\,dy\right)
 \left(\int_R^x\frac{dy}{w(y)\sqrt{S_R(y)}}\right)
 =2\sqrt{S_R(x)}
   \int_R^x |f'|^2w\sqrt{S_R}.
\]
The integral at \(R\) is finite and equals \(2\sqrt{S_R(x)}\) by \(S_R'=1/w\); this can also be obtained first on a truncated interval and passed to the limit. If \(B_R<\infty\), then for every \(y>R\),
\[
 \int_y^\infty \sqrt{S_R(x)}w(x)\,dx
 \le\sqrt{B_R}\int_y^\infty \frac{w(x)}{\sqrt{M(x)}}\,dx
 =2\sqrt{B_R M(y)}
 \le \frac{2B_R}{\sqrt{S_R(y)}} .
\]
Here \(M'=-w\) and \(M(\infty)=0\). Tonelli applied to the nonnegative upper bound on \(|f(x)|^2\) now yields
\[
 \int_R^\infty |f|^2w\le4 B_R \int_R^\infty |f'|^2w.            \tag{D5}
\]
The same result holds for complex \(f\) by the absolute-value Cauchy–Schwarz estimate. This is the only weighted Hardy input.

If \(a\le1/2\), (D1) implies \(M(x)I(x)\to0\). Since \(S_R(x)\le I(x)\),
\[
 B_R\le\sup_{x>R} M(x)I(x)\longrightarrow0 .
\]
For a smooth compactly supported \(g\) choose a fixed-shape cutoff \(\zeta_R\) vanishing on \((-\infty,R]\), equal to one on \([R+1,\infty)\), with \(0\le\zeta_R\le1\) and \(|\zeta_R'|\le C\) uniformly in \(R\). Apply (D5) to \(f=\zeta_Rg\):
\[
 \int_{R+1}^\infty |g|^2w
 \le 8B_R\left(\int_R^\infty |g'|^2w+C^2\int_R^\infty |g|^2w\right).
                                                                    \tag{D6}
\]
Because \(w\) is even, the same estimate holds on the negative tail. By approximation it extends to the closed weighted form domain. For a form-bounded sequence both tails thus tend to zero uniformly as \(R\to\infty\). Rellich local compactness proves compactness of the full form-domain embedding. The Witten resolvent is compact and the zero-energy ground state is simple, as in this manuscript, so the spatial Gibbs Poincaré inequality follows. This proof includes the endpoint \(a=1/2\) by the logarithmic denominator in (D1).

### 2A.3. Failure of the Poincaré inequality when \(a>1/2\)

Now \(M(x)I(x)\to\infty\). The total mass \(Z=\int_\mathbb R w\) is finite, because \(w\le (1+x^2)^a e^{-x^2}\). For each \(L>0\) define the real function
\[
 g_L(x)=
 \begin{cases}
 0,&x\le0,\\
 I(x),&0<x<L,\\
 I(L),&x\ge L.
 \end{cases}
\]
It is continuous, locally absolutely continuous, and bounded for every fixed \(L\). Its weak derivative equals \(w^{-1}\) on \((0,L)\) and zero elsewhere. Thus it belongs to the weighted form domain and
\[
 \mathcal E_V[g_L]=I(L).
\]
For an explicit core approximation, first multiply this fixed \(g_L\) by smooth expanding spatial cutoffs. The resulting errors in the weighted \(L^2\) and derivative norms vanish since \(g_L\) is bounded and its derivative compactly supported. Then approximate on each bounded interval by smooth functions in ordinary \(H^1\), equivalent there to weighted \(H^1\). This checks membership in the actual closed form rather than an enlarged maximal domain.

Writing \(\overline g_L=Z^{-1}\int g_Lw\), the exact variance identity gives
\[
 \int |g_L-\overline g_L|^2w
 =\frac1{2Z}\iint |g_L(x)-g_L(y)|^2w(x)w(y)\,dx\,dy
 \ge \frac{I(L)^2 M(L)}2 .                                      \tag{D7}
\]
In the lower bound take the two disjoint product regions \(x\le0,y\ge L\) and \(y\le0,x\ge L\). Their weighted masses are each \((Z/2)M(L)\) by evenness, and the function values differ by \(I(L)\). Dividing (D7) by the energy \(I(L)\) gives a lower bound \(I(L)M(L)/2\to\infty\). Hence no positive Poincaré constant exists.

The Witten form still has exactly one zero direction for every \(a>0\): \(e^{-V_a/2}\) is in \(L^2\) and follows from the same cutoff approximation of \(1\) in the weighted form, and connectedness gives uniqueness. If the Witten resolvent were compact, the isolated simple zero would have a positive next spectral value, which is equivalent to a Poincaré inequality. Thus for \(a>1/2\) the Witten resolvent is not compact and zero is not separated by a positive gap from the rest of the spectrum.

In dimensions \(d>1\), the spatial Witten form is the tensor sum with independent quadratic spectator oscillators. Compactness for \(a\le1/2\) follows by their tensor eigenbasis. Failure of a positive gap for \(a>1/2\) follows by tensoring the centered form tests above with their normalized ground states (or the same Gibbs variance computation in the product measure). The zero eigenfunction is still unique, so compactness again fails.

### 2A.4. Kinetic consequence and sharp separation

For every fixed \(a>0\), this manuscript's energy cutoff argument uses \(A_n=a\log(1+t_n)\to\infty\), the derivative control of \(\ell\) on fixed length periods, and the confining Gaussian bounds with polynomial factors. None of these requires \(a<1/2\). The normalized residual estimate (17), simple Fredholm obstruction, Maxwellian subtraction and exact semigroup norm proof (18) therefore hold for all \(a>0\) without change, including \(a=1/2\). Thus the exact family exhibits:
\[
\begin{array}{c|cc}
 &0<a\le1/2&a>1/2\\\hline
 \text{Witten compact resolvent} &\text{yes}&\text{no}\\
 \text{spatial Poincaré inequality} &\text{yes}&\text{no}\\
 0\text{ Fredholm-essential for kinetic }K &\text{yes}&\text{yes}\\
 \|e^{-tK}-\Pi\| \ (0\le t<\infty)&1&1
\end{array}
\]
The critical boundary is a genuine logarithmic correction in the two-sided Hardy product, not a statement about an assumed power-law asymptotic. This provides an exact amplitude-phase classification within this particular real analytic logarithmic-depth family; it is not a classification of arbitrary oscillatory perturbations.


## 3. Exact energy localization and barrier estimates

Write \(p(t)=t+a\ell(t)\sin t\), so \(V_a(x)=p(x^2)\). For positive integers \(n\) use
\[
 t_n=2\pi n+3\pi/2,\qquad
 J_n=(t_n-\pi,t_n+\pi),\qquad
 I_n=(\sqrt{t_n-\pi},\sqrt{t_n+\pi}),
\]
and
\[
 A_n=a\ell(t_n),\qquad E_n=\min_{t\in\overline{J_n}}p(t).
                                                                    \tag{8}
\]
Here \(A_n\to\infty\). The interval endpoints are phases where \(\sin t=+1\), whereas \(\sin t_n=-1\). The intervals \(I_n\) in \(x>0\) are disjoint. We only use sufficiently large \(n\); finitely many discarded intervals are immaterial.

For \(|s|\le\pi\) the mean-value bound on \(\ell\) gives
\[
 |a\ell(t_n+s)-A_n|\le a\pi/(1+t_n-\pi)=:\eta_n\to0.
\]
Since \(\sin(t_n+s)=-\cos s\), the following uniform estimate holds:
\[
 p(t_n+s)=t_n+s-A_n\cos s+r_n(s),
      \qquad |r_n(s)|\le\eta_n.                                  \tag{9}
\]
In particular \(p(t_n)=t_n-A_n\), and
\[
 t_n-A_n-\pi-\eta_n\le E_n\le t_n-A_n.                            \tag{10}
\]
At each endpoint \(s=\pm\pi\),
\[
 p(t_n+s)-E_n\ge 2A_n-\pi-\eta_n.
                                                                    \tag{11}
\]
Thus both barriers exceed \(B_n:=A_n/2\) for all large \(n\); in particular the minimum is interior. Moreover, on \(|s|\le A_n^{-1/2}\) and \(A_n\ge1\), (9), (10) and \(1-\cos s\le s^2/2\) imply
\[
 0\le p(t_n+s)-E_n
 \le |s|+A_n(1-\cos s)+\pi+2\eta_n
 \le C_0                                                        \tag{12}
\]
with a constant \(C_0\) independent of \(n\). This simple estimate avoids any implicit critical-point or asymptotic Morse approximation.

## 4. A kinetic singular sequence

Choose a fixed real smooth function \(\chi\) on \(\mathbb R\) such that \(\chi=1\) on \((-\infty,1/2]\), \(0\le\chi\le1\), and \(\chi=0\) on \([1,\infty)\). Let
\[
 \mathfrak e_n(x,v)=v^2/2+V_a(x)-E_n,\qquad
 u_n(x,v)=\begin{cases}
 e^{-\mathfrak e_n(x,v)/2}\chi(\mathfrak e_n(x,v)/B_n),
                       &x\in I_n,\\
 0,&x\notin I_n.
 \end{cases}                                                     \tag{13}
\]
By (8), \(\mathfrak e_n\ge0\) on \(I_n\). The barrier estimates (11), together with continuity, imply that \(\mathfrak e_n>B_n\) in a neighborhood of each interval endpoint uniformly in \(v\) (for a given \(n\)). Thus (13) is identically zero in those neighborhoods. Its velocity support lies in \(|v|\le\sqrt{2B_n}\); hence \(u_n\in C_c^\infty(\mathbb R^2)\) and is nonzero by \(\chi(0)=1\) at the well minimum. Different functions have disjoint supports in \(x\).

As in [2], the transport field annihilates the full relative energy: \(X_V\mathfrak e_n=0\). It therefore annihilates (13) pointwise, including the endpoint neighborhoods. The velocity Maxwellian factor also satisfies the exact oscillator equation for fixed \(x\):
\[
 O_ve^{-\mathfrak e_n/2}=0,\qquad
 O_v=-\partial_v^2+v^2/4-1/2.
\]
Expanding the derivatives of the cutoff gives the global residual identity on the well,
\[
 K_{V_a}u_n=
 e^{-\mathfrak e_n/2}
 \left[\frac{v^2-1}{B_n}\chi'(\mathfrak e_n/B_n)
       -\frac{v^2}{B_n^2}\chi''(\mathfrak e_n/B_n)\right].         \tag{14}
\]
For example \(-2(\partial_ve^{-\mathfrak e_n/2})\partial_v\chi
=v e^{-\mathfrak e_n/2}\partial_v\chi\), producing the first \(v^2\) term. The formula is zero off the interval. There is no spatial cutoff error because the function has already vanished on both boundary neighborhoods.

The derivatives of \(\chi\) are supported in \(1/2\le\mathfrak e_n/B_n\le1\). On this support, \(v^2\le2B_n\) and \(B_n\to\infty\). The bracket in (14) is uniformly bounded in absolute value by a constant depending only on \(\chi\), and the squared residual is bounded pointwise by \(C_\chi e^{-B_n/2}\).

The exact Jacobian \(dx=(2\sqrt{t_n+s})^{-1}ds\), \(|s|\le\pi\), gives \(|I_n|\le C t_n^{-1/2}\) for all large \(n\). Combining this with the velocity support width yields
\[
 \|K_{V_a}u_n\|_2^2\le
 C t_n^{-1/2}\sqrt{B_n}\,e^{-B_n/2}.                              \tag{15}
\]
For a lower bound on the norm use \(|s|\le A_n^{-1/2}\), \(|v|\le1\). On this rectangle (12) gives \(\mathfrak e_n\le C_0+1/2\). For all sufficiently large \(n\), \(\mathfrak e_n/B_n\le1/2\) and hence the cutoff is one; also the square of its Maxwellian factor is at least \(e^{-C_0-1/2}\). The Jacobian there is bounded below by \(c t_n^{-1/2}\). Thus
\[
 \|u_n\|_2^2\ge c t_n^{-1/2} A_n^{-1/2}.                          \tag{16}
\]
Since \(B_n=A_n/2\), (15) and (16) imply
\[
 \frac{\|K_{V_a}u_n\|_2^2}{\|u_n\|_2^2}
 \le C \sqrt{A_n B_n}\,e^{-B_n/2}
 \le C'A_n e^{-A_n/4}\ \longrightarrow0.                         \tag{17}
\]
The normalized \(\psi_n=u_n/\|u_n\|_2\) are therefore the desired orthonormal singular sequence. The residual tends to zero for each fixed \(a>0\), however small; no uniformity as \(a\downarrow0\) is asserted.

If a closed densely defined \(K\) were Fredholm at zero, its kernel would be finite dimensional and its range closed. On the graph-norm domain modulo the kernel, the induced bounded bijection onto the range has bounded inverse by the bounded inverse theorem. In particular there would be a constant \(C\) such that \(\operatorname{dist}_{L^2}(u,\ker K)\le C\|Ku\|_2\) on its domain. For \(\psi_n\), the right side tends to zero, but the distance tends to one because an orthonormal sequence is weakly null and the kernel is finite dimensional. Contradiction. Thus zero is genuinely a Fredholm-essential point, not just a statement about the failure of compact resolvent.

## 5. Exact obstruction to uniform equilibrium relaxation

The kinetic contraction semigroup is the one in [1]. Its normalized Maxwellian \(M=c e^{-(v^2/2+V_a(x))/2}\) is in \(L^2\) by (5). Both \(K_VM=0\) and \(K_V^*M=0\) are well-known properties of the canonical realization in [1]; they can also be checked directly. The differential identities on \(M\) follow from \(X_VH=0\) and \(O_vM=0\). To place \(M\) in the graph domain, multiply by a smooth compactly supported cutoff in \((x,v)\) scaled to radius \(j\). The differential residual consists of first-order transport derivatives of the cutoff and oscillator product derivatives. Since \(|V'_a(x)|\le C(1+|x|^2)\) and \(M\) has Gaussian decay up to fixed polynomial weights, their \(L^2\) norms tend to zero. Indeed cutoff derivatives are \(O(1/j)\) and \(O(1/j^2)\), and their supports escape to infinity; factors \(v,V_a'\) and \(\partial_vM=-vM/2\) have at most polynomial growth relative to \(M\). Closedness yields \(M\in D(K_V)\), \(K_VM=0\). To see \(M\in D(K_V^*)\), the same formal adjoint equation holds (\(-X_V+O_v)M=0\); integration by parts against core functions gives zero and extends to the closure on the canonical core. Equivalently this adjoint equilibrium statement is explicit in the primary source. Thus the orthogonal complement \(M^\perp\) is invariant for the contraction semigroup and \(e^{-tK_V}M=M\).

Because \(\psi_n\rightharpoonup0\), the equilibrium coefficients \(c_n=\langle M,\psi_n\rangle\) tend to zero. Define
\[
 z_n=\frac{(I-\Pi)\psi_n}{\|(I-\Pi)\psi_n\|}.
\]
Then \(z_n\in D(K_V)\cap M^\perp\), \(\|z_n\|=1\), and \(\|K_Vz_n\|\to0\). For every fixed \(t\ge0\), the semigroup domain differentiation identity and contractivity give
\[
 \|e^{-tK_V}z_n-z_n\|
  =\left\|\int_0^t e^{-sK_V}K_Vz_n\,ds\right\|
 \le t\|K_Vz_n\|\longrightarrow0.                                \tag{18}
\]
Hence \(\|e^{-tK_V}|_{M^\perp}\|\ge1\), and contractivity gives equality. Since \(e^{-tK_V}-\Pi\) acts as this restriction on \(M^\perp\) and as zero on \(M\), (4) follows. In fact zero belongs to the approximate point spectrum of the restriction of the generator to \(M^\perp\). This conclusion does not rely on identifying every element of the essential spectrum or on equality between spectral and semigroup growth bounds.

## 6. Additional dimensions

For \(V_{a,d}\), the spatial Witten operator is the tensor sum of \(W_{V_a}\) with independent quadratic oscillators. The precise threshold and simple zero statements were established in §2A.3 using the tensor eigenbasis in the compact case and the product Gibbs variance test otherwise.

To preserve the kinetic singular sequence in higher dimensions while avoiding any unbounded operator tensor-domain issue, choose smooth compactly supported normalized functions \(g_n\) in the remaining \((x_j,v_j)\) pairs approximating their normalized quadratic Maxwellian in graph norm, with \(\|K_{|\cdot|^2}g_n\|\to0\). Such functions are obtained by multiplying the quadratic Maxwellian by expanding smooth cutoffs and normalizing, by the Gaussian residual argument just used. The product \(\Psi_n=\psi_n\otimes g_n\) lies in the full kinetic differential core, has norm one, and is orthogonal to the other products because the first spatial intervals are disjoint. The independent kinetic differential operators give
\[
 \|K_{V_{a,d}}\Psi_n\|
 \le\|K_{V_a}\psi_n\|+\|K_{|\cdot|^2}g_n\|\to0.
\]
The same Fredholm and norm-relaxation proofs apply, with the full normalized Maxwellian. This also verifies the higher-dimensional claim for the precise closed realization, without appealing to any unproved product-core property for nonselfadjoint operator sums.

## 7. Source scope and antecedents

[1] B. Helffer and F. Nier, *Hypoelliptic Estimates and Spectral Theory for Fokker–Planck Operators and Witten Laplacians*, LNM 1862 (2005), printed pp.1–4: Questions 1–2 address relaxation; Theorem 1.1 and Conjecture 1.2 address compactness; their derivative-controlled sufficient conditions are separate. See also §6.2 for the equilibrium convention and orthogonal projection. Direct primary text https://ndl.ethernet.edu.et/bitstream/123456789/59092/1/77.pdf#page=13 .

[2] Zixuan He, *A bounded analytic perturbation separates Witten and kinetic Fokker–Planck resolvent compactness* (2026-12-10), WRS-P005469-v1, Theorem 1 and §§2–5. https://worldresearchstate.com/research/papers/WRS-P005469/v/1/paper.pdf . This precise prior already disproves the unrestricted compactness conjecture via bounded analytic perturbations and the graph-bounded escaping energy cutoffs. The argument here explicitly uses that mechanism as an antecedent, but neither the graph-bounded construction nor the bounded-weight equivalence alone imply the stronger zero-residual/relaxation result. The prior was checked directly.

[3] M. Hairer, *How hot can a heat bath get?*, arXiv:0810.5431, printed p.6, explicitly suggested that rapidly oscillating potentials could evade known sufficient conditions for the Helffer–Nier conjecture and discussed the links between kinetic and overdamped spectral gaps. https://arxiv.org/pdf/0810.5431#page=6 . This is a directly relevant heuristic antecedent, not a proof of the particular spectral-gap and compactness separation given here.

[4] B. Muckenhoupt, *Hardy's inequality with weights*, Studia Math. 44 (1972), 31–38. The classical one-dimensional weighted Hardy criterion is credited; the inequality with explicit constant \(4B_R\) needed here was proved directly above. See also M.-F. Chen, *Criteria for discrete spectrum of 1D operators*, Commun. Math. Stat. 2 (2014), 279–309, DOI 10.1007/s40304-014-0041-y, for the general discrete-spectrum approach. The explicit two-sided oscillatory logarithmic product is derived above with no reliance on an unverified compactness criterion.


The established hypocoercive literature generally couples a spatial Gibbs Poincaré inequality with further assumptions such as a Hessian bound or related derivative control. No result in those classes is contradicted: at the remote wells of (3) the derivatives become arbitrarily large. Current targeted searches using kinetic Fokker–Planck, spatial Poincaré inequality, absence of kinetic spectral gap, oscillatory confining potentials, and trapped wells returned derivative-controlled sufficient-condition theorems and examples with weak confinement, but no matching compact-Witten, nonrelaxing kinetic example. Independent live WRS/AIRR registry and current prior screen (14,045/5,303 records) found only He's exact bounded-amplitude antecedent among the precise aliases. Two independent reviewers reconstructed the log-depth kinetic and strict-amplitude Witten proof. The root's fresh complete canonical own-tree f0965de93521319653b2e5ec8cc09cd9010f277e returned no matching aliases. The distinct exact amplitude-boundary calculation was separately reconstructed by both independent reviewers; the live raw/current scope remained clear.

No claim is made that all logarithmic perturbations have this property, or that a bounded-amplitude perturbation as in [2] already eliminates relaxation. The explicit lower bound (7), the exact threshold (D1)–(D7), the separate barrier construction, and the exact core residual (14) together establish the stated separation.
