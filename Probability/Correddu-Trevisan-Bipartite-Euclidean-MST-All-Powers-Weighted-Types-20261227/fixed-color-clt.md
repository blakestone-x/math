# Central limit theorem for Euclidean bipartite and finite-type minimum spanning trees at every power
AI-assisted companion dated 27 December 2026. Two independent mathematics/source audits passed; priority provisional.

## 1. Source and mathematical statement

Correddu–Trevisan, *On minimum spanning trees for random Euclidean bipartite graphs*, arXiv:2107.08452v1, https://arxiv.org/pdf/2107.08452, CPC33 (2024), 319–350. Their p4 “Further questions and conjectures” paragraph ends by asking about a CLT analogue for bipartite MST, in view of extra fluctuations due to its bipartite nature. Their known Thm1.2 limits cover only p<d and uniform sampling. The preceding private all-power companion (23286B, SHA19203e4bb0fb0903493e2230333ab906eb720b81ce88f46f0347861c72048a08) treated all power exponents, different positive bounded densities and arbitrary fixed connected type graph with positive edge prefactors for laws of large numbers. Here we solve the variance/CLT question for actual fixed-count bipartite samples, and more generally prove a possibly degenerate Gaussian limit for the whole connected finite-type model. No claim of universal nonzero variance for every arbitrary type graph (ordinary one-dimensional uncolored p=1 is degenerate).

Direct prior: ordinary Euclidean MST CLT by Kesten–Lee (1996) and Penrose (1997/2005), as cited in source, is known, and ordinary MST scaling limits and stabilization machinery are not new. Penrose–Yukich, *Central limit theorems for some graphs in computational geometry*, Ann.Appl.Probab.11 (2001) 1005–1041, https://projecteuclid.org/journals/annals-of-applied-probability/volume-11/issue-4/Central-Limit-Theorems-for-Some-Graphs-in-Computational-Geometry/10.1214/aoap/1015345393.pdf and Penrose, *Multivariate spatial central limit theorems with applications to percolation and spatial graphs*, Ann.Probab.33 (2005), arXiv:math/0410021, develop stabilization CLTs including Poisson and binomial models and ordinary MST edge functionals. Our proof uses the same broad stabilization paradigm, but directly handles all fixed deterministic color populations (not iid random marks after conditioning) by a spatial block approximation and conditioning of independent Poisson blocks. Chebunin–Last, *On the uniqueness of the infinite cluster and the cluster density in the Poisson driven random connection model*, EJP30 (2025), no.175, doi:10.1214/25-EJP1432, arXiv:2403.17762v4 https://arxiv.org/pdf/2403.17762, Thm12.1 p37 and Thm5.7, supplies marked continuum infinite-cluster uniqueness; this percolation theorem is prior, explicitly credited. Goldman–Trevisan arXiv:2209.14615, transport LLNs for other bipartite combinatorial functionals including bounded-degree MST, does not give this unrestricted fixed-count CLT. Conventional exact authors/CLT and bipartite Euclidean MST searches returned original question and ordinary geometric CLT literature, not exact result. Live repo source ID/author zero at preceding discovery; check again before release. Provisional priority; no guarantee of absence of recent archive solution.

Model as in companion: d≥1 and fixed m≥1 types, independent n_i sample positions of type i in Q=[0,1]^d with deterministic ∑n_i=n, n_i/n→a_i>0. Type densities f_i measurable, c≤f_i≤C a.e., each integrates to1. Allowed unordered type pairs include arbitrary self-loops and connected graph of distinct types if m≥2 (if m=1 self-pair allowed). Allowed edge transformed length b_ij |x−y|, with fixed positive symmetric b_ij; costs its pth power, p>0. Set b_min=min b_ij, b_max=max b_ij. M_n denotes actual unrestricted MST cost.

**Theorem.** There exists finite deterministic σ²≥0 such that
\[
 n^{2p/d-1}\operatorname{Var}M_n\to\sigma^2,\qquad
 n^{p/d-1/2}(M_n-\mathbb E M_n)\Rightarrow N(0,\sigma^2).
 \tag{1}
\]
For bipartite type graph (two types, only cross edges), σ² is strictly positive for every d≥1, p>0, and every choice of positive bounded densities and positive limiting proportions. The single cross prefactor multiplies all costs uniformly and hence does not affect strict positivity. For all other finite connected type graphs the theorem permits zero variance. The centering is true finite-sample expectation, with no assertion about replacing it by leading LLN equivalent to √n precision. Exact deterministic characterization of σ² is by a limit of finite-volume block covariance regressions in Section 5. The result is nontrivial even for p≥d, fixed unequal type populations, and d=1,2. All subsequent proofs use rescaled positions in Q_n=[0,n^{1/d}]^d, so cost F_n=n^{p/d}M_n; prove Var F_n/n convergence and centered CLT divided by √n.

