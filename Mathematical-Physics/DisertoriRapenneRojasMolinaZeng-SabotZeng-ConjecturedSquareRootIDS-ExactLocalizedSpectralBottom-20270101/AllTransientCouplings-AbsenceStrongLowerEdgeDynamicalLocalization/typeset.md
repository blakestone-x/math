# Absence of strong lower-edge dynamical localization at every transient coupling

Blake Stone, January 1, 2027.

## Abstract

Sabot and Zeng (2015 preprint, 2019 publication) asked in §2.6 whether VRJP transience corresponds to extended states at the bottom of their supersymmetric random Schrödinger operator's spectrum. Open Question 3 of Disertori, Rapenne, Rojas-Molina and Zeng (2025) later asks about dynamical localization at spectral edges, in particular in weak disorder. At every coupling in the transient regime of the associated vertex-reinforced jump process, we prove that every bottom spectral interval fails strong dynamical localization. The conclusion is almost sure, at every initial vertex, for every spatial squared-moment exponent \(p>2d\). This goes beyond the previous sufficiently-large-coupling result, requiring neither an invariance principle nor high positive or inverse moments of the martingale. The mechanism is deterministic: the positive generalized zero mode has finite polynomially weighted dual norm but infinite ordinary \(\ell^2\) norm; exact heat conservation against that mode is incompatible with uniform weighted local confinement. This does not assert absolutely continuous spectrum, nor rule out weaker localization notions.

## 1. Deterministic obstruction

On \(\mathbb Z^d\), let
\[
 H=V-A,
\]
where \(A\) is the nearest-neighbor adjacency matrix with unit edge weights and \(V\) is a nonnegative finite multiplication potential, allowed to be unbounded. Its self-adjoint realization is the bounded perturbation of the nonnegative diagonal operator \(V\); finitely supported vectors form an operator core and a form core. Assume \(H\ge0\). Write \(w_o(x)=1+|x-o|_1\).

**Theorem 1.** Suppose that a function \(h:\mathbb Z^d\to(0,\infty)\) solves \(Hh=0\) pointwise, \(h\notin\ell^2\), and
\[
 \sum_x w_o(x)^{-p}h(x)^2<\infty                                  \tag{1}
\]
for some \(p>0\) and one vertex \(o\). Then for every vertex (also denoted \(o\)), every bounded Borel spectral cutoff \(\chi\) which equals one on a neighborhood of zero in the nonnegative spectrum satisfies
\[
 \sup_{t\in\mathbb R}
   \sum_x w_o(x)^p
       |\langle\delta_x,e^{-itH}\chi(H)\delta_o\rangle|^2=\infty.       \tag{2}
\]
In particular (2) holds for \(\chi=1_{[0,\varepsilon]}\) at every \(\varepsilon>0\).

This form of the theorem uses only the heat semigroup, not absolute continuity, a diffusion theorem, or a statement about a weighted generalized eigenfunction expansion. It applies also with bounded nonnegative symmetric finite-range hopping, with connected underlying graph and uniformly bounded row sums, by changing constants in the propagation estimate below.

### 1.1. The zero eigenspace is trivial

For a finitely supported vector \(f\), direct expansion using \(V_x h(x)=\sum_{y\sim x}h(y)\) gives the exact energy identity
\[
 \langle f,Hf\rangle =
   \sum_{\{x,y\}}\! h(x)h(y)
     \left|\frac{f(x)}{h(x)}-\frac{f(y)}{h(y)}\right|^2.               \tag{3}
\]
The sum is over unordered edges. If \(f\in\ker H\), approximate \(f\) in the form graph norm by finitely supported vectors. Their form energies tend to zero and their coordinates converge. Applying Fatou's lemma to the nonnegative edge sum shows that every difference on the right of (3) vanishes for \(f\). By connectedness, \(f=ch\) for some complex scalar \(c\). Because \(h\notin\ell^2\), this forces \(c=0\). The spectral theorem now gives
\[
 \|e^{-sH}g\|_2\longrightarrow0\quad\text{for every }g\in\ell^2
 \qquad (s\to\infty).                                                \tag{4}
\]

### 1.2. Polynomially growing harmonic functions are conserved by heat

