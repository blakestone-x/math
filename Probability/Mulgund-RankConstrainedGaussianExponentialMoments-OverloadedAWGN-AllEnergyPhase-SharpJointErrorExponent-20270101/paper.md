# Fixed-dimensional overloaded Gaussian codes: all signal energies and the sharp joint high-SNR error exponent

Blake Stone — January 1, 2027

## Abstract

For n equiprobable equal-energy Gaussian signals in fixed dimension d, we determine the optimal maximum-likelihood decoding success throughout the joint large-code / variable-energy limit. At low amplitudes the first deficit from a continuous spherical signal family is the classical quadratic quantization coefficient, with an exact tilt-dependent factor valid even as the amplitude tends to zero. At amplitudes of order n^{1/(d−1)} the success has a nontrivial universal Euclidean periodic Gaussian-cell profile, explicit for d=2 and 3. At higher amplitudes the success tends to one; its optimal error has a sharp logarithmic asymptotic governed by the Euclidean sphere packing density. The result is an asymptotic answer to Mulgund's Open Problem 8.2 concerning rank-constrained exponential moments, rather than a finite-n optimizer classification.

## 1. Problem and exact results

A. Mulgund, *Stochastic Domination of Gaussian Maxima: A Resolution of the Weak Simplex Conjecture*, arXiv:2607.14087v4, Open Problem 8.2 (https://arxiv.org/pdf/2607.14087v4), asks for the maximum of the exponential moment of the maximum of a unit-variance Gaussian vector with covariance rank at most d<n−1, and the maximizing covariance matrices as a function of the positive tilt. Equivalently the question asks for the best overloaded equiprobable equal-energy AWGN code. The equivalence is classical and explicitly used in Mulgund; we retain the precise equal-energy and fixed-dimensional model.

Write m=d−1≥1, \(A=|S^m|=2\pi^{d/2}/\Gamma(d/2)\) and \(s_n=(n/A)^{1/m}\). Let G be standard Gaussian in R^d and R=|G|. For an n-direction list P of unit vectors, write
\[
M_P=\max_{u\in P}\langle G,u\rangle,\quad
Z_n(\tau)=\max_P \mathbb E e^{\tau M_P},\quad
B(\tau)=\mathbb E e^{\tau R},\quad \tau>0.
\]
Both moments are finite; the maximum is attained by compactness and domination by \(e^{\tau R}\). Let \(Q_m\) be the classical Euclidean quadratic quantization coefficient as defined in the companion paper on Mulgund's fixed-rank common-threshold problem, and \(H_m(\lambda)\) its exact periodic nearest-center Gaussian reward
\[
H_m(\lambda)=\sup_{\substack{L>0,\ P\subset \mathbb R^m/(L\mathbb Z)^m\\1\le|P|\le L^m}}
L^{-m}\int_{\mathbb R^m/(L\mathbb Z)^m}
    e^{-\lambda^2 \mathrm{dist}(x,P)^2/2}\,dx.
\tag{1}
\]
The companion proves the periodic local limit for any smooth compact m-manifold after scaling its volume to n, as well as the explicit interval and hexagon formulas in m=1 and 2. These are the only new geometric inputs borrowed below, with their source references repeated in Section 7. For the high-energy error exponent we give a separate sphere-packing argument.

**Theorem.** For fixed d≥2 and any positive sequence τ_n:

(i) If \(\tau_n/s_n\to0\), then
\[
B(\tau_n)-Z_n(\tau_n)
 \sim \frac{Q_m}{2s_n^2}\tau_n B'(\tau_n).
\tag{2}
\]

(ii) If \(\tau_n/s_n\to\lambda\in(0,\infty)\), then
\[
Z_n(\tau_n)\sim B(\tau_n)H_m(\lambda).
\tag{3}
\]

(iii) If \(\tau_n/s_n\to\infty\), then
\[
Z_n(\tau_n)\sim n e^{\tau_n^2/2}.
\tag{4}
\]

For equiprobable signals \(\tau u,\ u\in P\), sent in independent standard Gaussian additive noise, denote by \(p_n(\tau)\) the optimal probability of correct maximum-likelihood decoding among all n-direction lists, and by \(e_n(\tau)=1-p_n(\tau)\) the optimal error. Then
\[
p_n(\tau)=\frac{e^{-\tau^2/2}}{n} Z_n(\tau).
\tag{5}
\]
In particular (2) yields the first nontrivial correction, even as τ→0, to the continuum spherical upper benchmark \(n^{-1}e^{-\tau^2/2} B(\tau)\). In the critical regime,
\[
p_n(\tau_n)\ \longrightarrow\
\frac{\lambda^m}{(2\pi)^{m/2}} H_m(\lambda).
\tag{6}
\]
For m=1 and 2, writing Ω for the centered regular interval or hexagon of volume one, the limit in (6) equals
\[
(2\pi)^{-m/2}\int_{\lambda\Omega} e^{-|x|^2/2}\,dx,
\tag{7}
\]
the standard m-dimensional Gaussian probability of a scaled optimal Euclidean cell. The success tends to zero if τ_n/s_n→0 and to one if τ_n/s_n→∞.

In the last regime a much finer statement holds. Let \(\Delta_m\) be the Euclidean optimal congruent-ball packing density in R^m and \(\omega_m\) the volume of its unit ball. Set
\[
b_m=2(\Delta_m/\omega_m)^{1/m}.
\]
Then
\[
\lim_{n\to\infty}\frac{\log e_n(\tau_n)}{(\tau_n/s_n)^2}
        =-b_m^2/8\qquad(\tau_n/s_n\to\infty).
\tag{8}
\]
This is a simultaneous n→∞ and SNR→∞ result, with no extra comparison of τ_n/s_n to \(\sqrt{\log n}\) required. It does not assert a sharp multiplicative prefactor for the error or a fixed-n equality classification.

In rank one there are only two possible signal directions. For n≥2 using both signs gives \(Z_n(\tau)=B(\tau)=2e^{\tau^2/2}\Phi(\tau)\) and \(p_n(\tau)=2\Phi(\tau)/n\) exactly. Thus n→∞ at fixed rank one has no spherical growth scale of the above kind.

## 2. Exponential angular loss and the low-energy regime

Let σ denote uniform probability on S^m and \(r_P(\theta)\) the nearest geodesic angle of θ to the code. As \(G=R\theta\) with independent radial and angular parts,
\[
M_P=R\cos r_P(\theta).
\]
For each τ, tilt the χ_d radial law by \(e^{\tau R}/B(\tau)\), and write \(\mathbb E_\tau\) for expectation under that law. Set
\[
a_\tau=\tau \mathbb E_\tau R=\tau B'(\tau)/B(\tau),\qquad
\ell_\tau(r)=\mathbb E_\tau[1-e^{-\tau R(1-\cos r)}].
\]
Then
\[
1-Z_n(\tau)/B(\tau)=\inf_P\int\ell_\tau(r_P)\,d\sigma.
\tag{9}
\]
The loss is nonnegative and nondecreasing on [0,π]. It has uniform bounds obtained from \(z-z^2/2\le1-e^{-z}\le z\) for z≥0:
\[
a_\tau (1-\cos r)-\tfrac12\tau^2\mathbb E_\tau R^2(1-\cos r)^2
       \le\ell_\tau(r)\le a_\tau(1-\cos r).
\tag{10}
\]
We need \(\mathbb E_\tau R^2/\mathbb E_\tau R\le C_d(1+\tau)\) uniformly on τ≥0. To verify it without assuming a moment asymptotic, the tilted radial density is proportional to \(r^{d-1}e^{-(r-\tau)^2/2}\) on r>0. By dominated convergence after r=τ+w, for every fixed integer j≥0,
\[
\frac{\int_0^\infty r^{d-1+j}e^{-(r-\tau)^2/2}dr}
     {\tau^{d-1+j}}\to\sqrt{2\pi} \quad(\tau\to\infty).
\tag{11}
\]
Indeed for τ≥1 the rescaled integrand is \(\mathbf1_{w>-\tau}(1+w/\tau)^{d-1+j}e^{-w^2/2}\), bounded in absolute value by \((1+|w|)^{d-1+j}e^{-w^2/2}\). Positive finite integrals are continuous on bounded τ ranges, so the ratio estimate follows. It also gives
\[
a_\tau\asymp_d \tau(1+\tau),
\tag{12}
\]
since the first tilted radial moment is positive continuous for τ≥0 and asymptotic to τ at infinity.

Use the classical spherical quantization theorem (Iacobelli arXiv:1412.4026 Theorem 1.4)
\[
\min_{|P|\le n}\int r_P^2\,d\sigma\sim Q_m s_n^{-2}.
\tag{13}
\]
Since 1−cos r≤r²/2, (10) immediately gives the upper bound on the minimum in (9), \((1+o(1))a_{\tau_n}Q_m/(2s_n^2)\).

For the lower bound, let τ_n/s_n→0 and take
\[
r_0=\eta_n/\max(1,\tau_n),\quad
\eta_n\downarrow0,\quad s_n r_0\to\infty.
\]
The choice is possible as in the companion's common-threshold proof. Taylor's formula \(1-\cos r=r^2/2+O(r^4)\), the uniform moment ratio above, and \(\tau_n(1+\tau_n)r_0^2=O(\eta_n^2)\) show by (10) that
\(\ell_{\tau_n}(r)\ge(1-o(1))a_{\tau_n}r^2/2\) uniformly for r≤r_0. Monotonicity extends this to
\[
\ell_{\tau_n}(r)\ge(1-o(1))a_{\tau_n}\min(r^2,r_0^2)/2
\quad(0\le r\le\pi).
\tag{14}
\]
For an optimal code, the already proved upper bound and (14) give \(\int\min(r_P^2,r_0^2)\,d\sigma=O(s_n^{-2})\). Add a maximal r_0-separated family in \(\{r_P>r_0\}\). Its disjoint radius-r_0/3 balls lie where \(r_P>2r_0/3\), so their number is at most \(C s_n^{-2} r_0^{-m-2}=o(n)\), by the sphere ball-volume estimate and \(s_n r_0\to\infty\). The enlarged code has squared nearest distance bounded by \(\min(r_P^2,r_0^2)\) everywhere. Therefore (13) with n+o(n) centers gives the lower bound \(Q_m(1-o(1))s_n^{-2}\) for that truncated integral. By (14) the minimum in (9) is asymptotic to \(a_{\tau_n}Q_m/(2s_n^2)\). Multiply by B(τ_n) to get (2).

No estimate divided by τ_n is lost when τ_n tends to zero: a_τ>0 for every positive τ, and the relative bounds (10), (14) are uniform. Equation (12) in particular shows that the relative deficit \(a_{\tau_n}/s_n^2\to0\) under the stated subcritical hypothesis.

The same proof applies to the first moment (mean width) by using the angular loss \(\mathbb E R\,(1-\cos r)\) directly, giving
\(\mathbb E R-\max_P\mathbb E M_P\sim Q_m \mathbb E R/(2s_n^2)\).
This is a classical quantization consequence rather than a new mean-width theorem.

## 3. Critical tilted radial concentration

From the tilted density calculation and (11), \(R/\tau\to1\) in probability under \(\mathbb E_\tau\) as τ→∞. For example the first and second moments of R/τ both tend to one by (11), implying L² convergence. Suppose \(\tau_n/s_n\to\lambda>0\). Then the normalized angular reward has a uniform radial limit:
\[
\sup_{0\le r\le\pi}
\left|\mathbb E_{\tau_n} e^{-\tau_n R(1-\cos r)}
           - e^{-\lambda^2s_n^2 r^2/2}\right|\to0.
\tag{15}
\]
To check it, restrict first to the tilted event \(|R/\tau_n-1|\le\epsilon\). On bounded \(\tau_n r\) the Taylor remainder in \(1-\cos r=r^2/2+O(r^4)\) contributes o(1) uniformly, and the coefficient perturbation \(\epsilon\) gives an error tending to zero as ε→0. For \(\tau_n r\) larger than a fixed T, use \(1-\cos r\ge2r^2/\pi^2\) on [0,π] and \(R/\tau_n\ge1-\epsilon\ge1/2\) to bound the first exponential by \(e^{-(\tau_n r)^2/\pi^2}\). The proposed limiting Gaussian is uniformly small there as T→∞. The tilted probability of the excluded event tends to zero for fixed ε. These facts, together with uniform multiplicative continuity of the Gaussian kernel when \(\tau_n/s_n\to\lambda\), prove (15).

The companion's compact-manifold nearest-center limit states that the optimal average of \(e^{-\lambda^2s_n^2 r_P^2/2}\) on S^m tends to H_m(λ). For clarity this is an all-pattern result, not a lattice assumption: the upper bound cuts scaled almost-isometric chart cubes into side-ℓ_n boxes with ℓ_n→∞ and ℓ_n/s_n→0, ignores a fixed-width face band using the Gaussian tail, and assembles the assigned centers in equal-sized slots of a flat torus. Its density tends at most to 1 as the distortion and uncovered area vanish. The lower bound restricts a fixed periodic motif of density <1 to the large chart boxes, integrates away from the small boundary margin, then sends the density up to 1. The profile's continuity follows by rescaling the period and all centers. This yields the exact variational limit without any minimizer topology requirement. Applying it to (15) and the identity in (9) proves (3).

## 4. Signal coding identity and critical success

For a code with equiprobable labels i=1,...,n, signal means \(\tau u_i\), and standard Gaussian noise, the Bayes/MAP correct probability, identical to maximum-likelihood decoding because priors agree, is
\[
p(P,\tau)=\frac1n\int_{\mathbb R^d}\max_i
             (2\pi)^{-d/2}e^{-|y-\tau u_i|^2/2}\,dy .
\]
This formula also holds with repeated codewords and arbitrary tie-breaking: among tied equal likelihoods any selected label has the same contribution to total success. Expand the square using |u_i|=1 to obtain \(p(P,\tau)=e^{-\tau^2/2}\mathbb E e^{\tau M_P}/n\). Optimizing proves (5).

By (11) with j=0 and the χ density constant \(c_d=2^{1-d/2}/\Gamma(d/2)\),
\[
B(\tau)=c_d e^{\tau^2/2}\int_0^\infty r^{d-1}e^{-(r-\tau)^2/2}dr
 \sim c_d\sqrt{2\pi}\,\tau^m e^{\tau^2/2}.
\tag{16}
\]
Use \(n=A s_n^m\), \(c_d\sqrt{2\pi}/A=(2\pi)^{-m/2}\), and (3) to obtain (6). Formula (7) follows directly from the interval and regular hexagon evaluations of H_m in the companion via Fejes Tóth's classical moment theorem. For subcritical amplitudes, the upper benchmark \(n^{-1}e^{-\tau^2/2}B(\tau)\) tends to zero: it is O(1/n) for bounded τ and asymptotic to a constant times \((\tau/s_n)^m\) for τ→∞. Along arbitrary sequences, these two cases apply by subdivision or the uniform bound \(e^{-\tau^2/2}B(\tau)\le C_d(1+\tau)^m\) from (11) and continuity. Equation (2) therefore gives its sharp small downward correction.

## 5. Packing at the increasing-code scale

We require the elementary local packing limit on the smooth sphere:
\[
\lim_{n\to\infty} \frac1n \operatorname{pack}(S^m,a/s_n)
       = (b_m/a)^m,\qquad a>0,
\tag{17}
\]
where pack is the largest cardinality of a set with pairwise geodesic distances at least the designated separation. Equivalently the best separation of n directions satisfies \(s_n\delta_n^*\to b_m\). This is the standard reduction of small-scale packing in a compact Riemannian manifold to Euclidean packing density. We detail a brief proof in the same box language as the companion.

One may define the Euclidean number density for separation one as the supremum of densities of cubically periodic one-separated center sets. It equals \(2^m\Delta_m/\omega_m=b_m^m\): any such periodic pattern is a packing of half-unit balls; conversely a large cube of any one-separated set can be made periodic by placing the cube in a concentric cell enlarged by two units on each side, ensuring separation across copies; its density loss tends to zero with cube size, which recovers the maximal ordinary Euclidean upper packing density. The same procedure also directly shows that if \(N_T(a)\) is the maximal cardinality of an a-separated finite set in a cube of side T, then
\[
\lim_{T\to\infty}T^{-m}N_T(a)=(b_m/a)^m.
\tag{18}
\]
The upper bound follows by periodizing the cube with padding 2a and using maximal periodic density. For the lower bound choose any periodic pattern approaching the supremal density and count its points in the cube: full period cells give their mean density up to an \(O(T^{m-1})\) boundary term with period fixed. Finally rescale distance a. This proof avoids assuming a lattice realizes the density.

Now scale S^m by s_n to volume n. Fix ε∈(0,1/10) and use a finite family of disjoint almost-isometric normal coordinate cubes with metric length factors 1±ε and total sphere area fraction at least 1−ε, constructed as in Section 5 of the companion. Coordinate volume in scaled charts is within factors (1±ε)^m of scaled sphere volume. For the upper packing bound, points at mutual scaled manifold distance at least a within any chart cube have Euclidean coordinate distances at least \(a/(1+\epsilon)\), by the straight segment within the cube. Their total count, by (18) with each chart scaled by s_n, is at most \(((1+\epsilon)b_m/a)^m\) times the combined coordinate volume plus o(n). For points outside or on boundaries of these cubes, disjoint geodesic balls of radius a/(3s_n) give a count O(εn)+o(n): they lie in a radius-a/(3s_n) neighborhood of the closed complement of the interiors, whose area tends to the complement area ≤ε A by continuity from above of finite measures (chart boundaries have zero volume). Each ball has area at least c_m(a/s_n)^m, where constants may depend on fixed a. Therefore \(\limsup\operatorname{pack}/n\le ((1+\epsilon)/(1-\epsilon))^m(b_m/a)^m+O(\epsilon)\); take ε→0.

For the lower bound, in each scaled chart cube take a Euclidean \(a/(1-\epsilon)\)-separated packing of asymptotic density \(((1-\epsilon)b_m/a)^m\), away from a boundary strip of coordinate width \(2a/(1-\epsilon)\) on every side. This is possible by (18) on the reduced cube whose side tends to infinity. Two points in the same chart interior either join by a path staying in that cube, whose scaled length is at least \((1-\epsilon)\) times their coordinate distance and hence at least a, or the path exits, in which case the initial path to the face already has scaled length at least 2a. A path between different chart cubes must also exit the first cube and has the same lower bound. Thus their union is truly a-separated in the scaled sphere metric. The combined coordinate volume divided by n is at least \((1-\epsilon)/(1+\epsilon)^m\), so (18) yields the matching lower bound after ε→0. This establishes (17).

In particular for every \(0<a<b_m\) and sufficiently large n there exists an n-direction code with separation at least a/s_n, by selecting n points from the larger packing guaranteed in (17). For each fixed \(a>b_m\), every such a/s_n-separated subset has at most \(((b_m/a)^m+o(1))n<n\) points. These two precise versions are all we use.

## 6. Sharp high-energy error exponent and high moment

Let \(\tau_n/s_n\to\infty\), and for the moment suppress the n index. For distinct labels i,j with angle θ, confusing j for the true i can happen only if
\[
|G+\tau u_i-\tau u_j|^2\le |G|^2,
\]
which is a one-dimensional Gaussian tail event of probability
\(\bar\Phi(\tau |u_i-u_j|/2)=\bar\Phi(\tau\sin(\theta/2))\).
For distinct means the likelihood tie has probability zero. Therefore maximum-likelihood error conditional on i is at most the sum of these pair tails over j≠i, and is at least any one such pair tail (because any strictly closer rival precludes correct output). For repeated directions we may choose uniform random tie-breaking, which has the same average Bayes success as deterministic tie-breaking. A true repeated label then has error at least 1/2, since even when its direction attains the maximum the tie comprises at least two labels. We allow that convention in the lower bound below.

For the upper bound on optimal error fix \(a<b_m\) positive and choose the n-direction \(a/s_n\)-separated code from Section 5. Put \(\delta=a/s_n\). For each i the number of directions with \(j\delta\le\theta<(j+1)\delta\) is O_m((j+1)^m), uniformly throughout the sphere, by disjoint radius-δ/3 spherical balls, as in the companion. Fix a small angular cutoff ε>0 and choose η(ε)→0 as ε→0 such that \(\sin(\theta/2)\ge (1-\eta(\epsilon))\theta/2\) for θ≤ε. Since \(\bar\Phi(x)\le e^{-x^2/2}\) for x≥0, the sum of pair tails with θ≤ε is at most
\[
C_m\sum_{j\ge1}(j+1)^m
     \exp[-(1-\eta(\epsilon))^2\tau_n^2\delta^2 j^2/8].
\tag{19}
\]
As \(T_n=\tau_n/s_n\to\infty\), the sum is at most \(C'_{m,a,\epsilon}\exp[-(1-\eta(\epsilon))^2a^2T_n^2/8]\): factor out its first exponential and bound the remaining series by a convergent Gaussian series for T_n≥1. Pairs with θ>ε contribute at most \(n e^{-\tau_n^2\sin^2(\epsilon/2)/2}\). Its logarithm divided by T_n² tends to −∞, since \(\tau_n^2=s_n^2 T_n^2\), \(s_n^2\) grows as a positive power of n, and \(\log n/(s_n^2 T_n^2)\to0\). Thus the upper bound holds uniformly in the true label i and after averaging:
\[
\limsup T_n^{-2}\log e_n(\tau_n)
      \le -(1-\eta(\epsilon))^2 a^2/8.
\]
Send ε→0 and a↑b_m to obtain \(\le-b_m^2/8\). In particular error tends to zero; (5) now proves (4).

For the opposite bound fix \(a>b_m\) and take any code. Call a label isolated if its distance to every other label exceeds a/s_n. All isolated labels are distinct and form an a/s_n-separated set; by (17) the number of such labels is at most \(((b_m/a)^m+o(1))n\). There are hence at least a fixed positive fraction \(c_a n\) nonisolated labels for all sufficiently large n, regardless of the code. For each nonisolated i there is another label with angle θ≤a/s_n. For distinct directions, the conditional error is at least \(\bar\Phi(\tau_n\sin(\theta/2))\ge\bar\Phi(\tau_n\sin(a/(2s_n)))\) for large n. For repeated codewords the uniform tie convention gives error ≥1/2, which is at least the same tail. Thus every code has average error at least
\[
c_a\bar\Phi(\tau_n\sin(a/(2s_n))).
\tag{20}
\]
The classical Gaussian tail relation \(\log\bar\Phi(x)\sim-x^2/2\) as x→∞, and \(\tau_n\sin(a/(2s_n))/T_n\to a/2\), show
\[
\liminf T_n^{-2}\log e_n(\tau_n)\ge -a^2/8 .
\]
Now send a↓b_m. This proves (8). Its crucial feature is that the lower bound uses a positive *fraction* of close-neighbor labels rather than a single closest pair, avoiding a potentially incorrect additive log n in a joint limit where T_n may grow arbitrarily slowly. The upper bound similarly uses packing-shell counting per label rather than a crude sum of n identical nearest-neighbor tails.

One may alternatively prove only (4) without the packing-density limit by the elementary moment inequality
\[
0\le\sum_i e^{\tau X_i}-\max_i e^{\tau X_i}
 \le \sum_{i<j}e^{\tau\min(X_i,X_j)}
 \le \sum_{i<j}e^{\tau(X_i+X_j)/2},
\]
where \(X_i=\langle G,u_i\rangle\). The expectation of the final summand is \(e^{\tau^2/2}e^{-\tau^2(1-\cos\theta_{ij})/4}\). An order-s_n^{-1} separated code with shell counting then gives \(Z_n(\tau_n)\ge(1-o(1))n e^{\tau_n^2/2}\); the opposite bound follows simply from the sum of individual moments. This direct argument corroborates (4), while (8) supplies the sharper density-dependent error exponent.

## 7. Prior results and scope

The two named source questions are Mulgund arXiv:2607.14087v4 Open Problem 8.2 (exponential moments and maximizing rank-constrained covariances) and arXiv:2609.28452v2 Problem 7.2 (common-threshold distribution), the latter treated in the companion. Both are originally finite-n questions; the present fixed-d increasing-n phase theorem determines the values asymptotically, not the exact finite-n optimum or whether each finite-n maximizing configuration depends on the tilt.

The low-energy constant rests on standard Riemannian quantization: Iacobelli, arXiv:1412.4026 Theorem 1.4, and Gruber, *Optimum quantization and its applications*, Adv. Math. 186 (2004), 456–497, with fixed-k local moments and polytopal approximation antecedents. The intermediate curve in dimensions one and two is evaluated by the classical gap/Fejes Tóth moment theorem (Gruber, *A short analytic proof of Fejes Tóth's theorem on sums of moments*, author's PDF https://www.dmg.tuwien.ac.at/gruber/gruber_arbeiten/short1.pdf). The general Euclidean packing density, Gaussian pair-error bound and exact maximum-likelihood moment identity are classical tools.

A particularly relevant current antecedent is N. Zlatanov, *Beyond Minimum Distance: The Optimal Leading Coefficient in the High-SNR Error-Probability Expansion for AWGN Spherical Codes*, arXiv:2608.25805 (https://arxiv.org/abs/2608.25805), treating fixed code count and ambient dimension in the SNR→∞ limit, including optimization varying with SNR and sharp multiplicative coefficients. Their problem is distinct from a simultaneous n→∞ fixed-d limit with arbitrarily slowly growing \(\tau_n/s_n\). Our exponent argument does not claim a sharper fixed-n leading coefficient, nor any novelty for the standard principle that minimum distance controls the fixed-cardinality high-SNR exponent. N. Zlatanov, *Random Spherical Codes at High SNR: Error Transitions, Fixed-Error Data Rates, and Converse Gaps*, arXiv:2607.14768v2 (https://arxiv.org/abs/2607.14768), directly treats fixed dimension and increasing code size at high SNR, with an exact random-ensemble error transition and leading data-rate prelog optimality relative to deterministic equal-energy converse bounds. Thus the critical scale itself is an explicit existing antecedent. Our distinct results concern the deterministic optimum profile, its low-energy correction and its packing-controlled high-energy exponent. Also classical finite-dimensional infinite-constellation / unconstrained-power coding work, e.g. A. Ingber, R. Zamir and M. Feder, *Finite Dimensional Infinite Constellations*, IEEE Trans. Inf. Theory 59 (2013), 1630–1656, arXiv:1103.0171, studies density versus decoding error in Euclidean space; the exact compact-sphere, equal-energy transition here uses its own periodic variational profile and dimensional normalization.

No claim is made about unequal priors, varying per-signal energy, feedback, non-Gaussian noise, or practical apparatus. The precise contributions are the uniform moving-amplitude sharp low-energy correction, the universal thermodynamic critical success curve, and the sharp joint large-code/high-SNR logarithmic error with no uncontrolled log n term.
