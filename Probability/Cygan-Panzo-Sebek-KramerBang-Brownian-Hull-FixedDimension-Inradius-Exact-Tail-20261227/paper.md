# Exact small-inradius exponent and inverse-inradius exponential moment threshold for Brownian convex hulls, all fixed dimensions

Candidate for independent mathematical and source review, 27 December 2026. Source program: Wojciech Cygan, Hugo Panzo, Stjepan Šebek, *Bounds on the size of the convex hull of planar Brownian motion and related inverse processes*, J. Korean Math. Soc. 62 (2025), 1265–1295, DOI 10.4134/JKMS.j240444, arXiv:2307.09440. Latest closely related primary: David Kramer-Bang, Hugo Panzo, Stjepan Šebek, *Improved bounds on the inradius and inverse inradius process of the convex hull of planar Brownian motion*, arXiv:2607.26944v1 (29 July 2026), https://arxiv.org/pdf/2607.26944, physical p.2 Eq. (1) specifies the strict-exceedance inverse, and its introduction and Theorems 1.1 onward improve explicit first/second moment bounds. Here we address the exact large-time tail of that inverse, not improve their numerical first/second moment bounds. The source papers study the free-center inradius, not the largest ball centered at the origin. No claim that they explicitly conjectured the numerical tail constant.

Related Panzo–Socher, *Bounds on some geometric functionals of high dimensional Brownian convex hulls and their inverse processes*, Canadian Mathematical Bulletin 69 (2026), 222–235, arXiv:2407.08712, leaves matching growing-dimension inradius moment order to future investigation. The separate internal Dec26 high-dimension manuscript (public repository immutable commit b58d985cbb3742b02c69248faf6e6182e6d53b9e, Probability/Panzo-Socher-HighDimensional-Brownian-Hull-Exact-Diameter-Circumradius-Laws-20261226/inradius.md) already gives the sharp order and nonsharp exponential tails. The present theorem is instead the exact sharp coefficient at fixed dimension, by a different argument. It does not determine the leading growing-dimension expected inradius constant.

## 1. The complete fixed-dimension tail and inverse phase

Let d≥1 be fixed, Σ a positive definite d×d covariance matrix and m=λ_min(Σ)>0. Let X^j=Σ^(1/2) B^j for independent standard d-dimensional Brownian motions B^j started at zero. In the following fixed-horizon theorem, each path j may instead be an independent standard Brownian bridge from zero to zero, with covariance obtained by the same linear transform, on its own fixed time interval [0,T_j], T_j>0. Let K be the convex hull of the union of their traces, j=1,…,N, where N≥1 is fixed. Write r(K) for the free-center Euclidean inradius:
\[
r(K)=\max\{a\ge0:\exists c,\ c+a\overline B_d\subseteq K\}.
\]
Then for either strict or nonstrict inequality,
\[
\boxed{\lim_{\varepsilon\downarrow0}\varepsilon^2\log\mathbb P(r(K)\le \varepsilon)
=-\frac{\pi^2 m}{8}\sum_{j=1}^N T_j.}\tag{1}
\]
The logarithmic coefficient is dimension-independent at fixed d but is not uniform when d,N,T_j or Σ vary in the limit.

For the rest of the theorem take all N processes to be actual independent motions, started at zero, run together until time t. Put R(t)=r(\operatorname{conv}\bigcup_j X^j[0,t]) and, following the exact source,
\[
\Theta(y)=\inf\{t\ge0:R(t)>y\},\qquad y>0.
\]
Define a=N m π²/8. Then
\[
\lim_{t\to\infty}\frac1t\log\mathbb P(\Theta(y)>t)=-\frac{a}{y^2},\qquad
\mathbb E e^{q\Theta(y)/y^2}<\infty\iff q<a,\tag{2}
\]
for real q, including divergence at the critical endpoint q=a. The inverse marginal identity \(\Theta(y)\overset d=y^2\Theta(1)\) uses scaling and continuity, with no assertion of independent inverse increments. All positive inverse moments are finite, and their exact factorial-scale high-moment growth is
\[
\lim_{p\to\infty}\left(\frac{\mathbb E [\Theta(y)^p]}{\Gamma(p+1)}\right)^{1/p}
=\frac{y^2}{a}.\tag{3}
\]
In particular the inverse-moment bound extends far beyond the source's first/second moments. The statement does not give an exact Laplace transform or finite moments themselves.

