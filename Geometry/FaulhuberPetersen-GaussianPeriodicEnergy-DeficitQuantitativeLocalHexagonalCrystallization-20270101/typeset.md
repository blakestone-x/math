# Energy-deficit local hexagonal crystallization for periodic planar Gaussian systems

## 1. Exact statement and scope

Let \(A\) be the density-one triangular lattice in \(\mathbb R^2\) and \(\ell=(2/\sqrt3)^{1/2}\) its shortest vector length. Let C be any simple periodic set of density one, expressed as \(N\) distinct classes modulo a period lattice \(L\) of area \(N\). Its per-particle Gaussian energy at parameter \(a>0\) is
\[
 E_a(C)=\frac1N\sum_{i,j=1}^N\sum_{v\in L}'e^{-\pi a|x_i-x_j+v|^2},
\]
where only \(i=j,v=0\) is excluded. Let \(\Delta=E_a(C)-E_a(A)\).

**Theorem.** Conditional on the sharp Gaussian auxiliary certificate in OpenAI family 090, for every fixed a>0 there exist \(c_a,C_a>0\) such that whenever \(0<\Delta<c_a\), all but at most \(C_aN\Delta^{1/6}\) particle classes have the following property in the lifted periodic configuration: their closed ball of radius \(1.1\ell\) contains exactly the center and six neighbors, and these six difference vectors can be matched in cyclic order to the six shortest vectors of some rotated copy of A with Euclidean errors at most \(C_a\ell\Delta^{1/6}\). The constants are uniform over all period lattices and N. The same statement holds for any nonzero positive completely monotone mixture with finite energy, where \(\Delta\) is the corresponding energy difference and constants depend on the mixture. It holds also for the canonically regularized periodic Riesz energy at every s>0 (including finite part at s=2) and for periodic logarithmic energy, with \(\Delta\) the corresponding self-image-corrected energy difference.

At \(\Delta=0\), exact periodic uniqueness is already known from Faulhuber–Petersen, *Uniqueness of the hexagonal lattice's universal optimality*, arXiv:2611.06278, Theorem 1.2(B), Corollary 1.5, which use the OAI auxiliary theorem; we explicitly credit this prior and make no first uniqueness claim. Their Lemma 4.2 and proof record precisely the short-distance slack positivity underlying our quantitative estimate. The new conclusion is the uniform quantitative local crystallization bound for a single fixed Gaussian and mixtures, rather than a repeated equality theorem, or a global displacement/strain rigidity claim.

Inputs: OpenAI, *Universal optimality of the triangular lattice*, September 23, 2026, family 090, Theorem 2.1, quantitative proof of Lemma 5.2, Lemma 6.2 and (6.5), primary https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Universal-optimality-of-the-triangular-lattice-September-23-2026/paper.pdf . The quantitative short-slack bound below is directly obtained from their positive half-gap margins, also reconstructed in Faulhuber–Petersen, arXiv:2611.06278, Lemma 4.2 proof p. 8, https://arxiv.org/pdf/2611.06278 . We use that certified inequality as a stated input, not a new verification of its computer-assisted parts.

Related quantitative Coulomb rigidity is explicitly developed in *Rigidity of the Abrikosov lattice*, arXiv:2612.10083, December 2026, https://arxiv.org/abs/2612.10083 , Theorem 2.10 (energy-excess bound for ill-behaved Voronoi cells and regular-cell deviations in rectangular periodic Coulomb systems), together with Korn-type estimates, small strain, and compatible periodic uniqueness. Its quantitative Voronoi control is prior in that specific Coulomb setting; the present result treats one Gaussian and arbitrary period shapes, and the variables controlling the cell defects differ. Dave Goel, *Gruber's Hexagonal Conjecture Holds on Spheres and Fails on Disks*, Hexagon:2612.02883v2, https://hexagonmath.org/pdf/2612.02883v2 , Theorem 5.7 and Corollary 5.8, proves qualitative local crystallization for asymptotically sharp curved-manifold energies. Our statement is for periodic Euclidean configurations, with a direct quantitative rate for any single Gaussian gap. We do not claim a first local crystallization theorem in the Coulomb or curved-manifold settings. The exponent 1/6 is an explicit proven bound, not asserted sharp.

## 2. A uniform quantitative short-pair estimate

