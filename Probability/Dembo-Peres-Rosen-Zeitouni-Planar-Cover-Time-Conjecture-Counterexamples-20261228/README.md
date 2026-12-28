# Periodic planar cover times: exact counterexamples to DPRZ §9

Internally audited theorem, 28 December 2026. Two independent mathematical/source cold audits, director reconstruction, and direct live WRS/Diderot priority checks completed. Not an external priority claim.

[Five-page manuscript (PDF)](Planar-Cover-Times.pdf) · [LaTeX source](Planar-Cover-Times.tex) · [Stronger infimum upper bounds: factor 2/d for named degrees](Extremal-Upper-Infimum.md) · [Exact matching infimum in the fixed-periodic planar class](Periodic-Conductivity-Determinant-Exact-Infimum.md) · [44 Lean polygon/dual-energy results](PolygonDFT-Lean/README.md)

**Follow-up proposal, 28 December 2026.** [Sharp cover times on planar graphs and surfaces](Sharp-Surface-Law/README.md) proposes the matching lower bound for all planar graphs at the named degree caps, addresses a conjecture of Jonasson and Schramm and extends the result to sublinear genus. [Manuscript](Sharp-Surface-Law/Surface-cover-times.pdf) · [Proof review](Sharp-Surface-Law/Audit.md). The earlier internal audits below do not cover this follow-up.

## Source and scope

Dembo, Peres, Rosen, Zeitouni, *Cover times for Brownian motion and random walks in two dimensions*, Annals of Mathematics 160 (2004), 433–464, direct journal PDF https://annals.math.princeton.edu/wp-content/uploads/annals-v160-n2-p02.pdf, printed p.462, §9 item 3: the proposed asymptotic lower coefficient for all planar graphs of maximum degree at most d is (C_d=d\tan(\pi/d)/(4\pi)), specifically asking d=3,4,6. The statement is not restricted to regular graphs, minimum degree≥2, or lattices. Item 2 already proposes by adaptation of its earlier method the lattice-disk coefficient (A/(2\pi\sqrt{\det\Gamma})). Credit this prior explicitly; we do not claim first lattice homogenization or general GFF/cover-time concentration. Item 3 appears to transpose the customary triangular and honeycomb lattice names.

Mendonça, *Numerical evidence against a conjecture on the cover time of planar graphs*, Phys Rev E 84, 022103 (2011), https://doi.org/10.1103/PhysRevE.84.022103 and https://arxiv.org/abs/1106.4227, tests periodically bounded toroidal examples, and proposes numerical evidence against the lower bound based on honeycomb simulations. The construction below instead gives actual simple connected planar graphs and rigorous asymptotic constants for all named degrees. It also shows the exact leading honeycomb torus coefficient is the originally conjectured value, so a finite-size discrepancy alone is not a limiting honeycomb disproof.

Prior search: repo code searches math/0107191, Dembo Peres Rosen Zeitouni, 1106.4227 gave no exact hits at index head 69be617b734b48adfdd698eb165fd1350231f7c1. Web searches for the planar cover-time conjecture, bounded-degree counterexample, and indexed WRS/Diderot terms surfaced the 2011 numerical paper and DPRZ, but no exact rigorous planar construction. Direct WRS and Diderot checks subsequently completed by the independent prior audit, with no same rigorous planar result located (WRS P004026 concerns different adversarial robustness questions). This is provisional priority, not proof that no prior exists.

## Theorems

Let T be the discrete-time number of simple-random-walk steps to cover a finite connected graph, and let tau(G)=max_x E_x T. There are sequences of simple connected planar graphs with maximum degree d for every integer d≥3, for which T/[N(log N)^2] tends in probability and all fixed positive moments, uniformly in starting vertex, to c_d with

- d=3: c_3= (8/7) sqrt(5)/(2 pi) < 3 sqrt(3)/(4 pi);
- d=4: c_4= (4/3) sqrt(2)/(2 pi) < 1/pi;
- d≥5: c_d=(d−2)/(2 pi (d−3)) < d tan(pi/d)/(4 pi).