There is also a sharp almost-sure lower-envelope law, including its inverse counterpart:
\[
\boxed{\liminf_{t\to\infty}\sqrt{\frac{\log\log t}{t}}\,R(t)=\sqrt a,\qquad
\limsup_{y\to\infty}\frac{\Theta(y)}{y^2\log\log y}=\frac1a.}\tag{4}
\]
The constants are those of the rare slab-confinement event, not the small-radius of the origin-centered ball. The case N=1,Σ=I gives π/√8 and 8/π². If Σ is singular, the full ambient inradius is identically zero (so the inverse is infinite); no positive threshold claim applies in that case. The proof below also covers d=1, where inradius is half the range and classical range laws already imply the corresponding special case.

## 2. Finite support certificate for arbitrary convex hull

For any nonempty compact convex K in \(\mathbb R^d\), its support function is h_K(u)=max_{x∈K}u·x for u on the unit sphere. Inclusion of a ball is equivalent to \(c\cdot u+r\le h_K(u)\) for every u. Therefore the function \(g(c)=\min_{|u|=1}(h_K(u)-u\cdot c)\) has maximum r(K) attained at a center c∈K; every active unit u has \(h_K(u)=u\cdot c+r(K)\). For a full-dimensional K this follows from compactness of K and maximizing the continuous distance-to-boundary function; for a lower-dimensional K, r=0 and any c∈K attains 0 because there is a support plane through all K. Outside K, g(c)<0 by separation. This formula also proves |r(K)−r(L)|≤d_H(K,L) for arbitrary compact convex K,L: the support functions differ by at most Hausdorff distance uniformly, and take maxima over all centers.

The active unit normals have zero in their convex hull. Otherwise strict separation from zero gives v with u·v≥δ>0 on the compact active set. A small shift of c to c−h v increases each active margin, and by continuity also all margins in a neighborhood of the active set. The complement has a fixed positive slack above the minimum and remains above it for sufficiently small h. This contradicts maximality of g(c). Carathéodory's theorem now gives normals u_1,…,u_k, 1≤k≤d+1, and weights w_i≥0, Σ_i w_i=1 with Σ_i w_i u_i=0 and
\[
h_i:=h_K(u_i)=u_i\cdot c+r(K),\qquad \sum_i w_i h_i=r(K).\tag{5}
\]
The supporting halfspaces u_i·x≤h_i contain K. Their intersection need not be bounded; nevertheless (5) certifies that no inscribed ball has radius above r(K), since a weighted sum of its necessary plane distances gives exactly r(K) as an upper bound. Zero-weight planes can be discarded. We do not need uniqueness or smoothness of the incenter or smoothness of ∂K.

## 3. Finite deterministic family of encompassing domains at the exact scale

First take Σ=I. Fix positive ε, δ with ε small and δ fixed in (0,1), and fix a large dimension/horizon-dependent constant C. Set M=C/ε. Restrict to the event all traces lie in the closed Euclidean ball of radius M. Suppose r(K)≤ε. Then (5) gives k≤d+1, |h_i|≤M, and Σ w_i h_i≤ε.