Condition (1) implies the pointwise bound \(h(x)\le C w_o(x)^{p/2}\). We prove the exact identity
\[
 \sum_x h(x)\langle\delta_x,e^{-sH}\delta_o\rangle=h(o),
 \qquad s\ge0.                                                       \tag{5}
\]
This does not require any separate stochastic completeness argument.

Indeed the bounded-perturbation Dyson expansion of \(e^{-s(V-A)}\) is a sum of positive kernels. Its term with \(j\) adjacency factors is an integral over nonnegative holding times of total \(s\), with multiplication factors \(e^{-tV}\) and adjacency factors \(A\); its operator norm is at most \((2ds)^j/j!\). A matrix element to a point at distance greater than \(j\) is zero. The path representation thus also supplies the pointwise upper bound
\[
 0\le e^{-sH}(x,o)\le
       \sum_{j\ge |x-o|_1}\frac{(2ds)^j}{j!}.                          \tag{6}
\]
For polynomially bounded nonnegative \(h\), the series remains absolutely convergent on applying it to \(h\) at any fixed vertex: all endpoints of a path of length \(j\) from \(o\) lie within distance \(j\), and summing the positive path products before integration gives the bound \(C(1+j)^{p/2}(2ds)^j/j!\).

For completeness, the exact pointwise identity \(Vh=Ah\) implies
\[
 h(x)=e^{-sV_x}h(x)+\int_0^s e^{-(s-t)V_x}(Ah)(x)\,dt.               \tag{7}
\]
This includes the case \(V_x=0\) directly, though positivity here gives \(V_x>0\). Iterate (7) in the integrand, always with the current earlier time \(t\). After \(J\) iterations the explicit terms are precisely the first \(J\) bounded-perturbation Dyson terms applied to \(h\). The remainder contains \(J\) adjacency factors and a final \(h\) evaluated at an endpoint no farther than \(J\) from \(x\); its absolute value is at most \(C_x(1+J)^{p/2}(2ds)^J/J!\) and tends to zero. Thus the sum of the Dyson terms applied to \(h\) is \(h(x)\). Kernel symmetry gives (5). This argument also verifies convergence of the pairing without an unjustified exchange of an unbounded multiplication operator and a semigroup.

We will need a growing-radius version of (5). Let \(B_s=\{x:|x-o|_1\le\lceil s^2\rceil\}\). By the same pathwise bound (rather than summing (6) separately over every site), the tail pairing is bounded by
\[
 0\le\sum_{x\notin B_s}h(x)e^{-sH}(x,o)
 \le C\sum_{j>s^2}(1+j)^{p/2}\frac{(2ds)^j}{j!}
       \longrightarrow0.                                           \tag{8}
\]
For example \(j!\ge(j/e)^j\), so for \(j>s^2\) the exponential factor is at most \((2de/s)^j\), which overwhelms the polynomial. It follows that
\[
 \langle h1_{B_s},e^{-sH}\delta_o\rangle\longrightarrow h(o)>0.        \tag{9}
\]
The pairing in (9) is a finite-vector inner product.

### 1.3. Uniform strong localization would contradict conservation

Assume for contradiction that the supremum in (2) is a finite number \(M^2\). Since \(H\ge0\), the scalar Fourier transform of the Cauchy density gives the strong Bochner identity
\[
 e^{-sH}=\int_{\mathbb R}\frac{s}{\pi(s^2+t^2)}e^{-itH}\,dt
 \qquad (s>0).                                                       \tag{10}
\]
For a finite ball apply its bounded truncated multiplication \(w_o^{p/2}\) to (10) on \(\chi(H)\delta_o\), and take the norm using the triangle inequality. The integral of the probability density is one, giving a bound \(M\), independent of the truncation. Monotone convergence of the squared norms yields
\[
 \|w_o^{p/2}e^{-sH}\chi(H)\delta_o\|_2\le M,\qquad s>0.              \tag{11}
\]
By (4), the vectors \(g_s=e^{-sH}\chi(H)\delta_o\) tend to zero in ordinary \(\ell^2\). Therefore
\[
 \langle h1_{B_s},g_s\rangle\longrightarrow0.                         \tag{12}
\]
To check this explicitly, restrict the inner product to a fixed finite ball of radius \(R\) first; it tends to zero by (4) even if \(B_s\) grows. The remaining part is at most \(M(\sum_{|x-o|>R}w_o(x)^{-p}h(x)^2)^{1/2}\) by (1) and (11). Let \(R\to\infty\) after \(s\to\infty\).

