# Delayed inverse heat-source uniqueness fails even for a positive active temporal factor

Blake Stone — 1 January 2027

## 1. The explicit open question and its answer

Kian, Liu, and Yamamoto [1, Theorem 2.2] study the inverse source problem for an evolution equation with a separated source $\mu(t)h(x)$, zero initial and Dirichlet or Neumann boundary conditions, and a known time factor $\mu$. Their Theorem 2.2 gives an affirmative uniqueness implication from observations on a local interior open set when the constant time-fractional order is not one, under the stated hypotheses. At order one, the usual heat equation, their result requires observing from time zero. In the paragraph after Corollary 2.3 they explicitly leave unresolved whether implication (2.3) remains true for the heat equation if the observation starts at a strictly positive time. The question is present in arXiv:2105.11987v1, whose displayed manuscript gives a last-update date of August 24, 2026.

We give a full negative answer with smooth coefficients, a smooth connected ball in every dimension $d\ge2$, a nonzero smooth compactly supported source $h$ vanishing on the observation region, and a known smooth compactly supported time factor $\mu$ that is **nonnegative and strictly positive throughout the delayed observation interval**. In fact $\mu$ can be exactly an exponential on that interval. The temperature is identically zero on the whole observation region throughout that interval, hence the claimed spatial-source uniqueness fails even while the source remains active. The source time factor already becomes nonzero before the prescribed early nonvanishing horizon of [1].

The counterexample also yields two distinct nonzero **nonnegative smooth spatial source profiles** with the same known nonnegative temporal factor and identical local temperatures throughout the delayed interval, by adding an identical dominating nonnegative smooth source to the zero and null-source examples. Thus positivity of both candidate physical sources does not restore uniqueness in this observation setting.

There is a related, simpler counterexample when the source has stopped before the observation interval: a smooth sign-changing temporal pulse can erase the entire heat state in finite time for arbitrary spatial sources in the radial sector. We give an exact spectral criterion for the full post-cessation local record and a finite-sign-change uniqueness result. The reciprocal spectral sum and exponential moment mechanism are directly anticipated by Cheng, Lu, and Yamamoto [2, Proposition 2 and Theorem 4], which we credit explicitly. Our primary new target is the specified remaining delayed interior question in [1], especially the active, nonnegative-time-factor example not covered by [2]'s post-cessation results.

No counterexample is claimed for the fractional-order statements in [1], for observing from time zero, or for all known positive time factors. The model is deterministic heat conduction, with no experimental instrumentation claim.

## 2. Exact source hypotheses and statement

Fix any dimension $d\ge2$, any $0<T_1<T$, and any $T_0\in(0,T]$. We construct $\Omega$ a Euclidean ball, $O$ its central subball of half the radius, and use the coefficient choices
\[
 \rho=1,\qquad \mathbf a=I,\qquad \mathbf b=0,\qquad c=1,
 \qquad B=-\Delta_D+1 .
 \tag{1}
\]
These satisfy exactly the classical-order Dirichlet model of [1, Eq. (1.1)] and its coefficient positivity condition (one may use $\kappa=1$). We construct
\[
 \mu\in C_c^\infty((0,\infty)),\quad \mu\ge0,\quad
 \mu\not\equiv0\ \text{in }(0,T_0),\qquad
 0\ne h\in C_c^\infty(\Omega),\quad h|_O=0,
 \tag{2}
\]
such that the unique zero-initial-data solution
\[
 \partial_tu+Bu=\mu(t)h,\qquad u(0)=0,\qquad u|_{\partial\Omega}=0
 \tag{3}
\]
satisfies
\[
 u(t,x)=0\quad(t\in(T_1,T),\ x\in O),\qquad
 \mu(t)=e^{-\gamma t}>0\quad(t\in[T_1,T])
 \tag{4}
\]
for a fixed $\gamma>0$ below the bottom of the spectrum, which will be chosen as $1/2$. There is no restriction on how short the specified positive delay $T_1$ is: the ball may be chosen small enough. A fixed ball also works for all sufficiently large delays, and the sign-changing post-cessation variant below works for arbitrarily short delays even on a fixed ball.