Choose a finite η-net of the Euclidean unit sphere with \(\eta=\delta\varepsilon/(10M)\), cardinal at most \((1+2/\eta)^d\), and a mesh of width \(\delta\varepsilon/10\) on [−M−1,M+1] (include endpoints or extend by one step). Approximate u_i by v_i in the net. For each i round \(h_i+M\eta+\delta\varepsilon/10\) upwards to the next mesh value b_i. Thus
\[
b_i-h_i\in[M\eta+\delta\varepsilon/10,\,M\eta+2\delta\varepsilon/10].
\]
For every x∈K, v_i·x≤h_i+Mη<b_i. Define the bounded open convex domain
\[
D=\{x:|x|<2M,\ v_i\cdot x<b_i\ (1\le i\le k)\}.
\]
It contains K strictly. Its inradius is at most \((1+\delta)\varepsilon\). Indeed, any open ball of radius s in D has center z with |z|<2M and v_i·z+s≤b_i for each i. Hence
\[
s\le\sum_iw_i(b_i-v_i\cdot z)
\le r(K)+(M\eta+2\delta\varepsilon/10)+2M\eta
\le(1+\delta)\varepsilon.
\]
The weights need not be enumerated or approximated; they are used only to certify the inradius bound on at least one enumerated domain. Enumerate all net/mesh tuples of size at most d+1 and keep only the nonempty domains with inradius at most (1+δ)ε. Their total number is polynomial in ε^-1, because η is a fixed multiple of ε² and the offset mesh has \(O(M/(\delta\varepsilon))=O(\varepsilon^{-2})\) entries. All domains have volume at most κ_d(2M)^d. This is the key distinction from a net of arbitrary convex bodies, whose metric entropy would be much too large at this scale. The deterministic family is finite; there is no probabilistic conditioning on random supports or random incenter.

For d=1 use the sphere consisting of ±1 and the same argument.

## 4. Exact spectral upper bound

Use the classical Hersch–Protter theorem for the principal Dirichlet eigenvalue of a bounded open convex set D (generator −Δ convention):
\[
\lambda_1(D)\ge\frac{\pi^2}{4r(D)^2}.\tag{6}
\]
Hersch proved the planar case and Protter the higher-dimensional case; for a direct modern primary exposition see Lorenzo Brasco, *On principal frequencies and inradius in convex sets*, Bruno Pini Math. Anal. Semin. 9 (2018), 78–101, Eq. (3) and discussion physical p.3, https://mathematicalanalysis.unibo.it/article/download/8945/8866. The bound applies to arbitrary bounded open convex sets, not just smooth or strictly convex ones. It is sharp along increasingly long slabs. The factor 1/2 for Brownian generator Δ/2 is essential.

For an actual standard d-dimensional Brownian motion and t>ε², let \(\tau_D\) be first exit. By the Markov property, killed heat-kernel domination by the free Gaussian kernel, Cauchy–Schwarz, and the exact L² Dirichlet semigroup norm,
\[
\mathbb P_0(\tau_D>t)
=\langle p_D(\varepsilon^2,0,\cdot),e^{(t-\varepsilon^2)\Delta_D/2}\mathbf 1_D\rangle
\le (4\pi\varepsilon^2)^{-d/4}|D|^{1/2}
\exp[-\lambda_1(D)(t-\varepsilon^2)/2].
\tag{7}
\]
If 0∉D the relevant survival event is empty. These estimates are standard killed semigroup facts for bounded open domains; convexity also ensures the ordinary boundary is regular for Brownian exit, although the kernel domination and operator bound do not require smoothness. In particular, no principal eigenfunction prefactor estimate uniform in D is being silently assumed.

For a standard Brownian bridge from 0 to 0 of length t>2ε², the killed bridge survival probability equals p_D(t,0,0)/p_{\mathbb R^d}(t,0,0). Apply the two-time semigroup identity with smoothing ε² at both endpoints and the same L² contraction:
\[
\mathbb P^{\mathrm{br},t}_{0,0}(\tau_D>t)
\le (2\pi t)^{d/2}(4\pi\varepsilon^2)^{-d/2}
\exp[-\lambda_1(D)(t-2\varepsilon^2)/2].
\tag{8}
\]
The bridge identity follows by conditioning the endpoint density of killed Brownian motion; D open convex, start/end interior, exit time and standard bridge event match. One may equivalently derive it by the usual Doob bridge kernel and taking the terminal time limit. Strict containment from Section 3 avoids any issue at boundary hitting.

