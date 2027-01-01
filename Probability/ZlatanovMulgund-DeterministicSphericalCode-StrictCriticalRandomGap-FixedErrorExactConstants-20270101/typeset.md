# Deterministic spherical coding strictly beats random coding at every critical error level

Blake Stone — January 1, 2027

## Abstract

At fixed real Gaussian signal dimension d≥2 and increasing signal energy, the optimal deterministic equal-energy code and the iid uniform spherical ensemble have different exact fixed-error code-count constants. Using the periodic Gaussian-cell profile of the companion fixed-rank Gaussian-maxima theorem, we show that the deterministic limiting success curve is continuous, strictly increasing from zero to one, and strictly greater than the random-ensemble curve at every finite positive critical amplitude. The strict comparison holds in every dimension, without assuming the optimal Euclidean arrangement is a lattice. It follows that the optimal deterministic code count at any fixed success level has an exact asymptotic multiplicative advantage over random spherical coding, equivalently a strictly positive additive rate advantage. This identifies an exact deterministic counterpart to the random transition studied by Zlatanov, arXiv:2607.14768v2.

## 1. Setting and the theorem

Let d≥2 be fixed, m=d−1 and \(A=|S^m|=2\pi^{d/2}/\Gamma(d/2)\). Consider n equiprobable signals of the form \(\tau u_i\in\mathbb R^d\), with unit directions, observed with independent standard Gaussian noise. Let \(p_n(\tau)\) be the supremal average probability of correct maximum-likelihood decoding over all n-direction lists. Let \(\overline p_n(\tau)\) be the average of the same correct probability over iid uniform spherical directions, independent of the channel noise.

The companion papers, *Fixed-rank Gaussian maxima: the complete moving-threshold asymptotic phase diagram*, and *Fixed-dimensional overloaded Gaussian codes: all signal energies and the sharp joint high-SNR error exponent*, establish the deterministic optimal limit at scale \(s_n=(n/A)^{1/m}\): when \(\tau_n/s_n\to\lambda\in(0,\infty)\),
\[
p_n(\tau_n)\longrightarrow S_m(\lambda)
=\frac{\lambda^m}{(2\pi)^{m/2}}H_m(\lambda),
\tag{1}
\]
where the exact Euclidean profile
\[
H_m(\lambda)=
\sup_{\substack{L>0,\ P\subset T_L^m\\1\le |P|\le L^m}}
L^{-m}\int_{T_L^m} e^{-\lambda^2\operatorname{dist}(x,P)^2/2}\,dx
\tag{2}
\]
is over all finite motifs on flat cubical tori \(T_L^m=\mathbb R^m/(L\mathbb Z)^m\). The companion also proves continuity of H_m on \((0,\infty)\) and its endpoint limits
\(H_m(\lambda)=1+O(\lambda^2)\) as \(\lambda\downarrow0\) and \(H_m(\lambda)\sim(2\pi)^{m/2}\lambda^{-m}\) as \(\lambda\to\infty\). These follow from its all-threshold quantization and separated-exceedance asymptotics and thermodynamic gluing. In m=1 and 2, H_m is explicitly the Gaussian reward integral on a unit-volume interval and a centered regular hexagon, respectively, using the classical planar Fejes Tóth moment inequality.

