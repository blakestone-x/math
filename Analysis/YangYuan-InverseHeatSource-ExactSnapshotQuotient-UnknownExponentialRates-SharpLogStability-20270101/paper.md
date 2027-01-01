# Exactly what local heat snapshots identify: finite exponential source quotients and sharp logarithmic stability

Blake Stone — 1 January 2027

## 1. Statement and scope

Let $\Omega$ be a bounded connected $C^2$ domain in $\mathbb R^d$, let $O\subset\Omega$ be nonempty open, and let $B=-a\Delta_D$ be the positive Dirichlet operator, $a>0$. All norms without a subscript are $L^2(\Omega)$ norms. Subtract the known homogeneous initial-data evolution. The remaining solution is
\[
 w(t)=\int_0^t e^{-(t-r)B}\sum_{j=1}^m e^{-\gamma_j r}f_j\,dr,\qquad
 f_j\in L^2(\Omega),\quad \gamma_j>0,
\]
where the rates are pairwise distinct. Observations are the exact functions $w(t)|_O$ at specified strictly positive times, not a finite set of spatial point readings.

Yang and Yuan [1, Theorems 1.1–1.2, Proposition 3.1] study $m=1$, known $\gamma$, proving uniqueness from two local snapshots, nonuniqueness from one snapshot when there is an open blind region, and logarithmic conditional stability with powers one for the source and two for the solution under a one-power Dirichlet prior. Cheng and Liu [2] are the earlier two-local-snapshot antecedent; [1] removes their nonresonance restriction and extends the domain/class. We establish:

* **Complete observation quotient:** for any $m$ known distinct rates, any $m+1$ positive distinct local snapshots determine exactly the same equivalence class as the full continuous local record. The full-record nullspace is explicitly characterized, including all spectral resonances. With an open blind region, $m$ snapshots do not determine that quotient.
* **Unknown rates:** among sources with at most $m$ distinct unknown rates, $2m+1$ snapshots determine exactly the full-record observational equivalence class, and $2m$ are insufficient in the presence of an open blind region. Even one unknown rate cannot in general be identified from the entire local record: two different positive exponential rates can yield identical local temperatures with both spatial sources smooth, nonzero, and nonnegative. A subcritical rate condition restores uniqueness for one nonnegative source.
* **Sharp stability in the known single-rate model:** on any spectral prior $\|B^sf\|\le M$, $s>0$, the exact order of the conditional modulus is $M(\log(M/\delta))^{-s}$ for source recovery and $M(\log(M/\delta))^{-(s+1)}$ for recovery of the entire temperature trajectory on a bounded or infinite positive time horizon containing the measurements. Both lower bounds hold whenever there is an open blind region, even for any fixed number of additional positive measurement times and for a continuous local record bounded away from time zero. For $s=0$, the source has no uniform consistency modulus while the trajectory modulus has power one.

The unknown-rate conclusions concern identification of the source and its decay constant, not identification of material conductivity. No conclusion about finitely many spatial sensors or real engineering instrumentation is made.

## 2. Exact functional decomposition

Write $P_\gamma$ for the orthogonal projection onto the eigenspace of $B$ at $\gamma$, zero when $\gamma$ is not an eigenvalue. Define
\[
 g_j=P_{\gamma_j} f_j,\qquad
 \psi_j=(B-\gamma_j)^{-1}_{\perp}(I-P_{\gamma_j})f_j,\qquad H=\sum_j\psi_j,
 \tag{1}
\]
where the reduced inverse is zero on that eigenspace. Compact resolvent gives $\psi_j\in D(B)$ and the exact formula
\[
 w(t)=\sum_j e^{-\gamma_jt}\psi_j+\sum_j t e^{-\gamma_jt}g_j-e^{-Bt}H.
 \tag{2}
\]
Indeed, the scalar response is
\[
 M(t,\gamma;\lambda)=\int_0^t e^{-\lambda(t-r)}e^{-\gamma r}\,dr
 =\begin{cases}(e^{-\gamma t}-e^{-\lambda t})/(\lambda-\gamma),&
 \lambda\ne\gamma,\\t e^{-\gamma t},&\lambda=\gamma.\end{cases}
 \tag{3}
\]
Set $P_\Gamma=\sum_jP_{\gamma_j}$ and
\[
 H_0=(I-P_\Gamma)H,\qquad
 \Psi_j=\psi_j-P_{\gamma_j}H .
 \tag{4}
\]
These modified fields satisfy $H_0=\sum_j\Psi_j$ and $(B-\gamma_j)\Psi_j=(I-P_{\gamma_j})f_j$. Formula (2) can equally be written
\[
 w(t)=\sum_j e^{-\gamma_jt}\Psi_j+\sum_j t e^{-\gamma_jt}g_j-e^{-Bt}H_0 .
 \tag{5}
\]
The latter cancellation is important: a spectral resonance in another component can make $P_{\gamma_j}H$ nonzero, even though $P_{\gamma_j}\psi_j=0$. It cannot simply be discarded without moving it into $\Psi_j$.

