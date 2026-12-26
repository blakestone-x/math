# Real-mass randomly reinforced urns: exact joint limit distribution and boundary exponents

Independently internally audited mathematical manuscript, 26 December 2026. This proves the extension explicitly conjectured in Zhang, Hu, Cheung and Chan, "Asymptotic properties of multicolor randomly reinforced Pólya urns," Adv. Appl. Probab. 46 (2014), 585–602, DOI 10.1239/aap/1401369708, Remark 3.2 (p.590): their exact Theorem 3.1 for integer initial masses/reinforcements extends to arbitrary positive real initial masses and nonnegative real reinforcements under the same integrability assumption. It also quantifies lower tails of the independent limiting variables underlying all first-order urn limits. Standard continuous-state branching machinery and the published integer transform are prior; we supply a direct argument, do not claim their invention, and do not claim that the conjecture has never been answered elsewhere.

## 1. Model and main theorem

Fix finite K≥2, deterministic initial masses y_i>0 and nonnegative real reinforcement laws μ_i, with
\[
0<m_i=\int u\,\mu_i(du)<\infty,\qquad \int u\log_+u\,\mu_i(du)<\infty.
\]
At each draw, conditionally on the past, choose color i with probability Y_i/Σ_jY_j and increase that color mass by an independent sample of μ_i, leaving every other mass unchanged. Let Y_{n,i} be the masses after n draws, N_{n,i} the number of times color i was chosen. This captures exactly the homogeneous model in the source §2 with i.i.d. potential reinforcement vectors, independent of choice conditional on past. Even if within-vector coordinates are dependent, just one coordinate is used at a draw, so their marginal laws determine the transition law for the whole mass/count process. Initial masses and reinforcements need not be rational, commensurable, bounded or integer. No nonhomogeneous-reinforcement model is claimed.

For each i define
\[
\phi_i(v)=1-\int e^{-vu}\,\mu_i(du),\quad
B_i(v)=v \exp\left[\int_0^v\left(\frac{m_i}{\phi_i(w)}-\frac1w\right)dw\right],\quad
\kappa_i=B_i^{-1},
\tag{1}
\]
with B_i(0)=κ_i(0)=0. The integral is finite under the stated log moment, and B_i is a strictly increasing bijection of [0,∞) onto itself.

**Theorem 1.** There exist independent strictly positive, finite, absolutely continuous random variables W_i with Laplace transforms
\[
E e^{-sW_i}=\exp[-y_i\kappa_i(s)]\quad(s\ge0),\qquad EW_i=y_i.
\tag{2}
\]
Write M=max_i m_i and S=Σ_{j:m_j=M}W_j. The following limits hold jointly almost surely in a realization of the urn process:
\[
\frac{Y_{n,i}}{n^{m_i/M}}\longrightarrow W_i(M/S)^{m_i/M},\qquad
\frac{N_{n,i}}{n^{m_i/M}}\longrightarrow \frac{W_i}{m_i}(M/S)^{m_i/M}.
\tag{3}
\]
In particular for each i,j,
\[
\frac{Y_{n,i}^{1/m_i}}{Y_{n,j}^{1/m_j}}\to\frac{W_i^{1/m_i}}{W_j^{1/m_j}},\qquad
\frac{N_{n,i}^{1/m_i}}{N_{n,j}^{1/m_j}}\to
\frac{(W_i/m_i)^{1/m_i}}{(W_j/m_j)^{1/m_j}}.
\tag{4}
\]
The independent laws in (2) uniquely determine the full joint law of every one of these limits. The original urn need not already carry separate W_i variables: the construction below gives a realization with the same joint process law, hence determines the law of its almost-sure limits.

Formula (2) is exactly equation (3.1) of the source with the same definition f_i(u)=E[u^{U_i}], 0≤u≤1, without the original integer restriction; see §5 for exact algebra. Thus this verifies the whole real-valued extension in Remark 3.2, retaining the original finite positive mean and LlogL hypothesis.

## 2. Single-color continuous-state construction, including zero reinforcements

Suppress subscript i, write x=y_i>0, μ=μ_i, m=E U. Let U_j iid μ and E_j iid Exp(1), independent sequences. Put x_0=x, x_n=x+Σ_{j=1}^n U_j, with event times
\[
t_0=0,\qquad t_n=\sum_{j=1}^n E_j/x_{j-1}.
\]
Define Z_t=x_n on t_n≤t<t_{n+1}, and count all events including any zero mark. The event rate at mass z equals z, and each event increases the mass by an independent sample of U. This process is nonexplosive: the strong law gives x_n/n→m, thus x_{j-1}≤C j for all sufficiently large j almost surely; also Σ E_j/j=∞ almost surely, because Σ(E_j−1)/j converges almost surely by its summable variances. Consequently t_n→∞, while each finite t_n is finite. Event count tends to infinity as t→∞. The Markov property follows from exponential memorylessness.

