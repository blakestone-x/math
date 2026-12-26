# Unrescaled infinite l-level Sierpiński diffusions: finite-dimensional limits and exact weighted cell walk

Private candidate, 2026-12-26 UTC. Intended for independent cold audit. No external publication, first-priority claim, or claim about physical diffusion experiments.

## 1. Source question and formulation

David A. Croydon, Ben Hambly and Takashi Kumagai, *Scaling limit for Brownian motions on the l-level Sierpinski gaskets: The fractal to Euclidean crossover*, Electron. J. Probab. 31 (2026), paper 55, DOI 10.1214/26-EJP1514, arXiv:2509.20657v1, https://arxiv.org/html/2509.20657v1. Remark 1.4(c) explicitly leaves open finite-dimensional distributions of the unrescaled processes on infinite gaskets. The authors expect instantaneous mixing inside unit simplices followed by exponential jumps to neighboring simplices and uniform positions given the simplex, and conjecture no functional limit in the uniform topology. Our theorem supplies the exact finite-dimensional law and transition rates. The heuristic of uniform choice among neighbors needs a boundary correction: rates depend on how many unit simplices meet at a common vertex.

Fix dimension d≥2, vertices e_0=0,e_1,...,e_d of a Euclidean regular d-simplex Δ of side 1. Identify nonnegative integer tuples z=(z_1,...,z_d) with Σ_i z_i e_i; write unit simplex Δ_z=z+Δ. Let V=Z_{≥0}^d under this identification. For v∈V define the incident unit cells
 I(v)={v}∪{v−e_i:v_i>0},  r(v)=|I(v)|=1+#{i:v_i>0}.
Two distinct z,z' cells sharing v share only that vertex. Let Z be a continuous-time Markov chain on V, started at cell 0, with offdiagonal generator
 q(z,z')=Σ_{v∈z+{e_0,...,e_d}: z'∈I(v)} 2/r(v),  z'≠z.   (1)
The sum has at most one term. Diagonal q(z,z)=−Σ_{z'≠z}q(z,z'). Total jump rate is at most 2(d+1); hence the chain is nonexplosive. For interior cells with all z_i positive, every corner r=d+1, so all neighbor rates equal 2/(d+1). At the cone boundary rates need not be equal.

Let X^{l,∞} be the natural diffusion on SG_∞(l)=∪_{m≥1}l^m SG(l), started at the origin. We use precisely the cell time normalization of source §2.2–2.3: restricted unit cell has unit Hausdorff mass, corner-to-corner effective resistance 1, energy E_l of the compact source, and the global Dirichlet form is the sum of the unit-cell forms with common values at shared vertices. This is the usual infinite blow-up extension of the compact diffusion and yields the source's unrescaled clock; no additional l-dependent time factor is introduced.

**Theorem.** For every 0<t_1<...<t_k<∞,
 (X^{l,∞}_{t_1},...,X^{l,∞}_{t_k}) ⇒ (Z_{t_1}+U_1,...,Z_{t_k}+U_k),                 (2)
where U_1,...,U_k are independent uniform Lebesgue points on Δ, independent of the entire chain Z. If time zero is included, its limiting value is deterministically 0. Equal observation times are of course the same random position, not independent. The sequence of continuous path laws is not tight in the local uniform topology. Thus the explicit unrescaled FDD question in Remark 1.4(c) is answered for all d≥2 with exact rates (1). The limiting laws do not define a stochastically continuous Euclidean position process. This does not assert convergence of a pathwise cell-label process or give a functional limit in any different topology.

## 2. Unit-cell energy and mixing ingredients