Thus all three specifically conjectured degree cases fail, even for the worst-start expected cover time. Other d are a natural extension of Mendonça's displayed formula, not an additional literal DPRZ question.

We prove a general useful exact periodic coefficient first. Let a connected fixed translation-periodic undirected conductance network on Z²×{1,...,k} have finite-range conductances c_ab(z)=c_ba(−z)≥0, zero at a=b,z=0. Assume finite positive k and finite edge types. Quotient by nZ² to obtain a torus G_n. For n large there are no newly created loops and conductances of parallel edges, if any, may be merged. Unit-rate continuous-time walk has jump law proportional to conductances, as does discrete time. Define mass per cell e=(1/2) sum_{a,b,z} c_ab(z), namely total unoriented conductance per cell. Define positive-definite K by the quadratic form

theta^T K theta = min_{h in R^k} (1/2) sum_{a,b,z} c_ab(z) (theta·z+h_b−h_a)^2.  (1)

Then, with N=k n²,

T/[N(log N)^2] -> e/(2 pi k sqrt(det K)),  (2)

in the same uniform probability and all-moment sense. Moreover suppose the graph has an inversion automorphism I(x,a)=(−x+s_a,pi(a)), where shifts are fixed and pi is a fixed label permutation, I²=1, every unoriented edge occurs in an orbit of size two, and the quotient graph has no loop, with weights on quotient edges equal to their common original orbit conductance (parallel distinct orbits, if any, retain additive conductance). For this quotient the same limit (2) holds since both N and e n² are asymptotically halved. For specific embedded toroidal examples the quotient is planar. One may additionally attach arbitrary bounded trees at a bounded number per vertex with unit edge conductances, preserving the leading GFF maximum, and the new constant is (e_new/N_new)/(2 pi sqrt(det K)) in place of e/k, provided the edge/vertex ratio has a limit. No general geometric optimizer or optimal C_d is claimed.

## 1. Spectral Green logarithm

Let L be the unnormalized conductance Laplacian. Its Fourier symbol for theta in [−pi,pi]^2 satisfies

v*L(theta)v=(1/2) sum c_ab(z)|v_a−e^{i theta·z}v_b|².

At theta=0 it has simple kernel the constants: cell label connectivity follows from full-network connectivity. At any theta not 0 modulo 2 pi, a zero eigenvector would propagate by phases along every positive edge, with equal nonzero modulus, and a path from (0,a) to (u,a) for any u∈Z² would require exp(i theta·u)=1. Impossible. The same paths show K positive definite: zero in (1) forces every increment zero and then theta·u=0 for all lattice u. Coercivity modulo constants of the finite cell form guarantees the minimum exists and depends quadratically on theta.

Analytic simple-eigenvalue perturbation near zero gives the low eigenvalue lambda(theta)=theta^T K theta/k+O(|theta|³), projector 11^T/k+O(|theta|). For clarity the eigenvector starts at 1/sqrt(k). Its first-order correction can be taken imaginary, since L(−theta)=conj L(theta), with real positive overlap with the constant normalized eigenvector; it therefore has form i h_a(theta)/sqrt(k) with zero-mean linear h. Expansion in the energy yields coefficient (1) evaluated at this h divided by k; hence it is at least the minimum. Conversely the normalized trial vector with phases exp(i h_a(theta)) for the minimizing linear h gives matching upper by Rayleigh. All other eigenvalues bounded away from zero uniformly near zero, and on every compact exterior region all eigenvalues positive. Thus the inverse symbol entry at nonzero small theta is

[L(theta)^−1]_ab=1/(theta^T K theta)+O(1/|theta|),

uniformly in labels. The torus zero-spatial-frequency pseudoinverse contributes a bounded symbol; the inverse Fourier transform of the error is uniformly O(1), since n^−2 sum over nonzero grid theta |theta|^−1 is bounded by annulus counting.

