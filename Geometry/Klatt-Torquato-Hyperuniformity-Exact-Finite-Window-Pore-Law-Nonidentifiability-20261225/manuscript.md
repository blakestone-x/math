# Exact finite-window and pore-size nonidentifiability of hyperuniformity

Research candidate, 25 December 2026. Author-side proof and exact finite tests, not yet independently audited. No claim of experimental material validation, novelty priority, external peer review or resolution of every necessary-condition question.

## Abstract

For every dimension and every prescribed observation diameter, we construct two stationary, translation-ergodic, genuinely random simple point processes with the same intensity, a common deterministic hard core, a common deterministic covering radius, and exactly the same restriction law on every observation region of that diameter. In fact, the nonhyperuniform process is fixed while the hyperuniform process varies with the prescribed diameter. The two processes have identical complete void nearest-point and equal-sphere pore-size distributions (not just finitely many moments). Yet their number variances in Euclidean balls are respectively of exact surface and volume orders, with explicit difference formula and asymptotics. Consequently, no universally valid characterization of hyperuniformity from the complete pore-size distribution alone exists within stationary ergodic hard-sphere packings. Nor is a uniformly consistent finite-window test possible over that unrestricted class with common hard core, covering radius and intensity. We also give the analogous bounds for occupied-volume fluctuations. The construction uses distant paired Bernoulli occupation, a deterministic lattice backbone and randomized spatial phase.

## 1. Source and exact scope

M. A. Klatt and S. Torquato, *Characterization of Maximally Random Jammed Sphere Packings: II. Correlation Functions and Density Fluctuations*, Phys. Rev. E 94 (2016), 022152, DOI 10.1103/PhysRevE.94.022152, arXiv:1608.01984v2 (6 September 2016), conclusion p. 17, paragraph beginning with the pore-size distribution, asks whether nontrivial necessary and/or sufficient conditions for hyperuniformity can be based on the pore-size distribution. The authors already point out that finite covering radius is insufficient and suggest a Poisson–lattice superposition. Our result strengthens the obstruction: two hard-core ensembles with exactly equal **whole** pore-size distribution and completely equal observation laws on arbitrarily large prescribed finite windows can have opposite hyperuniformity. We do not assert that every possible pore-size distribution is realizable both ways, or that there are no particular nontrivial necessary conditions or sufficient conditions on special subclasses. The exact necessary-and-sufficient full-law identification question is negatively settled by the example. The source also discusses finite-sample testing; the minimax impossibility here concerns a uniformly valid test over an unrestricted class, not a pointwise consistent procedure under mixing, modeling, or quantitative spectral assumptions.

The source primarily studies physical three-dimensional MRJ and equilibrium ensembles; our theorem covers ordinary stationary ergodic mathematical hard-sphere packings in all dimensions, including dimension three. We neither claim MRJ or equilibrium status for these ensembles nor infer distinct transport coefficients or material properties. In particular a hard-core packing need not be jammed.

## 2. Definitions and main result

Write \(B_R=\{x\in\mathbb R^d:\|x\|\le R\}\), \(v_d=|B_1|\), with \(v_0=1\). A simple locally finite point process \(X\) is stationary if its law is invariant under every spatial translation, and translation-ergodic if every invariant event has probability zero or one. Its intensity \(\rho\) is determined by \(\mathbb E N_X(W)=\rho|W|\) for bounded Borel sets \(W\), where \(N_X(W)\) is the number of points in \(W\). We use the spherical definition in the source: hyperuniformity means \(\operatorname{Var}N_X(B_R)=o(R^d)\). Class I below means number variance of order \(R^{d-1}\) in balls, including order one when \(d=1\).

The contact distance is \(D_X=\inf_{x\in X}\|x\|\). For congruent nonoverlapping radius-\(r\) balls centered at \(X\), the void pore distance is the conditional law of \(D_X-r\) given \(D_X>r\); its survival function is
\[
 F_{X,r}(t)=\frac{\mathbb P(D_X>r+t)}{\mathbb P(D_X>r)},\qquad t\ge 0.
\]
The source uses the equivalent void exclusion probability and its normalized derivative when a density is desired. Boundary equality has probability zero by stationarity and uniform phase. Pore definition is meaningful when void volume fraction is positive.