Write F_l=SG(l)⊂Δ, with measure μ_l of total mass one, resistance form (E_l,D_l), and symmetric Markov semigroup P_t^l. Source (2.2)–(2.5) gives resistance R_l(e_i,e_j)=1 for distinct corners and (2.6) commute identity with this exact normalization. Source Theorems1.2,1.3,1.5 give numbers τ_l→0 such that X^l_{τ_l·} from 0 converges in continuous-path topology to normally reflected Brownian motion on Δ; for each compact positive time interval the accelerated heat kernels converge uniformly to the reflected Brownian heat kernel relative to uniform probability measure on Δ. By simplex symmetry the functional convergence holds from any corner. In particular for distinct corners a,b and H_b the compact-cell first hitting time of b,
 H_b/τ_l→∞ in probability.                                        (3)
Indeed the limiting reflected Brownian motion from a does not hit the distinct point b in d≥2 (also explicitly noted in source Remark1.4); the continuous-path functional convergence and closed event min_{[0,T]}|X−b|=0 imply vanishing probability of hitting by each fixed accelerated time T.

For completeness μ_l converges weakly to Lebesgue probability μ on Δ. The first-generation unit-simplex partition has N_{d,l}=binom(d+l−1,d) equal-mass cells on the mesh translations indexed by nonnegative integer tuples of sum ≤l−1. Their diameter is 1/l; replacing a μ_l point by the cell's lower corner changes any continuous test by its modulus at 1/l. The uniform mean of these corner test values is a Riemann sum on the simplex (linear coordinate map), converging to μ. Thus convergence of integrals is available independently of diffusion convergence.

Choose fixed T_0 large enough that reflected Brownian transition density p^Δ_{T_0} is within 1/4 of 1 uniformly. This uses the standard compact connected Neumann diffusion on a regular simplex, whose continuous positive-time heat kernel is bounded and strictly positive, and tends uniformly to its invariant probability. Alternatively take a fixed time with positive minimum and iterate its Doeblin contraction. Theorem1.5 then yields for large l
 1/2≤p^l_{b_l}(x,y)≤3/2,  b_l=τ_l T_0.
Write P^l_{b_l}=(1/2)Π_l+(1/2)Q_l, where Π_l averages over μ_l and Q_l is a symmetric Markov operator preserving μ_l. On mean-zero L², its norm is at most 1/2, hence the nonzero spectrum of the positive generator A_l of P_t^l=e^{-tA_l} lies in [log2/b_l,∞). In particular
 ||f−μ_l(f)||²_{L²(μ_l)} ≤ b_l/log 2 · E_l(f,f).                    (4)
For t≥b_l, kernel convolution and same contraction give uniform |p^l_t(x,y)−1|≤(1/2)^{floor(t/b_l)} up to an absolute constant, since applying the Markov semigroup for remaining fractional time preserves the sup bound. Consequently
 ∫_{b_l}^∞ |p^l_t(x,y)−1|dt = O(b_l)                              (5)
uniformly on F_l². This discrete contraction argument needs no uniform small-time heat estimates.

## 3. Corner Green matrix asymptotically diagonal

For each l, point evaluation f↦f(a)−μ_l(f) is bounded on the mean-zero energy Hilbert space: integrate the resistance inequality |f(a)−f(x)|²≤R_l(a,x)E_l(f,f) and use compactness of F_l for its resistance metric (source §2.2). This bound need not be uniform in l. Let g_{l,a} be its Riesz representative in the mean-zero energy space. Define G_l(a,b)=E_l(g_{l,a},g_{l,b})=g_{l,a}(b). This is also
 G_l(a,b)=∫_0^∞(p_t^l(a,b)−1)dt.                                  (6)
Here is a justification that also ensures finiteness: for each l the energy domain embeds compactly into L² by the resistance inequality and compact resistance metric (mean-zero uniform bound and equicontinuity). Take positive eigenvalues λ_j with real orthonormal continuous eigenfunctions φ_j (zero eigenfunction 1), so the evaluation Riesz representation gives Σ_j φ_j(a)²/λ_j<∞ and G_l(a,b)=Σ_j φ_j(a)φ_j(b)/λ_j. For t>0 the heat kernel has its spectral expansion; this follows, e.g., by applying the continuous kernel at two half times and Parseval in L², the coefficients being e^{-tλ_j/2}φ_j(a). Cauchy–Schwarz ensures Σ_j |φ_j(a)φ_j(b)|/λ_j<∞, so termwise integration proves (6). In particular p_t(a,a)−1≥0.