For comparison, N. Zlatanov, *Random Spherical Codes at High SNR: Error Transitions, Fixed-Error Data Rates, and Converse Gaps*, arXiv:2607.14768v2 (https://arxiv.org/abs/2607.14768), specifically studies the fixed-dimensional high-SNR random ensemble with increasing code size, determines its sharp transition and fixed-error rate, and compares to deterministic converse bounds. We credit that transition as prior and derive its exact equivalent formula in our normalization for comparison only.

Write \(\omega_m\) for the unit-ball volume in R^m and \(W=|Z|\) for a standard Gaussian vector \(Z\in\mathbb R^m\).

**Theorem.** The random ensemble correct probability satisfies at critical scale
\[
\overline p_n(\tau_n)\longrightarrow T_m(\lambda)
   =\mathbb E \exp[-\omega_m(W/\lambda)^m].
\tag{3}
\]
For every positive integer m, the deterministic and random limiting curves \(S_m,T_m\) are continuous strictly increasing bijections from \((0,\infty)\) to \((0,1)\), and
\[
S_m(\lambda)>T_m(\lambda)\qquad\text{for every finite }\lambda>0.
\tag{4}
\]
For any fixed target success \(p\in(0,1)\), write
\(\lambda_*(p)=S_m^{-1}(p)\) and \(\lambda_{\rm iid}(p)=T_m^{-1}(p)\). The largest integer code count at amplitude τ with optimal average success at least p and the corresponding largest count for the iid uniform ensemble, respectively, satisfy
\[
N_*(\tau,p)\sim A(\tau/\lambda_*(p))^m,\qquad
N_{\rm iid}(\tau,p)\sim A(\tau/\lambda_{\rm iid}(p))^m
\quad(\tau\to\infty).
\tag{5}
\]
In particular the exact ratio tends to \((\lambda_{\rm iid}(p)/\lambda_*(p))^m>1\). If rates are measured in natural log messages per real coordinate, the limiting additive rate gain of deterministic optimization over the random ensemble is
\[
\frac{m}{d}\log\frac{\lambda_{\rm iid}(p)}{\lambda_*(p)}>0 .
\tag{6}
\]
This is a statement about ensemble-average success versus optimal deterministic average success, not about every realization of a random codebook, maximal error, unequal energies, or finite-d exact optimizing arrangements.

## 2. Gaussian-cell representation and strict monotonicity

We first show strict increase of the optimal curve in (1), which is not an immediate consequence of taking a supremum of strictly increasing functions. The argument gives a uniform increase on motifs of positive success.

Fix a periodic motif P of k points and period side L satisfying k≤L^m. Its lift \(\widetilde P=P+L\mathbb Z^m\) consists of distinct centers, is periodic, and has covering radius at most \(\sqrt m L\) since any one center has copies in every period. For a chosen representative center a of each periodic type, let \(C_a\) be its ordinary Euclidean Voronoi cell in \(\mathbb R^m\) relative to all lifts. It is bounded, convex and contains a Euclidean neighborhood of a (distinct centers and locally finite periodicity imply positive minimum separation for this fixed motif). Boundaries have volume zero: they lie in the countable union of perpendicular bisector hyperplanes. The Voronoi cells form a partition up to those boundaries and are translates under period shifts. In particular the following identities hold:
\[
\sum_{a\in P}|C_a|=L^m,\qquad
\int_{T_L^m} e^{-\lambda^2\mathrm{dist}(x,P)^2/2}\,dx
   =\sum_{a\in P}\int_{C_a}e^{-\lambda^2|x-a|^2/2}\,dx .
\tag{7}
\]
For example split the fundamental period into intersections with all cells and translate the pieces of every fixed a back to \(C_a\); the translated period boxes partition Euclidean space up to null boundaries. This proves both with no requirement that a cell fit inside one period cube.

The corresponding normalized success curve for this motif is
\[
S_P(\lambda)=L^{-m}\sum_{a\in P}\Pr\{Z\in\lambda(C_a-a)\}.
\tag{8}
\]
Let \(R_a(\theta)>0\) be the radial length of \(C_a-a\) in direction \(\theta\in S^{m-1}\), measured from zero. Use normalized spherical probability \(d\sigma_{m-1}(\theta)\), counting measure normalized to mass one when m=1. Radial integration gives
\[
|C_a|=\omega_m\int R_a(\theta)^m\,d\sigma_{m-1}(\theta),\qquad
\Pr\{Z\in\lambda(C_a-a)\}=\int F_W(\lambda R_a(\theta))\,d\sigma_{m-1}(\theta).
\]
Define the finite measure \(\zeta_P=L^{-m}\sum_{a\in P}(R_a)_\#\sigma_{m-1}\) on \((0,\infty)\). Equations (7)–(8) yield
\[
\zeta_P((0,\infty))=k/L^m\le1,\quad
\int r^m\,d\zeta_P(r)=1/\omega_m,\quad
S_P(\lambda)=\int F_W(\lambda r)\,d\zeta_P(r).
\tag{9}
\]
Here F_W is the χ_m CDF, strictly increasing on \((0,\infty)\).

The supremum of S_P over the same motifs equals S_m. Every S_P is nondecreasing; hence so is S_m. For strict increase, fix \(0<\lambda_1<\lambda_2\). Since \(S_m(\lambda_1)>0\) (one periodic point suffices), choose a number \(c\in(0,S_m(\lambda_1))\). Take any motif satisfying \(S_P(\lambda_1)\ge c\), in particular every sufficiently close approximant to the supremum. Choose r_- positive and so small that \(F_W(\lambda_1 r_-)<c/4\), and r_+ large enough that \(1/(\omega_m r_+^m)<c/4\). By (9), the contribution to \(S_P(\lambda_1)\) from r≤r_- is at most c/4, and that from r≥r_+ is at most c/4 by Markov's inequality and F_W≤1. Thus
\(\zeta_P([r_-,r_+])\ge c/2\). On this compact positive interval the continuous function
\(F_W(\lambda_2 r)-F_W(\lambda_1 r)\) has a strictly positive minimum \(\eta\). Therefore
\[
S_P(\lambda_2)\ge S_P(\lambda_1)+\eta c/2 .
\]
Taking a supremizing sequence of motifs at λ_1 proves \(S_m(\lambda_2)>S_m(\lambda_1)\). This strictness works in all dimensions, regardless of whether optimizers are attained within any finite period.

By the companion's continuity and endpoint asymptotics, S_m is continuous and tends to zero and one respectively at the two endpoints of its positive domain. Its strict increase then puts its entire range in (0,1) and gives the claimed bijection. We need no monotonicity or strict concavity of the density-parametrized unnormalized reward beyond the companion's continuity.

## 3. The random ensemble normalization

For a fixed θ on S^m and n iid uniform directions, let \(D_n=s_n r_P(\theta)\) be their scaled nearest angular distance. For each fixed r≥0 the small cap-area asymptotic on the unit sphere gives
\[
\Pr\{D_n>r\}
  =\bigl(1-\sigma(B_{S^m}(\theta,r/s_n))\bigr)^n
 \ \longrightarrow\ e^{-\omega_m r^m}.
\tag{10}
\]
Indeed the cap probability is asymptotic to \((\omega_m/A)(r/s_n)^m=\omega_m r^m/n\) for r>0, and the zero case is immediate. The limiting law \(D_\infty\) has density \(m\omega_m r^{m-1}e^{-\omega_m r^m}\) on r>0. Spherical homogeneity makes the same law valid after integrating over θ with σ. This is the usual Poisson nearest-center limit.

From the exponential-moment companion, for any direction list, Bayes success equals its tilted radial angular score times \(e^{-\tau_n^2/2}B(\tau_n)/n\), where \(B(\tau)=\mathbb E e^{\tau |G|}\) in d-dimensional standard Gaussian space. The tilt kernel approximation, uniform over all angular distances and direction lists, is
\[
\mathbb E_{\tau_n} e^{-\tau_n R(1-\cos r)}
      =e^{-\lambda^2 s_n^2 r^2/2}+o(1)
\quad\text{uniformly }0\le r\le\pi
\]
when \(\tau_n/s_n\to\lambda>0\), and the prefactor tends to \(\lambda^m/(2\pi)^{m/2}\). Thus taking also the iid code expectation and using (10) with the bounded continuous Gaussian reward yields
\[
\overline p_n(\tau_n)\to
\frac{\lambda^m}{(2\pi)^{m/2}}\mathbb E e^{-\lambda^2D_\infty^2/2}
=T_m(\lambda).
\tag{11}
\]
The last equality with (3) follows by substituting \(y=\lambda r\) into the integral under the density in (10) and using the radial density of |Z|, namely \(m\omega_m(2\pi)^{-m/2} y^{m-1}e^{-y^2/2}\). This is the random-ensemble transition already addressed by Zlatanov, with amplitude, surface area and noise conventions stated exactly.

Formula (3) immediately gives strict increase, continuity and limits zero and one by pointwise monotonicity and dominated convergence, since W>0 almost surely and m≥1. It remains to show the strict superiority of the optimal deterministic curve, not just its weak superiority.

## 4. A strict improvement in every dimension: randomized periodic stratification

Fix λ>0. Use a torus of integer side L≥2 tiled by n_L=L^m unit coordinate cubes, and select independently one point uniformly in each cube. This is a random *stratified* finite motif of density exactly one. Its realizations are valid deterministic competitors in (2).

For any x in the torus and r<L/2, let \(a_j\in[0,1]\) be the volume of the intersection of the radius-r torus ball about x with the j-th unit cube. The ball is isometric in volume to the ordinary Euclidean ball, so \(\sum_j a_j=\omega_m r^m\). The probability of no selected point within radius r of x is exactly \(\prod_j(1-a_j)\), which satisfies
\[
\prod_j(1-a_j)\le e^{-\omega_m r^m}.
\tag{12}
\]
This uses independence of the points and the elementary \(\log(1-a)\le-a\); if any \(a_j=1\) the product is zero.

There is a positive uniform improvement over the right side on, for example, \(r\in[1/4,1/3]\), for every x and sufficiently large integer L. In each coordinate a radius-r ball with r≤1/3 has projection interval of length less than one and meets at most two grid cells of positive volume in that coordinate, or at most three if boundaries are counted. This remains true across a period seam; thus at most \(3^m\) intersections have positive volume. By Cauchy–Schwarz
\[
\sum_j a_j^2\ge (\omega_m r^m)^2/3^m .
\]
Using \(\log(1-a)\le-a-a^2/2\) for a∈[0,1), with a=1 handled separately, we obtain
\[
\prod_j(1-a_j)
 \le e^{-\omega_m r^m}
       \exp[-(\omega_m r^m)^2/(2\cdot3^m)].
\tag{13}
\]
In particular there is a fixed \(c_m>0\) so that this void probability is at most \(e^{-\omega_m r^m}-c_m\) throughout that radius interval.

For any nonnegative nearest distance D,
\[
\mathbb E e^{-\lambda^2 D^2/2}
 =\int_0^\infty \lambda^2 r e^{-\lambda^2r^2/2}\Pr(D\le r)\,dr
\tag{14}
\]
by Tonelli (the kernel derivative integral from D to infinity is its reward). The value at an equality radius is immaterial, and here all relevant distributions are measurable. Apply (14) to the random stratified motif's nearest distance at x. Over r<L/2 use (12) to compare to the Poisson nearest distance D_\infty of Section 3, and on r∈[1/4,1/3] use the strict improvement (13). Beyond L/2 the possible negative difference of the two CDFs is at worst −1, and hence the total possible loss there is at most \(e^{-\lambda^2 L^2/8}\). Thus uniformly in x,
\[
\mathbb E_{\rm strat} e^{-\lambda^2 D(x)^2/2}
\ge \mathbb E e^{-\lambda^2D_\infty^2/2}
 +c_m\int_{1/4}^{1/3}\lambda^2 r e^{-\lambda^2r^2/2}\,dr
 -e^{-\lambda^2L^2/8}.
\tag{15}
\]
The middle term is strictly positive for every fixed λ>0. Integrate in x with normalized torus volume. Since every realization is an admissible motif, H_m(λ) is at least their average normalized score for each L. Let L→∞ through integers in (15) to obtain
\[
H_m(\lambda)>\mathbb E e^{-\lambda^2D_\infty^2/2}.
\]
Multiplication by the prefactor in (1) and use of (11) proves (4). This argument does not assume optimality of stratification; it only uses it as a witness for the strict gap. It also does not claim a dimension-uniform size of that gap.

## 5. Exact fixed-error inversion

For each fixed τ, the optimal deterministic success p_n(τ) is nonincreasing in the number n of labels. To check it directly, take a code of n+1 labels and delete one uniformly chosen label. At every possible received y, the expected maximum of the remaining n likelihoods is at least \(n/(n+1)\) times the original maximum: the maximizing label is retained with probability n/(n+1), and on that event the maximum is unchanged. Integrating and dividing by n shows that the average success among the n-label subcodes is at least the original success. Taking a supremum over full codes proves monotonicity. The same argument with an iid n+1 sample, noting that deleting a uniformly random label leaves an iid n sample in law, proves that \(\overline p_n(\tau)\) is nonincreasing in n. Both sequences start at one for n=1 and tend to zero as n→∞ at each fixed τ, since their success is at most \(e^{-\tau^2/2}B(\tau)/n\). Hence the largest counts in (5) are finite and well-defined for every p∈(0,1).

Fix such p. For any \(\lambda_-<\lambda_*(p)<\lambda_+\) strictly positive, choose integer counts
\(n_+(\tau)=\lfloor A(\tau/\lambda_+)^m\rfloor\),
\(n_-(\tau)=\lceil A(\tau/\lambda_-)^m\rceil\). Both tend to infinity as τ→∞ and lie at critical scales λ_+ and λ_-, respectively. By (1) and strict monotonicity,
\[
p_{n_+(\tau)}(\tau)>p,\qquad p_{n_-(\tau)}(\tau)<p
\]
for all sufficiently large τ. Thus \(n_+(\tau)\le N_*(\tau,p)<n_-(\tau)\). Divide by \(A\tau^m\) and send \(\lambda_\pm\to\lambda_*(p)\) to obtain the first assertion of (5). Exactly the same reasoning with (11) and the strict increase of T_m proves the second.

Finally (4) implies \(\lambda_*(p)<\lambda_{\rm iid}(p)\). Taking ratios, then logarithms divided by d, gives the asserted exact strictly positive fixed-error rate gain. In bits replace natural logarithms in (6) by base-2 logarithms.

## 6. Scope and attribution

Zlatanov's arXiv:2607.14768v2 already establishes the random spherical ensemble's critical slope and law, and compares ensemble-achievable rates with deterministic converse bounds. We do not claim that random transition, its prelog, or the classical Gaussian decoding identity as new. The deterministic thermodynamic profile is proved in the two cited companion papers addressing Mulgund's arXiv:2609.28452v2 Problem 7.2 and arXiv:2607.14087v4 Open Problem 8.2 asymptotically. The present distinct result is the uniform strict monotonicity of that exact optimal profile, the strict separation from the random ensemble via unit-cell stratification, and the exact deterministic versus random fixed-error constant for every fixed d≥2 and every target success p. Stratified point placement and void-probability inequalities are classical probabilistic techniques; we use only the explicit product and elementary inequalities (12)–(15). No claim of novelty for stratified sampling in general is made.