Let phi be the Gaussian free field in the zero-sum gauge, covariance L^dagger. For cells x,y, write d=||x−y||_tor in Euclidean representatives of coordinates in [−n/2,n/2]. Uniformly in both vertices,

G((x,a),(y,b))=g log(n/(1+d))+O(1),
g=1/(2 pi sqrt(det K)).                                         (3)

Here are details for the scalar Fourier sum. Restrict small theta=2 pi j/n to 0<|j|≤delta n. Its contribution is (4 pi²)^−1 sum cos(2 pi j·(x−y)/n)/(j^T K j). Let L0=min(delta n,n/(1+d)), replacing by floor and bounding below by 1 where needed. Below L0 the cosine can be replaced by 1 with bounded difference: every term difference is at most C(d/n)², and there are O(L0²) terms. By lattice-cell integration and the integrable gradient error O(|u|^−3),

sum_{0<|j|≤L0} (j^T K j)^−1 = (2 pi/sqrt(det K)) log(1+L0)+O(1).

The angular integral of 1/(omega^T K omega) on the unit circle is 2 pi/sqrt(det K), e.g. diagonalize K and integrate by tan substitution. If L0<delta n and d≥1, decompose remaining j into dyadic shells R≤|j|≤2R cut at delta n. Choose coordinate with |x_i−y_i|≥d/sqrt(2); for fixed other coordinate geometric exponential sums on integer intervals have absolute bound Cn/d. Along each shell slice, there are at most two intervals, denominator inverse has size O(R^−2) and total variation O(R^−2) by derivative O(R^−3). Summation by parts bounds each slice by Cn/(dR²). There are O(R) slices, hence shell bound Cn/(dR), dyadic sum O(1) from R≥n/(1+d) (if this radius <1 take R≥1). If L0=delta n the logarithm differs from log[n/(1+d)] by O(1). This proves (3). In particular effective resistance, the variance of phi_x−phi_y, is 2g log(1+d)+O(1), also for different labels at the same cell, and maximum resistance is O(log n).

## 2. Gaussian maximum and cover normalization

Use existing cover/GFF concentration, not a claimed new general theorem. Zhai, *Exponential concentration of cover times*, Electron J Probab (2018), https://arxiv.org/abs/1407.7617, Thm1.1 and its weighted network extension Remark1.4 and §2: for unit-rate continuous-time cover tau_c, total unoriented conductance m and pinned GFF expected maximum M, maximum resistance R,

P(|tau_c−m M²| > m( sqrt(lambda R) M + lambda R)) ≤ C exp(−c lambda), lambda≥1,