## 2. Component functional and uniformly integrable insertion effects

For any finite marked configuration X in a cube of side L (scaled units), even if some types absent, let C_X(r) count components with transformed lengths ≤r and C_X(∞) count components of all allowed edges. If X empty set count0. Define H(X) as the minimum spanning forest joining all vertices in each component of the fully allowed graph. Kruskal gives
\[
 H(X)=\int_0^\infty p r^{p-1}[C_X(r)-C_X(\infty)]\,dr .
 \tag{2}
\]
For global configuration all types present for large n and H=F_n. This forest convention is useful only for smaller blocks or Poissonized samples. Integral vanishes past D_L=b_max√d L. For insertion of a new point x of type i, let Δ_x denote new minus old functional, and
\[
 \Delta_x C_X(r) = 1-\#\{\text{distinct components of }G_X(r)\text{ having an allowed neighbor of }x\}.
 \tag{3}
\]
This exact identity applies even to empty X. Thus absolute difference ≤1+number of points at distance ≤r/b_min from x.

We prove uniform bounds and exponential tails in r for insertion cost integrands, independent of n, of block side 1≤L≤n^{1/d}, and fixed x inside that block (including boundary); X is restriction to this cube of original independent sample with zero or one deleted labeled vertex, and root inserted with fixed type. In scaled units each original type-i point density is \(n^{-1}f_i(y/n^{1/d})\) on Q_n. For sufficiently large n type counts after possible deletion still ≥c_0 n. Therefore for any subregion of volume v, expected count of each type is between c_1 v and C_1 v; each absence probability ≤exp(−c_1 v). Counts in disjoint types independent and within type binomial for each region (no independence across regions needed). Total local counts have qth moments bounded by C_q(1+v)^q, every q≥1 by binomial moment expansion or Chernoff. The same bounds hold for Poisson process of bounded positive intensity densities in the cube, including homogeneous limiting processes. Constants uniform.

At \(1\le r\le D_L\), partition the cube by equal axis grid, side l=L/ceil(3 b_max√d L/r), comparable to r with fixed parameters. Any pair in same or face-neighbor cells has every allowed transformed edge length ≤r. Consider rectangular grid-index box formed by projecting the Euclidean ball of radius \(r/b_{\min}\) around x to coordinates, collecting all cells meeting the coordinate intervals (intersected with cube). This rectangular group is face-connected, contains cell of x, includes every neighbor of x, and consists of at most a constant number of cells independent of r,L. If each of these cells contains every type, all their vertices lie in a single threshold component, and at least one allowed neighbor of x lies in its own cell, since every type has at least one allowed partner. Then \(\Delta_x C_X(r)=0\). The probability of failure is at most \(C_2 e^{-c_2 r^d}\) by occupancy bounds and union. On failure use (3) and Cauchy–Schwarz with local count moments to get
\[
 \|\Delta_x C_X(r)\|_{L^q}\le C_q(1+r^d)e^{-c_q r^d}\quad(1\le r\le D_L).
 \tag{4}
\]
For r≤1 the bound is constant, using local count moment alone. The grid is defined for any fixed x, boundary points assigned arbitrary touching cell; all face-adjacent closures have diameter ≤2√d l, no issue. No uniqueness theorem used for this bound.

At infinity insertion can change component count only if X lacks some type (if all types present, fully allowed graph connected before and after). The probability ≤m e^{-c_1L^d}, and absolute difference ≤1+|X|. Thus \( \|\Delta_xC_X(\infty)\|_q\le C_q(1+L^d)e^{-c_qL^d}\). For all \(r\le D_L\) this is ≤\(C_q e^{-\tilde c_q r^d}\) after absorbing polynomial prefactor; for the global complete type populations it is identically zero. Combining with (4), the *integrand difference*
\[
 g_x(X,r)=\Delta_x C_X(r)-\Delta_x C_X(\infty)
\]
is zero past D_L, bounded in Lq by C_q for r≤1 and by \(C_q(1+r^d)e^{-\tilde c_q r^d}\) for r>1. This gives by Minkowski for q≥1 a uniform Lq bound for \(\Delta_x H\), and uniformly vanishing Lq norm of its integral past T as T→∞ for every p>0. This is the needed uniform moment and tail result; unlike global maximum-edge or degree bounds, it is local to the inserted root and uniform including boundaries.