On the remaining high-energy part of the heat vector, choose \(b>0\) such that \(\chi(E)=1\) for all \(0\le E<b\) in the spectrum. Functional calculus gives
\[
 \|e^{-sH}(1-\chi(H))\delta_o\|_2
    \le(1+\|\chi\|_\infty)e^{-bs}.                                   \tag{13}
\]
Also, from (1),
\[
 \|h1_{B_s}\|_2\le(2+s^2)^{p/2}
           \|w_o^{-p/2}h\|_2.                                        \tag{14}
\]
Pairing (13) with this finite vector tends to zero. Adding (12) contradicts (9). This proves (2). Changing the vertex merely changes the weights \(w_o\) by a bounded multiplicative ratio, so (1) is independent of the chosen site. The proof works simultaneously for each cutoff on any fixed environment satisfying the hypotheses; no additional probability intersection over cutoffs is needed. \(\square\)

## 2. Application to the supersymmetric random potential at all transient couplings

Use the normalized operator of Disertori, Rapenne, Rojas-Molina and Zeng [1],
\[
 H_\beta=(2\beta-P^W)/W=(2\beta/W)-A ,
\]
where \(W>0\) is the constant conductance. The unnormalized operator differs only by the positive factor \(W\), irrelevant for the conclusion after rescaling time and the interval endpoint.

Sabot and Zeng [2, Theorem 1, Proposition 3 and Theorem 2(i),(iii),(iv)] construct the stationary nonnegative martingale-limit field \(\psi\) solving \(H_\beta\psi=0\); it vanishes in the recurrent regime and is positive almost surely in the transient regime. This equivalence also expresses the field condition independently of whether the behavior exactly at the critical coupling is known. The field is a measurable shift-covariant function of the stationary mixing one-dependent beta field, and hence ergodic. Their Theorem 2(iv) also establishes polynomial growth in the transient case. The finite-volume martingale starts with expectation one, so by Fatou
\[
 \mathbb E\psi(o)\le1.                                               \tag{15}
\]
Rapenne [4, Theorem 1 and Lemma 4.2] in fact proves uniform integrability and the exact mean one throughout transience; the weaker estimate (15) suffices here. By positivity and ergodicity, \(\sum_x\psi(x)^2=\infty\) almost surely: for some \(a>0\) the sites with \(\psi(x)\ge a\) have positive density, as follows by the spatial ergodic theorem on their bounded indicator.

For any \(p>2d\), the lattice sum \(\sum_x w_o(x)^{-p/2}\) is finite. Consequently (15) and Tonelli imply
\[
 \sum_x w_o(x)^{-p/2}\psi(x)<\infty\quad\text{almost surely}.
\]
A summable sequence of nonnegative real numbers is square summable, giving exactly condition (1) for \(h=\psi\). The desired full-probability event for every \(p>2d\) and every site is obtained by intersecting the events for countably many rational \(p\downarrow2d\) and using the monotonic weights. The potential \(2\beta/W\) is finite and positive sitewise, and the canonical operator is nonnegative, as established in [1,2]. We have now checked all assumptions of Theorem 1.

**Corollary 2.** At every coupling where the VRJP is transient, in particular every \(W>W_c(\mathbb Z^d)\), almost surely for every site \(o\), every \(p>2d\), and every \(\varepsilon>0\),
\[
 \sup_{t\in\mathbb R}\sum_x(1+|x-o|_1)^p
     |\langle\delta_x,e^{-itH_\beta}1_{[0,\varepsilon]}(H_\beta)
               \delta_o\rangle|^2=\infty.
\]
The same statement holds for any bounded Borel cutoff equal to one on a spectral neighborhood of zero. This answers the strong-dynamical-localization aspect of the lower-edge part of Open Question 3 in [1] throughout the transient regime, and establishes one rigorous dynamical consequence in the direction of the older question [2, §2.6]. The latter asks about extended states, which is broader and is not fully resolved by our result. It does not identify the spectral type, address the recurrent regime, or settle the behavior away from the lower edge.

