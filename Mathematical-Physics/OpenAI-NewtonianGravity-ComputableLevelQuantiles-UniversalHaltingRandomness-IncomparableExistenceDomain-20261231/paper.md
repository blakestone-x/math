# Every finite computable-level Gaussian Newtonian lifetime quantile is a universal halting real

Blake Stone — December 31, 2026. A conditional downstream consequence of the reported OpenAI Newtonian gravity family 391.

## Abstract

The reported Newtonian-gravity computation theorem identifies survival probability at any computable positive observation time with a universal halting probability. We reverse the experiment: fix a computable survival level and ask for the time at which that probability is reached. Under the reported family, every finite positive quantile of the standard Gaussian lifetime law at a computable level is left-computably enumerable and Martin-Löf random. After any positive computable affine normalization into \((0,1)\), the quantile is exactly the halting probability of a universal prefix-free machine. The set of rational probability levels admitting such a finite quantile has degree incomparable with the first halting degree, and its join with the first jump is exactly the second jump, although every promised finite computable-level quantile has the first halting degree. The proof uses the original source's uniform delayed program regions on a whole compact time interval, rather than deducing randomness of inverse values from noncomputability of the direct curve. Classical Newtonian similarity supplies the analytic monotonicity and Lipschitz estimates. We make no independent claim to verify the foundational volume or computation constructions.

## 1. Setting and theorem

Consider the unregularized Newtonian point-mass equations with \(N\ge6\), physical dimension \(d\in\{2,3\}\), and fixed computable positive masses in the source's units. Use the full laboratory position-velocity phase space and independent standard Gaussian coordinates \(\mu\). Let \(T=T_+\) be the maximal forward lifetime, possibly infinite, and write
\[
 s(t)=\mu\{T>t\},\qquad s_\infty=\mu\{T=\infty\}.
\]
All computability statements use the ordinary empty oracle (the masses are computable). A real is left-c.e. if it is the limit of a computable increasing rational sequence. Martin-Löf randomness of a finite real means that of its binary expansion after scaling by an appropriate positive rational into \((0,1)\), equivalently randomness with respect to Lebesgue measure on bounded intervals. We will prove the stronger exact halting-probability representation for every specified positive computable affine normalization.