For a retained D, (6) supplies \(\lambda_1(D)\ge\pi^2/(4(1+\delta)^2\varepsilon^2)\). Apply (7) or (8) to each independent path at its fixed horizon; multiply probabilities; use |D|≤κ_d(2M)^d. For all sufficiently small ε this is bounded by a polynomial in ε^-1 times
\[
\exp\left[-\frac{\pi^2}{8(1+\delta)^2\varepsilon^2}\sum_j T_j\right].
\]
Terms from the smoothing times are bounded constants depending only on fixed parameters after using the eigenvalue lower bound (apply it to each positive \(T_j-\varepsilon^2\) or \(T_j-2\varepsilon^2\) before splitting the exponent). Union over the polynomial number of domains gives the same logarithmic coefficient.

The omitted event, a path reaching beyond M=C/ε, has probability at most \(C_1\exp(-c_1 M^2)\) for some constants depending only on fixed d,N,T_j. For a motion, use the union over coordinate absolute maxima and the one-dimensional reflection bound. For a bridge of length T, use its law \(B_s-(s/T)B_T\) and \(\sup |\mathrm{bridge}|\le 2\sup|B|\). Choose C so that \(c_1 C^2>\pi^2\sum T_j/8\). This ensures that the omitted event cannot change the upper exponential coefficient. Thus
\[
\limsup_{\varepsilon\downarrow0}\varepsilon^2\log\mathbb P(r(K)\le\varepsilon)
\le-\frac{\pi^2}{8(1+\delta)^2}\sum_jT_j.
\]
Let δ↓0. This proof works for all shapes, including skinny hulls of arbitrarily large aspect ratio; a bound on diameter at scale ε would wrongly omit the very trajectories generating the sharp event.

## 5. Exact slab lower and covariance change

For Σ=I, confine all first coordinates to the open interval (−ε,ε), without restricting any other coordinate. The hull is then in that open slab; compactness of each trace and finiteness of N give a strictly smaller maximal slab half-width, so r(K)<ε. The one-dimensional killed heat kernel on (−1,1) has first eigenvalue π²/4 and positive eigenfunction cos(πx/2) with unit L² norm. Scaling time by ε^-2 gives, for each fixed T>0,
\[
\mathbb P_0\left(\sup_{s\le T}|B_s|<\varepsilon\right)
=\frac4\pi e^{-\pi^2 T/(8\varepsilon^2)}(1+o(1)).
\tag{9}
\]
For bridges the diagonal heat-kernel ratio is
\[
\mathbb P^{\mathrm{br},T}_{0,0}\left(\sup_{s\le T}|B_s|<\varepsilon\right)
=\frac{\sqrt{2\pi T}}{\varepsilon}e^{-\pi^2 T/(8\varepsilon^2)}(1+o(1)).
\tag{10}
\]
The constants follow directly by integration or diagonal evaluation of the first even eigenfunction, the remaining eigenvalues strictly larger. Independence gives matching lower coefficient, including for strict r(K)<ε.

For common positive definite Σ=AA^* with A=Σ^(1/2), the hull K=AK_0 where K_0 denotes the corresponding standard-process hull. Every inscribed ball of K_0 of radius r maps to an ellipsoid containing a ball of radius √m r. Thus r(K)≥√m r(K_0), giving the upper probability bound by applying the isotropic theorem at ε/√m. In an eigenvector direction of Σ for eigenvalue m, all path projections are independent standard one-dimensional motions or bridges multiplied by √m. Confine them to (−ε,ε) to get precisely the lower coefficient multiplied by m. This proves (1) for all stated fixed covariances. Nothing requires joint independence of internal quadratures after the transform, only independence of the separate trajectories.

## 6. Inverse probabilities, critical moment, and all high moments