The solution of (3) is the classical mild solution. Its Laplace transform for sufficiently positive real parameter solves exactly [1, Eq. (2.1)] with $\alpha=1$ and the stated coefficients, so it also satisfies their weak solution definition. Smooth compactly supported data yield more than the regularity needed there.

## 3. A constructive temporal moment annihilator

We first establish a simple convolution construction. Let $(\lambda_n)_{n\ge1}$ be a strictly increasing sequence of positive numbers with
\[
 \lambda_n>\gamma>0,\qquad \sum_{n\ge1}\frac{\log(n+1)}{\lambda_n-\gamma}<\infty .
 \tag{5}
\]
Choose a fixed large integer $K$ such that
\[
 \prod_{n\ge1}(1+(n+1)^{-K})-1<1 .
 \tag{6}
\]
For example $K=4$ suffices: $\sum_{n\ge1}(n+1)^{-4}\le 2^{-4}+\int_2^\infty x^{-4}dx<0.11$, and use $\log(1+r)\le r$. Put
\[
 \ell_n=\frac{K\log(n+1)}{\lambda_n-\gamma},\quad
 q_n=e^{-\lambda_n\ell_n},\quad
 r_n=q_n e^{\gamma\ell_n}=(n+1)^{-K},\quad
 S=\sum_n\ell_n .
 \tag{7}
\]
The number $S$ is finite. We form the signed compactly supported measure
\[
 \nu=\mathop{*}_{n=1}^\infty(\delta_0-q_n\delta_{\ell_n}) .
 \tag{8}
\]
This is a genuine total variation limit, not just a formal product. Indeed, for the finite convolutions $\nu_N$,
\[
 \|\nu_N\|_{\rm TV}\le\prod_{n\le N}(1+q_n)\le C,\quad
 \|\nu_{N+1}-\nu_N\|_{\rm TV}\le C q_{N+1}.
\]
Since $\sum q_n\le\sum r_n<\infty$, the Cauchy limit exists in the Banach space of finite signed measures. Each finite support is contained in $[0,S]$, so the limit is too. Its total mass is $\prod_n(1-q_n)>0$, using convergence of the logarithmic product and $0<q_n<1$.

Write $\mathscr L\eta(z)=\int e^{zt}\,d\eta(t)$ for the exponential moment of a finite compactly supported measure (and the corresponding integral for a function). On compact support this transform commutes with the TV limit and with convolution. For every $n$ the $n$th factor in (8) vanishes exactly at $z=\lambda_n$, hence
\[
 \mathscr L\nu(\lambda_n)=0,\quad
 \mathscr L\nu(\gamma)=\prod_n(1-r_n)>0.
 \tag{9}
\]
Likewise the weighted signed measure $d\widetilde\nu(t)=e^{\gamma t}d\nu(t)$ is the TV limit of the convolutions with $r_n$ instead of $q_n$, because multiplication by the bounded fixed weight on $[0,S]$ is continuous in TV. Expanding the finite convolution products and discarding the identity term gives
\[
 \|\widetilde\nu-\delta_0\|_{\rm TV}\le\prod_n(1+r_n)-1=:D<1.
 \tag{10}
\]
This estimate captures a key distinction between exact moment cancellation and the sign of its integrated switch-on profile.

Choose a nonzero nonnegative smooth bump $\beta\in C_c^\infty((b_0,b_1))$ with $0<b_0<b_1$, and let
\[
 \xi=\beta*\nu,\quad
 C_\gamma=\mathscr L\xi(\gamma)>0,\quad
 \eta(t)=\frac{1}{C_\gamma}\int_{-\infty}^t e^{\gamma r}\xi(r)\,dr .
 \tag{11}
\]
The pulse $\xi$ is real, smooth, and compactly supported in $[b_0,b_1+S]$. Differentiating the convolution is justified by the finite measure and bounded smooth derivatives of $\beta$. Its transform is the product of the two transforms, so
\[
 \mathscr L\xi(\lambda_n)=0\quad(\text{all }n).
 \tag{12}
\]
Its weighted total mass $C_\gamma$ is strictly positive by (9) and the positive bump. Consequently $\eta=0$ on $(-\infty,b_0]$ and $\eta=1$ on $[b_1+S,\infty)$, with smooth matching at the endpoints.