The **exact full-record nullspace** is
\[
 g_j=0\ \hbox{for all }j,\qquad
 H_0=0,\qquad
 \Psi_j|_O=0\ \hbox{for all }j.
 \tag{6}
\]
Equivalently, it consists precisely of spatial tuples of the form
\[
 f_j=(B-\gamma_j)\phi_j,\qquad
 \phi_j\in D(B),\quad \phi_j|_O=0,\quad \sum_j\phi_j=0.
 \tag{7}
\]
The fields $\phi_j$ in (7) need not be orthogonal to the eigenspace at their own rates. Conversely (6) implies (7) with $\phi_j=\Psi_j$.

To verify sufficiency directly, insert (7) into Duhamel: $w(t)=\sum_j e^{-\gamma_jt}\phi_j$ because the initial sum cancels. It vanishes on $O$ for every $t\ge0$. Necessity will follow already from finitely many measurements. Thus the quotient may also be represented by the linear data
\[
 (H_0,(g_j)_{j=1}^m,(\Psi_j|_O)_{j=1}^m).
 \tag{8}
\]
This representation does not assert that the components of (8) can be chosen independently.

## 3. Any $m+1$ snapshots determine the quotient

We use the following elementary exponential Chebyshev property. For distinct real exponents $\eta_j$, a nonzero combination of $e^{\eta_jt}$ has at most $m-1$ distinct real zeros. More generally, if one exponent is repeated, with functions $e^{\eta t},t e^{\eta t}$, then the analogous bound with the total number of functions holds. To prove both statements, divide by the exponential of one exponent and differentiate, applying Rolle's theorem. This removes one basis function, reducing the multiplicity of a repeated exponent by one if that exponent was selected. The other polynomial-exponential terms are transformed by $p\mapsto p'+c p$ with $c\ne0$, preserving their degree and invertibility on their polynomial coefficient spaces. Induction proves both claims, including linear independence. If the derivative is identically zero, the divided combination is constant, with no zeros unless identically zero.

Take arbitrary $0<t_1<\cdots<t_{m+1}$. The $(m+1)\times m$ matrix $E_{\ell j}=e^{-\gamma_jt_\ell}$ has rank $m$ by this property. Choose a nonzero real vector $c$ orthogonal to its columns. Then
\[
 b(\lambda)=\sum_\ell c_\ell e^{-\lambda t_\ell}
\]
is nonzero for real $\lambda\notin\Gamma$, and $b'(\gamma_j)\ne0$ for every $j$, by the distinct and confluent Chebyshev properties respectively.

Assume $w(t_\ell)|_O=0$ for every $\ell$. Summing (5) against $c$ gives on $O$
\[
 0=-b(B)H_0-\sum_j b'(\gamma_j)g_j.
 \tag{9}
\]
Each summand is real analytic in the interior of $\Omega$: the finite eigenspace terms are analytic by the constant-coefficient elliptic equation, and $e^{-tB}$ maps $L^2$ to interior spatially analytic functions for $t>0$. Here one may prove the latter fact without a boundary analyticity assumption as follows. On every interior ball use the harmonic extension of the spectral series
\[
 V(x,z)=\sum_k e^{-t\lambda_k}h_k\cosh(\sqrt{\lambda_k/a}\,z)\varphi_k(x),
\]
which converges in $L^2(\Omega\times(-R,R))$ for each finite $R$ and is distributionally harmonic since $a\Delta_x\varphi_k=-\lambda_k\varphi_k$. Interior harmonic regularity makes $V$ analytic; its trace at $z=0$ is $e^{-tB}h$ by $L^2$ continuity and local regularity. Thus (9) extends from $O$ to connected $\Omega$ by real-analytic uniqueness. Orthogonal spectral projections now give $H_0=0$ and $g_j=0$: on each non-rate eigenspace $b(\lambda)\ne0$, while on each rate eigenspace the coefficient $b'(\gamma_j)$ is nonzero and $H_0$ has no component there.

