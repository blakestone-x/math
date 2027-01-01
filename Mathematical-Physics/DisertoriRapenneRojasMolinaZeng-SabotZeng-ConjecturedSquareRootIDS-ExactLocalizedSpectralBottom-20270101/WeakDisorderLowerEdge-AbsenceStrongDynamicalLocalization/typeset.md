# Failure of strong dynamical localization at the weak-disorder lower spectral edge

## A negative answer in the sufficiently weak regime to Disertori–Rapenne–Rojas-Molina–Zeng's Open Question 3

Blake Stone — January 1, 2027

## Abstract

For the Sabot–Zeng random Schrödinger operator in dimension \(d\ge3\), at every sufficiently large fixed constant coupling, we show that strong dynamical localization fails in every interval adjoining the bottom of its spectrum. Almost surely, the spectrally restricted unitary evolution of a root vector has unbounded spatial moments of every order strictly greater than d, uniformly over time; this remains true with a smooth energy cutoff identically one close to zero. The mechanism is the uniform quenched local limit theorem for the positive-ground-state random conductance transform: its heat semigroup has a polynomially large far-field norm at diffusive distances. The Cauchy integral of the unitary group then contradicts putative uniform-in-time spatial moment bounds. This provides a negative answer at the lower edge in the sufficiently weak disorder regime to Open Question 3 of Disertori, Rapenne, Rojas-Molina and Zeng (2025). It is not a proof of absolutely continuous spectrum, a classification of individual positive energies, or a result about all transient parameters.

## 1. Statement, exact source and scope

Let \(d\ge3\), \(W>0\) constant, and
\[
 H=(2\operatorname{diag}\beta-P^W)/W
\]
be the normalized Sabot–Zeng operator on \(\ell^2(\mathbb Z^d)\), with \(P^W\) hopping \(W\) on each nearest-neighbor edge and \(\beta\) the stationary auxiliary potential of [SZ, Proposition 1]. It is nonnegative self-adjoint, with compact-support core, and has almost-sure spectral bottom zero in the regime considered below. The latter follows, in particular, from the strictly positive exact low-energy IDS asymptotic in [Q1]. We may use the same sufficiently large coupling threshold as in that companion.

For \(E_0>0\), write \(P_{E_0}={\bf1}_{[0,E_0]}(H)\). For \(p>0\) define the squared spatial moment of a vector v by
\[
 M_p(v)=\sum_{x\in\mathbb Z^d}|x|^p|v(x)|^2
            \quad\text{with value in }[0,\infty].
\]
Any fixed usual lattice norm gives the same resulting finiteness assertions; use the Euclidean norm below.

**Theorem.** Fix \(d\ge3\) and \(W\ge W_d\), with \(W_d\) from [Q1]. With probability one, simultaneously for every root \(o\in\mathbb Z^d\), every \(E_0>0\) and every \(p>d\),
\[
 \sup_{t\in\mathbb R}
   \sum_x |x-o|^p
      |\langle\delta_x,e^{-itH}P_{E_0}\delta_o\rangle|^2
                =\infty. \tag{1}
\]
The assertion remains true after replacing \(P_{E_0}\) by \(\chi(H)\) for *every* smooth nonnegative cutoff \(0\le\chi\le1\) which equals one on some \([0,\epsilon]\), \(\epsilon>0\), and vanishes for \(E\ge E_0\). More generally the proof needs only a bounded real Borel cutoff with these spectral support and plateau properties. Thus it is not an artifact of using an initially discontinuous spectral cutoff. For a smooth compactly supported cutoff each spatial moment is finite at every finite time, and uniformly bounded on compact time intervals, so (1) in that case is genuine unbounded large-time growth.

In particular any strong dynamical-localization assertion on an interval containing the lower band edge that gives finite averaged time-uniform moments of every order fails. The exponentially decaying annealed eigenfunction-correlator formulation also fails because it implies those finite moments. We have specified the exact strong dynamical localization notion we refute, rather than relying on ambiguity between weaker definitions of localization. We do not infer spectral delocalization or absolutely continuous spectrum from failure of dynamical localization; these are different properties.

The named primary source is [DRRZ, arXiv:2211.10268v4, printed p.11; published p.496], Open Question 3: it asks whether dynamical localization holds at spectral band edges for every fixed \(W>0\), especially weak disorder. The preceding discussion explicitly connects the question to known strong-disorder localization results and notes the absence of the usual Lifshitz-tail argument. The theorem supplies a negative answer in sufficiently weak disorder at the lower edge, but not a complete spectral phase diagram. The strong-disorder localized results of Collevecchio–Zeng [CZ] are credited. Our starting point is the exact ground-state transform and general-speed local limit already verified in [Q1], not a new invariance principle.