The generator on bounded exponential test functions is
\[
\mathcal Af(z)=z\int[f(z+u)-f(z)]\mu(du),\quad
\mathcal A e^{-qz}=-z\phi(q)e^{-qz}
\]
where φ(q)=1−E e^{-qU}. This is the finite-jump, pure-birth special case of a continuous-state branching process, with branching mechanism −φ. No general CSBP theorem is needed for our analysis.

For q>0 let v_t(q) solve
\[
\partial_t v_t(q)=\phi(v_t(q)),\qquad v_0(q)=q.
\tag{5}
\]
The solution is global, strictly positive, increasing in t, since 0<φ(v)≤1 and φ is continuous and Lipschitz (Lipschitz constant m). For fixed T, F(t,z)=exp[−z v_{T-t}(q)] on 0≤t≤T satisfies ∂_tF+AF=0: time derivative zφ(v)e^{-zv} cancels the generator. Apply elementary jump-process Dynkin formula up to T∧t_n, or equivalently the compensated jump martingale identity. All terms are bounded or integrable at each stopped stage: v≥q, and z e^{-qz}, φ(v) are uniformly bounded, and jump expectation at rate z has bound z e^{-qz}. Let n→∞ using nonexplosion and bounded convergence. This gives the exact Laplace semigroup
\[
E_x e^{-qZ_t}=\exp[-xv_t(q)].
\tag{6}
\]
At q=0 both sides equal one by continuity. Since φ(v)/v→m as v↓0, q≤v_t(q)≤q e^{mt} and integrating φ(v)/v over time gives v_t(q)/q→e^{mt} as q↓0 for fixed t, uniformly by the upper bound (or standard ODE differentiability). Using the monotone limit of (1−e^{-qZ_t})/q, formula (6) yields E_x Z_t=x e^{mt}. The Markov property then makes e^{-mt}Z_t a nonnegative martingale with expectation x. By the nonnegative martingale convergence theorem for right-continuous paths, it converges almost surely to a finite nonnegative W_x. The transform below proves it has no zero mass and retains its mean; no hidden uniform-integrability assumption is needed.

## 3. Exact inverse transform at LlogL and positivity

Let φ(v)=1−E e^{-vU}. Since m>0, φ(v)>0 for v>0, φ(v)≤m v and φ(v)/(mv)→1 as v↓0 by dominated convergence. Thus A(v):=m/φ(v)−1/v is nonnegative. For sufficiently small v, φ(v)≥mv/2 gives
\[
0\le A(v)=\frac{mv-\phi(v)}{v\phi(v)}
\le \frac{2}{m v^2}E[vU-1+e^{-vU}].
\]
The integral on (0,δ) of the right side is finite: by Tonelli and the substitution t=vU (zero U contributes zero), it equals
\[
\frac2m E\left[U\int_0^{\delta U}\frac{t-1+e^{-t}}{t^2}\,dt\right].
\]
The integrand is bounded near zero (at most 1/2 by the Taylor remainder) and at most 1/t for t≥1, whence the inner integral is at most C[1+log_+U], for fixed δ. The hypothesized log moment completes the proof. In fact finiteness of the integral is equivalent to the log moment: using φ(v)≤mv gives the corresponding lower bound by (mv−φ(v))/(mv²), and for t≥2, (t−1+e^{-t})/t²≥1/(2t). We need only sufficiency here.

Consequently B(v)=v exp∫_0^v A(w)dw is well defined, B(v)/v→1 as v↓0, and B'(v)/B(v)=m/φ(v)>0 on v>0. It is continuous on [0,∞), at least v, and onto [0,∞). Its inverse κ satisfies κ(s)/s→1 as s↓0, κ(s)→∞ as s→∞. Applying the chain rule in (5),
\[
B(v_t(q))=e^{mt}B(q),\qquad v_t(q)=\kappa(e^{mt}B(q)).
\tag{7}
\]
For every fixed s>0 put q=s e^{-mt}. As t→∞, e^{mt}B(q)→s, so v_t(q)→κ(s). Formula (6) and the almost-sure convergence of e^{-mt}Z_t give by bounded convergence
\[
E_x e^{-s W_x}=e^{-x\kappa(s)}.
\tag{8}
\]
At s→∞ this tends to zero, proving P(W_x=0)=0. At s↓0, (1−E e^{-sW_x})/s→x, giving EW_x=x and thus also convergence of the original martingale in L1 (nonnegative convergence plus equal means).