Permutation symmetries of the simplex make all diagonal corner Green entries equal to u_l and all offdiagonals equal to w_l. By resistance identity, squared energy-dual norm of f(a)−f(b) is R_l(a,b)=1, hence
 2(u_l−w_l)=1.                                                     (7)
This identity is exact, not asymptotic.

We prove w_l→0 via point resolvent. For α>0 let R_{l,α}(a,b)=∫_0^∞e^{-αt}p_t^l(a,b)dt. It is the evaluation Riesz kernel for E_l+α⟨·,·⟩ by the same spectral reasoning including constants. Standard hitting identity
 R_{l,α}(a,b)=E_a(e^{-αH_b})R_{l,α}(b,b)                          (8)
can be justified directly: approximate evaluation at b by the μ_l-average on a shrinking resistance ball B around b, bounded linear functionals whose difference from evaluation is bounded in E_l+αL² norm by sup_{y∈B}sqrt R_l(y,b). Their resolvent potentials converge in that Hilbert norm to R_{l,α}(·,b), uniformly on F_l by the resistance inequality plus control of the mean. By strong Markov, the average-density potential evaluated at a outside B is its conditional discounted value at the first entrance into B, because the density vanishes before entrance. Use nested closed balls with positive μ_l and a outside. As radius→0 the entrance times increase to H_b (continuous paths in equivalent compact topology, including ∞); at a finite entrance the position is in the ball. Uniform convergence and boundedness give (8) by dominated convergence. This proof uses no pointwise equality of densities at a stopping time.

Set α_l=1/τ_l and h_l=E_a(e^{-H_b/τ_l})→0 by (3). From (6), (5), nonnegativity of p, and p_t(b,b)−1≥0,
 w_l≥−b_l−O(b_l),
 w_l≤e^{α_l b_l} R_{l,α_l}(a,b)+O(b_l)
     =e^{T_0}h_l R_{l,α_l}(b,b)+O(b_l)
     ≤e^{T_0}h_l (u_l+τ_l)+O(b_l).
Use u_l=w_l+1/2 from (7), absorb the o(1) coefficient of w_l into the left side, and let l→∞. We get
 G_l|_{corners}→(1/2)I_{d+1}.                                     (9)
In particular, for all sufficiently large l it is positive definite.

For real cell mean m and arbitrary prescribed corner values a_i, the minimum E_l energy over functions satisfying these constraints is exactly
 Φ_l(m,a)=(a−m1)^T G_l^{-1}(a−m1).                                (10)
Indeed subtract mean m and project orthogonally in the energy Hilbert space onto the span of the corner evaluation representers. Their nonsingular Gram matrix is G_l, so coefficient vector G_l^{-1}(a−m1) yields a mean-zero member with prescribed corner values; any other member has nonnegative orthogonal additional energy. By (9),
 Φ_l(m,a)→2Σ_i(a_i−m)^2                                           (11)
uniformly on bounded finite-dimensional sets. Moreover the minimizing functions are L²-close to their mean as l→∞ by (4).

## 4. Finite unions, exact killed limit and boundary evaluation

