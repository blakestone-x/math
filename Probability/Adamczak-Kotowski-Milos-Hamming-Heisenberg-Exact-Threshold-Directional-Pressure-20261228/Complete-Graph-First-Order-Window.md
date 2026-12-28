# Complete-graph quantum interchange at the first-order transition: exact logarithmic finite-size shift, coexistence weights, and Gaussian Vandermonde shapes

Internally audited theorem, December 28, 2026. Two independent cold mathematical/source reviews passed, and the director independently recomputed the Schur saddle constants. Worldwide priority and external review remain provisional. This is a separate companion to the all-integer-q high-degree weighted expander theorem. Only complete graph is asserted here. In particular, no claim of universal mixture proportions for general expanders.

## 1. Source and prior discipline

J. E. Björnberg, J. Fröhlich, D. Ueltschi, *Quantum Spins and Random Loops on the Complete Graph*, Commun. Math. Phys. 375 (2020) 1629–1663, DOI 10.1007/s00220-019-03634-x, https://arxiv.org/html/1811.12834 and https://link.springer.com/article/10.1007/s00220-019-03634-x. Theorem 2.3 and equivalent Theorem 3.3 give mean-field averaged-spin and loop transforms. Appendix C Lemma C.1, p.1660, explicitly asserts uniqueness of the maximizer for every positive inverse temperature, including coexistence. This assertion is false for every q>=3: at critical inverse temperature the uniform spectrum and one ordered spectrum have identical free energy. The underlying limiting transform at critical, interpreted with the ordered spectrum, is nevertheless correct by the finite-size calculation here. The proof's invocation of uniqueness requires repair. Direct published PDF extract and arXiv HTML lines 876–886 verified. Prior Björnberg, *The free energy in a class of quantum spin systems and interchange processes*, J. Math. Phys. 57, 073303 (2016), DOI 10.1063/1.4959238, https://arxiv.org/html/1512.06986v1, Theorem 4.2, already identifies the exact tie and extremal maximizers.

Mandatory recent prior: Sergio Escobar, Lin Lin, Michael Ragone, Kevin D. Stubbs, *On the Metastability of the Mean-Field Interchange Model for Local Dimension ≥3*, arXiv:2610.01987v2 (October 5, 2026), https://arxiv.org/html/2610.01987v2, direct current HTML §1, Appendix C Eq(C.3), Lemma C.5 and Theorem D.7 checked. It explicitly recognizes both maximizers at coexistence, and computes the exact stationary Schur weights and polynomial bounds sufficient for spectral-gap metastability. At exact coexistence its D.7 proof chooses whichever of two well neighborhoods has stationary mass ≤1/2, without determining the weights. Thus correction of uniqueness and exact Schur weight are prior; distinct additional result is the sharp polynomial relative mass, explicit shifted finite-size window and limiting shape law, not first correction of the tie or first mean-field transform. The same QIP merged-program companion Basso et al. arXiv:2607.21798 treats q=2 continuous transition and Davies gap; no such first-order window there. QIP 2027 program lists both. Conventional queries for critical finite-size log shift/coexistence in quantum interchange return BFU and these metastability works, no exact window identified. Direct WRS (13,646 works) exact IDs, Young diagram and related thermal terms, direct Luminary and Diderot queries, and indexed Hexagon/EvidencePress exact title searches produced no matching coexistence window. An adjacent recent result, WRS-P013282-v1 (Dec. 27), treats iid product-state weak Schur sampling and colliding Gaussian eigenvalue shapes, not the interacting two-well Gibbs tilt or log/N shift; earlier Its–Tracy–Widom and Kahn–Guţă colliding spectrum methods are credited. These are provisional priority checks.

## 2. Statement