The law of W_x is actually absolutely continuous. Set r=P(U>0)>0. Until the first positive mark, the mass is constant x, so all events form a rate-x Poisson process, independently marked by μ. Thinning gives first positive event time T exponentially distributed with rate xr, independent of its mark U^+∼μ conditioned on (0,∞). After T the fresh process starts at x+U^+, independently of T given that mark. Therefore
\[
W_x\stackrel d=e^{-mT}\, W_{x+U^+}^{*},
\tag{9}
\]
where conditional on U^+ the starred factor has the already-proved strictly positive law at starting mass x+U^+, and the pair (U^+, W_{x+U^+}^{*}) is independent of T. This uses the strong Markov property at the first positive jump, immediate from independent sequences and exponential memorylessness. The factor e^{-mT} has a continuous density on (0,1), and multiplication by any fixed positive value preserves absolute continuity. Conditioning proves the assertion. Explicitly, with a=xr/m, a density is
\[
f_{W_x}(w)=a w^{a-1}E[(W_{x+U^+}^{*})^{-a}\mathbf1_{\{W_{x+U^+}^{*}>w\}}],\quad w>0.
\tag{10}
\]
The expectation on the right is always finite for w>0 (the restricted power is at most w^{-a}); no global negative-moment assumption has been made. This formula gives exact absolute continuity including highly singular reinforcement laws.

## 4. Independent color superposition and deterministic number of draws

Make independent processes Z_i, with their full independent event marks and clocks, as in §2 for initial y_i and μ_i. Let τ_n be the n-th event of their superposition (counting zero marks); there are no simultaneous events almost surely, by the continuous exponential waiting distributions and independence, and only finitely many in any bounded time interval by nonexplosion and finite K. At every event, independently renewed active exponential clocks conditional on the masses have rates Z_i, so the next chosen color has probability Z_i/Σ Z_j. Conditional on that color its next mark is fresh with law μ_i and other colors do not change. This remains true if the mark is zero. Induction over all events proves that the joint mass/count process at τ_n has exactly the discrete homogeneous RRPU law, including the specified transition probabilities even when potential reinforcement vectors have within-draw dependence.

Write C_i(t) for the counting process of all events of color i. It diverges as t→∞, and the construction gives
\[
Z_i(t)=y_i+\sum_{\ell=1}^{C_i(t)}U_{i,\ell},\qquad
Z_i(t)/C_i(t)\to m_i
\]
almost surely by the ordinary strong law evaluated along the random diverging index (no optional-sampling manipulation). From §§2–3 we have independent positive W_i with e^{-m_i t}Z_i(t)→W_i, hence e^{-m_i t}C_i(t)→W_i/m_i. Thus if M=max m_i,
\[
e^{-Mt}\sum_i C_i(t)\longrightarrow S/M,\qquad
S=\sum_{i:m_i=M}W_i>0.
\]
At τ_n→∞ the total count is n exactly; therefore
\[
e^{M\tau_n}/n\longrightarrow M/S.
\]
Multiplying the corresponding color martingale limits gives (3). Dividing two positive limits after the powers of 1/m_i cancels the common clock factor, proving (4). These are simultaneous pathwise limits on the same superposition; in particular no independent substitution of marginal limiting ratios is made.

For the two-color unequal-mean case m_1>m_2, the random scale of the subdominant allocation in May–Flournoy is
\[
\eta=\frac{W_2}{m_2}\left(\frac{m_1}{W_1}\right)^{m_2/m_1}.
\]
Its law is fully determined by (1)–(2), or for any a>0 its distribution function is
\[
P(\eta\le a)= E\left[F_{W_2}\left(a m_2 (W_1/m_1)^{m_2/m_1}\right)\right].
\]
This is an exact univariate integral of independently specified laws, not merely a moment recurrence or simulation prescription. It also works when no elementary density exists. The law of the full vector of limits is the pushforward of the independent product of the laws (2) by the displayed map (3).

## 5. Exact matching to the source equation