The path hull varies continuously in Hausdorff distance with time, by uniform continuity of paths on compact time intervals. Section 2 shows R(t) is continuous, and hull inclusion makes it nondecreasing. For the strict-exceedance inverse convention the exact equivalence \(\{\Theta(y)<t\}=\{R(t)>y\}\) holds: continuity and nondecrease give strict exceedance before t iff R(t)>y. For the tail event needed here, it suffices to use the valid sandwich
\[
\{R(t)<y\}\subseteq\{\Theta(y)>t\}\subseteq\{R(t)\le y\}.\tag{11}
\]
It is unnecessary to assume no atoms at a threshold or that R(t) is strictly increasing. Joint Brownian scaling gives \(R(t)\overset d=\sqrt t\,R(1)\) and the inverse marginal \(\Theta(y)\overset d=y^2\Theta(1)\). Applying (1) with T_j=1 to (11) proves the first limit in (2), and also almost-sure finiteness of Θ(y).

Let Λ=a/y². For every positive q< a, the tail estimate gives integrability of exp(qΘ(y)/y²) by the tail integration identity for a nonnegative random variable. For q>a divergence follows similarly. At equality use the stronger exact slab lower from (9), with ε=y/√(mt), and N independent motions, to obtain for all sufficiently large t
\[
\mathbb P(\Theta(y)>t)\ge c\,e^{-\Lambda t}
\]
with c>0 fixed. Hence the integral \(\int_0^\infty \Lambda e^{\Lambda t}\mathbb P(\Theta(y)>t)\,dt\) diverges. For q≤0 finiteness is immediate. This is the sharp threshold in (2), not just a radius of convergence inferred with no critical-endpoint check.

Finally, for every η∈(0,Λ) there are finite positive constants c_η,C_η such that, for all t≥0,
\[
c_\eta e^{-(\Lambda+\eta)t}\le\mathbb P(\Theta(y)>t)\le C_\eta e^{-(\Lambda-\eta)t}.
\]
The large-t bounds follow from (2), and small-t ones from monotonicity and strictly positive slab survival. Integrate \(p t^{p-1}\) for p>0 and use the gamma integral. Take p-th roots, divide by \(\Gamma(p+1)^{1/p}\), then let η↓0 to prove (3). In particular this adds exact high-order normalized growth of all negative inradius moments by the inverse scaling law, but not closed formulas for particular moments.

## 7. Sharp lower-envelope law and inverse LIL