## 3. Strong stabilization at each fixed threshold and variance block approximation

For homogeneous limiting marked PPP with intensities \(\lambda_i>0\), any fixed r>0, the connection function is a 0/1 marked random connection kernel
\(\phi(z,i,j)={\bf1}\{(i,j)\text{ allowed}, |z|\le r/b_{ij}\}\), with missing pairs always0. This kernel has finite expected degree and satisfies translation invariance and integrability (4.1),(4.2) of Chebunin–Last. Its mark law gives each i positive weight λ_i/∑λ_j. Mark-integrated connection matrix \(d_\phi(i,j)=\int\phi(z,i,j)dz\) is strictly positive exactly on allowed pairs. Connected type graph with positive mark weights implies between any two distinct marks some finite weighted matrix power positive, and for identical mark a return in two steps through any partner (self-loop allowed). Thus their irreducibility condition (5.12) and Theorem5.7 apply. Theorem12.1 ensures at most one infinite component of this threshold graph, including the critical intensity; no claim of exponential stabilization at criticality. The one-type case included. This is the precise prior input.

For the added root 0 of any fixed type, (3) is a bounded-radius neighbor list consisting a.s. of finitely many points. There exists finite a.s. random stabilization radius S_r so that the partition of those neighbors into components is unchanged by arbitrary modifications of the configuration outside \(B(0,S_r)\). To prove this, consider their whole-space components. For every finite component meeting the list, include all its vertices and the Euclidean \(r/b_{\min}\)-neighborhood of those vertices inside the ball. No outside added point can link into it. For the at most one infinite component meeting the list, choose finitely many finite connecting paths in that component joining all listed neighbors belonging to it, and include all their vertices. Any deletion or addition outside the ball cannot break these paths; no finite adjacent component can be merged with them because its protective margin was included. Include also the root neighborhood itself. Thus exactly the same neighbor partition as the infinite process on any finite or locally finite configuration agreeing inside this ball. The proof concerns insertion *component count at fixed r*, not a simultaneous finite stabilization radius for whole weighted MST.

Partition Q_n globally into k_n^d=M equal cubes of side L_n=n^{1/d}/k_n, \(k_n=\lceil n^{1/d}/L\rceil\) for fixed L≥2. Thus L_n→L and M/n=1/L_n^d. Let F_n^{(L)} be the sum of H over restrictions to these cubes, using half-open membership to avoid ties (probability zero). Define e_n=F_n−F_n^{(L)}. We show
\[
 \lim_{L\to\infty}\limsup_{n\to\infty}\frac{\operatorname{Var} e_n}{n}=0.
 \tag{5}
\]
Delete one sampled labeled point, then independently replace it by another of same type (density \(f_i\)); let X be the remaining global configuration. For root x (old or new) and block B(x), set
\[
 D_n^{(L)}(x,X)=\Delta_x H(X)-\Delta_x H(X\cap B(x)).
\]
The change of e_n under resampling is difference of these two insertion discrepancies, because all unaffected block forests cancel. Efron–Stein implies variance divided by n ≤constant times the largest (over finitely many types, and arbitrary labels of that type) expected squared insertion discrepancy. It therefore suffices to show that for each root type i this expectation tends to0 in the double limit n→∞ then L→∞.