The primary source is OpenAI, *Universal computation and algorithmic randomness in Newtonian gravity* (29 December 2026), [immutable Paper IV](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Universal-computation-and-algorithmic-randomness-in-Newtonian-gravity-December-29-2026/paper.pdf). Its Corollary 1.2 already identifies \(s(t)\) at **every positive computable time** with a universal prefix-free halting probability; we do not claim that forward statement is new. Theorem 1.3(ii) reports \(\mu\{T<\infty\}=\Omega^{0'}\), a universal halting probability relative to the first jump. Crucially Proposition 4.4(i) gives the uniform delayed program regions on fixed compact positive time intervals used below; they are stronger than the fixed-time randomness identity alone. The source's Lemma 4.2 and §3.3 already give the usual reserved prefix construction and universal halting randomness. The other source input is positive phase volume of finite lifetimes for \(N\ge6\), as reported in Paper I, *Sharp phase-volume thresholds for Newtonian explosion and superhyperbolic escape*, [immutable PDF](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Sharp-phase-volume-thresholds-for-Newtonian-explosion-and-superhyperbolic-escape-December-29-2026/paper.pdf), Theorem 1.1(i).

**Theorem.** Conditional on these reported inputs, the following hold.

1. For every computable real \(p\) with \(s_\infty<p<1\), there is a unique \(\tau_p\in(0,\infty)\) such that \(s(\tau_p)=p\). It is left-c.e. and Martin-Löf random, with Turing degree exactly \(0'\), the ordinary halting problem.
2. More precisely, for every computable affine normalization \(\alpha=A\tau_p+B\in(0,1)\) with computable \(A>0,B\), there exists a universal prefix-free machine \(W\) with \(\Omega_W=\alpha\). The machine may depend on the quantile and normalization. No effective uniform choice of simulation prefix or machine from arbitrary quantile requests is asserted.
3. The set \(\mathcal Q\) of rational \(p\in(0,1)\) for which a finite positive quantile exists has degree incomparable with \(0'\), and \(0'\oplus\mathcal Q\equiv_T0''\), the second jump. In particular the first halting oracle which computes any promised finite computable-level quantile cannot decide the entire rational quantile domain.

The results concern quantiles of the **unconditional lifetime distribution**, including its possible atom at infinity, not quantiles conditioned on explosion. The latter use a normalization by a different, noncomputable total mass and are not asserted here.

## 2. Classical survival monotonicity and the local modulus

Put \(D=dN\), the position-coordinate dimension. Newtonian similarity scales the launch by \((x,v)\mapsto(a x,a^{-1/2}v)\) and the lifetime by \(a^{3/2}\). This follows from the homogeneity of the inverse-square force and holds for both finite and infinite maximal lifetimes. For the fixed measurable set \(\mathcal A=\{T>1\}\), change variables with \(a=t^{2/3}\) in the Gaussian survival integral:
\[
 s(t)=(2\pi)^{-D}t^{D/3}\int_{\mathcal A}
      \exp\!\left(-\tfrac12t^{4/3}|x|^2-\tfrac12t^{-2/3}|v|^2\right)\,dx\,dv . \tag{1}
\]
The factor is exactly the position and velocity scaling Jacobian. The set \(\mathcal A\) does not depend on \(t\). On every compact positive time interval this integral and its derivative are dominated by integrable Gaussian-polynomial functions on all phase space. Hence it is continuously differentiable there. Differentiating with respect to \(\log t\), and bounding the absolute value by integrating each nonnegative term over all phase space, yields
\[
 \left|\frac{d}{d\log t}s(t)\right|
 \le \frac D3+\frac23 \mathbb E_{\mathrm{scaled}}(t^{4/3}|x|^2)
           +\frac13\mathbb E_{\mathrm{scaled}}(t^{-2/3}|v|^2)
 =\frac{4D}{3}. \tag{2}
\]
Here the full scaled Gaussian density is exactly the integrand in (1) with its prefactor and without restriction, and each expected squared standardized position or velocity norm is \(D\). In particular \(s\) is Lipschitz on \([a,b]\subset(0,\infty)\) with constant \(4D/(3a)\). This is also a direct elementary part of the earlier analytic Gaussian lifetime consequence; no quantitative knowledge of the finite-lifetime set is needed.

The survival law is strictly decreasing. To see this precisely, disintegrate by \(x=r\omega,\ v=r^{-1/2}w\), for \(r>0\), unit sphere coordinate \(\omega\), and arbitrary \(w\in\mathbb R^D\); the ordinary phase-volume factor is \(r^{D/2-1}\,dr\,d\omega\,dw\). The base lifetime is \(T_+(\omega,w)\), and the scaled lifetime is \(r^{3/2}T_+(\omega,w)\). A positive volume set of finite regular lifetimes (reported Paper I) implies by Fubini a positive base measure set where \(0<T_+(\omega,w)<\infty\). For every such base point and any \(0<t_1<t_2\), a nonempty open radial interval has lifetime in \((t_1,t_2)\), with strictly positive Gaussian weight. Integrating gives \(\mu\{t_1<T<t_2\}>0\). Thus \(s(t_1)>s(t_2)\). Degenerate collision initial conditions and \(x=0\) are Gaussian-null, and all regular initial points have positive local lifespan, so \(s(t)\to1\) as \(t\downarrow0\). Monotone convergence gives \(s(t)\downarrow s_\infty\) as \(t\to\infty\). Continuity from (1) and strict decrease prove the unique finite positive quantile precisely for \(s_\infty<p<1\).

## 3. The key uniform halting-tail domination

Fix such a computable \(p\), and choose rational \(0<a<\tau_p<b<\infty\). This compact interval may be fixed nonuniformly for the given quantile; its existence suffices for the individual computability/randomness theorem. Fix a universal prefix-free machine \(U\) with halting mass \(\Omega=\Omega_U\), and a finite increasing-stage enumeration of its halting programs with total printed mass \(\Omega_m\) by stage \(m\).

For a launch surviving to \(t\), write \(X(t)\) for the first laboratory position coordinate of the first particle. For \(m\ge1\) define
\[
 p_m(t)=\mu\{T>t,\ |X(t)|<2^m\}. \tag{3}
\]
For each fixed rational \(t>0\) this is uniformly left-c.e. in \(t,m\). Indeed the Newtonian vector field is computable away from the collision planes. One can enumerate rational initial boxes and rational local-ODE existence enclosure chains keeping all pair separations bounded strictly away from zero and positions and velocities bounded for the required finite time. For the terminal strict coordinate inequality use a sufficiently precise rational enclosure. Every regular trajectory surviving beyond \(t\) and satisfying the strict terminal bound has a validated finite enclosure chain of this form by finite-time regularity, positive minimum separation, and continuity of the flow. This enumerates exactly the effective open event in (3). The Gaussian measure of an effectively open set is uniformly left-c.e., by finite unions of rational boxes with computable measures. These facts are also used in the source's Lemmas 2.6–2.7 and Lemma 4.3, which discuss bounded first readings. Clearly \(p_m(t)\uparrow s(t)\) as \(m\to\infty\).

We now apply the source's actual Proposition 4.4, *Simultaneous signals*, with the compact interval \(I=[a,b]\), the direction of the first coordinate, and the universal \(U\). It reports disjoint Borel program regions in one common compact set of regular launches, one for every halting program \(u\), of phase volume at least \(c\,2^{-|u|}\) for a constant \(c>0\) independent of \(u\). Its part (i) states that the position readings of every body lie in a matching distant band of magnitude **greater than \(2^k\) throughout \(I\)** for a program printed at stage \(k\). These launches have both ends normal and in particular survive the tested interval. We only use the first position reading, not the decoding of its output.

The Gaussian density has a strictly positive minimum on that fixed compact set. Hence some \(c_0>0\) bounds the Gaussian mass of each program region below by \(c_0 2^{-|u|}\), uniformly in \(u\). If \(u\) is printed after stage \(m\), its entire region lies in \(\{T>t,\ |X(t)|\ge 2^m\}\) **for every \(t\in[a,b]\)**. Summing disjoint volumes gives
\[
 s(t)-p_m(t)\ \ge\ c_0(\Omega-\Omega_m)
       \qquad(t\in[a,b],\ m\ge1). \tag{4}
\]
This is the uniform tail inequality, the essential new use of the source's simultaneous signals. Lemma 4.3 already uses the same compact program regions to dominate approximation tails for a fixed observation; here the uniform-in-time assertion allows us to invert the probability level. No program encoding or geometry is invented or independently verified.

## 4. A Solovay-complete left-c.e. approximation to the quantile

Dovetail over rational \(t\in(a,b)\) and integers \(m\ge1\), enumerating all pairs for which one certifies \(p_m(t)>p\). This is an effective strict comparison of a left-c.e. real with a computable real. Each certified \(t\) satisfies \(s(t)>p\), hence \(t<\tau_p\). Conversely for every rational \(t\in(a,\tau_p)\), strict decrease implies \(s(t)>p\), so some \(m\) certifies the comparison by monotone convergence in (3).

After the first certificate, let \(t_j\) be the running maximum of the rational times in the first \(j\) successful certificates. There are infinitely many successful certificates; the sequence is increasing in the non-strict sense and tends to \(\tau_p\). For each \(t_j\) retain one of its certified cutoff indices. Let \(m_j\) be at least that index, all previous \(m_i\), and \(j\). Since \(p_m(t)\) is nondecreasing in \(m\), the inequality \(p_{m_j}(t_j)>p\) holds. Both sequences are computable, and \(m_j\to\infty\). In particular \(\tau_p\) is left-c.e.

By (4) at the **computed, varying** times \(t_j\),
\[
 \begin{split}
 c_0(\Omega-\Omega_{m_j})
 &\le s(t_j)-p_{m_j}(t_j)\\
 &< s(t_j)-p=s(t_j)-s(\tau_p)\\
 &\le \frac{4D}{3a}(\tau_p-t_j).
 \end{split} \tag{5}
\]
Thus the universal halting mass's remaining approximation error is bounded by a fixed constant times that of the quantile approximation. This is precisely a Solovay domination (classical approximation-error reduction). Importantly the unknown derivative is bounded *above*, not below: a direct approximation with error no more than a multiple of the time error is what transfers the halting complexity to the quantile. We next give a direct universal-machine realization so no external equivalence theorem about Solovay degrees is needed.

## 5. The normalized quantile is itself a universal halting probability

Let \(A>0,B\) be computable with \(\alpha=A\tau_p+B\in(0,1)\). From the computable rational times \(t_j\), choose computable rational \(r_j\le At_j+B\) with error at most \(2^{-j}\). Then \(r_j\to\alpha\), and \(\alpha-r_j\ge A(\tau_p-t_j)\). Denote by \(C\) the constant in (5) after division by \(c_0\). Choose a fixed sufficiently small dyadic \(h=2^{-\ell}>0\) such that
\[
 h C<A,\qquad h<\alpha,\qquad h<1-\alpha.
\]
Such a choice exists; no algorithm to find it uniformly for all quantiles is needed. Equation (5) yields
\[
 r_j-h\Omega_{m_j}
 \le \alpha-h\Omega=:\beta .
\]
The left side is a computable sequence of rationals converging to \(\beta\). Since \(h<\alpha\) and \(\Omega\le1\), \(\beta>0\); taking running maxima including zero gives a computable increasing rational approximation to \(\beta\). Hence \(\beta\) is left-c.e.

Reserve one prefix of length \(\ell\) on which a machine \(W\) simulates \(U\). Allocate other halting programs of total weight \(\beta\) by the elementary Kraft–Chaitin allocation for the increasing dyadic approximation to this residual. The total requested capacity, counting the whole reserved prefix, is
\[
 h+\beta=\alpha+h(1-\Omega)<1.
\]
Thus the allocation is possible with all other programs outside the reserved subtree. The machine is universal by simulation of \(U\), and its actual halting mass is \(h\Omega+\beta=\alpha\). This is exactly the classical reserved-prefix argument used in the source's Lemma 4.2, applied here to a quantile rather than to output word probabilities. It proves statement 2.

The source's Lemma 3.3 gives Martin-Löf randomness and first-halting-degree completeness of every universal prefix-free halting probability. Choose in particular a positive rational normalization \(\alpha=\tau_p/M\in(0,1)\) for a sufficiently large integer \(M\), so rational scaling preserves Turing degree and the relevant Lebesgue randomness. Then \(\tau_p\) is Martin-Löf random and has degree \(0'\). Together with the left-c.e. approximation this proves statement 1. For the upper Turing bound independently, every left-c.e. real is computable with \(0'\) by rational comparisons. Hence the lower bound does not rely on a hidden extra oracle.

## 6. A second-jump existence threshold

By section 2 the set of rational \(p\in(0,1)\) admitting a finite positive quantile is
\[
 \mathcal Q=\{p\in\mathbb Q\cap(0,1):p>s_\infty\}. \tag{6}
\]
The reported Paper IV Theorem 1.3(ii) states that \(\mu\{T<\infty\}=\Omega^{0'}\) for a universal prefix-free machine relative to the first halting oracle. Let \(z=\Omega^{0'}\); then \(s_\infty=1-z\). The source's Lemma 3.3 gives \(0'\oplus z\equiv_T0''\) and Martin-Löf randomness of \(z\) relative to \(0'\). It is important that the relative halting probability does **not** automatically compute its base oracle alone.

The rational cut \(\mathcal Q\) and the real \(s_\infty\) are mutually Turing-computable: the cut gives a bisection algorithm, and \(s_\infty\) is irrational by relative randomness, allowing comparison with every rational via refining approximations. Since \(s_\infty\equiv_T z\), it follows that
\[
 0'\oplus\mathcal Q\equiv_T0'',
 \qquad \mathcal Q\le_T0'',\qquad \mathcal Q\not\le_T0'. \tag{7}
\]

We also show \(0'\not\le_T\mathcal Q\). Here is an elementary explanation of the standard fact needed: a real Martin-Löf random relative to \(0'\) cannot compute \(0'\). For each fixed oracle functional \(\Phi\), the cone \(\{X:\Phi^X=0'\}\) has Lebesgue measure zero. Otherwise, by the Lebesgue density theorem in binary cylinders, some finite cylinder has conditional cone measure greater than one half. On that cylinder, for each input \(n\) enumerate oracle computations producing either binary value at \(n\), until the weight of one output exceeds half the cylinder's weight. This happens for the correct bit, and cannot happen for the other one, so the bits of \(0'\) would be computable, a contradiction.

For each \(k\) the finite agreement set
\[
 E_{\Phi,k}=\{X:\Phi^X\!\upharpoonright k=0'\!\upharpoonright k\}
\]
is a computably enumerable open set once the finite target word is supplied. These sets decrease to the null cone, so their measures tend to zero. With oracle \(0'\) one can obtain the finite target and compute the measure of each such open set to arbitrary precision: that measure is uniformly left-c.e., hence computable by the ordinary halting oracle when its ordinary enumeration index (including the finite target word) is supplied. Thus for each \(j\) one effectively finds using \(0'\) an index \(k_j\) with \(\mu(E_{\Phi,k_j})<2^{-j}\). The sets \(E_{\Phi,k_j}\) form a Martin-Löf test relative to \(0'\) covering the null cone. Every \(0'\)-random \(z\) avoids this test for each fixed functional, proving the fact. Apply it to the source's \(z\). Since \(\mathcal Q\equiv_Tz\), this proves \(0'\not\le_T\mathcal Q\). Together with (7), the rational quantile domain has degree incomparable with every individual finite computable-level quantile, although adjoining their degree gives exactly the second jump. This establishes statement 3, and avoids the erroneous identification of a relative universal halting probability with the standalone jump.


## 7. Scope and novelty

The new consequence is the inverse-quantile universal halting representation, arising from a uniform tail inequality at adaptively enumerated times. It is not the fixed-time survival result of Paper IV Corollary 1.2, or its theorem about individual lifetime randomness of selected launches, or a new generic result in algorithmic randomness. Classical Kraft allocation, reserved prefixes, and halting randomness are credited explicitly. The exact relation (7) also gives a complexity separation for deciding whether a quantile exists. The Gaussian similarity identity and local modulus are elementary and independently derivable, but the positive-volume and uniform program regions are conditional on the reported OpenAI family. No physical experiment or computation of an actual noncomputable number is claimed.