Crucially, $\eta$ is nonnegative throughout, although the derivative pulse must in general change sign. Let $\widetilde\beta(t)=e^{\gamma t}\beta(t)\ge0$ and
\[
 F_0(t)=\int_{-\infty}^t\widetilde\beta(s)\,ds .
\]
By convolution and Fubini, the numerator in (11) is
\[
 F_0(t)+\int_{[0,S]} F_0(t-r)\,d(\widetilde\nu-\delta_0)(r).
\]
The nonnegative function $F_0$ is nondecreasing, and all shifts $r$ are nonnegative. Thus this expression is at least $(1-D)F_0(t)\ge0$ by (10). This proves the positive switch-on assertion. Notice that no assumption is made that $\eta$ is monotone; only its nonnegativity and final value are needed.

## 4. Smooth ball counterexample with an active positive time factor

Let $\Omega=B_R(0)\subset\mathbb R^d$ and take $O=B_{R/2}(0)$. The invariant radial sector of $B=-\Delta_D+1$ has eigenvalues
\[
 \lambda_n=1+j_{d/2-1,n}^2/R^2,\qquad n=1,2,\ldots ,
 \tag{13}
\]
where $j_{\nu,n}$ are the positive zeros of the Bessel function $J_\nu$. They are strictly increasing and $j_{\nu,n}\sim\pi n$ for fixed $\nu$ (the standard radial Sturm–Liouville spectrum, [3]). Equivalently, this follows by separation of variables and the regular-at-zero radial Bessel solution. In particular condition (5) holds with $\gamma=1/2$, and the total support length in (7) satisfies
\[
 S\le K R^2\sum_{n\ge1}\frac{\log(n+1)}{j_{d/2-1,n}^2}.
 \tag{14}
\]
Thus for any prescribed positive $\min(T_0,T_1)$ we can choose $R>0$ sufficiently small that $S<\min(T_0,T_1)/4$. Choose $0<b_0<b_1<\min(T_0,T_1)/4$ for (11). Let $\eta$ be the resulting smooth nonnegative switch-on, which reaches one strictly before both $T_0,T_1$.

Choose a real nonzero, radial, nonnegative $\phi\in C_c^\infty(\Omega\setminus\overline O)$, for example a smooth bump in radii between $3R/4$ and $7R/8$. Define
\[
 h=(B-\gamma)\phi,\qquad
 \mu_*(t)=e^{-\gamma t}\eta(t).
 \tag{15}
\]
The source $h$ is radial, smooth, compactly supported in the same blind annulus, and nonzero since $B-\gamma$ is strictly positive on $L^2(\Omega)$. Choose a fixed smooth nonnegative cutoff $\zeta$ with $\zeta=1$ for $0\le t\le T$ and $\zeta=0$ for $t\ge T+1$, and put
\[
 \mu(t)=\zeta(t)\mu_*(t)\quad(t\ge0).
\]
It extends by zero at negative time because $\eta$ vanishes in an initial interval. It has all properties (2), equals $e^{-\gamma t}$ on the delayed observation interval, and remains nonnegative throughout. The cutoff after $T$ does not affect the solution before or at $T$.