For one color, let f(u)=E[u^U] for 0<u≤1, and g(s)=e^{-κ(s)}. This is the source's g, since (8) says E e^{-s W_x}=g(s)^x, well-defined for any positive real x. Its inverse is g^{-1}(u)=B(-log u). Direct differentiation gives
\[
\frac{d}{du}\log g^{-1}(u)=\frac{m}{u(f(u)-1)}.
\]
Also g^{-1}(u)/(1-u)→1 as u↑1 by B(v)∼v. Integrating the derivative of log[g^{-1}(u)/(1-u)] using this boundary condition yields exactly
\[
g^{-1}(u)=(1-u)\exp\left[\int_1^u\left\{\frac{m}{s(f(s)-1)}+\frac1{1-s}\right\}ds\right].
\]
The improper integral converges since the B formula and its derivative above give the antiderivative with finite boundary limit; equivalently substitute v=−log s and use §3. This is precisely source equation (3.1) for real U, not a different approximation.

For U=α with probability p and U=0 otherwise, with α>0 real and p∈(0,1], φ(v)=p(1−e^{-αv}), m=pα. Then B(v)=(e^{αv}−1)/α (it has the differential and initial normalization of (1)), and g(s)=(1+αs)^{-1/α}. Consequently W_x is Gamma(shape x/α, scale α), independent of p, recovering and extending the source example to all positive real α and x. Equal deterministic reinforcing amounts yield the usual Dirichlet limiting proportions via independent gamma variables; neither gamma nor Dirichlet special case is new.

## 6. Exact boundary and negative-moment laws for the mixing variables

Here we give an additional quantitative theorem for every μ allowed above, including arbitrarily small positive marks and heavy tails satisfying only LlogL. Let r=P(U>0), a=xr/m, and W_x as in §3. Define the positive function
\[
C(v)=B(v)e^{-mv/r}\quad(v>0).
\]
Because φ(v)↑r, its logarithmic derivative is m[φ(v)^{-1}−r^{-1}]≥0 and tends to zero. In particular
\[
\frac{\kappa(cs)-\kappa(s)}{\log c}\longrightarrow r/m
\quad(s\to\infty),\quad c>0,\ c\ne1,
\tag{11}
\]
as is seen by integrating B'/B=m/φ between κ(s) and κ(cs). Both endpoints tend to infinity, so the mean derivative converges to m/r. The corresponding transform ratio is
\[
\frac{E e^{-csW_x}}{E e^{-sW_x}}\longrightarrow c^{-a}.
\]
Equivalently the Laplace transform has regular variation at infinity with exponent −a, and the slowly varying factor is \(\ell(s)=s^a e^{-x\kappa(s)}=C(\kappa(s))^a\). This is nondecreasing for s>0, positive, and has a limit in (0,∞] as s→∞.

Karamata's classical Laplace–Stieltjes Tauberian theorem (apply at zero to the nondecreasing distribution function, with exponent a>0) now gives the exact boundary asymptotic
\[
\boxed{P(W_x\le w)\sim \frac{w^a\ell(1/w)}{\Gamma(1+a)}\quad(w\downarrow0),}
\tag{12}
\]
valid without assuming any gap in the support away from zero. In particular the logarithmic boundary exponent is a and, since \(\ell\) stays bounded below by a positive constant near infinity, no endpoint negative moment exists. More explicitly the Gamma-integral identity \(z^{-p}=\Gamma(p)^{-1}\int_0^\infty s^{p-1}e^{-sz}\,ds\) and Tonelli show
\[
E W_x^{-p}<\infty\quad\Longleftrightarrow\quad 0<p<a,
\tag{13}
\]
where the forward integrability for p<a follows from the standard power bounds for slowly varying functions (or directly (11) and exponential slope bounds), and divergence for p≥a from the positive lower bound on \(\ell\).

There is an exact criterion for a finite nonzero pure-power tail constant in (12). Write \(J(v)=E[e^{-vU}\mathbf1_{U>0}]=r-\phi(v)\). Since φ(v)→r>0, integrability at infinity of \(m[\phi(v)^{-1}-r^{-1}]=m J(v)/(r\phi(v))\) is equivalent to integrability of J. Tonelli gives
\[
\int_1^\infty J(v)\,dv=E[e^{-U}/U;\ U>0],
\]
which is finite exactly when \(E[1/U;\ U>0]<\infty\) (for U≤1 the exponential factor is bounded below by e^{-1}, and U>1 contributes a finite integral). Hence
\[
C_\infty=\lim_{v\to\infty}C(v)
=B(1)e^{-m/r}\exp\left[m\int_1^\infty(\phi(v)^{-1}-r^{-1})\,dv\right]
\]
is finite and strictly positive exactly under that inverse-reinforcement condition; otherwise the limit is +∞. Formula (12) then has constant \(C_\infty^a/\Gamma(1+a)\) multiplying w^a in the finite case, and \(P(W_x\le w)/w^a\to+\infty\) otherwise. For the real-α gamma example, r=p, C(v)→1/α, and the constant becomes α^{-x/α}/Γ(1+x/α), as expected. These are boundary statements for the individual independent mixing variables, not automatically every ratio of them without additional tail-moment hypotheses on denominators or numerators.