We verify for fixed r in the integrands first. Fix a large u≥r/b_min. Root x in scaled units has distance <u to some face of its block only with probability ≤C' min(1,u/L_n) (density bounded, elementary volume bound). Otherwise global and block configurations both contain entire ball B(x,u) whenever it lies inside Q_n, automatic here. Conditional on root in original units y=x/n^{1/d}, for a.e. y simultaneously Lebesgue points of all densities, restriction of X after translation by −x to B(0,u) converges in total variation to homogeneous marked PPP of intensities λ_j(y)=a_j f_j(y). This is exactly the elementary local-TV argument of preceding all-power manuscript Section 3: scaled binomial count means converge, law to Poisson, conditional positions converge in L1, independently by type. It holds pointwise a.e. y, so averaging discrepancy probabilities over f_i(y)dy makes these local-TV errors tend to zero; no uniform-in-y claim. Use maximal coupling of restrictions to B(0,u) and that PPP. On coincidence of restrictions and on event \(S_r\le u\) of the *limiting full PPP* (as constructed in previous paragraph), both finite inputs have same neighbor partition despite arbitrary modifications outside this ball. Root-type-specific S_r is finite a.s. for each positive λ(y), so averaged \(\Pr(S_r>u)\to0\) by dominated convergence over y. Measurability can be seen from the equivalent event that each neighbor class identified inside B_u either is fully contained with margin or shares the single unrestricted class; use countable path searches and increasing balls. Consequently
\[
 \lim_{L\to\infty}\limsup_{n\to\infty}
 \Pr\{\Delta_xC_X(r)\ne\Delta_x C_{X\cap B(x)}(r)\}=0.
\]
More explicitly the limsup for each L is bounded by C' u/L plus the averaged PPP failure probability, then u→∞. The correction at infinity vanishes in the same double limit, since the global graph contains all types and the block lacks any type with probability ≤m e^{-c L_n^d}. Uniform higher moment estimates in Section 2 (or local count moments at each r plus the missing-type bound) convert the probability convergence of g-differences to L² convergence at each fixed r by Cauchy–Schwarz. Dominating integrable L² bounds for \(p r^{p-1} g\) from Section2 apply uniformly across all r,L,n sufficiently large. Minkowski then gives vanishing L² insertion discrepancy in the double limit; to justify exchanging limsup and integral of nonnegative functions bounded by a common integrable envelope, apply reverse Fatou separately along any nested violating sequences (or first fix L, then take limsup_n, then L→∞). This proves (5). No assertion of quantitative decay in L, no assumption of independent components globally, and no boundary condition transfer beyond the explicit root event.

## 4. Fixed block length conditional Gaussian limit

Fix L≥2. Poissonize original counts separately: let independent type PPPs on Q_n with intensities \(a_{i,n} f_i(z/n^{1/d})\), \(a_{i,n}=n_i/n\), so total means exactly n_i. Their restrictions to distinct grid blocks are independent, not necessarily identically distributed. Let X_B be block H (forest), \(V_B=(V_{B,1},...,V_{B,m})\) be its type counts. Conditional on \(\sum_B V_{B,i}=n_i\) for every i, global marked positions have exactly original joint fixed-count sample law (unordered labels irrelevant). Thus \(F_n^{(L)}\) has distribution of \(\sum_B X_B\) under this conditioning. We give Fourier proof rather than invoke scalar de-Poissonization without checking the vector counts.

For each block define centered \(U_B=X_B-\mathbb E X_B\), \(W_B=V_B-\mathbb E V_B\). Type counts independent Poisson with means in \([c_L,C_L]\) uniformly in n,B, for fixed L (using \(L_n\to L\)). Hence all moments of W_B bounded uniformly, as are all moments of U_B since \(0\le X_B\le |V_B|_1(b_{\max}\sqrt d L_n)^p\). Their mean covariance matrices converge after averaging over the M blocks to deterministic \((m+1)\times(m+1)\) matrix
\[
 \Sigma_L=\int_Q \operatorname{Cov}(X_L(\lambda(x)), V_L(\lambda(x)))\,dx,
 \tag{6}
\]
where notation Cov of pair means entire joint covariance matrix, \(X_L(\lambda)\) is MS forest of independent homogeneous type PPPs in [0,L]^d and V_L counts. To verify (6) without density continuity: for each original-coordinate block Q_B, replace f_i there by its cell average \(\bar f_{i,B}\). The average L1 discrepancy of scaled Poisson intensity measures across M blocks is bounded by \(C L_n^d \|f_i-\text{cell-average}(f_i)\|_{L^1(Q)}\to0\), using piecewise-cell averaging convergence as mesh→0 (approximate f_i in L1 by continuous functions). Poisson restrictions can be coupled with discrepancy probability ≤their L1 intensity difference. Uniform moment bounds on polynomial costs and counts allow all first and second moments and cross moments to converge after block averaging, e.g. bound each moment difference by C square root of disagreement probability then use Jensen. Thus replace by constant cell intensities \(a_{i,n}\bar f_{i,B}\). In the constant case joint moments are continuous functions of intensity vector and side L_n on compact positive parameter sets by Poisson coupling and spatial dilation; moment bounds give uniform continuity. The cell-average fields tend to f_i in L1, and \(a_{i,n}\to a_i\), \(L_n\to L\); integrating these continuous moment and covariance functions proves (6). Explicitly count-count block of Σ_L is positive definite \(D_L=L^d\operatorname{diag}(a_i)\), by ∫ f_i=1. Let \(v_L\) denote the row of cross covariances between cost and counts, \(s_L\) cost variance entry, and
\[
 \tau_L^2=s_L-v_L D_L^{-1}v_L^{\mathsf T}\ge0.
\tag{7}
\]