Write \(G_a(x)=e^{-\pi a|x|^2}\). The cited OAI Gaussian certificate gives radial Schwartz \(f_a\le G_a\), \(\widehat f_a\ge0\), with the sharp triangular contacts, so \(\widehat f_a(0)-f_a(0)=E_a(A)\). Its actual half-gap inequalities (as stated explicitly in Faulhuber–Petersen Lemma 4.2 Steps 2–3) give, for the direct parameter a≥1 and normalized coordinate \(s=|x|^2/\ell^2\), both normalized direct and Fourier slacks at least 0.000888 on [0,1/2], and their divided difference by (s−1)² at least 0.000888 on [1/2,1). In their scaling
\[
  G_a-f_a=ke^{-k}e^{-\pi h s}(T_k-H_1)(s),\quad
 \widehat f_a=ke^{-k}e^{-\pi h s}H_2(s),\qquad
 h=2/5,\ k=\pi(a\ell^2-h)>2.36 .
\]
Thus the direct slack \(G_a-f_a\) and the Fourier slack are bounded below by \(b_a(1-s)^2\) for \(0\le s<1\), with \(b_a>0\). The constant is uniformly positive on compact parameter intervals in [1,∞), since the displayed prefactor has a positive minimum on such intervals and 0≤s≤1. For 0<a<1, the OAI reciprocal Fourier complement (6.4), and Faulhuber–Petersen Step 4, gives
\[
G_a-f_a=a^{-1}\widehat f_{1/a}.
\]
So the same direct short-slack bound holds, uniformly positive on every compact interval in (0,∞), crossing a=1 if necessary. No claim that the auxiliary functions depend measurably on a is needed for the estimates below.

Periodized Poisson summation for the Schwartz f_a gives
\[
 E_{f_a}(C)+f_a(0)
 =\frac1{N|L|}\sum_{w\in L^*}\widehat f_a(w)
     \left|\sum_{i=1}^N e^{2\pi i w\cdot x_i}\right|^2
 \ge \widehat f_a(0),
\]
using |L|=N, the zero Fourier mode and nonnegative coefficients. Hence the energy gap controls the sum of all direct nonnegative pair slacks:
\[
\Delta\ge\frac1N\sum_{i,j,v}'\big(G_a-f_a\big)(x_i-x_j+v).
\tag{1}
\]
Let \(d_i\) be the nearest Euclidean distance of the representative \(x_i\) to any other lifted particle (including its own nonzero period images), and define
\[
 \delta_i=(1-d_i^2/\ell^2)_+\in[0,1).
\]
If \(d_i<\ell\), choose one minimizing pair out of the i-th sum (one exists for a simple periodic set); if not, δ_i=0. By (1) and the short-slack lower bound,
\[
 \sum_{i=1}^N \delta_i^2\le C_a N\Delta,\qquad
 \sum_i\delta_i\le C_aN\sqrt\Delta .
\tag{2}
\]
This handles very close or clustered particles without a global separation assumption. It also handles short same-particle periodic images, since these terms were not excluded.

For mixtures, Bernstein's theorem represents a nonnegative completely monotone function of squared distance as a positive Gaussian mixture. Finite energy of A rules out a positive constant term, and a nonzero measure has positive mass on some compact parameter interval in (0,∞). By Tonelli and nonnegativity of every Gaussian gap,
\(\Delta_{\rm mix}=\int\Delta_a\,d\eta(a)\). The uniform-positive short-slack constant on that chosen compact interval gives (2) with a new constant. We integrate the scalar inequality in (2), not a choice of Fourier functions, so no measurable selection is required.

For the Riesz and logarithmic energies, the exact heat comparison in the critical periodic energy companion (and OAI090 Lemma 8.2 when 0≤s<2) gives the self-image-corrected energy difference at fixed real s>0 as
\[
 \frac{\pi^{s/2}}{\Gamma(s/2)}
 \int_0^\infty\big(E_a(C)-E_a(A)\big)a^{s/2-1}\,da .
\tag{3}
\]
Here at s=2 read the finite-part difference (the poles cancel); the formula is just Mellin comparison, continued across the individual pole, because the Gaussian difference decays exponentially at both ends after the usual Poisson normalization. For s=0 the logarithmic difference is a positive multiple of the same integral with weight da/a (the precise factor depends on using \(-\log|x|\) or \(-2\log|x|\)). Since every weight is strictly positive on a compact interval, the identical argument gives (2). Configuration-independent self or background constants cannot be ignored in a comparison between different period lattices; (3) is stated with the self-image correction precisely for this reason.

The remainder of the proof will use only (2), periodicity, and elementary planar geometry. Write C for constants that may depend on the fixed energy and the standard triangular scale, never on N or period shape.

## 3. Voronoi area defect with variable inradii

Every lifted point has a bounded convex polygonal Voronoi cell \(P_i\) around it (the full periodic set is relatively dense for each fixed period). Denote its area by \(A_i\), number of actual sides by \(m_i\ge3\), and move its center to zero. Over a period cell the areas sum to N. Also
\[
 \sum_{i=1}^N m_i\le6N.
\tag{4}
\]
Indeed the periodic Voronoi tiling induces a finite cell decomposition of the flat torus, with N faces. Interiors of the lifted cells inject into the quotient, and one counts edges, vertices and sides with their quotient incidences and multiplicities, allowing loops or identified vertices. Every vertex has valence at least three after dropping artificial degree-two collinear vertices. Euler characteristic zero gives \(V-E+N=0\); the valence inequality \(3V\le2E\) implies \(E\le3N\), and the side count is \(2E\). Degenerate Voronoi vertices of higher valence only improve the inequality.