## 7. Literature, attribution and limitations

- Primary source: Li-Xin Zhang, Feifang Hu, Siu Hung Cheung, Wai Sum Chan, *Asymptotic properties of multicolor randomly reinforced Pólya urns*, Advances in Applied Probability 46 (2014), 585–602, DOI https://doi.org/10.1239/aap/1401369708. Direct publisher PDF https://www.cambridge.org/core/services/aop-cambridge-core/content/view/03FD54C94C5679E21F756EFC62154B68/S0001867800007229a.pdf/div-class-title-asymptotic-properties-of-multicolor-randomly-reinforced-polya-urns-div.pdf . §2 p587 defines real masses; Theorem 2.2 gives almost-sure first-order limits; Theorem 3.1 p590 identifies full law for integers; Remark 3.2 explicitly conjectures same result for all positive real initial masses and nonnegative real reinforcements. Our first-order convergence and independent law formula reduce exactly to the credited existing theorem for integers, and our proof answers their stated extension.
- C. May and N. Flournoy, *Asymptotics in response-adaptive designs generated by a two-color, randomly reinforced urn*, Ann. Statist. 37 (2009), arXiv:0904.0350. In §6 they identify the mixing law η of the unequal-reinforcement case as an open problem for power computations. The 2014 source's integer solution is prior; the present real-mass statement covers the original bounded-real case and general log-moment case, but does not prescribe a treatment design or give clinical advice.
- Aletti, May and Secchi (2007), *On the distribution of the limit proportion for a two-color, randomly reinforced urn with equal reinforcement distributions*, AAP39, 690–707; Aletti, May and Secchi (2012), *A functional equation whose unknown is P([0,1]) valued*, J. Theor. Probab.25, 1207–1232. Prior functional-equation characterization in equal-mean models, particular explicit distributions. L.-X. Zhang arXiv1104.3392, EJP19 (2014), prior Gaussian approximation and no-atom limit in both equal and unequal cases when moment assumptions hold. Janson (2006), deterministic triangular urn exact limits, and Athreya–Karlin (1968) branching embedding are prior, as is the general CSBP framework; D. R. Grey, *Asymptotic behaviour of continuous time, continuous state-space branching processes*, J. Appl. Probab. 11 (1974), develops the general supercritical CSBP limit laws/transform normalization. Our one-color semigroup and normalized transform are a direct special-case reconstruction of that classical machinery, not a new general branching-process theorem. The contribution is the explicit extension to the source's real-valued urn with an exact joint clock construction and self-contained proof, plus quantitative boundary consequences. Karamata's Tauberian theorem is standard.
- Yo-Jet Chen, *The limiting proportion in urn problems using branching processes and simulations*, National Chengchi University, 2026, https://ah.lib.nccu.edu.tw/item?item_id=184378 . The accessible official thesis abstract and table of contents identify a two-color, Markov branching treatment with binary offspring outcomes and empirical approximations. It acknowledges a Laplace transform and is credited as adjacent prior. Full thesis was not available in the inspected catalog, so we do not claim any precise distinction beyond the abstracted binary-offspring/two-color scope.

Conventional primary-source and prior searches (26 Dec 2026) for the exact DOI, source authors and Remark 3.2, fractional/real urn masses, random reinforcement limit law, and continuous-state branching embedding found the above sources and general branching-process results, not an explicit publication answering the whole exact real-urn conjecture with this construction. Repository exact queries DOI1401369708 and arXiv0904.0350 found zero entries. That screen is incomplete and the use of a classical CSBP to obtain this answer is straightforward once the real-mass embedding is recognized; no priority guarantee or claim of a new CSBP discovery is made. Independent internal mathematical audits passed; no external review or Lean formalization. All statements concern homogeneous independent-draw reinforcement with positive initial masses and finite positive means and LlogL; no claim for infinite-mean or sign-changing reinforcements, arbitrary dependent time sequences, nonhomogeneous rules, or second-order CLTs.