Returning to (5), the rank of $E$ implies $\Psi_j|_O=0$ for every $j$. This proves (6), (7), and the complete quotient theorem. No nonresonance condition is imposed. Exactly the same proof works if more snapshots are given by choosing any $m+1$ of them.

## 4. Sharpness of the finite measurement count

Assume a nonempty open ball $U\Subset\Omega\setminus\overline O$ exists. For arbitrary distinct positive rates and $m$ distinct positive times $0<t_1<\cdots<t_m$, define the square matrix $M(\lambda)$ with entries (3). It is invertible for every real $\lambda>0$, at resonance as well.

Indeed, multiply row $\ell$ by $e^{\lambda t_\ell}$; the entries become $\int_0^{t_\ell}e^{(\lambda-\gamma_j)r}\,dr$. Now replace each row after the first by its difference with the preceding original row. With $t_0=0$ the determinant is the integral over the product $\prod_\ell(t_{\ell-1},t_\ell)$ of
\[
 \det[e^{(\lambda-\gamma_j)r_\ell}]_{\ell,j=1}^m .
 \tag{10}
\]
By the distinct-exponent Chebyshev property this determinant is nowhere zero on the strictly ordered region $r_1<\cdots<r_m$, and its sign is constant there by continuity and connectedness. Thus the integral is nonzero. In addition,
\[
 \lambda M(\lambda)\longrightarrow E^{(m)}=[e^{-\gamma_jt_\ell}]_{\ell,j}
 \quad(\lambda\to\infty),
\]
an invertible matrix. Continuity on compact $\lambda$ intervals, including resonance, proves
\[
 \|M(\lambda)^{-1}\|\le C(1+\lambda)\qquad(\lambda\ge\lambda_1(B)).
 \tag{11}
\]

Choose an eigenvalue $\lambda_*\notin\Gamma$. The full-record null condition $H_0=0$ on this eigenspace is the hyperplane with coefficient row
\[
 \ell_*=\big((\lambda_*-\gamma_1)^{-1},\ldots,
             (\lambda_*-\gamma_m)^{-1}\big).
\]
Since $\ell_*M(\lambda_*)^{-1}\ne0$, choose a coordinate $k$ where it is nonzero. Choose a real $\chi\in C_c^\infty(U)$ with nonzero projection at $\lambda_*$, possible by elliptic analytic uniqueness of any nonzero eigenfunction (and a test function supported where it has one sign). Prescribe the global snapshots $W_\ell=\mathbf1_{\ell=k}\chi$. Spectrally set
\[
 (f_{1,n},\ldots,f_{m,n})^{\mathsf T}
 =M(\lambda_n)^{-1}(W_{1,n},\ldots,W_{m,n})^{\mathsf T}.
 \tag{12}
\]
By (11) all these sources belong to $D(B^s)$ for every finite $s\ge0$, since a compactly supported smooth function belongs to every integer domain power. Their $m$ snapshots vanish on $O$ exactly, but their $H_0$ projection at $\lambda_*$ is nonzero. Thus they do not vanish on the entire local record. Scaling accommodates any homogeneous finite spectral prior. For fewer times extend to $m$ distinct times and use this counterexample. Consequently the exact minimum number of arbitrary positive snapshots for the full-record quotient is $m+1$.