For a bounded polygon with m actual sides and containing a centered disk of radius r, its area is at least
\[
r^2\varphi(m),\qquad \varphi(m)=m\tan(\pi/m).
\tag{5}
\]
For the proof let the outward unit normals be in cyclic order with successive angles θ_j∈(0,π) summing to 2π. The upper bound π holds because the normals positively span the plane, otherwise the polygon would be unbounded in an orthogonal direction. Each supporting line has distance ≥r from zero. Move the lines inward to distance r, preserving normal directions; the tangential polygon is contained in the original, and all its lines are active because each touches the disk at a point strictly inside all the other halfplanes. Its area is \(r^2\sum_j\tan(\theta_j/2)\) by the right-triangle side decomposition. Jensen gives (5), and equality requires all angles equal and all lines at distance r. The latter condition follows from strict area monotonicity of enlarging any active tangential side.

For our variable geometry set \(r_*=\ell/2\) and \(r_i=r_*\sqrt{1-\delta_i}=\min(d_i,\ell)/2\). Each Voronoi supporting side divides the given point and one other site by their perpendicular bisector, so its distance from the center is ≥d_i/2 and the cell contains the radius-r_i disk. Therefore the intrinsic shape deficit
\[
 D_i=A_i-r_i^2\varphi(m_i)
\]
is nonnegative. The function \(\varphi(x)=x\tan(\pi/x)\) on x≥3 is strictly decreasing and strictly convex: with u=π/x,
\(\varphi'(x)=\tan u-u\sec^2u<0\), and
\(\varphi''(x)=2u^2\sec^2u\tan u/x>0\).
Consequently
\[
 c_0:=\inf_{m\in\mathbb Z,\ m\ge3,\ m\ne6}
 [\varphi(m)-\varphi(6)-\varphi'(6)(m-6)]>0
\]
by strictness on finite values and divergence of the tangent deficit as m→∞ (φ bounded and slope negative). Also \(r_*^2\varphi(6)=1\) and \(\varphi(m)\le\varphi(3)\).

Using \(\sum_iA_i=N\), split
\[
 N=\sum_iD_i+
       r_*^2\sum_i\varphi(m_i)
       -r_*^2\sum_i\delta_i\varphi(m_i).
\]
The tangent inequality and (4) give
\(\sum_i\varphi(m_i)\ge N\varphi(6)+c_0\#\{i:m_i\ne6\}\), because the term \(\varphi'(6)\sum_i(m_i-6)\) is nonnegative. Therefore
\[
 \sum_iD_i+c_1\#\{i:m_i\ne6\}
 \le r_*^2\varphi(3)\sum_i\delta_i
 \le C N\sqrt\Delta,
\qquad c_1=r_*^2c_0>0 .
\tag{6}
\]
This is a deterministic area-budget stability lemma with variable inradii. In particular we did not remove particles and thereby introduce a covering-density error.

## 4. Shape control of a nearly extremal hexagonal Voronoi cell

Suppose \(m_i=6\), \(\delta_i\le\tau\) and \(D_i\le\tau^2\), where τ>0 is sufficiently small. Then \(r_i=r_*+O(\tau)\) and is bounded below by a fixed positive constant. As above let the six supporting normals have gaps θ_j and let \(P_0\) be their radius-r_i tangent polygon.

First the angles deviate by O(τ) from π/3. Indeed the exact tangent-polygon area and containment give
\[
0\le r_i^2\sum_j\tan(\theta_j/2)
       -r_i^2\varphi(6)\le D_i\le\tau^2 .
\]
The function \(T(\theta)=\tan(\theta/2)\) is strictly convex on (0,π). Its tangent deficit at θ₀=π/3 is bounded below by a fixed positive constant times \((\theta-\theta_0)^2\) for all θ∈[0,π): divide by that square, extend continuously at θ₀ using its positive second derivative, note positivity at zero and divergence at π, and take the positive infimum. Since the angle sum fixes the tangent linear term, we obtain
\(\sum_j(\theta_j-\pi/3)^2\le C\tau^2\).
Aligning the first normal with a reference direction, all six normals consequently deviate in angle by O(τ) from the directions of a regular hexagon.

Next each side distance \(h_j\) of the actual polygon from its center satisfies \(h_j-r_i=O(\tau^2)\). Here is a direct area argument. For small τ the angular separation of any two distinct normals is at least π/4. At the midpoint \(r_i n_j\) of the j-th tangent support, every other tangent halfplane has slack at least \(r_i(1-\cos(\pi/4))\). Fix a small absolute c>0. The rectangle
\[
 r_i n_j+u n_j+v n_j^\perp,\qquad
 0<u<\min(h_j-r_i,c r_i),\quad |v|<c r_i
\]
then satisfies all other tangent constraints (by the slack, choosing c sufficiently small), and the actual j-th support constraint. It lies in the actual polygon outside \(P_0\), and has area \(2c r_i\min(h_j-r_i,c r_i)\). Since \(|P_i|-|P_0|\le D_i\), this area is at most τ². As r_i is uniformly bounded below and τ small, the minimum cannot be \(c r_i\), so \(h_j-r_i\le C\tau^2\).

The six sides of a Voronoi polygon correspond to six distinct neighboring sites of the lifted set, with difference vectors \(2h_j n_j\). The preceding estimates show that after a rotation these vectors equal the regular triangular shortest-vector hexagon up to \(C\ell\tau\) in Euclidean distance, with their cyclic order. In particular each lies at distance between \((1-C\tau)\ell\) and \((1+C\tau)\ell\) from the center. This argument does not require that the period quotient distinguish all six sites; the local statement is about the actual lifted periodic configuration.

## 5. Counting exceptional sites and excluding additional close neighbors

Assume 0<Δ sufficiently small and choose \(\tau=\Delta^{1/6}\). Call a site initially good if \(m_i=6,\ \delta_i\le\tau,\ D_i\le\tau^2\). By (2),(6), the fraction of site classes failing one or more of these is at most
\[
 C\left(\sqrt\Delta+\frac{\Delta}{\tau^2}
                   +\frac{\sqrt\Delta}{\tau^2}\right)
 \le C\Delta^{1/6}.
\tag{7}
\]
The local hexagon described above exists about every initially good site.

A further small exceptional set ensures the six sites are exactly the neighbors in the stated radius. Call a site short-bad if \(\delta_i>\tau\), regardless of its Voronoi polygon. There are at most \(CN\Delta/\tau^2\) such classes by (2). Exclude each initially good site having any short-bad lifted site within distance \(2\ell\). The initially good sites themselves are pairwise separated by at least \(\ell\sqrt{1-\tau}\), because their nearest distance has this lower bound. A fixed disk of radius \(2\ell\) can contain at most an absolute constant number of initially good lifted sites: their disjoint disks of half that minimum separation fit into a slightly larger disk, giving the area bound. Thus each short-bad class excludes at most an absolute constant number of initially good classes. This latter assertion uses periodicity explicitly: if a good representative lies near any translated copy of a fixed bad representative, translate the pair back so that an image of the good representative lies in the fixed disk about the bad representative; the finite packing bound counts all distinct classes as well. Consequently the added exceptional fraction is \(O(\Delta/\tau^2)=O(\Delta^{2/3})\), negligible compared to (7).

For a nonexcluded initially good site centered at 0, its six Voronoi neighbors all lie within \(1.1\ell\) for sufficiently small τ. If an additional different site y lies in the same closed ball, its distance from 0 is at least \(\ell\sqrt{1-\tau}\). Its direction is within angle \(\pi/6+O(\tau)\) of some one of the six approximately regular neighbor directions. Its distance to that neighbor z is then at most \(0.8\ell\) for all sufficiently small τ: at τ=0, for \(|y|/\ell\in[1,1.1]\), the squared distance bound is
\[
 (|y|/\ell)^2+1-2(|y|/\ell)\cos(\pi/6)
 \le 1.21+1-2(1.1)\cos(\pi/6)<0.31,
\]
with the maximum on this interval at 1.1 (or check endpoints), and continuity absorbs the O(τ) errors. Both y and z are within \(2\ell\) of the good center, so neither is short-bad. Their mutual distance must therefore be at least \(\ell\sqrt{1-\tau}>0.8\ell\), contradiction. Thus no additional site lies in the radius-\(1.1\ell\) ball.

Combining this argument with (7) and the local geometric errors proves the theorem. The rate is uniform over all finite periodic sets and all their period shapes, since the only period-dependent step was the exact Euler identity on the torus; every metric estimate in Sections 3–5 is a local fixed-scale estimate.

## 6. Conclusion

The short-distance certificate already implies exact periodic uniqueness, as prior work explicitly proved. The added implication is quantitative: a single small Gaussian energy deficit controls the second moment of the local compression deficits; the planar Voronoi area budget converts this into a bound on the average tangential-polygon defect and the number of nonhexagonal cells; local area rigidity and a simple short-bad exclusion yield explicit \(O(\Delta^{1/6})\) geometry and exceptional fraction. No global common orientation, strain estimate, defect-free minimizer at incompatible period, or sharpness of the exponent is asserted. 