## 2. Far-field lower bounds for the positive heat kernel

Fix the root to be 0 for the proof. In the regime \(W\ge W_d\), [Q1, §§2–4] applies the established positive field \(\psi\) of [SZ, Theorems 1–2] with \(\mathcal H\psi=0\), stationary ergodic and possessing sufficiently high positive and reciprocal moments. Define \(\omega_{xy}=\psi_x\psi_y\) and \(\theta_x=\psi_x^2\). The ground-state unitary \(Tf(x)=\psi_x f(x)\) maps \(\ell^2(\theta)\) to ordinary \(\ell^2\) and conjugates the reversible walk generator to \(-H\). The full heat kernel identity is
\[
 \langle\delta_x,e^{-sH}\delta_o\rangle
        =\psi_x\psi_o\,p^\omega_\theta(s,o,x),\quad s>0, \tag{2}
\]
where \(p^\omega_\theta(s,o,x)=\Pr_o^\omega(X_s=x)/\theta_x\) is the heat kernel in [AT, §1.1]. To check the factor at off-diagonal positions, \(T^{-1}\delta_o=\delta_o/\psi_o\); applying the walk semigroup then T gives at x the value \(\psi_x\Pr_x^\omega(X_s=o)/\psi_o\). Reversibility makes this \(\psi_x\psi_o p^\omega_\theta(s,o,x)\). All these identities hold for the actual self-adjoint semigroups by the finite killed-box and form-core justification of [Q1, §3]. No bounded multiplication or inverse-moment assumption is being used beyond those already checked there for the RCM limit.

The actual Andres–Taylor quenched local limit theorem [AT, Theorem 1.5] gives uniformly on each compact scaled spatial region at diffusive time \(s=n^2\),
\[
 n^d p^\omega_\theta(n^2,o,\lfloor nz\rfloor)
   \longrightarrow (\mathbb E\theta_o)^{-1}k_1(z) \tag{3}
\]
almost surely, where \(k_1\) is the nondegenerate limiting Brownian Gaussian density. Our [Q1] verifies all assumptions in this exact setting, including shift covariance of the speed measure as a function of the edge environment. Choose a fixed annulus \(1<|z|<2\), and let \(A_n=\{x\in\mathbb Z^d:n<|x|<2n\}\). Taking \(z=x/n\) in the uniform compact limit (3), the positive minimum of the limiting Gaussian over the closed annulus yields a deterministic \(c_W>0\) such that for almost every environment and all sufficiently large n (the threshold may depend on it),
\[
 p^\omega_\theta(n^2,o,x)\ge c_W n^{-d}\qquad(x\in A_n). \tag{4}
\]

We need a lower bound on \(\sum_{x\in A_n}\psi_x^2\), rather than assuming each \(\psi_x\) is bounded below. For a simple version, choose an axis-parallel box of positive side lengths contained strictly inside the annulus \(1<|z|<2\); its lattice dilation has a number of sites asymptotic to its volume times \(n^d\). The ergodic theorem under lattice translations gives the average of \(\psi_x^2\) on those scaled boxes tending almost surely to \(\mathbb E\psi_o^2>0\). This is the usual multiparameter ergodic theorem for rectangles: translated rectangles proportional to n may be expressed by inclusion-exclusion of rectangles with one corner at the origin, applying the theorem in each orthant. Equivalently the selected fixed positive-volume rectangular dilation is a tempered Følner sequence. Finite expectation follows from [Q1, §2]. Thus on one probability-one event,
\[
 \sum_{x\in A_n}\psi_x^2\ge c'_W n^d
                           \quad\text{for all large }n. \tag{5}
\]
Alternatively one may use just a single sufficiently small box lying at a macroscopic positive distance from the origin, which gives the same conclusion. The ergodic estimate and (3) are entirely quenched; no annealed heat trace is needed for the following delocalization argument.

For fixed \(p>d\) let \(B_{n,p}\) be the bounded diagonal map that multiplies the vector at \(x\in A_n\) by \(|x|^{p/2}\) and is zero elsewhere. Its operator norm is at most \((2n)^{p/2}\). By (2),(4),(5),
\[
 \begin{aligned}
 \|B_{n,p} e^{-n^2 H}\delta_o\|_2^2
 &\ge n^p\psi_o^2 c_W^2 n^{-2d}
               \sum_{x\in A_n}\psi_x^2\\
 &\ge c''_W\psi_o^2 n^{p-d}. 
 \end{aligned}\tag{6}
\]
The positive root field makes the coefficient positive almost surely. The bound holds simultaneously for all real p>d on the same event, since (4),(5) do not depend on p and \(|x|\ge n\) on the annulus.