Write a=Nπ²m/8. For c<√a choose q>1 sufficiently close to one that \(q c^2<a\). Choose also c' with \(\sqrt q\,c<c'<\sqrt a\). By (1) and scaling, along t_n=q^n,
\[
\mathbb P\big(R(t_n)\le c'\sqrt{t_n/\log\log t_n}\big)
\le \exp[-(a/c'^2+o(1))\log\log t_n].
\]
Since \(\log\log(q^n)=\log n+O(1)\) and a/c'^2>1, this series is summable. Almost surely for all sufficiently large n the normalized radius at t_n is above c'. Monotonicity of R and the ratio of the neighboring normalizing factors, tending to √q, then give \(R(t)>c\sqrt{t/\log\log t}\) for all sufficiently large real t. Countably many c↑√a prove the lower bound on the liminf in (4).

For the opposite bound project onto any fixed unit eigenvector of Σ with eigenvalue m. Denote the N resulting independent scalar Brownian motions of variance m by W^j. The hull inradius is at most the largest absolute projected location:
\(R(t)\le \max_j\sup_{s\le t}|W^j(s)|\).
For N=1 the classical Chung LIL already gives the desired upper liminf; for general N we give the direct independent-block proof. Fix c>√a and choose c_0∈(√a,c). Set t_n=n^n for n≥2 and \(b_n=\sqrt{t_n/\log\log t_n}\). The usual Brownian upper-envelope LIL implies
\[
\max_j\sup_{s\le t_{n-1}}|W^j(s)|=O(\sqrt{t_{n-1}\log\log t_{n-1}})=o(b_n)
\quad\text{a.s.}
\]
Indeed t_{n-1}/t_n≤1/n, and the ratio is \(O((\log n)/\sqrt n)\). The events
\[
\max_j\sup_{0\le u\le t_n-t_{n-1}}
|W^j(t_{n-1}+u)-W^j(t_{n-1})|<c_0 b_n
\]
are independent in n, as they depend on disjoint increments. From (9), scaling (now with the horizon tending to infinity, equivalently scale to unit interval), their probabilities are
\[
\exp[-(a/c_0^2+o(1))\log\log t_n]
=(n\log n)^{-a/c_0^2+o(1)}.
\]
Since a/c_0²<1 the series diverges. The second Borel–Cantelli lemma gives infinitely many successes almost surely. The earlier-prefix supremum is o(b_n), so on those successes eventually R(t_n)≤c b_n. Countably many c↓√a prove the upper bound and equality.

For inverse transfer let \(f(t)=\sqrt{t/\log\log t}\), increasing for all sufficiently large t. On the probability-one event of the just-proved forward law, R(t)≥c f(t) eventually for every c<√a, and R(t)→∞. The ordinary Brownian upper-envelope LIL also gives \(R(t)=O(\sqrt{t\log\log t})\). Thus both lower and upper bounds imply \(\log\log R(t)/\log\log t\to1\). If s=Θ(y), continuity and nondecrease imply R(s)=y for all y>0 for which s finite, even if a plateau ends at s. Since s→∞ as y→∞, eventually \(y\ge c f(s)\), and
\[
\limsup_{y\to\infty}\frac{\Theta(y)}{y^2\log\log y}\le 1/c^2.
\]
Let c↑√a. Conversely choose \(t_n\to\infty\) along the forward liminf and y_n=R(t_n)→∞. The strict inverse satisfies Θ(y_n)≥t_n by monotonicity. The same log-log comparison gives
\[
\limsup_{y\to\infty}\frac{\Theta(y)}{y^2\log\log y}
\ge\lim_{n\to\infty}\frac{t_n}{R(t_n)^2\log\log R(t_n)}=1/a.
\]
This proves the second law in (4). No joint independent-increment assertion for Θ is made; the independence used was actual disjoint Brownian time blocks.

## 8. Prior-aware disposition

Direct source CPS arXiv2307.09440 physical p.7 discusses inverse inradius bounds by two-stage range/radial-slit exits, and physical p.8 Eq. (20) gives the exact inverse range law (one-dimensional special case is prior). Latest KPS arXiv2607.26944v1 physical p.2 Eq. (1) exact strict inverse, mean/variance bounds and hourglass method; physical p.10 explicitly remarks that the coordinate-range upper bound extends to every dimension, not that a sharp lower-tail coefficient is obtained. Author Panzo's publication list https://sites.google.com/view/hugopanzo/publications-and-preprints confirms the latest KPS preprint and related 2026 works. Classical Hersch–Protter inequality and Carathéodory, killed heat kernels and usual/Chung LIL are all prior. Khoshnevisan and later Cygan–Sandrić–Šebek–Wade intrinsic-volume upper-envelope LIL (arXiv:2307.10027) concern different scaling/functionals; an inradius lower-envelope does not follow from Strassen's upper-envelope law. Mukherjee–Smith, Phys. Rev. E 109 (2024) 044120, arXiv:2311.08193 already derives sharp left tails for area/perimeter by disk confinement, and corresponding prior is not claimed here. The free-center inradius thin-slab mechanism is different from disk confinement. Search of current public repository for exact source IDs, authors, inradius and lower-tail terms returned the known Dec26 Panzo–Socher high-dimensional order manuscript cited above, but not the present fixed-dimension coefficient. Conventional and indexed specialist archive exact-source/claim searches found no equivalent sharp fixed-dimension inradius/inverse exponential moment/LIL theorem; this is not exhaustive direct archive or priority certification. The theorem is a new candidate related to explicit source quantities, not a claim to have solved all source questions. No public edits or external review claims.