First work on a fixed finite collection S of unit cells, containing root 0; each is a copy F_{l,z}=z+F_l. If a corner is also incident to an excluded cell, declare it a killing point, let K_S be that set of corners. Glue all shared corners; the finite union carries measure Σ_{z∈S}μ_{l,z} with no double mass at corner points (Hausdorff dimension positive). Its killed domain consists of one member of D_l per cell, with equal values at common corners and value zero at K_S. Energy is E_l^S=Σ E_l. This is the part Dirichlet form of the infinite diffusion killed when hitting K_S. This follows from local gluing of resistance forms: source (2.3), upon scaling up l^m, has energy ρ_l^{−m} times the energy on F_l in scaled coordinates, and each unit-cell piece has E_l; reference measure scales by N_{d,l}^m so each unit cell has mass one. A function vanishing on K_S can be extended by zero outside, continuously at every contact and with exactly its original energy, giving the killed form. Points have positive capacity and no mass, so boundary conditions are at literal vertices. If S is chosen within the l-level infinite lattice of cells with all incident neighbors in the relevant finite region also present, the killing set is identical for large l (see §5).

Denote Hilbert space H_l=L² of this finite union, identify as direct sum over cells up to null corners. Let P_l^c:H_l→R^S assign vector of cell means, and J_l:R^S→H_l introduce cellwise constant functions (no continuity required of these L² test functions). Norm on R^S is ordinary sum of squares; mass 1 each. By (4), any form-domain u_l with bounded energy satisfies
 ||u_l−J_l P_l^c u_l||²≤(b_l/log2)E_l^S(u_l,u_l)→0.               (12)

For fixed means m_z and common corner values a_v (zero at K_S), energy minimum equals Σ_z Φ_l(m_z,a|∂z) by independent cell projections (10). Minimizing further over free a_v yields a finite quadratic form Q_l^S(m). By (9) each cell quadratic is uniformly bounded above and below by positive constants times Σ_{v near z}(a_v−m_z)^2 for large l. Thus for bounded m and energy, all a_v bounded, and the limit minimum is
 Q^S(m)=min_{a_v=0(v∈K_S)} 2Σ_{z∈S}Σ_{v∈∂z}(a_v−m_z)^2.          (13)
Minimizers unique in free corners: each appears at least once in sum. At v not in K_S, a_v is the average of m_z over incident cells in S. At killing corners a_v fixed zero. Passing to minima is rigorous by boundedness and uniform convergence of the finite quadratics; any candidate m has minimizing recovery functions from (10), with energy→Q^S(m) and L²→J_l m by (12). For any bounded-energy sequence with means limiting m, corner values bounded, liminf E_l^S≥Q^S(m). If also energies converge to Q^S(m), every subsequential limit of corner values must be the unique minimizing a_v in (13), so convergence holds at *every* corner. This last property is needed for starting at the origin point, not an L² initial density.