**Theorem 1.** Fix any integer \(d\ge1\), any observation diameter \(A>0\), and any \(0<r<1/4\). There exist stationary translation-ergodic simple point processes \(H_A,Z\) on \(\mathbb R^d\) with the following properties.

1. Both have intensity \(3/2\), minimum separation at least \(1/2\), and covering radius at most \(\sqrt d/2\), independent of \(A\). The process \(Z\) does not depend on \(A\).
2. For every bounded Borel \(W\) with diameter at most \(A\), \(H_A\cap W\) and \(Z\cap W\) have the same probability law as random point configurations. This includes arbitrary finite unions within that diameter and exact equality of all corresponding finite local statistics, not approximate simulation agreement.
3. The entire contact distance distributions agree. Therefore for every admitted radius \(r\), the congruent-sphere void pore laws agree and the intensities and packing fractions agree. In particular the pore law of \(H_A\) is independent of \(A\). The random occupied subsets restricted to any \(W\) of diameter at most \(A\) also have identical law, by the choice of separation in the construction.
4. \(\operatorname{Var}N_{H_A}(B_R)=\Theta(R^{d-1})\), whereas
\[
\lim_{R\to\infty}\frac{\operatorname{Var}N_Z(B_R)}{|B_R|}=\frac14.
\]
More precisely, for the integer \(M>A+\max(1,\sqrt d)\) used below and **every** bounded Borel set \(W\), their exact count variance difference is
\[
 \operatorname{Var}N_Z(W)-\operatorname{Var}N_{H_A}(W)
    =\frac14|W\cap(W-Me_1)|.
 \tag{1}
\]
The exact conditional-fluctuation contribution to the hyperuniform variance in \(B_R\) is \(\frac14\{v_dR^d-|B_R\cap(B_R-Me_1)|\}\sim \frac14Mv_{d-1}R^{d-1}\).
5. Let \(V_X(W)\) be occupied volume in \(W\) of the nonoverlapping radius-\(r\) spheres. Then \(\operatorname{Var}V_{H_A}(B_R)=O(R^{d-1})\), and
\[
\lim_{R\to\infty}\frac{\operatorname{Var}V_Z(B_R)}{|B_R|}
 =\frac{(v_dr^d)^2}{4}.
\]
These are volume fluctuations of the actual two-phase packing, not a count-to-material extrapolation.

## 3. Explicit construction, stationarity and local law