Fix integer q>=3. Let N→∞, and put bridge rates t_N>0 per pair on K_N; equivalently per-site weighted degree a_N=(N−1)t_N. The Gibbs Hamiltonian is t_N ∑_{u<v}T_{uv}, with T the tensor swap on q-dimensional local spin. The loop model is Poisson interchange on [0,1) tilted by q^{#cycles}, then color each permutation cycle independently uniformly in q colors as usual. Write C_N for the vector of q vertex color proportions.

Put
 Q=q(q−1)/2, L=N+Q, b_N=L t_N,
 A=2(q−1)/(q−2) log(q−1),
 z=(q−2)/(q−1),
 d=(q−2)^2/[2q(q−1)]>0,
 c=q−A>0, s=q(q−1)−A>0.

Consider b_N→A, with arbitrary rates. Let
 g_b(p)=−∑_i p_i log p_i+(b/2)∑_i p_i²
on the simplex. The two local maximum spectra near A are
 p^u=(1/q,...,1/q), p^o(b)=( [1+(q−1)z(b)]/q, [1−z(b)]/q,...),
where z(b) is the larger positive stationary root b z(b)=log[(1+(q−1)z(b))/(1−z(b))]. Define the exact finite-size coexistence coordinate
 T_N=L[g_{b_N}(p^o(b_N))−g_{b_N}(p^u)]+(q−1) log L.
Then the ordered well probability is
 Pr(ordered well)= K_q exp(T_N)/(1+K_q exp(T_N))+o(1),
where the error is absolute, and in fact the ratio of ordered and uniform well masses has relative error 1+o(1). The explicit constant is
 K_q= z^{2(q−1)} (q−1)^{(q−2)/2} c^{(q²−2)/2} s^{-q(q−2)/2}/(q−1)!.

For every subsequence on which T_N→T∈[-∞,+∞], the empirical color law converges to
 (1−w) δ_{(1/q,...,1/q)}+w Law((1−z)/q+z D),
where D~Dirichlet(1,...,1) and w=K_q e^T/(1+K_q e^T), with the natural endpoint interpretations. All moments converge (bounded fractions). On the bridge model, the normalized probability that two iid uniform vertices lie in the same cycle tends to w z²/(q+1). At T=+∞, macroscopic-cycle existence holds with probability tending to one in the usual limit as the minimum macroscopic fraction shrinks to zero. At T=-∞ total mass in macroscopic cycles tends to zero in probability; no exponential bound at this shrinking-parameter window claimed.

More explicitly, the derivative of the well-free-energy difference at A is d. Thus the nontrivial coexistence window is
 b_N=A−(q−1) log L/(d L)+u/L+o(1/L)
and T_N→d u. Center including log K_q gives half mass when u=−log K_q/d. For original common rate a_N/(N−1) this becomes
 a_N=A−[(q−1)/d] log N/N+[u−A(Q+1)]/N+o(1/N).
For BFU common rate β_N/N, instead β_N=A−[(q−1)/d] log N/N+[u−AQ]/N+o(1/N).
These two normalizations must not be confused. At fixed a_N=A or fixed BFU β_N=A, T_N→+∞ and the ordered law is selected, despite equality of leading free energies. This repairs the critical endpoint of the BFU limiting-transform proof.

Additionally, conditional on either well the recentered shifted row proportions have exact Gaussian-Hermitian eigenvalue shape, described below.

## 3. Exact finite weights

Schur–Weyl duality decomposes (C^q)^{⊗N} into U(q) irreducible highest weight λ (partition of N with at most q parts) and symmetric group irreducible λ, including zero-length rows. The class sum ∑ T_{uv} acts as scalar κ_λ=∑_{(i,j)∈λ}(j−i)= (1/2)∑_i λ_i(λ_i−2i+1). Put l_i=λ_i+q−i. These l_i are strictly descending nonnegative integers summing to L=N+Q, and conversely every such vector is one partition. Let V(l)=∏_{i<j}(l_i−l_j)>0. Weyl dimension and hook-length formula give
 dim U_λ=V(l)/∏_{j=1}^{q−1}j!,  dim S_λ=N! V(l)/∏ l_i!.
This is exactly the BFU representation-theoretic identity and Escobar–Lin–Ragone–Stubbs Eq(C.3). The elementary expansion λ_i(λ_i−2i+1)=(l_i−q+i)(l_i−q−i+1)=l_i²+(1−2q)l_i+(q−i)(q+i−1) shows all terms other than l_i² in κ_λ are constant on the constrained lattice. Consequently the probability of l is exactly proportional to
 W_N(l)= V(l)^2 × [L!/∏ l_i!] × exp[(b_N/(2L))∑ l_i²].                (1)
Constants independent of l dropped from both numerator and denominator. Use p=l/L and Euclidean tangent hyperplane H={u∈R^q:∑u_i=0} with intrinsic Lebesgue measure. The partition lattice at scale √L has covolume √q L^{−(q−1)/2}: basis e_i−e_q of integer tangent lattice has Gram I+J, determinant q. Affine translates caused by noninteger Lp centers do not matter for Riemann sums.

## 4. Maximizers, curvatures and exact shift

Recall the scalar Potts optimization from Björnberg Thm4.2 and the all-q expander manuscript. Every maximum is interior because −ε log ε improves boundary; log p−bp constant gives at most two levels; more than one large level has positive Hessian along their exchange. The nonuniform candidate z∈(0,1) solves b=ℓ(z)/z, ℓ(z)=log[(1+(q−1)z)/(1−z)]. For q>=3 the ratio ℓ(z)/z strictly decreases then increases (ℓ'' changes from negative to positive once, and derivative numerator zℓ'−ℓ crosses zero once). Consequently only upper positive stationary root is local maximum. At A, z=(q−2)/(q−1), ordered p_1=(q−1)/q, other p_i=1/[q(q−1)]; entropy loss (q−2)log(q−1)/q equals quadratic gain A(q−2)^2/[2q(q−1)]. The ordered root lies strictly on increasing branch, because zℓ'(z)−ℓ(z)=q(q−2)/(q−1)−2log(q−1)>0 from x−1/x>2log x for x>1. The uniform curvature c=q−A>0 is the same strict inequality. Thus the two distinct maxima at A are exactly u and o in the sorted simplex, both interior in unsorted simplex and nondegenerate as stationary points on H. By implicit function theorem the ordered branch is smooth in a neighborhood of A and remains a strict local maximum. Write γ(b)=g_b(p^o(b))−g_b(p^u). Then γ(A)=0 and derivative γ'(A)=(||p^o(A)||²−||p^u||²)/2=d, by stationary envelope differentiation. Taylor γ(b)=d(b−A)+O((b−A)^2) handles log L/L shifts with L(b−A)^2→0. For arbitrary b_N→A the exact T_N uses γ, avoiding unjustified linear approximation.

Negative Hessian of g_A on H is compression of diag(1/p_i−A). At uniform it is c I_H. At ordered it is c_s=s on H_small={u_1=0,∑_{i≥2}u_i=0}, and c on its orthogonal longitudinal line with unit vector e=(√((q−1)/q),−1/√[q(q−1)],...); cross term zero by zero sum of small-block coordinates. Indeed longitudinal coefficient =((q−1)/q)(q/(q−1)−A)+(1/q)(q(q−1)−A)=q−A. All curvature constants positive. For b near A Hessians converge and stay uniformly positive on H around these stationary centers.

## 5. Uniform discrete Laplace method in the ordered chamber

Take disjoint sufficiently small balls about p^u and p^o(A), within the positive simplex, and for large N denote corresponding sets of shifted l by U_N and O_N. Around moving ordered center p^o(b_N), every pair p_1−p_i (i>=2) is bounded below by z/2; all other pairs are near equal. Outside the two balls on the closed sorted simplex, compactness and the exact two maximizers at A give a fixed strictly lower free energy than either center for all large N. Bound multinational coefficient by exp(L H(p)) (this follows from probability ≤1 of that outcome under Multinomial(L,p)); V(l)^2≤L^{2Q}; count ≤(L+1)^q. Thus outside mass is exponentially negligible relative to either well. No approximation assumes separation from the coordinate-zero boundary except locally around the strictly positive centers.

In either well let p_*=p^u or p^o(b_N), u=(l−Lp_*)/√L. Uniform Stirling where p_i bounded below yields
 W_N(l)= (2πL)^{−(q−1)/2} (∏ p_i)^−1/2 V(l)^2 exp[L g_{b_N}(p)](1+O(L^-1)).
At fixed bounded u, stationary first variation zero, Taylor remainder O(||u||³/√L), and negative quadratic exponent converges to respective Hessian forms in §4. Uniform integrable domination across each fixed ball: Hessian strictly negative on H throughout sufficiently small balls (uniform for b_N near A), so g_b(p)−g_b(p_*)≤−η||p−p_*||². Stirling prefactor bounded by C L^{- (q−1)/2}; after dividing V(l)^2 by the appropriate power of L, within-block Vandermonde is polynomial in u and cross terms normalized by L each bounded by 1. Therefore summands after normalization are bounded by C(1+||u||)^{2Q} exp(−η||u||²). Shifted-grid Riemann sums converge by local uniform convergence on bounded u away from the measure-zero chamber walls, with tails bounded uniformly by annular counting and this Gaussian polynomial. For a direct counting bound, grid cells of diameter O(L^-1/2) in H centered at each lattice point are disjoint and have volume √q L^−(q−1)/2. Each cell's radius differs from center's by at most a constant, giving domination by a slightly wider Gaussian; then tail integral vanishes. Strict descending l versus weakly descending chamber boundaries is immaterial, since walls have measure zero and Vandermonde vanishes on repeated l.

At U_N all differences l_i−l_j=√L(u_i−u_j), so V(l)^2=L^Q V_q(u)^2 exactly. The chamber is u_1>...>u_q. At O_N, q−1 cross gaps to row 1 each scale L(z+o(1)) and remaining pairs among rows 2,...,q scale √L, so V(l)^2/L^{Q+q−1}→z^{2(q−1)} V_{q−1}(u_2,...,u_q)^2. Sorted constraint on first row is automatic throughout ball; the remaining chamber u_2>...>u_q is exact because lower centers equal. Combining Riemann density and Stirling prefactor gives
 Z_u = e^{L g_b(p^u)} L^Q C_u [1+o(1)],
 Z_o = e^{L g_b(p^o(b))} L^{Q+q−1} C_o [1+o(1)],
where constants (D=q−1)
 C_u=(2π)^−D/2 /√q × (∏p_i^u)^−1/2 × I_q(c),
 C_o=(2π)^−D/2 /√q × (∏p_i^o(A))^−1/2 × z^{2(q−1)} × √(2π/c) × I_{q−1}(s).
The factor √(2π/c) follows longitudinal integration using the orthogonal decomposition of H. Vandermonde of lower coordinates depends only on H_small, not common longitudinal shift. Both finite integrals are nonzero. Relative errors hold even when b_N−A tends to zero arbitrarily slowly, as using moving stationary center removes the linear drift. If desired, conditional law of u at each well follows by inserting any bounded continuous test in these same dominated Riemann sums: uniform well sorted trace-zero GUE density proportional to V_q(u)^2 exp(−c||u||²/2) on H; ordered well independent longitudinal N(0,1/c) and sorted trace-zero lower-block GUE density proportional to V_{q−1}² exp(−s||v||²/2). This concerns Schur row spectrum rather than a joint physical spin measurement.

## 6. Explicit constants

For m>=2, let I_m(k) be the ordered trace-zero integral ∫_{u∈H_m, u_1>...>u_m} V_m(u)^2 exp(−k||u||²/2) du. The Gaussian Vandermonde (Mehta) integral on all R^m is (2π)^{m/2} k^{-m²/2}∏_{j=1}^m j!. Its elementary derivation: replace Vandermonde monomials by monic scaled Hermite polynomials; Andreief determinant integration yields m! times product of their squared norms, each norm √(2π) j!, j=0,...,m−1 at k=1; rescale by k^-1/2. Split orthogonally into trace-zero H_m and common coordinate t=(∑u_i)/√m; V unchanged by common shifts and longitudinal Gaussian integral is √(2π/k). By symmetry divide remaining integral by m!. Therefore
 I_m(k)=(2π)^{(m−1)/2} k^{−(m²−1)/2} ∏_{j=1}^{m}j! / m!.
At ordered vs uniform, product-of-p ratio is (∏p_i^u /∏p_i^o)^{1/2}=(q−1)^{(q−2)/2}. The I ratio times longitudinal sqrt(2π/c) is c^{(q²−2)/2}s^{−q(q−2)/2}/(q−1)!, because the ordered lower chamber is divided by (q−1)! and uniform by q!, and each respective factorial norm product is included. This gives K_q=C_o/C_u exactly, no hidden permutation multiplicity q: the q possible choices of large coordinate are equivalent under sorting and represented by the single ordered chamber with its different wall group. In unsorted normalization the same q factor appears through comparing m! denominators.

## 7. From exact Schur wells to physical color law

Let h_1,...,h_q be distinct real eigenvalues of A_0. Gibbs character ratio for averaged scalar observable Abar=(1/N)∑A_{0,v} is conditional on λ:
 Tr_{U_λ} exp(Abar)/dim U_λ = s_λ(e^{h_1/N},...,e^{h_q/N})/s_λ(1,...,1).
This follows since exp(Abar)=⊗ exp(A_0/N) and class sum acts as scalar per representation. By Weyl determinant formula the ratio equals
 [V(h)/(N^Q V(e^{h/N}))] HCIZ(diag(h),diag(l/N)),                 (2)
using HCIZ(A,B)=∫_{U(q)} exp(Tr A U B U*) dU = (∏_{j=1}^{q−1}j!) det(e^{h_i l_j/N})/[V(h)V(l/N)].
The bracket tends to one independently of l; repeated h extend by continuity (or simply use distinct h, dense enough for Cramér–Wold). HCIZ continuous uniformly on compact scaled shape space since l/N bounded. Therefore inside each well, l/N→p^u or p^o(A), as L/N→1; conditional transform tends to their respective Haar-orbit transforms. By dominance and ratio in §5, unconditional transforms converge to mixture along every T_N convergent subsequence. The scalar sum for diagonal A_0 is exactly h·C_N by cycle-constant color trace. Compactness and exponential-transform uniqueness (or real characteristic functions by analytic continuation, unnecessary) identify full multivariate limit. Uniform orbit gives deterministic uniform colors; ordered orbit gives ((1−z)/q+z|Ue_1|_i²), i.e., Dirichlet normalized iid complex Gaussian squared norms. This reproduces the known BFU ordered law while proving exact critical selection beyond their incorrect maximizer uniqueness premise. Moments bounded and conditional variance identity from independent cycle colors gives the same-cycle limit w z²/(q+1). At w=0, largest cycle Lmax/N→0 by E∑(length/N)²→0. At w=1, continuous marginal centered color has no atom at 0 and conditional variance ≤const Lmax/N; as in expander parent, for ε↓0 the probability of Lmax≤εN tends to zero. No Poisson–Dirichlet conclusion.

## 8. Scope

This exact first-order finite-size selection is obtained from full Schur weight rather than the leading asymptotic pressure or the general high-degree product-state approximation. It does not assert that all expanders select ordered phase at their critical degree. The q=2 transition is fourth-order saddle, deliberately not part of this companion. Both the source's known transform and recent metastability theorem are cited; The logarithmic shift, exact logistic mixture and within-well Gaussian Vandermonde asymptotics are the distinct scoped results; two independent cold mathematical reviews passed and prior screening was repeated. No first discovery claim for static coexistence or the known mean-field transform.