Here is explicit conditional CLT and variance transfer. Write \(\phi_B(u,t)=\mathbb E\exp(iu\cdot W_B+it U_B)\) for \(u\in[-\pi,\pi]^m\). Centering counts may give individual nonperiodic phase, but \(\sum_B \mathbb EV_B=(n_i)\) is integer, so the product Fourier inversion exactly detects the required integer count vector. The conditional characteristic function of \(Z_n=M^{-1/2}\sum_B U_B\) is
\[
 \frac{\int_{[-\pi,\pi]^m}\prod_B\phi_B(u,\theta/\sqrt M)\,du}
      {\int_{[-\pi,\pi]^m}\prod_B\phi_B(u,0)\,du}.
 \tag{8}
\]
The denominator nonzero by independent Poisson totals. For fixed v,θ, put \(u=v/\sqrt M\). Taylor expansion, uniform centered third moments and convergence (6) give
\[
 \prod_B\phi_B(v/\sqrt M,\theta/\sqrt M)
 \to \exp[-\tfrac12(\theta,v) \Sigma_L (\theta,v)^\mathsf T].
 \tag{9}
\]
Uniform domination: for \(|u|\le\delta\) and |t| small, uniform covariance lower bound on counts yields
\(\operatorname{Var}(u\cdot W_B+t U_B)\ge c'|u|^2-C't^2\) by \(\sqrt{\operatorname{Var}}\) or quadratic cross estimate. Uniform third moments give \(\log|\phi_B(u,t)|=-\tfrac12\operatorname{Var}(uW_B+tU_B)+O((|u|+|t|)^3)\) in a fixed small neighborhood of origin; choose δ and |t| small enough to absorb cubic by a fraction of |u|² plus C t². Consequently
\[
 |\phi_B(u,t)|\le e^{-c''|u|^2+C''t^2}.
\]
With t=θ/√M the product after change of variables is dominated by \(e^{-c''|v|^2+C''\theta^2}\). Outside \(|u|\le\delta\), the characteristic function of independent Poisson counts has modulus at most \(\rho<1\) uniformly across blocks, since all means bounded below and on [-π,π]^m a nonzero u away from origin has some \(1-\cos u_i\) bounded below. Perturb from t=0 by ≤|t| sup E|U_B|; for fixed θ and large M get uniform bound \(\rho'<1\). Therefore this portion of integral after multiplication by \(M^{m/2}\) negligible. Dominated convergence yields the ratio of Gaussian integrals from (9); integrating v by completing the square gives exactly \(e^{-\theta^2\tau_L^2/2}\).

We need conditioning to preserve first and second moments (not just weak limit), since final approximation uses true variance and centering. Differentiate (8) at θ=0; finite moments justify derivatives for each n. For \(|u|\le\delta\), \(|E[U_B e^{iuW_B}]|\le C|u|\) by centering and \(|e^{iz}-1|\le|z|\). The θ-derivative of product at0 is bounded by \(C\sqrt M |u| e^{-c(M-1)|u|^2}\); second derivative bounded by \(C(1+M|u|^2)e^{-c(M-2)|u|^2}\) from single factors with \(E U_B^2\) and pairs with the centered first derivative. After \(v=\sqrt M u\) these are integrably bounded by polynomial in |v| times \(e^{-c'|v|^2}\) for large M. Outside δ at t=0 derivative bounds have at most polynomial M factors times \(\rho^{M-2}\), negligible. Pointwise derivatives in the local limit follow the same Taylor expansions using uniform third moments: \(E[U_B e^{ivW_B/\sqrt M}]= i\,\operatorname{Cov}(U_B,W_B)\cdot v/\sqrt M+O(|v|^2/M)\); \(E[U_B^2e^{ivW_B/\sqrt M}]=E U_B^2+O(|v|/\sqrt M)\). Consequently first and second derivatives converge to derivatives of Gaussian integral ratio, and thus \(E[Z_n\mid\sum V=n]\to0\), \(\operatorname{Var}(Z_n\mid\sum V=n)\to\tau_L^2\). Here cost centering originally \(\sum \mathbb E X_B\) may differ from true conditioned mean but difference divided by √M tends to zero as just proved. We obtain
\[
 \frac{F_n^{(L)}-\mathbb E F_n^{(L)}}{\sqrt n}\Rightarrow N(0,\tau_L^2/L^d),\qquad
 \frac{\operatorname{Var}F_n^{(L)}}n\to \tau_L^2/L^d.
 \tag{10}
\]
This is valid even if covariance regression gives zero, and handles exact type counts rather than conditioning only total count.

## 5. Passage to unrestricted MST and variance characterization

Let \(\varepsilon_L=\limsup_n \operatorname{Var}(F_n-F_n^{(L)})/n\), so \(\varepsilon_L\to0\) by (5). The square roots of rescaled variances satisfy the triangle inequality in centered L². Thus for any L,L',
\[
 \left|\frac{\tau_L}{L^{d/2}}-\frac{\tau_{L'}}{(L')^{d/2}}\right|
 \le \sqrt{\varepsilon_L}+\sqrt{\varepsilon_{L'}}.
\]
Indeed compare both block sums to F_n at finite n, take limsup and apply (10). Therefore there is a finite nonnegative σ with \(\tau_L/L^{d/2}\to\sigma\). The same inequality comparing F_n itself to (10) gives \(\sqrt{\operatorname{Var}F_n/n}\to\sigma\). In particular
\[
 \sigma^2=\lim_{L\to\infty}L^{-d}
 \left(s_L-v_L (L^d\operatorname{diag}(a_i))^{-1}v_L^\mathsf T\right)
 \tag{11}
\]
with \((s_L,v_L)\) from (6), deterministic and finite. Centered F_n and centered block sum divided by √n differ in L² with limsup norm ≤√ε_L. For any θ, difference of their characteristic functions bounded by |θ| times this norm. Take n→∞ then L→∞ in (10) to get CLT N(0,σ²). Returning to unscaled cost yields (1). No unproved de-Poissonization or assertion of stabilization rate used.

## 6. Strictly positive variance for bipartite model

It remains to prove σ²>0 rather than just a Gaussian possibly degenerate. Here use only two colors, red and blue, no within-color edges (the single prefactor scale may be taken 1). We construct count-preserving isolated guarded local variation with a uniform positive variance contribution independent of exterior. This also handles d=1,p=1 unlike ordinary uncolored MST.

Choose small fixed \(\delta<1/(16\sqrt d)\). In scaled space, around a center o translated to 0, define disjoint red target subregions: variable red point in B(0,δ), and one fixed red witness in each tiny ball of radius δ around ±e_j (j=1,...,d). One blue in B(0,δ/10). The blue ball is allowed to overlap the variable red target, since labels of different type. Require that the only points in a large guard ball B(0,R) are exactly these \(2d+1\) red and one blue. Take R sufficiently large, fixed depending on d, that:
* all internal pair distances ≤3 and exterior points at distance >3 from every internal point;
* for every possible variable red x∈B(0,δ), every exterior location y with |y|≥R, some fixed red witness w satisfies \(|w-y|<|x-y|\).

The second assertion follows by taking signed coordinate unit vector with dot product ≥|y|/√d. Its witness w has y·w≥(1/√d−δ)|y|, while y·x≤δ|y|, giving \(2y\cdot(w-x)\ge(2/\sqrt d-4\delta)|y|>|w|^2-|x|^2\) for large R. These are uniform strict inequalities. Internal graph on all these points is a star with the unique blue center z, before any exterior adjacency. In the configuration with variable x removed, fixed witnesses and z connected at threshold 3. Inserting x for \(r<3\) changes component count by 1 if \(r<|x-z|\), by0 otherwise (only possible root neighbor is z). At \(r\ge3\), x is attached to fixed internal component; every possible other neighbor y is exterior blue and has an earlier edge to a fixed witness w by the second bullet. Therefore every neighbor of x is already in that same component, regardless of all exterior vertices and edges. Hence ΔC=0 there as well. For full connected original graph removing this one red retains both types, so ΔC(∞)=0. By Kruskal integration the **exact total cost difference upon inserting x** is
\[
 \Delta_x H=|x-z|^p
\tag{12}
\]
throughout the guarded event, independent of exterior. In particular if x varies in the central region, only this amount of total cost changes. Other variable red guard centers can vary arbitrarily within their own regions without invalidating (12) if guard balls disjoint; they are part of the arbitrary exterior.

Tile a fixed positive fraction of Q_n with disjoint balls of radius R (centers on lattice of spacing >2R), at least c_R n balls for all large n. Every such ball satisfies the described guard event with probability bounded below uniformly in n and its center. Indeed in original coordinates each target subball has probability between positive constants divided by n for the specified type, and each whole guard ball probability ≤C_R/n. For each type separately, exact multinomial probability of one in each of finitely many designated disjoint subballs, no others in guard, equals a falling factorial of n_i times product target probabilities times \((1-P(\text{guard}))^{n_i-k_i}\), bounded below by a positive constant since n_i/n→a_i>0. Red and blue independent. This holds with arbitrary positive bounded f_i, not requiring uniformity. No independence of events across different guard balls needed.

Reveal for every labeled point its membership in all target subballs, residual guard portions and outside; hence know which guards successful and the variable-red label in each. Then reveal full positions of all points except those designated variable red points of successful guards. Conditional on this information, these unrevealed positions are independent with type-red density restricted to their respective central subballs, even though total color counts fixed: conditioning on per-labeled independent membership events factors across independent original sample coordinates, and success depends only on revealed memberships. Each restricted density has uniformly positive lower bound relative to uniform in its central subball, since original f_R between c,C. For any revealed blue z in B(0,δ/10), the variable cost |x-z|^p has conditional variance at least a positive γ independent of n, guard center and z. For example two positive-volume subballs: x near 0 of radius δ/10 (distance ≤δ/5) and x near (δ/2)e_1 of radius δ/10 (distance ≥3δ/10), conditional probabilities each at least fixed c'>0, so variance ≥c'^2[(3δ/10)^p−(δ/5)^p]^2. Equation (12) implies that conditional global cost F_n is a fixed exterior-dependent constant plus sum of independent such variable costs; compare any two assignments by successively changing one variable, each time (12) with all other points fixed. This constant exists without choosing or conditioning on any MST topology. Consequently by law of total variance
\[
 \operatorname{Var} F_n\ge \gamma\,\mathbb E(\#\text{successful guards})\ge c_3 n
\]
for all large n. Combining with established variance convergence proves σ²≥c_3>0. The argument is purely finite and survives arbitrary density inhomogeneity under bounds, even dimension one and any p>0.

## 7. Scope

Exact CLT centered at mean, finite variance coefficient characterized by block regression, strictly positive for actual bipartite samples, all fixed powers/dimensions and distinct bounded-positive densities. Uniform colors and positive limiting populations fixed in number. Extension to general connected finite-type graph permits degeneracy; no universal positivity claim in arbitrary type model (one-type d=1,p=1 uniform gives known degenerate √n-scale). Marked continuum uniqueness, ordinary geometric CLT theory, Kruskal and standard conditional-Poisson Fourier method credited. The main proof-specific mechanisms are fixed-threshold strong partition stabilization, uniform insertion tails despite growing degree, count-vector-conditioned block CLT, variance block approximation and bipartite guarded star. No normal-approximation rate, no explicit elementary variance constant, no vanishing densities, noncompact domains or growing marks. No external validation or priority claim; independent cold scrutiny especially Section 3 boundary double limit, Section 4 exact conditioning and moments and Section 6 guarded variance requested.

**Prior attribution clarification:** source p4 explicitly cites Kesten–Lee and Chatterjee–Sen for preceding MST CLT work; Penrose is separate related prior. The new proof uses marked RCM uniqueness, stabilization, conditional block Fourier CLT and a count-preserving guarded-star variance argument, not a claim of discovering those individual tools.
