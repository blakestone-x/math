# Generalized Gaussian additive indecomposability: all exceptional scales excluded through Fourier zero rigidity

26 December 2026. Candidate complete proof for independent mathematical and priority review. No external peer review or formal verification claimed. The crucial even-order Fourier and zero asymptotics are classical prior (Pólya, Senouf, others), explicitly imported rather than rediscovered. The new target is their application to exclude every exceptional scale in the additive decomposition question.

## 1. Statement and exact primary source

A. Dytso, R. Bustin, H. V. Poor, S. Shamai, *Analytical properties of generalized Gaussian distributions*, J. Stat. Distrib. Appl. 5 (2018), 6, DOI 10.1186/s40488-018-0088-5, direct full primary PDF https://d-nb.info/1175844985/34, Section 6.2 p22 Eq(58),(59), p24 Conjecture 2. For their centered unit-scale generalized Gaussian X_p, with characteristic function \(\phi_p\), they ask whether for every \(2<q\le p<\infty\) and \(\alpha>1\), the ratio \(\phi_q(\alpha t)/\phi_p(t)\) fails to be a characteristic function. Equivalently, whether the decomposition
\[
\alpha X_q\overset{d}=X_p+Y,\qquad X_p\ {\rm independent\ of}\ Y,
\]
is impossible for every such triple. Their Theorem 6 gives an almost-everywhere-in-α exclusion in the off-diagonal regime (the printed statement has some diagonal/α=1 notation ambiguity; α=1,p=q is of course trivial). The source explicitly notes one mixed parity subcase (p even integer, q non-even) following Conjecture 2. We respect that prior. The exact conjecture quantifies all α>1, not merely at least one excluded scale/non-self-decomposability. It is this strongest universal exclusion that is proved below.

**Theorem.** Let \(X_a\) be a normalized real law with density proportional to \(e^{-|x|^a}\), \(a>0\). For all \(2<q\le p<\infty\) there is no real random variable Y and scale \(\alpha>0\) with
\[
\alpha X_q\overset{d}=X_p+Y
\]
and X_p independent of Y, except for the trivial diagonal case p=q, α=1, Y=0 a.s. For diagonal p=q the exclusion of α<1 follows by variance. For p>q the all-positive-α extension follows from the same proof; hence it implies Conjecture 2 even under any fixed positive shape-dependent scaling convention. In particular the source's characteristic ratio is not a characteristic function even after arbitrary attempts to fill values at its real poles.

For the source's Conjecture 1 p18, which states qualitatively that for every \(2<p<\infty\) the real zeros of \(\phi_p\) do not appear periodically, we also prove precise zero-set consequences: for every non-even p>2 there are finitely many real zeros; for even p≥4 there is no infinite arithmetic progression contained in the positive real zeros (in particular the complete nonempty real zero set is not periodic). The even zero number/gap asymptotics themselves are entirely classical, so this is not counted as a separate discovery for those asymptotics. These precise results also remove ambiguity about the meaning of "periodically". No claim about arbitrary nonconstant spacings outside the specified condition.

**Priority scope.** Primary Dytso et al. above, Theorem3 real zero existence and countability, Theorem5 infinite divisibility classification, Theorem6 almost-all-scale and explicitly noted parity subcase credited. Classical zero theory: G. Pólya, *On the zeros of an integral function represented by Fourier's integral*, Messenger of Mathematics 52 (1923), 185–188; Pólya 1927 *Über trigonometrische Integrale mit nur reellen Nullstellen*, J. reine angew. Math.158, 6–16; David Senouf, *Asymptotic and numerical approximations of the zeros of Fourier integrals*, SIAM J. Math. Anal.27 (1996), 1102–1128, DOI10.1137/S0036141094272216, full **author-hosted primary PDF** https://davidsenouf.com/wp-content/uploads/2012/02/Asymptotic-and-Numerical-Approximations-of-the-Zeros-of-Fourier-Integrals.pdf. Senouf pp1102–1105, Thm1.1 and §3 explicitly establish the full higher-order zero expansion for the same even powers; his introduction credits earlier Brillouin, Burwell, Paris–Wood etc. Pólya's all-real-zero statement for all even powers is also explicitly present in Dimitrov–Rusev historical survey pp42–44. These are essential prior dependencies. The proof below provides direct coefficient simplification, index arithmetic and parity completion, not a new saddle asymptotic. Focused conventional and exact author/source/DOI searches found the conjecture and the prior even asymptotic, but no exact universal exclusion proof across all parity regimes; external specialist archive screening remains provisional. The exact repository query DOI found existing entropy papers citing Dytso, not an explicit prior resolution of this conjecture (broader repository check still appropriate). No first-priority claim.