## 3. An arbitrary low-energy cutoff retains the far-field bound

Take \(E_0>0\). We consider either \(F=P_{E_0}\) or \(F=\chi(H)\), where \(0\le\chi\le1\) is bounded Borel, supported on \([0,E_0]\) on the nonnegative spectrum, and equals one on \([0,\epsilon]\) for some \(\epsilon>0\). The projection itself satisfies this with \(\epsilon=E_0\). The nonnegativity of H and the spectral theorem yield
\[
 \|e^{-n^2H}(I-F)\delta_o\|_2
       \le e^{-n^2\epsilon}. \tag{7}
\]
Thus
\[
 \|B_{n,p}e^{-n^2H}F\delta_o\|_2
 \ge c_W^*\psi_o n^{(p-d)/2}
                  -(2n)^{p/2}e^{-n^2\epsilon}. \tag{8}
\]
The second term divided by \(n^{(p-d)/2}\) tends to zero for every fixed \(\epsilon>0\). In particular the left side diverges. This step is necessary: an uncontrolled high-energy weighted norm of the full heat evolution cannot simply be discarded on the whole lattice. Using the finite annulus projection gives the explicit operator bound in (8).

Since the probability-one event for (4),(5) is independent of \(\epsilon,E_0,F,p\), the deterministic remainder argument actually proves (8) simultaneously for every cutoff in the statement and every p>d, with the record-dependent large n threshold allowed to vary. For the projection family one could instead use any rational positive plateau below \(E_0\) and any rational moment order between d and p; no uncountable exceptional-set issue occurs.

## 4. Cauchy averaging forces unbounded unitary moments

For every \(s>0\) and real \(\lambda\ge0\), the Fourier transform of the Cauchy density gives
\[
 e^{-s\lambda}=\int_{\mathbb R}
          \frac{s}{\pi(s^2+t^2)}\,e^{-it\lambda}\,dt .
\]
Thus by the spectral theorem, equivalently by bounded Bochner integration of the unitary group on any fixed vector,
\[
 e^{-sH}F\delta_o=\int_{\mathbb R}
             \frac{s}{\pi(s^2+t^2)}e^{-itH}F\delta_o\,dt . \tag{9}
\]
The integral kernel has total mass one and is positive. Because \(B_{n,p}\) is bounded for each n, applying it to (9) and using the triangle inequality yields
\[
 \|B_{n,p}e^{-sH}F\delta_o\|_2
 \le \int_{\mathbb R}\frac{s}{\pi(s^2+t^2)}
                \|B_{n,p}e^{-itH}F\delta_o\|_2\,dt .
 \tag{10}
\]
If the time-uniform spatial moment of \(e^{-itH}F\delta_o\) were finite, its square root would bound the right side of (10) independently of n and s. This contradicts (8) with \(s=n^2\). No unbounded multiplication operator has been exchanged with an integral; only the finite-annulus projection and its bounded weight are used.

More quantitatively, (10) and (8) imply for each fixed p>d that
\(\sup_t\|B_{n,p}e^{-itH}F\delta_o\|_2\ge c(\beta,W)n^{(p-d)/2}\)
for all sufficiently large n. Even restricting the time supremum to
\(|t|\le T_n=C(\beta,W)n^{2+d/2}\)
retains this bound up to a smaller fixed positive coefficient: the Cauchy tail in (10) at \(s=n^2\) has mass at most \(2n^2/(\pi T_n)\), and \(\|B_{n,p}F\|\le(2n)^{p/2}\). Choosing C large enough (with p fixed) makes the tail at most half the lower bound. This last observation is a radius/time lower bound on a finite-annulus moment, not an optimal transport exponent or a statement about every time. The divergence of the original time-uniform moment follows directly.

Translation invariance and countability of the lattice give a common probability-one event for all roots. The strong localization failure is therefore almost sure, not simply an annealed expectation divergence.

## 5. Smooth cutoff and nontrivial large-time divergence

We verify that the smooth-cutoff form is not caused by infinite initial moments. The normalized H has diagonal part \(2\operatorname{diag}\beta/W\) and bounded nearest-neighbor hopping \(-P\). In the diagonal interaction representation, the time-dependent hopping remains bounded by \(2d\), has the same nearest-neighbor support, and only gains unit-modulus diagonal phase factors. The norm-convergent Dyson series for this bounded perturbation of the diagonal evolution has k-th term operator norm at most \((2d|t|)^k/k!\), with spatial propagation at most k nearest-neighbor steps. This follows by integrating over the ordered k-simplex of times and multiplying the bounded transformed hopping; the unbounded diagonal's unitary factors preserve spatial supports and norms.