For the unknown-rate class, subtract two admissible signals each with at most $m$ rates. Their union has at most $2m$ rates, so $2m+1$ snapshots imply equivalence for the whole local record by Section 3. To see sharpness, fix $2m$ distinct positive rates and $2m$ distinct positive times. Construct (12) with $2m$ in place of $m$, then split the resulting rates into two sets of $m$ each, putting the negatives of the second half's sources into the second model. Their difference is (12), so they have equal measured data but different full-record local signals. Zero coefficients are allowed because each class has *at most* $m$ rates. Thus the exact threshold for this quotient is $2m+1$; this does not mean that the original unknown parameters are identifiable.

## 5. Unknown rate: exact positive-source failure and a recovery regime

Suppose $U$ as above exists. Take any nonzero $\phi\in C_c^\infty(U)$ and two distinct rates $\gamma,\gamma'>0$. Then the signed spatial sources
\[
 f=(B-\gamma)\phi,\qquad f'=(B-\gamma')\phi
 \tag{13}
\]
are nonzero, since otherwise a compactly supported nonzero eigenfunction would violate analytic uniqueness. Their respective solutions are $(e^{-\gamma t}-e^{-Bt})\phi$ and $(e^{-\gamma't}-e^{-Bt})\phi$. On $O$ they coincide for all times $t\ge0$. Their common observation is not the zero signal: if $e^{-Bt}\phi|_O=0$ for any $t>0$, analytic uniqueness and spectral injectivity would imply $\phi=0$.

In fact, the example can have nonnegative sources and strictly positive common local temperature at every $t>0$. To see it, take a ball $B_R(x_0)\Subset U$ and the standard bump
\[
 b(x)=\begin{cases}\exp[-1/(1-|x-x_0|^2/R^2)],&|x-x_0|<R,\\
 0,&\text{otherwise}.\end{cases}
\]
It is smooth compactly supported and strictly positive inside this ball. Put $r=|x-x_0|/R$, $u=1-r^2$. Direct differentiation on the open ball gives
\[
 \frac{\Delta b}{b}=R^{-2}\left[-2d/u^2-8r^2/u^3+4r^2/u^4\right].
 \tag{14}
\]
The ratio tends to $+\infty$ as $r\uparrow1$, hence $C_b=\sup_{b>0} Bb/b<\infty$. Take any distinct rates $\gamma,\gamma'>\max(0,C_b)$. Then $f=(\gamma-B)b$ and $f'=(\gamma'-B)b$ are smooth nonnegative nonzero, and (13) with $\phi=-b$ shows their common local record is $e^{-Bt}b|_O>0$ at $t>0$ by positivity improvement of the connected Dirichlet heat kernel.

There is also an exact low-rate recovery condition. If the two models have distinct rates, equality of any three positive local snapshots implies the null representation (7) for their two-term difference. Thus there is $\phi\in D(B)$ vanishing on $O$ with $f=(B-\gamma)\phi$ and $f'=(B-\gamma')\phi$. If both sources are assumed nonnegative and nonzero, this is impossible whenever either rate is at most $\lambda_1(B)$. At equality the positive first eigenfunction $\varphi_1$ gives $\langle f,\varphi_1\rangle=0$, contradiction. For $\gamma<\lambda_1(B)$, the positive resolvent
\[
 (B-\gamma)^{-1}f=\int_0^\infty e^{\gamma t}e^{-Bt}f\,dt
\]
is strictly positive almost everywhere on $\Omega$, contradiction to vanishing on $O$. The argument for $\gamma'$ is identical. When both rates are equal, two snapshots already identify the single spatial source by Section 3. Consequently three arbitrary positive local snapshots suffice for joint source and rate uniqueness on the nonnegative nonzero class with rate restricted to $(0,\lambda_1(B)]$, and indeed against any other rate of a nonnegative spatial source. We do not claim two snapshots fail under this restricted positivity assumption.

A slightly stronger geometric observation specifies the transition for hidden smooth regions. Let $D$ be a nonempty smooth subdomain compactly contained in the blind interior. For every $\gamma>\lambda_1(B_D)$, positive spatial ambiguity is possible using any second distinct rate $\gamma'>\lambda_1(B_D)$. Let $z\ge0$ be the first Dirichlet eigenfunction of $-a\Delta$ on $D$, extended by zero to $\mathbb R^d$. Green's formula gives $Bz\le\lambda_1(B_D)z$ in the distributional sense, because its outward normal derivative on $\partial D$ is negative. Convolution with a nonnegative smooth compactly supported approximate identity preserves this inequality and produces a nonzero smooth nonnegative $b$ supported inside the blind interior for small convolution radius. Hence $(\gamma-B)b\ge0$ and the construction applies.

Conversely define $\lambda_{\rm blind}$ as the infimum of $\langle Bv,v\rangle/\|v\|^2$ over nonzero $v\in H_0^1(\Omega)$ vanishing almost everywhere on $O$, with form interpretation and infimum of the empty set $+\infty$. If a representation (13) has $f\ge0$ and $\gamma<\lambda_{\rm blind}$, testing the weak equation by the negative part $\phi^-$ gives
\[
 0\le \langle f,\phi^-\rangle
 =-\mathcal E(\phi^-,\phi^-)+\gamma\|\phi^-\|^2,
\]
so $\phi^-=0$. Then $B\phi=f+\gamma\phi\ge0$, and positivity improvement of $B^{-1}$ implies that a nonzero such $\phi$ is strictly positive almost everywhere, a contradiction. Thus even rates above the global first eigenvalue can be distinguished when one is strictly below the blind-region form threshold. This argument makes no equality claim at $\lambda_{\rm blind}$ for arbitrary irregular observation sets.

Known multiple rates also have genuine positive-source ambiguity: choose $\phi_1=\chi$, $\phi_2=-\chi$, remaining $\phi_j=0$, with $\chi\ne0$ smooth compactly supported in $U$. The difference tuple (7) is nonzero and all its components are smooth compactly supported. For each component add the same large nonnegative smooth bump to both members of the pair, chosen to dominate the absolute difference on its support. This makes both models componentwise nonnegative without changing the observation difference. Thus positivity does not restore separate identification for $m\ge2$ known rates.

## 6. Sharp logarithmic stability for a known single rate

Fix $\gamma>0$, the observation region $O$, and two positive times $t_1<t_2$. For $s\ge0$, let
\[
 \mathcal F_{M,s}=\{ f\in D(B^s):\|B^sf\|\le M\}.
\]
By linearity it suffices to treat a source difference $f$ satisfying this bound (the difference of two members with radius $M$ has radius $2M$). Write $\delta=\|w(t_1)\|_{L^2(O)}+\|w(t_2)\|_{L^2(O)}$. We prove, uniformly for $0<\delta<M/2$,
\[
 \|f\|\le C_s M(1+\log(M/\delta))^{-s},\quad
 \sup_{t\ge0}\|w(t)\|\le C_s M(1+\log(M/\delta))^{-(s+1)} .
 \tag{15}
\]

### Upper bound

The weighted two-time difference of [1, Eq. (4.1)] is
\[
 z=e^{\gamma t_2}w(t_2)-e^{\gamma t_1}w(t_1)
 =e^{-(B-\gamma)t_1}\int_0^{t_2-t_1}e^{-(B-\gamma)r}f\,dr
 =G(B)f .
 \tag{16}
\]
It has $\|z\|_O\le C\delta$. The continuous positive multiplier, including $\lambda=\gamma$, satisfies
\[
 c(1+\lambda)^{-1}e^{-t_1\lambda}\le G(\lambda)
 \le C(1+\lambda)^{-1}e^{-t_1\lambda}\quad(\lambda\ge\lambda_1(B)).
 \tag{17}
\]
This follows from the integral's elementary bounds as in [1, Lemma 2.2], with $a$ already absorbed into $B$. In particular, $\|f\|\le \lambda_1(B)^{-s}M$ and
\[
 \|(I-Q_L)z\|\le CM e^{-t_1 L},
\]
where $Q_L$ is the spectral projection below or at $L$. Use the Lebeau–Robbiano spectral inequality [1, Lemma 2.3] for $Q_L z$:
\[
 \|z\|\le C e^{C\sqrt L}\delta
    +CM(1+e^{C\sqrt L}) e^{-t_1L}.
 \tag{18}
\]
Here the local norm of $Q_L z$ is bounded by the observed local norm plus the global tail; projection is not assumed contractive on $O$. Choose $L=2t_1^{-1}\log(M/\delta)$. For $\delta/M$ sufficiently small, the $\sqrt L$ overhead is dominated by $\frac14\log(M/\delta)$, and (18) gives, for example, $\|z\|\le C M(\delta/M)^{1/2}$. For other ratios adjust constants.

Now choose $R=(4t_1)^{-1}\log(M/\delta)$, for the small-ratio case large enough that $R\ge\lambda_1(B)$. By (17),
\[
 \|Q_Rf\|\le C(1+R)e^{t_1R}\|z\|
 \le CM(1+R)(\delta/M)^{1/4}.
\]
The complementary component satisfies $\|(I-Q_R)f\|\le M R^{-s}$ by the spectral prior. This proves the first bound. For the second, the scalar response (3) satisfies $\sup_{t\ge0}M(t,\gamma;\lambda)\le1/\lambda$ directly from its Duhamel integral (use $e^{-\gamma r}\le1$). The low-frequency part remains exponentially small, while the high-frequency temperature part is bounded by $M R^{-s-1}$. This proves (15), with constants independent of the final observation horizon.

### Matching lower bounds at every sufficiently small noise scale

Assume an open blind ball $U$ exists. We construct real $\chi_L\in C_c^\infty(U)$ satisfying
\[
 \|\chi_L\|=1,\quad Q_L\chi_L=0,\qquad
 \|B^r\chi_L\|\le C_r L^r
 \quad\text{for each fixed }r\ge0.
 \tag{19}
\]
Indeed choose a closed cube inside $U$. Standard Dirichlet eigenvalue counting gives $\operatorname{rank}Q_L\le C_\Omega L^{d/2}$ for large $L$; alternatively enclose $\Omega$ in a cube and use domain monotonicity and its explicit eigenvalues. Pack pairwise disjoint balls of radius $h=\varepsilon L^{-1/2}$ into the inner cube, choosing the fixed $\varepsilon>0$ small enough that the count exceeds $\operatorname{rank}Q_L$. Use translates of one fixed real $L^2$-normalized smooth compact bump rescaled to radius $h$. They are orthonormal by disjoint support. Linear algebra gives a real unit combination orthogonal to $\operatorname{Ran}Q_L$. Every integer operator power is $(-a\Delta)^k$ on each bump, and their derivatives remain disjoint; thus $\|B^k\chi_L\|\le C_k h^{-2k}\le C'_k L^k$. Spectral Hölder interpolation between the integer powers gives (19) for all real $r\ge0$. No estimate on spatial derivatives of eigenfunctions is needed.

Let
\[
 f_L=\alpha_L(B-\gamma)\chi_L,\qquad
 \alpha_L=c_sM L^{-(s+1)}
 \tag{20}
\]
with sufficiently small positive fixed $c_s$. Equation (19) gives $\|B^sf_L\|\le M$ for all large $L$. The spectral orthogonality yields $\|(B-\gamma)\chi_L\|\ge L-\gamma$ and hence $\|f_L\|\ge c M L^{-s}$. Its exact trajectory is
\[
 w_L(t)=\alpha_L(e^{-\gamma t}-e^{-Bt})\chi_L .
 \tag{21}
\]
Since $\chi_L|_O=0$, for any fixed $t_*>0$,
\[
 \sup_{t\ge t_*}\|w_L(t)\|_O\le \alpha_L e^{-t_* L},
 \qquad
 \|w_L(t_*)\|\ge \alpha_L(e^{-\gamma t_*}-e^{-t_* L}).
 \tag{22}
\]
Choose $L=(2/t_*)\log(M/\delta)$, sufficiently large, with $t_*\le t_1$ (and equal to the earliest observation time for the finite-record version). Then data for any fixed finite number of times later than $t_*$ are bounded by $\delta$ for all sufficiently small ratios; likewise the supremum norm of an entire local record on $[t_*,\infty)$, and its $L^2(dt;L^2(O))$ norm because $\int_{t_*}^\infty e^{-2tL}\,dt=e^{-2t_*L}/(2L)$. Meanwhile the source and trajectory separations from zero are bounded below respectively by constant multiples of $M(\log(M/\delta))^{-s}$ and $M(\log(M/\delta))^{-s-1}$. This construction is at every sufficiently small $\delta$, not only on a sequence. It applies to signed sources, as appropriate for differences; the lower bound is not claimed within a positivity-restricted spectral ball.

The two-point deterministic minimax lower bound follows as usual by presenting the midpoint of the two exact data records, each within half their separation in the measurement norm. One of the estimation errors is at least half the separation in the target norm. Conversely, choosing any prior-admissible source whose exact data lie within the noise tolerance, when the feasible set is nonempty, and applying (15) to its difference from the truth gives the matching minimax upper order. No efficient solver is asserted. The source lower bound for $s=0$ is of constant order $M$, establishing nonuniform inversion even for the continuous local record bounded away from zero. The trajectory is still uniformly recoverable at logarithmic power one. Both (15) powers generalize [1, Theorem 1.2], and the matching lower bound demonstrates that collecting more positive-time snapshots cannot improve these logarithmic powers in the stated worst-case Sobolev model.

## 7. References and priority scope

[1] Ziying Yang and Ganghua Yuan, *Conditional logarithmic stability for an inverse heat source problem from two local measurements*, arXiv:2612.32065v1, 19 December 2026, https://arxiv.org/html/2612.32065v1 . Actual model Eq. (1.1), Theorems 1.1–1.2, Proposition 3.1, Lemmas 2.2–2.3, and weighted Eq. (4.1). Their concluding discussion concerns two known exponential-rate measurements. We do not claim their known single-rate uniqueness or the logarithmic upper rate for $s=1$ as new.

[2] Jin Cheng and Jijun Liu, *An inverse source problem for parabolic equations with local measurements*, Applied Mathematics Letters (2020), article PII S0893965920300069, https://www.sciencedirect.com/science/article/pii/S0893965920300069 . Earlier fixed-time local-measurement nonuniqueness and two-time uniqueness conditional on the stated continuation/nonresonance framework, as described in [1].

[3] A. M. Denisov, *Uniqueness and nonuniqueness of the solution to the problem of determining the source in the heat equation*, Computational Mathematics and Mathematical Physics 56 (2016), 1737–1742, DOI 10.1134/S0965542516100067, https://www.mathnet.ru/eng/zvmmf10477 . Direct full Russian original, pp. 1754–1758, Eqs. (1)–(6), (23)–(29), Theorems 1–3: on an unbounded planar strip the given data are the normal derivative on one boundary line for every positive time. Theorem 1 constructs an infinite-dimensional nullspace for two known exponential weights; Theorems 2–3 show vanishing of a homogeneous null tuple when its smooth compactly supported spatial components have disjoint supports. The paper thus already establishes nonuniqueness phenomena for multiple known exponential components. Its homogeneous disjoint-support condition is not the same as allowing two compared tuples to have unrelated supports. The present finite local interior snapshot quotient, sharp snapshot count, arbitrary bounded domains, exact spectral resonances (including unknown-rate comparisons), and sharp Sobolev moduli are distinct; no first general multi-exponential nonuniqueness claim is made.

[4] Yavar Kian, Yikan Liu, and Masahiro Yamamoto, *Uniqueness of inverse source problems for general evolution equations*, arXiv:2105.11987v1, https://arxiv.org/html/2105.11987v1 . See Problem 1.1 and Eq. (1.2) for partial interior time-interval data and compactly supported temporal forcing. Their simultaneous temporal and spatial identification results use additional conditions, and are not contradicted by the non-compact-in-time decaying-exponential examples here.

The underlying spectral inequalities, exponential Chebyshev systems, and standard Duhamel/elliptic/analytic properties are classical antecedents. The specific new target is the exact finite-record observational quotient, its sharp measurement count including unknown rates and resonances, the explicitly positive-source unknown-rate obstruction and low-rate recovery distinction, and matching logarithmic moduli for every spectral power. Literature search of recent and historical exact-title/semantic terms found [1], [2], PINN follow-on, and distinct jointly unknown temporal-profile inverse models; no exact quotient theorem was found. This is a scope statement rather than a universal novelty certificate.