## 2. Basic characteristic function facts and scaling

Let
\[
f_a(x)=e^{-|x|^a},\qquad F_a(z)=\int_{\mathbb R}f_a(x)e^{izx}\,dx,\qquad \psi_a(z)=F_a(z)/F_a(0).
\]
For a>1, these extend to entire functions. Indeed for bounded |Im z| and all powers of x, the integrability follows from the super-exponential \(e^{-|x|^a}\); differentiation under the integral uniform on compact sets. Moreover the growth bound
\[
|F_a(z)|\le C_a\exp(C'_a |z|^{a/(a-1)})
\tag{1}
\]
follows from \(|z|t-t^a\le -t^a/2+C'_a|z|^{a/(a-1)}\) by maximizing the remaining difference over \(t\ge0\). Thus for a>2 the order is at most \(\rho_a=a/(a-1)<2\).

Dytso's unit-scale convention uses density proportional to \(e^{-|x|^a/2}\), corresponding to replacing X_a above by \(2^{1/a}X_a\). The general no-decomposition for p>q and all α>0 is invariant under any such fixed positive rescalings (rescale both sides by the denominator shape's factor and absorb their ratio into α and Y). The p=q case is unchanged. This is why we work with the simpler exponential coefficient one.

If an independent decomposition exists, the entire identity
\[
\psi_q(\alpha z)=\psi_p(z)\chi(z),\qquad z\in\mathbb C
\tag{2}
\]
holds, where \(\chi\) is the entire characteristic function of Y. To justify entire extension of its own characteristic function, choose M so \(c=P(|X_p|\le M)>0\). Independence and reverse triangle inequality yield for t>M
\[
cP(|Y|>t)\le P(|\alpha X_q|>t-M)\le C\exp(-c'(t-M)^q).
\]
The last bound follows from the known target density splitting tail exponent in half and integrating remaining factor. Hence Y has exponential moments of every real order, and its characteristic function extends entire by uniform compact dominated differentiation. Alternatively independence and Tonelli in the moment-generating equality show directly \(E e^{uY}<\infty\) for all real u because \(E e^{uX_p}\) is finite strictly positive and the target mgf finite. Identity (2) first holds for real z by independence, then for complex z by identity theorem. In particular every complex zero of \(\psi_p\) must be a zero of \(\psi_q(\alpha\,\cdot)\), with at least multiplicity (only inclusion is needed). For all real t, \(|\chi(t)|\le1\).

For a>2 there is some positive real zero of \(F_a\). This is Dytso et al. Theorem3; a short proof is useful here. The real even density f_a has \(f_a''\in L^1\) because a>2 and its tail exponential, so Fourier transform \(F_a\in L^1\) by two integrations by parts off t=0. If \(F_a(t)\ge0\) everywhere, inverse Fourier transform gives
\[
\frac{f_a(0)-f_a(h)}{h^2}
=\frac{1}{2\pi}\int_{\mathbb R}\frac{1-\cos(th)}{h^2} F_a(t)\,dt.
\]
The left tends zero as h→0 since a>2; Fatou on nonnegative integrand implies \(\int t^2F_a(t) dt=0\), contradicting continuity and \(F_a(0)>0\). Hence F_a takes a negative value, and evenness plus continuity gives a strictly positive zero.

## 3. Non-even exponents: exact ray estimate and complex zeros

For fixed a>2 not an even integer, we have
\[
F_a(t)= 2\Gamma(a+1)\sin(\pi a/2)\,t^{-a-1}
+O_a(t^{-2a-1}),\qquad t\to+\infty.
\tag{3}
\]
Here the leading coefficient is nonzero. For completeness, choose fixed \(0<\theta<\pi/(2a)\). On the sector \(0\le\arg z\le\theta\) the principal power z^a is holomorphic away from origin and has real part at least \(c|z|^a\) with c>0. Cauchy's theorem on annular sector rotates the integral \(\int_0^\infty e^{-x^a+itx}\,dx\) to the ray at θ. Outer circular arc radius R bounded by \(C R e^{-cR^a}\) (t>0), inner arc radius r bounded O(r), both vanish. Substitution \(z=e^{i\theta}u/t\) gives
\[
I_a(t)=\frac{e^{i\theta}}t\int_0^\infty
e^{i e^{i\theta}u}e^{-e^{ia\theta}(u/t)^a}\,du.
\]
For \(v=e^{ia\theta}(u/t)^a\) Re v≥0, so \(|e^{-v}-1+v|\le|v|^2/2\) by integral Taylor remainder. The other factor has modulus \(e^{-u\sin\theta}\); integrate to obtain \(O(t^{-2a-1})\) remainder. The Laplace evaluations \(\int_0^\infty e^{-\lambda u}u^a\,du=\Gamma(a+1)\lambda^{-a-1}\) for Re λ>0 give
\[
I_a(t)=i/t-\Gamma(a+1)e^{i\pi(a+1)/2}t^{-a-1}
+O_a(t^{-2a-1}).
\]
Take twice real part to get (3). No assumptions on zeros or analyticity of density at origin are used; the ray branch stays in allowed sector. The leading coefficient nonzero precisely when a not even integer. Hence real zeros altogether finite for non-even a>2: eventually fixed sign on each real halfline, and in compact interval isolated zeros of nonzero entire function are finite.

Moreover every such non-even a>2 has at least one nonreal complex zero. If not, all zeros would be real, hence finitely many by (3). The classical finite-order Hadamard factorization theorem then expresses F_a(z) as \(P(z)e^{Az+B}\), P nonzero polynomial and A,B complex, because the order is <2 by (1). Along real t this cannot decay to zero in both directions: if Re A≠0 it grows exponentially one way up to polynomial, while if Re A=0 polynomial modulus does not decay at infinity. But (3) and evenness give decay to zero both ways. Contradiction. In fact infinitely many nonreal zeros. This simple argument uses classical factorization, not a new entire function theorem.

## 4. Even exponents: precise imported zero asymptotics

Let d=2n≥4 be even integer and \(\rho_d=d/(d-1)\). Write positive zeros of \(F_d\) as \(0<t_{d,1}<t_{d,2}<\cdots\), with eventual simplicity; the finitely many small zeros can affect an indexing offset but not the equations below. Pólya's theorem gives that all complex zeros are real; see Senouf 1996 introduction p1102 Eq(1.2), p1103, explicitly referencing Pólya, and the Dimitrov–Rusev survey p44 deriving from Pólya's Mellin criterion with f(t)=exp(-t), Mellin Gamma zero-free. We use this theorem as stated.

For exact zero locations put
\[
u_{d,k}=(t_{d,k}/d)^{\rho_d}.
\]
Senouf Eq(1.5) connects \(F_d(t)=(t/d)^{1/(d-1)}\,G_d((t/d)^{\rho_d})\), where
\[
G_d(u)=\int_\mathbb R e^{u(di z-z^d)}dz .
\]
Senouf uses labels F_n for our G_d with d=2n. Set \(\theta=\pi/[2(d-1)]\), \(A=(d-1)\cos\theta\). His Theorem1.1 pp1104–1105 and proof §3, formulas(3.18)–(3.20), give ordered real zeros with phase expansion (after removal of positive scalar exponential/power prefactor)
\[
\cos v+\frac{c_d}{u}\cos(v-d\theta)+O(u^{-2}),
\qquad v=A u-(n-1)\theta. \tag{4}
\]
Here \(\alpha_{n,0}=1\) and \(c_d=\alpha_{n,1}\), the normalized first saddle coefficient. We spell out the coefficient simplification to ensure nonzero shift is exact rather than assumed from leading asymptotics. In Senouf's coefficient sum for j=1 only one σ with weight index2 and one with two index1 occur; with \(b=n(2n-1)=d(d-1)/2\), the two terms from his displayed formula are
\[
c_d=-\frac{3\binom d4}{4 b^2}
+\frac{15\binom d3^2}{16 b^3}
=\frac{(d-2)(2d-1)}{24d(d-1)}>0.
\tag{5}
\]
This agrees with the ordinary single-saddle expansion: for \(\Phi(z)=di z-z^d\), saddle \(z_s^{d-1}=i\), with \(B=-\Phi''(z_s)=d(d-1)z_s^{d-2}\), first correction \(\Phi''''/(8 B^2)+5(\Phi''')^2/(24 B^3)=c_d z_s^{-d}\). This local calculation only checks the coefficient; global saddle contour/zero expansion is imported from Senouf. For d=4, c=7/144 agrees with Senouf §2 special coefficient; for d=6, c=11/180.

By the exact ordered-zero expansion in Senouf, the corresponding phase near the kth zero is
\[
v=(k+\kappa-1/2)\pi+\delta,\qquad \delta=O(u^{-1}),
\]
where a fixed integer indexing offset \(\kappa\) is harmless (the source gives explicit indexing; we allow this to avoid needing treatment of the finite initial segment). Equation (4) gives
\[
\delta=\frac{c_d\sin(d\theta)}u+O(u^{-2})
=\frac{c_d\cos\theta}u+O(u^{-2}),
\]
since \(d\theta=\pi/2+\theta\). The sign follows by expanding \(\cos(v_0+\delta)=-\sin(v_0)\delta+O(\delta^2)\) and \(\cos(v_0-d\theta)=\sin(v_0)\sin(d\theta)\) when \(\cos v_0=0\). Thus
\[
\boxed{u_{d,k}=L_d(k+\gamma_d)+\frac{\eta_d}{k+\gamma_d}+O_d(k^{-2}),}
\quad
L_d=\frac{\pi}{A}>0,\quad
\eta_d=\frac{c_d}{(d-1)L_d}>0. \tag{6}
\]
Here \(\gamma_d\) fixed real determined by phase and offset. Explicit value not needed. This is exactly the first correction of Senouf's formula \(G_n(\mu)=\mu+\frac{\sec\theta}{(2n-1)\mu}\alpha_{n,1}\sin(2n\theta)+O(\mu^{-2})\) in his Thm1.1/§3.20; our derivation checks scaling/sign. For rigorous completeness the ordered-zero formula ensures there is one zero per large phase interval, with no overlooked zeros that could undermine the index argument. Alternatively this follows directly from his uniform complex asymptotic on fixed strip about positive μ-axis: normalized analytic expansion (4) is uniform there, Rouché on each fixed-radius small disk around a leading cosine zero gives one simple zero for large k, and on the real complement cos bounded away from zero excludes extra roots. Both routes use the cited source's actual asymptotic, not assumed leading oscillation alone.

Equation (6) implies the familiar zero growth \(t_{d,k}\sim d(L_d k)^{1/\rho_d}\), but the explicit positive first correction \(\eta_d\) is essential for equal-exponent scale exclusion below. Leading-order asymptotics by themselves would not suffice.

## 5. Excluding all independent additive decompositions (Conjecture 2)

Assume (2). We split into all parity and ordering cases.

### 5.1 Both p,q non-even integers or nonintegers (neither an even integer)

If p>q, both leading real asymptotic coefficients from (3) are nonzero. For sufficiently large positive t, denominator nonzero and
\[
|\chi(t)|=\left|\frac{\psi_q(\alpha t)}{\psi_p(t)}\right|
\sim C_{\alpha,p,q}\,t^{p-q}\longrightarrow\infty,
\]
contradicting modulus≤1 of a characteristic function. If p=q non-even and α>1, the finite nonempty set of positive real zeros has a largest member t_*. Equation (2) requires αt_* also be a positive zero of the same \(\psi_p\), a contradiction. If p=q, α<1, finite positive variance gives \(\alpha^2\operatorname{Var}(X_p)=\operatorname{Var}(X_p)+\operatorname{Var}(Y)\) impossible, since Y has finite variance by above tail. α=1 forces Y deterministic zero by variance and means.

### 5.2 Denominator p even integer, numerator q not even

The denominator has infinitely many positive real zeros by (6), and the numerator only finitely many real zeros by (3); no fixed α>0 can map the entire former set into latter. Contradiction. This subcase for p even and q non-even was already noted explicitly by Dytso et al. immediately after Conjecture 2 (their analytic-convolution argument); no new resolution claim here.

### 5.3 Denominator p not even integer, numerator q even integer

The denominator has a nonreal complex zero by §3.2. Every complex zero of the even-power numerator is real by Pólya. Scaling by positive α preserves nonreality, so entire identity (2) impossible. This uses independent Y entire extension established before zero argument; checking only real ratio poles would not justify this exclusion.

### 5.4 Both p,q even integers, p>q

Every positive denominator zero \(t_{p,k}\) would satisfy \(\alpha t_{p,k}=t_{q,j_k}\) for some positive integer j_k (for all large k the zeros simple, so unique indices). In μ-coordinates,
\[
u_{q,j_k}=(\alpha p/q)^{\rho_q} u_{p,k}^{\,r},\qquad
r=\rho_q/\rho_p.
\]
Since p>q≥4, we have \(1<r<4/3<2\). Equation (6) yields \(u_{p,k}=L_p(k+\gamma_p)+O(k^{-1})\) and \(u_{q,j_k}=L_q(j_k+\gamma_q)+O(j_k^{-1})\). Consequently \(j_k\) has asymptotic order \(k^r\), and more precisely
\[
j_k=D(k+\gamma_p)^r-\gamma_q+O(k^{r-2}+k^{-r})
=D(k+\gamma_p)^r-\gamma_q+o(1),\quad D>0.
\tag{7}
\]
The O(k^{r-2}) follows by expanding power r on an O(k^-1) perturbation of a quantity of order k. The smooth main term has second difference \(O(k^{r-2})\to0\): apply second-order integral remainder or bound second derivative on [k−1,k+1]. Errors in (7) each o(1), so the integer second differences \(j_{k+1}-2j_k+j_{k-1}\to0\). A convergent-to-zero integer sequence is eventually exactly zero. Thus j_k must be exactly affine in k eventually, incompatible with j_k~D k^r for r>1. Contradiction. This rules out every α>0 by using full zero-set inclusion, not a numerical noncoincidence or almost-all-scale argument.

### 5.5 Both p=q even integer, diagonal exceptional scales α>1

Put λ=\(\alpha^{\rho_p}>1\). Zero inclusion gives \(u_{p,j_k}=\lambda u_{p,k}\). Abbreviate L=L_p, γ=γ_p, η=η_p>0. By (6),
\[
j_k=\lambda k+(\lambda-1)\gamma+O(k^{-1}).
\tag{8}
\]
Therefore the *integer* first differences \(j_{k+1}-j_k\to\lambda\) force λ to be a positive integer and these differences eventually equal λ. If λ noninteger there is immediate contradiction. Otherwise \(j_k=\lambda k+b\) for one fixed integer b eventually; (8) forces b=(λ−1)γ. Thus \(j_k+\gamma=\lambda(k+\gamma)\) exactly for large k.

Now use the nonzero first correction in (6), not just its leading term:
\[
0=u_{p,j_k}-\lambda u_{p,k}
=\frac{\eta}{k+\gamma}(1/\lambda-\lambda)+O(k^{-2}),
\]
impossible since η>0 and λ>1. This closes all diagonal even scales, including those for which the leading spacing/phase data could have allowed an integer dilation. As earlier α<1 excluded by variance, α=1 trivial.

The five cases cover every \(2<q\le p<\infty\) and all relevant α. Hence Conjecture 2 is answered in full if the proof/priority audit confirms it. The mechanism is exact entire-function zero rigidity plus non-even Fourier asymptotics and integer index differences, not just non-self-decomposability (which would not exclude every α). Standard zero theorems and Senouf expansion fully credited.

## 6. Precise periodicity consequence (Conjecture 1)

For non-even p>2, (3) shows finitely many real zeros, nonempty, so no periodic complete set and no infinite arithmetic progression.

For even p≥4, suppose positive zeros contained an infinite arithmetic progression \(t_{p,j_k}=a+kT\) with T>0. Taking μ-coordinates and (6),
\[
j_k+\gamma_p=\frac1{L_p}\left(\frac{a+kT}{p}\right)^{\rho_p}+O(k^{-\rho_p}).
\]
Since \(\rho_p\in(1,4/3]\), the smooth main term has second differences O(k^{\rho_p-2})→0, as do errors. Hence integer second differences eventually zero, implying affine j_k, incompatible with its strictly superlinear growth. Thus no infinite arithmetic progression of positive real zeros even as a subset, stronger than nonperiodic complete set. Any nonzero translation period of the complete real zero set would imply an infinite arithmetic progression tending positive infinity from an existing zero, so excluded. The even zero expansion is entirely prior; this arithmetic corollary is not put forward as a new classical zero location result. No claim that the qualitative Conjecture1 was not independently settled in prior Fourier literature.

## 7. Implication and limitations

The source notes additive decomposition guarantees attainability of the Shannon bound for an information-theoretic generalized Gaussian source/noise pair. The exact exclusion rules out that decomposition at every finite super-Gaussian q≤p and α>1, rather than almost all scales, and in fact for p>q all positive scales. To infer a particular operational capacity gap one must separately check its optimization, input constraints, and equality conditions; this proof establishes distributional impossibility only. No experimental claim, no new Pólya or Senouf theorem, no proof for q below two or infinite shape by these arguments, no unverified originality statement.