Let \(L=\mathbb Z^d\) be the permanently occupied backbone and let \(a=(1/2,\ldots,1/2)\) and \(L'=a+\mathbb Z^d\) be optional sites. Choose integer \(M>A+\max(1,\sqrt d)\). Partition optional labels \(z\in\mathbb Z^d\) into two-element pairs, using first coordinate modulo \(2M\). For \(z_1\bmod 2M\in\{0,\ldots,M-1\}\), pair \(z\) with \(z+Me_1\). Thus every label belongs to exactly one pair, and paired sites are always at distance \(M\). Let \(\mathcal P\) be this countable deterministic set of unordered pairs. For each pair independently choose one of its two optional sites by a fair coin. The resulting collection of occupied optional sites is called the paired process. For the second process, occupy each optional site independently by a fair coin, without the pair constraint. In both models include all backbone sites.

Finally translate every point by the same random vector \(U\), independent of the coins, uniform in the rectangle \(Q=[0,2M)\times[0,1)^{d-1}\). Define \(H_A\) from the paired process and \(Z\) from independent occupations. In \(Z\), the shift modulo \(\mathbb Z^d\) is uniform in the unit cube and any integer shift merely permutes iid coins. Thus its law is independent of \(M\).

For the paired model, the translations in \(\Gamma=2M\mathbb Z\times\mathbb Z^{d-1}\) preserve the pairs and act by shifts on iid finite collections of \(M\) coin labels per \(\Gamma\)-cell. The unshifted coin process is invariant and ergodic for this lattice action. For the independent model the same holds with \(2M\) independent bits per cell. The full random-phase models are stationary: adding an arbitrary translation \(t\) changes \(U\) to the uniform phase \((U+t)\bmod\Gamma\) and applies a \(\Gamma\)-shift to the coins. The latter has unchanged law independent of phase, even when the shift index is a function of phase. To verify ergodicity without assuming independence of spatial phase events, let an invariant event be pulled back to the product of the phase and coin spaces. Invariance under the countable subgroup \(\Gamma\) implies that for almost every fixed phase its section is invariant under the Bernoulli lattice shifts and has conditional probability either zero or one. That conditional probability, as a measurable function of phase, is unchanged almost everywhere under every \(t\), by full translation invariance and invariance of the coin law. A function on a compact torus invariant almost everywhere for every translation is constant almost everywhere: for example apply Fubini to the equality under Haar-a.e. translation and average. Its values are zero or one, giving full translation ergodicity.

The backbone and optional lattice are unit-density disjoint lattices, whose mutual distance is at least \(\sqrt d/2\ge1/2\). Every point in space is within distance \(\sqrt d/2\) of a backbone site. Each optional site has occupation probability exactly \(1/2\) for either model. Averaging the shifted intensity of the union yields \(1+1/2=3/2\). This proves clause 1.

For a fixed phase \(U=u\), there are only finitely many optional sites inside the bounded set \(W\). If \(\operatorname{diam}(W)<M\), this set contains at most one endpoint of each pair. In the paired model all its occupations are therefore independent fair bits, exactly the same law as in the independent model. The deterministic backbone inside \(W\) is identical. Conditional law equality holds for every such \(u\), and integrating the common shift proves clause 2. The argument also applies to any region of diameter strictly less than \(M\).

For \(s\ge\sqrt d/2\), \(\mathbb P(D_X>s)=0\) for both models. For \(0\le s<\sqrt d/2\), the ball \(B_s\) has diameter at most \(\sqrt d<M\); the event of having no center in \(B_s\) has equal probability for both models by the preceding restriction-law argument. Thus the complete contact distance laws agree. Nonoverlap and intensity imply \(\mathbb P(D_X\le r)=(3/2)v_dr^d<1\): the probability is the mean of the number of centers in \(B_r\), which is at most one, and a nonempty open region remains uncovered within each fundamental cube since \(r<1/4\). For instance the point \((1/2,0,\ldots,0)\) is away from all possible centers for \(d\ge2\); for \(d=1\), the point \(1/4\) is away from both integer and half-integer sites. The same statement holds in a neighborhood. The pore survival functions agree by the ratio definition; any corresponding densities, moments and support endpoints agree whenever defined.

For occupied material in \(W\), only centers in \(W+B_r\) (or its closure) can matter. This region has diameter at most \(A+2r<M\), so its full center law agrees. The material restriction is a deterministic measurable function of those centers. This proves all clause 3 assertions.

## 4. Exact variance formulas and sharp spherical orders

For a bounded Borel set \(W\), condition on \(U=u\). Let \(n_0\) and \(n_1\) be the respective counts of backbone and possible optional sites in \(W\). Let \(b\) be the number of optional pairs with both endpoints in \(W\), and \(s=n_1-2b\) the number of pairs with exactly one endpoint inside \(W\).

The conditional mean of both counts is \(m(u)=n_0+n_1/2\). In the independent model the conditional variance is \(n_1/4\). In the paired model, each complete pair contributes exactly one point irrespective of its coin; the single-endpoint contributions from distinct pairs are independent fair Bernoulli variables, giving conditional variance \(s/4\). Thus their conditional variance difference is \(b/2\).

The possible optional sites have density one on averaging the common shift, so \(\mathbb E n_1=|W|\). The set of first endpoints of pairs has density \(1/2\) and is periodic under \(\Gamma\). A complete pair is counted exactly when its first endpoint lies in \(W\cap(W-Me_1)\). Averaging a translated periodic point pattern over its fundamental cell integrates to its density times Lebesgue volume; this follows directly by integrating the sum of indicators over the cell and tiling space. Consequently \(\mathbb E b=|W\cap(W-Me_1)|/2\). The law of total variance now yields the two exact formulas
\[
 \operatorname{Var}N_Z(W)=\operatorname{Var}_U m(U)+|W|/4,\qquad
 \operatorname{Var}N_{H_A}(W)=\operatorname{Var}_U m(U)
    +\frac14\bigl(|W|-|W\cap(W-Me_1)|\bigr).
 \tag{2}
\]
Their difference is (1). These formulas also identify the precise large-scale information hidden from finite observations.

For spheres, the mean-phase term satisfies \(\operatorname{Var}_U m(U)=O_d(R^{d-1})\) as \(R\to\infty\). Here is the standard Fourier argument to include the boundary scale rigorously. The mean-phase count is the sum of the shifted unit-lattice count and half of a second shifted unit-lattice count. It is \(\mathbb Z^d\)-periodic in \(u\), so uniform phase on \(Q\) is equivalent to uniform phase on \([0,1)^d\). For \(k\in\mathbb Z^d\), its Fourier coefficient is
\[
 \widehat{\mathbf1_{B_R}}(k)(1+\tfrac12 e^{2\pi i k\cdot a})
\]
up to a choice of sign convention, irrelevant to magnitude. The zero coefficient is \((3/2)|B_R|\). By Parseval and the ball Fourier transform, for \(R\ge1\) and \(k\ne0\),
\[
 |\widehat{\mathbf1_{B_R}}(k)|
 = R^{d/2}\|k\|^{-d/2}|J_{d/2}(2\pi R\|k\|)|
 \le C_d R^{(d-1)/2}\|k\|^{-(d+1)/2}.
\]
The displayed transform uses \(\widehat f(k)=\int e^{-2\pi i k\cdot x}f(x)\,dx\); the Bessel bound is the classical fixed-order large-argument estimate \(J_\nu(t)=O_\nu(t^{-1/2})\) for \(t\ge1\). The lattice sum of \(\|k\|^{-d-1}\) converges by shell grouping. Squaring, summing and using \(|1+\tfrac12e^{2\pi ik\cdot a}|\le3/2\) proves the stated bound. It works also when \(d=1\), where the count differs by at most one from its mean for each unit-lattice contribution.

For the overlap term, slice perpendicular to \(e_1\); at transverse coordinate \(z\in\mathbb R^{d-1}\) with \(\|z\|<R\), both balls give intervals of length \(2\sqrt{R^2-\|z\|^2}\) with centers distance \(M\) apart. The deficit of their overlap relative to the first interval is its length or \(M\), whichever is less. Hence
\[
 |B_R|-|B_R\cap(B_R-Me_1)|
 =\int_{\|z\|<R}\min\{M,2\sqrt{R^2-\|z\|^2}\}\,dz.
\]
Rescale \(z=Rw\), divide by \(R^{d-1}\), and apply dominated convergence on the unit transverse ball to obtain limit \(M v_{d-1}>0\), including \(d=1\) where there is just one slice and the expression equals \(\min(M,2R)\). In particular the conditional variance term of the paired model is asymptotic to \(Mv_{d-1}R^{d-1}/4\). Formula (2) and the nonnegative mean-phase variance give the asserted \(\Theta(R^{d-1})\) (all constants may depend on fixed \(M,d\)); the independent model divided by \(|B_R|\) tends to \(1/4\). This proves clause 4.

## 5. Actual occupied-volume fluctuations

Write \(c_r=v_dr^d\), and define \(f_R(x)=|B_R\cap (x+B_r)|=(\mathbf1_{B_R}*\mathbf1_{B_r})(x)\). Nonoverlap implies
\[
 V_X(B_R)=\sum_{x\in X} f_R(x).
\]
As before the phase mean term is the weighted shifted lattice sum with Fourier coefficients \((1+\frac12e^{2\pi i k\cdot a})\widehat{\mathbf1_{B_R}}(k)\widehat{\mathbf1_{B_r}}(k)\). As \(|\widehat{\mathbf1_{B_r}}|\le c_r\), the same argument proves its variance \(O_{d,r}(R^{d-1})\).

Given phase, the independent optional contributions have conditional variance \(\frac14\sum_{y\in L'+u}f_R(y)^2\); averaging gives \(\frac14\int f_R(x)^2dx\). Since \(f_R=c_r\) on \(B_{R-r}\) and \(0\le f_R\le c_r\), with support in \(B_{R+r}\), this integral divided by \(|B_R|\) tends to \(c_r^2\).

A paired optional site at \(y\) and \(y+Me_1\) contributes one of \(f_R(y),f_R(y+Me_1)\) with equal probability. Its conditional variance is \((f_R(y)-f_R(y+Me_1))^2/4\). Average over first endpoints of density \(1/2\) to obtain the exact conditional term
\[
 \frac18\int_{\mathbb R^d}(f_R(x)-f_R(x+Me_1))^2\,dx.
\]
For \(R>r+M\) the integrand vanishes when \(\|x\|\le R-r-M\) (both values equal \(c_r\)) and when \(\|x\|>R+r+M\) (both zero). It is at most \(c_r^2\), giving \(O_{M,d,r}(R^{d-1})\) by the volume difference of the two spherical boundaries. Adding the phase mean variance yields the claim in clause 5. This is sufficient for the physical volume-fraction definition (divide occupied volume by observation volume for the local volume fraction).

More generally, for any bounded compactly supported real test function \(f\), counts in sections 4 and 5 are instances of the exact identity
\[
 \operatorname{Var}\Bigl(\sum_{x\in Z}f(x)\Bigr)-
 \operatorname{Var}\Bigl(\sum_{x\in H_A}f(x)\Bigr)
 =\frac14\int_{\mathbb R^d}f(x)f(x+Me_1)\,dx.
 \tag{3}
\]
Indeed the independent conditional average is \(\frac14\int f^2\), the paired one is \(\frac18\int(f(x)-f(x+Me_1))^2\), and the common phase variance cancels. This gives an exact covariance-based difference for arbitrary observation functions, with no asymptotic approximation.

## 6. Consequences for identifiability and experiment design

First, equality of the complete pore distribution does not imply equality of hyperuniformity status. This remains true even if all observations additionally specify intensity, hard-core lower bound, covering-radius upper bound, and radius of the monodisperse spheres. The theorem is stronger than the source's suggested finite-covering-radius counterexample. In our two ensembles both void laws are exactly the same; no statistic of this entire one-point distribution can distinguish them.

Second, fix a bounded observation window \(W\), and let \(\varphi\) be any measurable randomized test taking input the entire center configuration (or entire occupied material) in \(W\), with output probability of declaring hyperuniformity in \([0,1]\). Choose \(A\ge\operatorname{diam}(W)\). The sample law is identical under \(H_A\) and \(Z\), hence \(\mathbb E_{H_A}\varphi=\mathbb E_Z\varphi\). The sum of the false-negative probability under \(H_A\) and false-positive probability under \(Z\) is exactly one. With equal prior weights any classifier's error is exactly one half. The same argument applies to any finite number of independent copies of such observations. Multiple windows on the same realization may distinguish the two if the union reaches the pair separation; when their entire union has bounded diameter, choose \(M\) larger and the impossibility persists.

It follows that, for any increasing sequence of finite observation windows \(W_n\), a family of tests cannot converge uniformly to zero error over the class of all stationary ergodic hard-core packings with our **fixed** intensity, common radius-\(1/2\) hard-core bound and common covering bound. For each \(n\), choose the corresponding \(H_{A_n}\) with \(A_n\) the diameter of \(W_n\); the nonhyperuniform alternative \(Z\) is the same for all \(n\). In particular any test having uniformly controlled type-I error \(\alpha<1\) over that hyperuniform class cannot have power exceeding \(\alpha\) against this fixed nonhyperuniform \(Z\) at any finite \(n\). This does not rule out a test having pointwise asymptotic level on each fixed process under additional assumptions; the paired process changes with \(n\).

Third, \(H_{A}\) converges locally in distribution to the fixed nonhyperuniform \(Z\) as \(A\to\infty\), while their exact pore distributions remain equal for every \(A\). This gives a simple closed-form obstruction to passing hyperuniformity through local weak convergence, even with uniform deterministic separation and covering bounds and constant intensity. A genuine asymptotic property depends on scales not bounded by the measurement protocol.

An optional isotropic version for the same conclusions is obtained by rotating either ensemble independently by a Haar-uniform orthogonal transformation. Stationarity and local equality persist, the pore law is rotation-invariant, and ball-count and ball-volume variances are unchanged. This extension does not in general preserve translation ergodicity because orientation may be globally detectable; Theorem 1 instead supplies the translation-ergodic version with fixed lattice orientation. We make no claim of simultaneous isotropy and translation ergodicity.

## 7. Prior-work checks and distinctions

Primary source verified directly on 25 December 2026: arXiv:1608.01984v2 PDF conclusion p. 17, source DOI above; the preceding paragraph discusses pointwise empirical hyperuniformity assessment from spectral density, and the following paragraphs address number fluctuations and finite windows. The source has the explicit pore-size necessary/sufficient question and the finite-covering-radius example. We have preserved the distinction between exact full-law classification and the separate open question about existence of some individual necessary or sufficient criteria.

Closest prior for the general conceptual idea: M. A. Klatt, G. Last and D. Yogeshwaran, *Hyperuniform and rigid stable matchings*, Random Structures & Algorithms 57 (2020), 439–473, DOI 10.1002/rsa.20923, arXiv:1810.00265. Their stable partial matching constructs hyperuniform and number-rigid point processes locally resembling a Poisson process as intensities approach equality. That is strong prior for arbitrary approximate finite-window resemblance, and already warns that local appearance does not determine long-range order. The present exact construction requires neither a matching existence theorem nor a limiting intensity adjustment: the complete restriction laws at every bounded prescribed diameter are equal, the intensity is fixed, both center processes have uniform deterministic hard core and covering bounds, and the entire pore law agrees independently of the observation diameter. The exact-likelihood finite-window conclusion above concerns those stronger equalities.

S. Torquato and F. H. Stillinger, *Local density fluctuations, hyperuniformity, and order metrics*, Phys. Rev. E 68 (2003), 041113, DOI 10.1103/PhysRevE.68.041113, arXiv:cond-mat/0311532, is prior for the number variance criterion and periodic-lattice surface-scale Fourier formulas, which we use rather than claim new. S. Torquato, *Hyperuniform states of matter*, Phys. Rep. 745 (2018), 1–95, DOI 10.1016/j.physrep.2018.03.001, reviews the three classes, volume fluctuations and anisotropy. A. Gabrielli and S. Torquato, *Voronoi and void statistics for superhomogeneous point processes*, Phys. Rev. E 70 (2004), 041105, DOI 10.1103/PhysRevE.70.041105, arXiv:cond-mat/0405115, already showed that voids of arbitrarily large size can occur in hyperuniform systems and suggested heuristic criteria from void statistics. Those prior examples do not establish exact equality of the entirety of the void law between the opposite hyperuniformity classes as here.

The more recent *A genuine test for hyperuniformity*, arXiv:2210.12790, has hypotheses for limiting multivariate Gaussian fluctuations and tests under those hypotheses. Our minimax obstruction is not a contradiction: it excludes uniform inference over the entire unrestricted hard-core class, not appropriately specified asymptotic inference over a smaller model class or pointwise level statements. Likewise, the stable matching and perturbed-lattice literature already gives a wide variety of hyperuniform and nonhyperuniform systems with different large-scale behavior and similar local appearance. The Bernoulli-pair mechanism itself is elementary and is not claimed to be new in probability; the exact joint package of observations and asymptotics is the specific candidate contribution.

Indexed search terms on 25 December 2026: hyperuniform same pore size distribution; equal void exclusion probability with different hyperuniformity; finite-window indistinguishability of hyperuniform and nonhyperuniform point process; paired occupation hyperuniform; testing impossibility; hyperuniform hard spheres and pore-size criteria. The primary stable matching, perturbation, point-process diagnostics, pore-size and source papers were identified, but no exact matching theorem was found in the indexed results. A separate direct World Research State gate by the research prior-checking worker returned zero hits for exact 1608.01984, title/summary “pore size hyperuniformity”, and full text “pore size hyperuniform nonhyperuniform identical”; this is only a provisional check, not proof of novelty. LeftToSolve and other databases are not exhaustively covered by this evidence. Priority remains provisional pending independent literature scrutiny.

## 8. Reproducible finite sanity check

The accompanying Python file checks the finite occupancy identities by exhaustive enumeration of the independent Bernoulli and paired Bernoulli spaces for random finite optional-label sets across dimensions 1–3 and M=1–4. It uses rational arithmetic for moments and complete probability laws. The recorded run performed 288 tests, including 197 windows with no complete pair whose entire count distributions matched exactly, and found zero discrepancies. This is a regression check; the general formulas above follow from the explicit proof and do not depend on enumerations or simulation.

Run `python check_pair.py` with Python 3 (standard library only).