For every real \(p>0\), \(e^{-itH}\delta_o\) thus has weighted norm at most \(C_p(1+|t|)^{p/2}\). Here is a direct bound that does not sum a growing exponential in t. Inside a ball of graph radius \(R=\lceil C_d(1+|t|)\rceil\), the weight is at most \(R^{p/2}\), and unitarity bounds the unweighted norm by one. Outside graph radius m with \(m\ge R\), only Dyson terms of order \(k\ge m\) contribute, and their total norm is at most \(\sum_{k\ge m}(2d|t|)^k/k!\le 2^{1-m}\) after fixing \(C_d\) sufficiently large, using \(k!\ge(k/e)^k\). Decompose into successive unit graph-distance shells and sum the exponentially small weighted tail norms; this is bounded uniformly in t. Adding the inner-ball bound proves the polynomial moment estimate.

If \(\chi\in C_c^\infty(\mathbb R)\), its Fourier transform is integrable with every polynomial weight, by repeated integration by parts. Functional calculus gives \(\chi(H)e^{-itH}\delta_o\) as an integral of \(e^{-i(t+u)H}\delta_o\) with this rapidly integrable transform (choose either Fourier sign convention consistently). The preceding polynomial bound, applied first to finite spatial weights and then by monotone convergence, gives
\[
 \||x-o|^{p/2}\chi(H)e^{-itH}\delta_o\|_2
       \le C_{p,\chi}(1+|t|)^{p/2}<\infty.
\]
This also bounds the moment uniformly for t in a compact interval. Therefore the unbounded supremum established in (1) for a smooth cutoff comes from arbitrarily large times. The sharp spectral projection statement needs no such finite-time assertion.

## 6. Sources and precise claim

[DRRZ] M. Disertori, V. Rapenne, C. Rojas-Molina and X. Zeng, *Phase transition in the integrated density of states of the Anderson model arising from a supersymmetric sigma model*, J. Spectr. Theory 15 (2025), 487–531, DOI https://doi.org/10.4171/JST/545 . Actual published PDF https://ems.press/content/serial-article-files/50711 , printed p.496, Open Question 3; actual arXiv v4 https://arxiv.org/pdf/2211.10268v4 , printed p.11, same named question. Their strong-disorder localization antecedents and question are credited.

[SZ] C. Sabot and X. Zeng, *A random Schrödinger operator associated with the Vertex Reinforced Jump Process on infinite graphs*, J. Amer. Math. Soc. 32 (2019), 311–349, https://arxiv.org/pdf/1507.07944v4 , Theorems 1–2.

[AT] S. Andres and P. A. Taylor, *Local limit theorems for the random conductance model and applications to the Ginzburg–Landau \(\nabla\phi\) interface model*, J. Stat. Phys. 182 (2021), 35, DOI https://doi.org/10.1007/s10955-021-02705-5 , https://arxiv.org/pdf/1907.05311 . Actual Theorem 1.5: uniform local limit under general speed. The local limit theorem is established there, not new here.

[CZ] A. Collevecchio and X. Zeng, *A note on recurrence of the vertex reinforced jump process and fractional moments localization*, Electron. J. Probab. 26 (2021), paper 63, https://arxiv.org/abs/1804.02739 . Their earlier fractional-moment localization in the appropriate strong-disorder range is distinct from our weak-disorder conclusion and is cited in [DRRZ].

[Q1] B. Stone, *Exact weak-disorder spectral-edge asymptotics for the Sabot–Zeng operator*, January 1, 2027, immutable companion https://github.com/blakestone-x/math/blob/a1b9149678c05ef097ed7d08e4f8e83b48a3af9e/Mathematical-Physics/DisertoriRapenneRojasMolinaZeng-SabotZeng-ConjecturedSquareRootIDS-ExactLocalizedSpectralBottom-20270101/WeakDisorderExactWeylIDS-LaplacianCoefficient/paper.md , addressing [DRRZ, Open Question 1]. Its §§2–4 verify the exact applicability of [AT] to this ground-state field for all \(W\ge W_d\). We use the quenched spatial local limit, which is stronger than the one-point heat trace limit needed there.

The Cauchy integral formula, elementary spectral projection estimate and finite-support propagation bound are standard. The scope here is their combination with the positive-ground-state heat kernel in this specific model, proving failure of strong dynamical localization at the very lower edge of the weak-disorder spectrum. Direct current primary searches located the original question and established localization/local-limit antecedents, not an exact earlier such weak-disorder failure for the Sabot–Zeng potential. No absolutely continuous-spectrum statement, full mobility-edge classification, all-transient threshold or optimal time-growth rate is asserted.