up to universal constants in the deviation threshold. This is valid uniformly in the root/start. Pinned and L^dagger zero-mean GFF expected maxima coincide because subtracting the root value is a centered random common shift. The increment resistance also coincides. On all our graphs M=O(log n) by Gaussian union bound with variance O(log n) in an appropriate centered gauge, and R=O(log n). Consequently tau_c/(m log² n)−M²/log² n->0 in probability uniformly. The same deviation inequality implies UI of every fixed positive power of tau_c/(m log² n): for a large threshold u choose lambda proportional to u log n with small enough proportionality constant so the displayed normalized deviation is at most u/2 for all large u; this gives tail ≤C exp(−c' u log n), in particular uniform exponential tail for n≥2. Thus all fixed positive moments converge if M/log n converges.

For discrete step time T, independent mean-one exponential holding times give tau_c conditional on T as Gamma(T,1). Every T≥N−1 deterministically; for any p>0, E[tau_c^p|T]=Gamma(T+p)/Gamma(T)=T^p(1+o(1)) uniformly T≥N−1. Conditional variance ratio 1/T also gives tau_c/T→1 uniformly in probability. This proves discrete/continuous transfer including all positive moments and worst-start expectation.

On the standard square torus, DPRZ Thm1.1 gives T/(n² log² n)→4/pi in probability. Here m=2 n², and the preceding comparison and Green bound give M_square/log n→sqrt(2/pi)=2 sqrt(g_square), g_square=1/(2 pi). This calibration uses the existing exact square-torus cover theorem, avoiding any new deep extreme-GFF result.

For general periodic G_n, compare its GFF to the standard square torus field scaled by sqrt(g/g_square), repeating the value at each cell for all k labels. By (3) their increment variances differ by a uniformly bounded amount. On the common index set add independent centered Gaussian variance sufficiently large to one field (including independent noises on repeated labels) to dominate all distinct-pair increment variances; Sudakov–Fernique compares expected maxima. Reverse the roles for the reverse inequality. Adding such iid noises changes expected maximum by at most E max absolute noise=O(sqrt(log n)); repeated-label duplication of the reference field does not change its maximum. Hence M/log n→2 sqrt(g). Substituting into Zhai, m=e n², N=k n² and log N~2 log n proves (2).

## 3. Inversion quotient: why four branch points do not alter the leading maximum

Let I be the previously stated inversion. It acts orthogonally on the torus vertex set and commutes with L. The zero-sum even projection psi_v=(phi_v+phi_Iv)/2 is centered Gaussian with precision the restriction of L to even zero-sum vectors, equivalently density proportional to exp(−(1/2) sum_{edges} c(psi_u−psi_v)²) on that subspace. Identifying even vectors with quotient vectors and multiplying by sqrt(2), the density becomes precisely that of the quotient GFF since every original unoriented edge orbit has two terms with equal conductance. The constant gauge on quotient is orbit-size weighted zero sum (rather than ordinary zero sum). The Jacobian of the fixed linear map between these finite-dimensional spaces is constant, and this gauge differs only by a centered common shift from any pinned gauge. Therefore a quotient GFF in this gauge is exactly

eta_[v]=(phi_v+phi_Iv)/sqrt(2).                                (4)

The variance is bounded by g(2 log n−log(1+||x−(−x+s_a)||_tor))+O(1). The number of original vertices at toroidal displacement ≤r from their inverse cell is O((1+r)²): multiplication by 2 on the torus cell group has fibers of size at most four, and there are O((1+r)²) eligible residues per label. The quotient number is no larger.

To bound the maximum, fix epsilon>0 and split displacements plus one into finitely many bins n^{(j−1)delta}≤1+d≤n^{j delta}, with delta small, last upper endpoint at least Cn. At upper exponent alpha=j delta, cap counts by Cn^{2 min(alpha,1)}, and variance ≤g(2−alpha+delta) log n+O(1) (last bin alpha≤1+delta+o(1) can equivalently use alpha=1 and lower exponent ≥1−2delta). Gaussian union bound at t=(2sqrt(g)+epsilon)log n has uniformly negative exponent, since alpha(2−alpha+delta)≤1+O(delta) on [0,1+delta], and epsilon dominates delta. Thus probability the maximum exceeds t tends to zero. Gaussian concentration for max, with maximal individual variance O(log n), converts this to the same asymptotic upper bound on expected maximum (if mean were larger by epsilon log n, the lower tail would instead tend to zero). This explicitly handles the larger variance at the branch points.

For the matching lower bound choose a fixed macroscopic cell square B, side cn with c>0 small, whose toroidal distance from its inverse of every label is at least cn, allowing bounded shifts s_a. Restrict eta to the original labels in B (one representative each; B and I(B) disjoint). All cross covariances G(v,Iw) for v,w in B are O(1) by (3). Since phi and its inverse have the same law, increments in (4) differ in variance from ordinary phi increments by O(1). The same two-way iid-noise Sudakov–Fernique comparison changes their expected max by O(sqrt(log n)).

The full original torus is covered by a bounded number of translates of B, whose ordinary maxima identically distributed by stationarity. Each has variance parameter O(log n) in Borell concentration, so the expected full maximum differs from the expected B maximum by at most O(sqrt(log n)) via finite union of Gaussian tails. Thus quotient M/log n→2 sqrt(g). Its R=O(log n) by (4) variance bound. Inversion fixed vertices number O(1) by 2x=s_a, so quotient vertices ~(k/2)n², total conductance exactly e n²/2. Formula (2) follows in the quotient as well.

Finally attaching bounded unit-edge trees at original quotient vertices increases maximum by at most E max of O(n²) centered Gaussian increments each with variance uniformly bounded, which is O(sqrt(log n)); minimum lower includes all original vertices. This follows directly from the pinned GFF energy factorization: each new edge difference is an independent N(0,1), including independence from base field. Resistance diameter adds O(1). Count new unoriented edge and vertex masses and apply the same concentration argument. No independence approximation of cover excursions is needed.

## 4. Actual simple planar examples

Throughout take even n≥6. The relevant torus is the square surface R²/nZ² under x↦−x. Its quotient is the pillowcase sphere: four branch fixed points, each locally a disk under z↦z²; all other points have two-sheet manifold neighborhoods. It is orientable, and an invariant triangulation gives chi quotient=(chi torus+4)/2=2, so a sphere. An embedded graph preserved by inversion descends to an embedded graph if no edges are folded internally or collide except through their own orbits (local quotient neighborhoods and freeness on nonfixed orbits). Remove a point of an open face for a planar embedding. Pendant paths/leaves can always be drawn in tiny disjoint sectors around their attachment vertices.

### Maximum degree 3

Start with a toroidal square lattice. Replace each vertex x by three nearby vertices A_x,C_x,B_x on a path A−C−B. Connect A_x to B_(x+e1) and B_(x+e2) in the two outgoing positive coordinate directions. Thus A uses the consecutive east and north ports, B the west and south ports, and C the middle bridge vertex. Realize all this in a sufficiently small disk about each original square vertex, connecting along the old horizontal and vertical arcs outside disks; local consecutive port groups ensure no crossing. Choose positions symmetric under inversion swapping A_x↔B_(-x), C_x↔C_(-x). Such a symmetric embedding is obtained by locating A slightly northeast, B slightly southwest, C exactly x and connecting to the corresponding ports by nonintersecting radial wedges. Inversion exchanges the two bridge segment types and reverses the directional edges modulo relabeling. A directional edge could be fixed only if 2x=−e_i modulo n, impossible at even n. Bridge segment orbits have two distinct edges. Quotient is simple: its A-class labels can be identified uniquely by A_x (with partner B_(-x)); each directional edge connects labels x and −x−e_i, distinct by parity; two directional families cannot yield the same unordered pair because their coordinate offsets differ. Within a directional family equality implies either the same edge or its inverted partner. C-classes identified by unordered {x,−x}; the two adjacent A-class labels x and −x are distinct unless x=−x, when the two edges belong to the same orbit. No bridge edge coincides with a directional edge. Thus quotient simple, planar, connected, degree at most 3.

Cell k=3,e=4. The internal two-edge bridge has effective conductance w=1/2 by minimizing over C. With u=h_B−h_A the cell form is min_u [w u²+(theta_1+u)²+(theta_2+u)²], so K=I−11^T/(w+2) and det K=w/(w+2)=1/5.

Attach a four-edge path with four new vertices to every quotient C class. C degree was at most two, so degree remains at most three, and there are vertices of degree three. There are (n²+4)/2 C-classes and asymptotically (7/2)n² vertices and (8/2)n² unoriented edges in the decorated quotient. Therefore c=(8/7)sqrt(5)/(2pi) <3sqrt(3)/(4pi): equivalent 32sqrt(5)<42sqrt(3), whose squares are 5120<5292.

### Maximum degree 4

Start with the square torus, subdivide each horizontal edge once, denoting its midpoint C_x for the edge x to x+e1. Keep vertical edges unchanged. This embedding is inversion-symmetric, with C_x↔C_(-x−e1). Midpoints have no fixed vertex at even n, and all edge orbits have size two (vertical edge reversal would require 2x=−e2). There are no quotient loops: vertical edge endpoints would need 2x=−e2; subdivided horizontal edges connect different vertex types. Distinct vertical edge orbits cannot produce parallel edges: for a representative original x, its two vertical neighbors become the same orbit only when x=−x, or when 2e2=0 which is excluded n≥6. In the former case the edges are themselves inverted partners. Similarly the two horizontal midpoint neighbors of a representative x become the same orbit only when x=−x (or e1=0, impossible); then the two edges invert into one. More generally any quotient edge sharing endpoints can first be inverted to have the same original representative endpoint, reducing exactly to these checks. Horizontal and vertical types cannot coincide. Hence simple connected planar quotient, degree≤4.

Now attach one leaf to each midpoint orbit. Midpoint degree becomes at most three, original vertex degree≤4, and some vertices have degree four. Base periodic k=2,e=3 and K=diag(1/2,1) by horizontal series reduction. New N~(3/2)n², edges~2n². Constant (4/3)sqrt(2)/(2pi)=2sqrt(2)/(3pi)<1/pi, as 8<9.

### Every maximum degree d≥5

Use square torus directly, I(x)=−x. All unoriented edge orbits size two by even n parity. No quotient loops. For any two distinct neighbors x+a and x+b, a,b∈{±e1,±e2}, equality of orbit requires x+a=−x−b or a=b. If a≠b and different coordinate axes, 2x=−a−b impossible by parity; if opposite directions, 2x=0, so x fixed and the edges are inverted partners. Thus the quotient simple planar, max degree4 away from four fixed vertices, which have degree2. It has N0=(n²+4)/2 vertices and E0=n² edges. Attach d−4 leaves to each vertex. Degree≤d and equality at ordinary vertices; e_new/N_new→(d−2)/(d−3). Base K=I. Constant c=(d−2)/(2pi(d−3)) is strictly less than d tan(pi/d)/(4pi), since 2(d−2)/(d−3)≤3<pi< d tan(pi/d).

All three examples are finite simple connected planar graphs, with actual maximum degree as asserted. No degree-one prohibition exists in cited source. Their use of pendant vertices is deliberate: they change total conductance per vertex while leaving the log-correlated field maximum unchanged to leading order. This is not a claimed counterexample for a different conjecture restricted to d-regular graphs.

## 5. Lattice constants and interpretation

Honeycomb torus cell k=2,e=3 with edges A_x to B_x,B_(x+e1),B_(x+e2). Minimize u²+(theta_1+u)²+(theta_2+u)², giving K=I−11^T/3 and det K=1/3. Formula (2) gives 3sqrt(3)/(4pi), exactly DPRZ's conjectured coefficient for d=3. Triangle k=1,e=3 with directions e1,e2,e1−e2, giving K=[[2,−1],[−1,2]], determinant3 and coefficient sqrt(3)/(2pi), exactly for d=6. Square k=e/2=1 has coefficient 1/pi. (Here e=2, k=1.) Thus these familiar toroidal lattices are consistent with source equality, whereas the actual planar constructed families invalidate its universal inequality. No claim about the sign or magnitude of finite-size corrections to Mendonça's achieved simulations.

The standard general GFF comparison landscape includes Ding–Lee–Peres, *Cover times, blanket times, and majorizing measures*, Ann Math 175 (2012), Ding's cover time concentration refinements, and Zhai's exact exponential concentration; the work here is the explicit periodic corrector computation, pillowcase maximum comparison and decorated planar counterexamples. All primary citations above are directly identified; direct primary and live specialty checks were completed by the independent prior audit; external review and priority remain provisional.


[Related average-degree suggestion in Mendonça (2011): exact counterexample](Average-Degree-Corollary.md).