If \(\mathbb E\psi(o)^2<\infty\), the same proof improves \(p>2d\) to every \(p>d\), since Tonelli gives (1) directly from stationarity. More generally, if \(\mathbb E\psi(o)^r<\infty\) for \(1\le r\le2\), the argument with the summable \(r\)-th powers gives (1) for each \(p>2d/r\). In particular the sharper moment threshold in the sufficiently weak disorder result [3] is recovered without diffusion estimates. The earlier result [3] remains stronger in its quantitative annulus growth and finite-time-window control, which are not recovered by this conservation proof.

## 3. Prior scope and references

The positive generalized ground state, ergodicity and its relation to transience are due to Sabot and Zeng [2], not established here as new. The ground-state energy identity and positivity of the Dyson heat expansion are standard. The new observation is that the combination of weighted dual summability, non-\(\ell^2\) ground state, exact heat conservation and exponentially small high-energy pairing gives an obstruction to uniform weighted dynamical localization even without diffusion. It uses only a single initial-site uniform moment, not assumptions of a uniformly localized complete eigenfunction family. Standard generalized eigenfunction criteria, such as the polynomially bounded solution approach to Schnol's theorem, are related but not invoked to infer spectral type.

[1] M. Disertori, V. Rapenne, C. Rojas-Molina and X. Zeng, *Phase transition in the integrated density of states of the Anderson model arising from a supersymmetric sigma model*, Journal of Spectral Theory 15 (2025), 487–531, https://ems.press/journals/jst/articles/14298632; also arXiv:2211.10268v4, https://arxiv.org/pdf/2211.10268v4 . Open Question 3 at printed p. 496 asks about dynamical localization at the edges, especially weak disorder. The statement here excludes strong weighted dynamical localization, not pure-point spectrum.

[2] C. Sabot and X. Zeng, *A random Schrödinger operator associated with the vertex reinforced jump process on infinite graphs*, Journal of the American Mathematical Society 32 (2019), 311–349, arXiv:1507.07944, https://arxiv.org/pdf/1507.07944 . Theorem 1, Proposition 3 and Theorem 2(i),(iii),(iv) establish the martingale, transience criterion, nonnegative spectrum, stationary harmonic function and polynomial growth. The actual older question is §2.6, printed p.10 (PDF p.10), relating VRJP recurrence/transience to spectral localization/delocalization, specifically asking about extended bottom states in the transient regime. Our result excludes strong dynamical localization, not all possible pure-point behavior.

[3] Earlier companion, *Disertori–Rapenne–Rojas-Molina–Zeng Open Question 3: absence of strong lower-edge dynamical localization at weak disorder*, immutable https://github.com/blakestone-x/math/blob/d495914a6342ddf098c2f801d193c54f8165418b/Mathematical-Physics/DisertoriRapenneRojasMolinaZeng-SabotZeng-ConjecturedSquareRootIDS-ExactLocalizedSpectralBottom-20270101/WeakDisorderLowerEdge-AbsenceStrongDynamicalLocalization/paper.md . That proof uses the quenched local limit theorem to give a quantitative polynomial annulus lower bound for all \(p>d\) in a sufficiently weak-disorder regime.

[4] V. Rapenne, *About the asymptotic behaviour of the martingale associated with the Vertex Reinforced Jump Process on trees and Z^d*, arXiv:2207.12683v2, https://arxiv.org/pdf/2207.12683v2 . Actual Theorem 1 and proof using Lemma 4.2, pp.15–16, imply the stronger fact Eψ=1 and uniform integrability throughout transience.

Targeted current searches on VRJP transient generalized eigenfunctions, dynamical localization and the supersymmetric operator returned the original Sabot–Zeng construction and classical generalized-eigenfunction/heat-kernel literature, without an exact prior all-transient one-site weighted nonlocalization statement. This is a distinct strengthening of [3] but not a claim of priority for the standard individual analytical identities.