On $[0,T]$ we have $\mu'_*+\gamma\mu_*=\xi/C_\gamma$. From the product rule,
\[
 (\partial_t+B)(\mu_*(t)\phi)
   =\mu_*(t)(B-\gamma)\phi+\frac{\xi(t)}{C_\gamma}\phi .
\]
Both $\mu_*(t)\phi$ and the true solution have zero initial values and Dirichlet data. Duhamel, or uniqueness, gives
\[
 u(t)=\mu_*(t)\phi-\frac1{C_\gamma}\int_0^t e^{-(t-r)B}\xi(r)\phi\,dr
 \qquad(0\le t\le T).
 \tag{16}
\]
For every $t\ge b_1+S$ the integral in (16) is identically zero in $L^2(\Omega)$. To verify this, project onto each radial eigenspace (13). Its coefficient is the coefficient of $\phi$ times
\[
 e^{-\lambda_n t}\int_0^t e^{\lambda_n r}\xi(r)\,dr
 =e^{-\lambda_n t}\mathscr L\xi(\lambda_n)=0
\]
by support and (12). All nonradial projections are already zero by radial symmetry. The Bochner integral is well-defined by the contraction semigroup and integrable scalar pulse; projection commutes with it. By completeness of the radial eigenbasis the integral vanishes exactly. This is finite-time extinction of the preparation correction, rather than approximate damping.

As $\eta=1$ after the pulse, we have the exact state
\[
 u(t)=e^{-\gamma t}\phi\quad(b_1+S\le t\le T).
 \tag{17}
\]
It is nonzero away from $O$, identically zero within $O$, and is driven throughout by the strictly positive active known factor $\mu(t)=e^{-\gamma t}$. This proves (4) and refutes the stated delayed uniqueness implication in [1] for $\alpha=1$. The construction explicitly satisfies the early temporal nonvanishing condition with the given $T_0$ because $\mu>0$ after $b_1+S<T_0$.

The null source $h$ in this construction is signed; it cannot be nonnegative, because a positive time factor acting on a nonzero nonnegative source yields a strictly positive heat solution in $O$ whenever any forcing has occurred. But this does not restore uniqueness between nonnegative source candidates. Choose a nonnegative spatial $\chi\in C_c^\infty$ in the same blind annulus with $\chi\ge|h|$ on its support, possible by taking a large bump equal to a positive constant on $\operatorname{supp}h$. The two distinct profiles $\chi+h$ and $\chi$ are smooth nonnegative and both can be chosen nonzero. Their solution difference is exactly (16); hence they are observationally indistinguishable on $O\times(T_1,T)$ even with the known common nonnegative $\mu$, and even though the difference source vanishes locally as required in [1]. No positivity constraint on the **difference** of the two profiles is assumed in inverse uniqueness.

## 5. Exact post-cessation spectral obstruction and repair

The preceding active-source construction is stronger than and different from the stopped-source setting in the direct prior [2]. For completeness we describe precisely that setting, with an explicit named-question counterexample also there.

On any bounded connected $C^2$ domain and $B=-a\Delta_D+cI$ with constants $a>0,c\ge0$, let $\mu\in L^1$ supported in $[0,\sigma]$ with $\sigma<T_1<T$, and $h\in L^2$. For each distinct eigenvalue $\lambda$ let $P_\lambda$ be its full eigenspace projection and set
\[
 m_\lambda=\int_0^\sigma e^{\lambda r}\mu(r)\,dr .
 \tag{18}
\]
Then
\[
 u(t)|_O=0\quad\hbox{for }t\in(T_1,T)
 \quad\Longleftrightarrow\quad m_\lambda P_\lambda h=0
 \ \hbox{for every }\lambda .
 \tag{19}
\]
Indeed $u(t)=e^{-B(t-\sigma)}u(\sigma)$ after cessation. At any time greater than $\sigma$ it is spatially analytic in the interior: the constant-coefficient heat expansion admits a harmonic extension by replacing each eigenfunction by its product with $\cosh(\sqrt{(\lambda-c)/a}\,z)$, converging for every bounded extension coordinate because of positive heat time. Thus vanishing on open $O$ implies global vanishing, and the semigroup is injective. The eigenvalue projection of $u(\sigma)$ is $e^{-\lambda\sigma}m_\lambda P_\lambda h$. This proves (19). The same conclusion already follows from a single exact local profile at any time strictly after cessation.