Eliminating each free corner in (13) yields
 Q^S(m)=Σ_{v∉K_S} (2/r(v))Σ_{z<z', z,z'∈I(v)}(m_z−m_{z'})²
       +Σ_{v∈K_S}2Σ_{z∈S∩I(v)}m_z²,                              (14)
where free corners have all their incident cells in S and order z<z' is arbitrary to count each unordered pair once. Identity Σ(a_i−mean)^2=(1/r)Σ_{i<j}(a_i−a_j)^2. With the counting Hilbert norm, (14) is exactly Dirichlet form of finite continuous-time walk with offdiagonal rates (1) through free corners, and killing at rate 2 per killing corner incident to a cell. Note the boundary rule kills all encounters at an outer corner, including those which might otherwise return to interior cells; this is the correct finite-volume part process, not necessarily the trace of global Z killed only after a jump outside S. Both agree until near outer boundary.

We give direct semigroup convergence to avoid unstated varying-space assumptions. Let A_l^S be the positive selfadjoint generator of killed form; A^S the finite positive matrix of Q^S. For any sequence f_l with ||f_l|| bounded and cell means P_l^c f_l→f, the resolvents u_l=(I+A_l^S)^{-1}f_l are the unique minimizers of E_l^S(u,u)+||u||²−2⟨f_l,u⟩. Objective compared to zero bounds both energy and norm; (12) makes u_l L²-close to J_l m_l. Along any convergent subsequence m_l→m, the linear term tends ⟨f,m⟩, and liminf energy ≥Q^S(m). Recovery functions for every m prove the minimizing limit is unique m=(I+A^S)^{-1}f. Hence
 ||(I+A_l^S)^{-1}f_l−J_l(I+A^S)^{-1}f||→0.
The same holds for any positive integer power of resolvent by induction, and linear combinations with zero constant term. For t>0 functions ψ_t(x)=e^{-t(x^{-1}−1)} and ξ_t(x)=sqrt(x^{-1}−1)e^{-t(x^{-1}−1)} on x∈(0,1], set value0 at x=0; both continuous on [0,1]. Approximate each uniformly by polynomials with zero constant term (subtract approximate value at zero). Spectral theorem gives
 ||e^{-tA_l^S}f_l−J_l e^{-tA^S}f||→0,
 ||(A_l^S)^{1/2}e^{-tA_l^S}f_l−J_l(A^S)^{1/2}e^{-tA^S}f||→0.
The second equality implies energies converge to Q^S(e^{-tA^S}f). Therefore actual corner evaluations of the smoothed functions converge to minimizing corner averages by (13). The killed semigroup has continuous energy versions for t>0, whose values at nonpolar points are the process expectations (regular Dirichlet correspondence, or resolvent kernel approximation); all unit corners nonpolar. In particular origin belongs only to cell0 and is not killing if S contains a neighborhood of cell0. Its limiting value is just the coordinate0 of e^{-tA^S}f. No assertion that an arbitrary shared-corner starting point selects a unique cell; there its limit would be the average over incident cells.

For bounded continuous spatial function φ, multiplication by φ is bounded on H_l. If g_l→J_l m in L², cell means of φ g_l tend m_z μ(φ(z+·)) by μ_l⇒μ and Cauchy–Schwarz. Apply this observation and semigroup convergence recursively from latest to earliest prescribed observation time. The killed joint product expectation from origin with 0<t_1<...<t_k equals the iterated killed semigroup and multiplication expression evaluated at origin; each strictly positive time gap yields smoothing, and last input bounded. Thus it tends to the corresponding finite killed-chain expectation of Π_j μ(φ_j(Z_{t_j}+·)), restricted to survival to t_k. This is precisely independent within-cell uniform observations given the chain. Also taking φ≡1 gives convergence of killed survival probability to finite killed-chain survival.

## 5. Infinite geometry and localization

Identify the first-generation translations by nonnegative integer digit vectors a with coordinate sum≤l−1 (after blowing up by l). This arrangement has binom(d+l−1,d) members, matching source (2.1). Their unit simplices lie in lΔ and meet only at vertices: in standard simplex coordinates, Δ_z={x_i≥z_i, Σx_i≤Σz_i+1}, so a common point of distinct integer translates forces the coordinatewise max to have sum equal to the smaller upper bound and hence is exactly a vertex. Iterated scaling gives unit-cell translations of the infinite blow-up of form Σ_{j=0}^{m-1}l^j a_j, with each digit vector nonnegative sum≤l−1; all lie in V. Every fixed tuple z∈V is present whenever l>|z|_1 (choose its own digits at level0 and zero others). Consequently any finite set of cells and their finitely many incident neighboring cells in V are present for sufficiently large l. All vertex contacts then exactly form I(v) as defined above. In particular neighborhoods of bounded radius in the cell adjacency graph agree. No extra contacts emerge from cells farther away, since any cell sharing a vertex must be one of I(v).

Let S_R be graph-distance≤R ball from cell0 in infinite graph on V with adjacency by sharing a vertex. It is finite because degree≤d(d+1), and union of its unit simplices has outer killing corners K_R incident to at least one excluded cell. For large l, S_R and all incident cells exist in the actual infinite gasket, and K_R exactly represents the exit boundary of this finite union. The part of the original diffusion prior to hitting K_R is the finite killed process of §4. The finite killed-chain rates agree with infinite Z until the chain enters some boundary-adjacent cell; any cell incident to a killing corner has graph distance at least R, because an excluded neighbor has distance>R. Thus the finite killed chain can be coupled with Z until it hits distance R. Its rate including killing is ≤2(d+1) (each incident corner contributes at most 2). Therefore probability of killing by fixed t is bounded by P(Pois(2(d+1)t)≥R), tending to zero as R→∞. Likewise the infinite Z remains well-defined and stays in S_R with probability tending to one. The finite limit and total rates justify this comparison even if the killed boundary suppresses some internal moves; such suppression starts only at distance R.

For any fixed t, §4 killed survival convergence gives
 limsup_{l→∞}P_0(X^{l,∞} hits K_R by t)≤P(Pois(2(d+1)t)≥R).
For bounded product tests at times through t_k, difference between full expectation and killed expectation is at most product sup norms times this event probability. For finite killed-chain and global chain analogous bound by coupling. Let l→∞ then R→∞. Obtain (2) for bounded continuous product tests. Marginal tightness follows from the same exit estimate and compactness of finite union of Euclidean simplex cells; thus product tests determine joint weak convergence (each subsequential limit agrees, or approximate continuous tests on compact products). This proves the infinite-volume conclusion without a global uniform spectral estimate on the fractal.

## 6. No continuous functional limit, and exact meaning of boundary rates

Suppose there were tightness in local uniform topology on continuous paths. A weakly convergent subsequence would have continuous limit and therefore the finite-dimensional distributions (2). Fix t>0 and a distance ε>0 with P(|U_1−U_2|>ε)=c_ε>0, possible for a full-dimensional uniform simplex. For every δ>0, on event Z_t=Z_{t+δ}=0 (e.g. no jumps up to t+δ, probability e^{-d(t+δ)}), positions at those two distinct times are independent uniform points on Δ. Hence
 P(|Y_{t+δ}−Y_t|>ε)≥e^{-d(t+δ)}c_ε.
As δ↓0 this stays bounded below, contradicting stochastic continuity of continuous paths. Thus no tightness and no continuous uniform functional limit.

Rates at origin cell: corner0 valency1 contributes nothing, each e_i valency2 contributes one neighbor e_i of rate1, total d. At interior z with every coordinate positive, all corners have valency d+1, neighbor rates equal 2/(d+1), total 2d. At boundary z=e_1 and d≥2, corners e_1 and 2e_1 have valency2 and produce edges of rate1, whereas corners e_1+e_j (j≠1) have valency3 and produce edges of rate2/3. Hence literal uniform choice of every neighbor fails on cone boundary; jump waiting times remain exponential with state-dependent total. Source intuition of uniform observations inside cells is exact as a finite-dimensional conditional statement, but source uniform-neighbor expectation requires this stated correction.

## 7. Prior and limits

Primary exact arXiv2509.20657v1 Remark1.4(c) and journal DOI matched; source Theorems1.2,1.3,1.5 and normalization §2.2 explicitly used as inputs and credited, not re-proved. Resistance Riesz kernels, compact selfadjoint spectral calculus, Dirichlet part processes and strong Markov resolvent are classical. The exact Green diagonalization and resulting Schur-complement cell walk are the candidate new resolution of the explicitly left-open FDD question.

Ordinary indexed source-ID and author/title searches on 2026-12-26 for Croydon–Hambly–Kumagai plus tetrahedra finite-dimensional unrescaled limit returned source and bibliographic derivatives; no equivalent result found. Root exact repository search for 2509.20657 and all three authors returned zero. No denied archives or alternative routes attempted; priority provisional, no search can establish first publication. No claim of Lean verification or external review. The result is for d≥2 natural infinite gasket and fixed positive observation times under the source normalization; not variable-dimension asymptotics, a path-level limit for the rescaled cell process, or a solve of source Remark1.4(a) sharp time-scale constant.