In particular the full local-record nullspace on the additional hypothesis $h|_O=0$ in [1] is precisely
\[
 \left(\bigoplus_{\lambda:\,m_\lambda=0}\operatorname{Ran}P_\lambda\right)
 \cap\{h:h|_O=0\},
 \tag{20}
\]
where the direct sum means the closed orthogonal Hilbert sum. Formula (19), and the reciprocal moment mechanism behind it, are elementary spectral facts closely related to [2, Proposition 2 and Theorem 4]. Formula (20) states their exact intersection with the additional blind-source condition in [1].

**Constructive stopped-source counterexample for every fixed ball and every positive delay.** Use the fixed radial eigenvalues (13). Instead of (7), take the tail lengths $\ell_n=2\log(n+1)/\lambda_n$ for $n>N$, and choose $N$ large so their total length is less than any specified positive fraction of $\min(T_0,T_1)$. Choose the finitely many initial positive $\ell_n$ so small that their sum is also less than this fraction. Set $q_n=e^{-\lambda_n\ell_n}$ for all $n$. The tail has summable $q_n=(n+1)^{-2}$, and the finitely many other factors satisfy $0<q_n<1$. Thus the same TV convergence proof for (8) produces a compactly supported finite signed measure of positive total mass, annihilating every radial eigenvalue exactly. Convolve with a smooth nonnegative nonzero temporal bump and translate inside $(0,\min(T_0,T_1))$ with room for the support length. This gives a nonzero real smooth compactly supported time factor $\mu$ with all the given radial moments zero. It necessarily changes sign because a nonzero one-sign function has no zero positive real exponential moment. By (19) every radial source $h$ gives identically zero entire heat state after the pulse, including a nonzero smooth **nonnegative spatial bump** in the blind annulus. This provides another negative answer to the named question after source cessation. It uses the moment obstruction already directly established in [2] but imposes the exact smooth-ball and blind spatial source hypotheses of [1].

**Finite-sign-change restoration after cessation.** If a nonzero $\mu$ has at most $k<\infty$ sign changes on $[0,\sigma]$ (in the sense of alternating one-sign pieces separated by at most $k$ ordered cut points), then its exponential moment function has at most $k$ distinct real zeros. For suppose it vanishes at $k+1$ distinct real exponents. Their exponentials form a Chebyshev system, counting zeros with multiplicity, by dividing by one exponential, differentiating and applying Rolle inductively. Choose a nonzero combination vanishing at all actual sign-change cut points, using a subset of one more exponent than their number. The zero-counting property ensures that these are its only zeros and that they are simple. Multiplying by an overall sign if necessary gives a combination whose sign agrees with $\mu$ on every nonzero sign piece. Its integral against $\mu$ is then strictly positive, contradicting the given zero moments. This argument includes the case of no sign changes. Null regions of $\mu$ do not matter: choose a separator in each actual sign-transition region; on positive measure where $\mu$ is nonzero the combination does not vanish except at finitely many points.

It follows that (20) is contained in a finite-dimensional sum of eigenspaces, whose elements are interior analytic. A nonzero such element cannot vanish on open $O$; thus the implication is true after cessation for any finite-sign-change $\mu$ (including one-sign pulses) under $h|_O=0$, even if a few resonant moments vanish. Without the blind-source condition a canceled eigenspace can still cause nonuniqueness. The affirmative one-sign result without that condition is already directly contained in [2, Theorem 4]. This restoration is confined to post-cessation observations: Section 4 shows a nonnegative temporal factor can fail while active.

For reference, the classical Müntz theorem on an interval away from the origin also gives the exact general temporal-moment criterion. For a fixed nonzero spatial $h$, let $\mathcal A_h=\{\lambda:P_\lambda h\ne0\}$ be its distinct active eigenvalues. There exists a nonzero smooth temporal pulse supported in any given nonempty open pre-observation time interval, annihilating all active eigenvalues, if and only if
\[
 \sum_{\lambda\in\mathcal A_h}\frac1\lambda<\infty .
 \tag{21}
\]
For sufficiency, apply the full Müntz density theorem (classical Clarkson–Erdős–Schwartz away from zero, [4]) on a sufficiently small closed time subinterval after the change of variables $x=e^t$. Nondensity of the exponential span gives a nonzero finite real signed measure annihilator by Hahn–Banach and Riesz representation. Convolving with a nonzero smooth compactly supported bump, supported in a sufficiently short interval, preserves all moments and nonzero-ness: both transforms are entire and nonzero, so their product cannot be identically zero. Translation positions the resulting smooth pulse in the desired interval, preserving zeros. Necessity is the divergent-series density implication of the same theorem; a nonzero $L^1$ pulse cannot annihilate a uniformly dense family of continuous functions. For a finite active spectrum, the span is finite dimensional and the same elementary Hahn–Banach argument applies. The reciprocal spectral criterion itself is the direct preceding result of [2, Eq. (1.22)], and is not claimed newly discovered here. It is included to delineate exactly when the post-cessation obstruction exists.

## 6. References, source gate and limits

[1] Yavar Kian, Yikan Liu, Masahiro Yamamoto, *Uniqueness of inverse source problems for general evolution equations*, arXiv:2105.11987v1, https://arxiv.org/html/2105.11987v1 . Actual model Eq. (1.1), hypotheses (1.2)–(1.3), weak solution Definition 2.1, Theorem 2.2 and its implication (2.3); final paragraph after Corollary 2.3 explicitly asks whether the classical heat implication survives a positive observation start time. Theorem 2.2 with observation from zero and the fractional-order results are not challenged.

[2] Jin Cheng, Shuai Lu, Masahiro Yamamoto, *Determination of source terms in diffusion and wave equations by observations after incidents: uniqueness and stability*, arXiv:2107.08157v1, https://arxiv.org/html/2107.08157v1 , CSIAM Transactions on Applied Mathematics 4 (2023). Actual Theorem 2 and Proposition 2, especially Eq. (1.22), already identify the reciprocal active spectral sum for temporal inverse uniqueness after cessation, and Theorem 4 Eqs. (1.29)–(1.30) uses nonzero exponential moments and the positive-pulse case for spatial inverse uniqueness after cessation. These exact antecedents are credited. They do not require the source to remain active during the observation; Section 4 here gives the stronger counterexample in that regime. Their stated theorem assumptions and positive findings are not contradicted.

[3] Standard separation-of-variables radial spectrum and the Bessel zero asymptotics, NIST Digital Library of Mathematical Functions, §10.21(vi), https://dlmf.nist.gov/10.21 . The invariant radial sector and Bessel asymptotic are classical and not claimed new.

[4] J. A. Clarkson and P. Erdős, *Approximation by polynomials*, Duke Mathematical Journal 10 (1943), 5–11, author copy https://www.renyi.hu/~p_erdos/1943-02.pdf ; T. Erdélyi, *The full Clarkson–Erdős–Schwartz theorem on the closure of non-dense Müntz spaces*, Studia Mathematica 155 (2003), 145–152, DOI 10.4064/sm155-2-4, https://www.impan.pl/en/publishing-house/journals-and-series/studia-mathematica/all/155/2/90299/the-8220-full-clarkson-8211-erdos-8211-schwartz-theorem-8221-on-the-closure-of-non-dense-muntz-spaces . The full Müntz density criterion on positive intervals is used in (21), not needed for the constructive active-source counterexample.

Targeted current/historical searches of the exact Kian–Liu–Yamamoto delayed heat question and the moment obstruction returned [1], [2], and separate known positivity, analytic-continuation, or fractional-order inverse results. The earlier reciprocal-sum theorem is explicitly credited. The exact new target is the remaining named implication, especially the constructive smooth **nonnegative active** temporal factor, local blind source and fixed smooth ball coefficient model. The raw recent registries showed no exact source/semantic match for the active delayed counterexample. No claim of first general inverse-source nonuniqueness, first spectral moment criterion, or first construction of signed measures annihilating exponentials is made.