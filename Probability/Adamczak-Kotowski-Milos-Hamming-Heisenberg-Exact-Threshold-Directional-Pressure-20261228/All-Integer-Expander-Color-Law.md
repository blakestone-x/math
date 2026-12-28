# Sharp macroscopic cycle transition at every integer cycle weight on Hamming products and high-degree weighted expanders

Internally audited theorem, 28 December 2026. Three independent cold mathematical/source reviews and director reconstruction passed. External peer review and historical priority remain provisional. This extends the original Hamming question substantially, beyond the spin-half parent manuscript. Both source and independent prior are credited. No claim at the discontinuous critical point beyond a precise description of possible subsequential color laws. No assertion of full Poisson–Dirichlet cycle-length convergence.

## 1. Exact theorem and source

Let q≥2 be a fixed integer. On N vertices take symmetric nonnegative bridge rates w_{uv}=w_{vu}, w_{uu}=0, with constant row sum a>0 independent of N. Assume
W_2(N):=Σ_{u<v} w_{uv}²=o(N).                                    (H1)
For the ordered phase and the full color law assume also a uniform positive spectral gap of the weighted graph Laplacian:
Σ_{u<v} w_{uv}|f_u−f_v|² ≥ g Σ_v |f_v−\bar f|²,  g>0 fixed.      (H2)
Each unoriented edge independently receives a Poisson point process of intensity w_{uv} on [0,1). Transpositions in chronological order form a permutation π. Tilt its bridge law by q^{#cycles(π)}, including singleton cycles; denote the new law μ_N. After sampling π, independently color each cycle uniformly among q colors. Let C_{N,j} be the fraction of the N vertices colored j, L_N the largest cycle length, and X_N(k) the fraction of vertices in cycles of size at least k.

Put
a_c(2)=2,  a_c(q)=2(q−1)/(q−2) log(q−1) for q≥3.
The sharp phase theorem is:
(i) If a<a_c(q), or q=2 and a=2, then for every ε>0 and every sequence k_N→∞,
P_μ(X_N(k_N)≥ε)≤exp(−c_ε N) for all sufficiently large N. In particular every fixed macroscopic cycle size is exponentially unlikely. No (H2) is needed here.
(ii) If a>a_c(q) and (H2) holds, then
lim_{ε↓0} liminf_{N→∞} P_μ(L_N≥εN)=1.
(iii) Under (H1),(H2), away from a=a_c(q) at q≥3, the full color vector has the exact limit
(C_{N,1},…,C_{N,q}) ⇒ ( (1−z)/q + z D_j )_{j=1}^q,              (C)
where D is uniform Dirichlet(1,…,1) on the q-simplex, z=0 in the disordered phase (including q=2 critical), and in the ordered phase z∈(0,1) is the unique upper stationary solution
a z=log[(1+(q−1)z)/(1−z)].
All moments converge because color fractions are bounded. Each component on the ordered side is a shifted/scaled Beta(1,q−1). In particular,
E_μ Σ_cycles |C|²/N² → z²/(q+1),                                 (S)
as follows from the conditional variance of one color indicator.
For q≥3 exactly at a=a_c(q), every subsequential color law is a convex mixture of the point mass at (1/q,…,1/q) and (C) with z=(q−2)/(q−1). We do not determine the mixture weight. It may depend on the graph sequence and requires further analysis.

For the source H(d,n), fixed d, take w=β/(n−1) per adjacent pair; N=n^d, a=dβ, W_2=Ndβ²/[2(n−1)], and g=dβ times normalized adjacency gap, equivalently g=β n/(n−1). Thus source H(2,n) has the exact strict critical value β_c=a_c(q)/2 at every integer q; fixed d has β_c=a_c(q)/d. The weighted rectangular analogue has fixed positive β_i, side lengths n_i→∞, a=Σβ_i, W_2=(N/2)Σ β_i²/(n_i−1)=o(N), g=min_i β_i n_i/(n_i−1)>0. This handles all fixed d and rectangles. Growing-degree hypercubes satisfy (H1) at uniform rates a/d, so the subcritical conclusion applies; their gap tends to zero, and no supercritical theorem is asserted for that regime. More broadly ordinary D_N-regular expander families with D_N→∞ and uniform absolute rate a/D_N meet these hypotheses when the normalized Laplacian gap stays bounded below.

Exact primary problem: Adamczak–Kotowski–Miłoś, arXiv:1808.08902v2, https://arxiv.org/pdf/1808.08902 , p.3 Eq.(3) uses β/(n−1) per unoriented edge, weight θ^{C(X)}, and p.4 explicitly conjectures θ=2 threshold β=1. Pp.6–7 ask for general θ and other fixed-dimensional Hamming graphs. Theorems 1.1 and 1.2 give previous brackets β>max(θ,θ^{-1})/2 and β<min(θ,θ^{-1})/2. The ordered threshold above strictly improves the source's sufficient bound β>q/2 for integer q≥3, and is established without its cyclic-random-walk geometric exploration. At q=2,d=2 the source already gave β>1 and our independently authored spin-half parent gave β≤1 with sharp elementary finite-size pressure error.

Prior and novelty:
- J. E. Björnberg, arXiv:1512.06986, https://arxiv.org/pdf/1512.06986, Theorems 1.2 and 4.2: exact complete-graph Potts variational threshold, Proposition 1.3 disordered large-cycle mass bounds; source discussion after Proposition 1.3 explicitly separates ordered zero-field macroscopic cycles from a field-pressure kink. Those complete-graph facts are prior.
- J. E. Björnberg, J. Fröhlich and D. Ueltschi, *Quantum Spins and Random Loops on the Complete Graph*, arXiv:1811.12834, https://arxiv.org/pdf/1811.12834 , Theorems 2.3 and 3.3, Eq.(2.35), Appendix C: full complete-graph averaged-spin transform and Haar-orbit formula, with rank-one specialization Eq.(2.29). We credit the exact complete-graph laws, make no new claim there. Their stated uniqueness at the first-order critical point is not needed here; the uniform and ordered Potts profiles tie as verified below. Our new mechanism transfers the *same zero-field laws* to general high-degree weighted expanders.
- F. Brandão and A. Harrow, arXiv:1310.0017, product-state approximation and correlation rounding; T. Bergamaschi, ICALP 2023, DOI 10.4230/LIPIcs.ICALP.2023.20, https://drops.dagstuhl.de/storage/00lipics/lipics-vol261-icalp2023/LIPIcs.ICALP.2023.20/LIPIcs.ICALP.2023.20.pdf , Theorems 1 and 4, prior quantum free-energy product-state approximation using information-theoretic entropy-preserving conditioning. The elementary version below follows their general methodology, is included for exact rate and weighted hypotheses, and is not claimed as a new correlation-rounding invention. The distinct combination uses conditional product *near-optimality*, a spectral-gap identity, and conditional empirical-spin concentration plus SU(q) symmetry to obtain the zero-field distribution, rather than just an optimum or pressure. The strict subcritical side is prior-derived from the general product-pressure approximation; the all-q ordered and full color laws on this expanding-graph family are the claimed distinct scope, pending outside review.
- Direct live prior gate checked source 1808.08902 (zero WRS results, WRS Hamming interchange four irrelevant PDFs; Diderot Hamming two unrelated papers, 330 listed). Exact live source repo ID absent at checked current main 5666fb… . Broad traditional queries including Hamming interchange sharp threshold, Bergamaschi interchange, Hamming free-energy, complete graph cycle laws return the primary papers above; no matching high-degree graph transfer surfaced. Indexed Luminary no matching. Subsequent direct WRS, Luminary, Evidence Press and AIProofWatch/title-index searches and conventional Hexagon/Diderot exact-ID searches found no exact weighted directional/color transfer. Adjacent earlier bounded threshold and dense ER free-energy work was identified and is expressly credited in [the additional prior-art note](Additional-Prior-Art.md). No first noncomplete-graph macroscopic-cycle claim. Further external priority verification remains prudent.

## Related extensions

[Approximate regularity and the Erdős–Rényi corollary](Approximate-Regularity-ER.md) extend the theorem to degree deviations o(N) and to every expected degree much larger than log N, with quenched-in-probability and annealed limits (conditional exponential tail only). [Additional prior art](Additional-Prior-Art.md) distinguishes previous macroscopic-cycle existence criteria and dense graph pressure equivalence.

## 2. Quantum bridge representation

On (C^q)^{⊗N} let T_{uv} swap tensor factors and H_N=Σ_{u<v}w_{uv}T_{uv}. The Gibbs density R_N=e^{H_N}/Z_N. The Poisson expectation of the chronological swap product is e^{H_N−(Σ w_{uv})I}, from conditioning on total Poisson count and iid edges. In any chosen orthonormal one-site basis, the diagonal element of a permutation matrix at a product basis vector equals one precisely when the labels are constant on every permutation cycle. Tr T_π=q^{#cycles}. Thus the diagonal measurement of R_N in the common computational basis is exactly the cycle-color sample described above. In particular for any diagonal A, the random spectral measurement of M_A=N^{-1}Σ A_v under R_N equals Σ_j A_{jj} C_{N,j} in law. Moreover R_N is invariant under U^{⊗N} for every one-site unitary U, because each T_{uv} commutes with this action. This identity is exact at finite N.

## 3. Weighted self-decoupling, including arbitrary one-site field

We give the details to ensure validity for Hamming weights, general signed test Hamiltonians if desired, and the actual Gibbs conditional ensemble. Fix one informationally complete finite POVM (E_1,…,E_b) on C^q. It can be obtained by choosing finitely many rank-one projectors spanning Hermitian matrices, summing them to a positive-definite matrix and conjugating by its inverse square root. There exist fixed real-Hermitian dual matrices D_j with B=Σ_j Tr(BE_j)D_j for every Hermitian B. Their tensor products give the analogous inverse on two sites. Hence the trace norm difference of two q²-dimensional densities is at most C_q times the L¹ difference of their two-site POVM outcome laws. Constants depend only on the fixed q and POVM.

For an arbitrary N-site density R, perform the local POVM at every site conceptually, producing a classical vector X_1,…,X_N. For 0≤s≤k−1 select a uniform s-subset S; choose distinct i,j uniformly outside S. Write
h_s=E_{S,i} H(X_i | X_S),  0≤h_s≤log b.
Because choosing j outside S then i outside S∪{j} corresponds to a uniform (s+1)-subset and remaining i,
E_{S,i,j} I(X_i;X_j|X_S)=h_s−h_{s+1}.
Select s uniformly from {0,…,k−1}, then S and measurement outcomes x on S according to their actual marginal; assume k<N/2. Telescoping bounds the average mutual information over unmeasured pairs by log b/k. Let R^x be the conditional density on sites not in S, e.g. from square-root local instruments followed by trace of measured sites. Its outcome laws at unmeasured i,j are the classical conditional laws in the preceding information calculation, because measurements of disjoint tensor factors commute and the measured sites are traced out. Define
Δ_{ij}^x=||R^x_{ij}−R^x_i⊗R^x_j||_1
for i,j outside S, and set Δ=0 when either is measured. Classical Pinsker inequality and bounded inverse tomography imply
E_{S,x} Σ_{i<j} (Δ_{ij}^x)² ≤ C_q N²/k.                            (R1)
The count of pairs outside S varies with s, but is at most N²/2; average telescoping therefore gives this upper without exact equal pair count.

Form the conditional product density P^x=⊗_i σ_i^x, with σ_i^x=R_i^x on unmeasured sites and any fixed density (say I/q) on S. Nonselective local measurement leaves every unmeasured marginal unchanged. For any interaction K=Σ K_{ij}, ||K_{ij}||≤v_{ij}, with max_iΣ_j v_{ij}≤A, we have
|Tr R K−E Tr P^x K| ≤ 2 A k+E Σ_{i<j}v_{ij} Δ_{ij}^x
≤ 2 A k+C_q N sqrt[(Σ v_{ij}²)/k].                               (R2)
For the first inequality condition on S and use unbiased exact marginals of unmeasured pairs, bound every measured-incident pair by 2v_{ij}. The second is Cauchy–Schwarz with (R1). One-site fields Σ_i B_i with ||B_i|| bounded have expectation error O(k), again by unchanged unmeasured marginals.

Entropy also satisfies
S_vN(R)≤ E S_vN(P^x)+k(log q+log b).                               (R3)
For fixed S, subadditivity first gives S(R)≤|S|log q+S(R_{S^c}). But R_{S^c}=Σ_x p_x R^x, and the upper entropy of a mixture is H(p)+Σ_x p_x S(R^x). Bound H(p) by |S|log b and S(R^x) by sum one-site entropies. Add the nonnegative entropies on measured sites in P^x. Average over S. No orthogonality of POVM outcomes or unitality of a selective measurement is assumed.

For the swap Hamiltonian and fixed one-site field, choose k=floor(N sqrt(W_2/N)), changed to at least floor(sqrt N) and at most floor(N/3) for small-N edge cases. Under (H1), k/N→0, k→∞ and W_2/k→0: indeed for W_2>0, N sqrt(W_2/N)=sqrt(NW_2), so W_2/k≈sqrt(W_2/N). Hence the errors in (R2),(R3) are o(N). Since Gibbs log partition equals Tr R_N H_N+S(R_N), it is at most the average conditional product objective plus o(N). Any given product state is a lower bound by the Gibbs variational principle.

## 4. Exact pressure, and conditional near-optimality alignment

Write B for any fixed Hermitian one-site field. For arbitrary one-site densities σ_v, the exact product objective is
F_B(σ)=Σ_v [ S_vN(σ_v)+(a/2)Tr σ_v²+Tr Bσ_v ]
 −(1/2)Σ_{u<v}w_{uv} ||σ_u−σ_v||_HS².                           (P1)
Here Tr[(σ_u⊗σ_v)T_{uv}]=Tr σ_u σ_v; the identity follows by expanding the Hilbert–Schmidt squared difference and using the constant row sum a. Therefore
P(a,B):=max_{σ density}[S_vN(σ)+(a/2)Tr σ²+Tr Bσ]
is a finite-size upper bound for N^{-1}F_B and attained by choosing the same maximizing one-site σ everywhere. With (R2),(R3), it follows that the normalized quantum log partition with field B tends to P(a,B). In the field-free case P(a,0)=max_{p∈simplex}[−Σ p_i log p_i+(a/2)Σ p_i²]. This matches the known mean-field Potts pressure without its constant Poisson factor. For a clique graph there is also the sharper directional trace method of the spin-half parent; the general product approximation suffices here.

Crucially, apply the actual conditional ensemble from §3 to the zero-field Gibbs R_N. Let F=F_0 and G(σ)=S_vN(σ)+(a/2)Trσ². Because the uniform optimal trial gives log Z_N≥NP(a,0), the inequalities (R2),(R3) and (P1) imply
E [ Σ_v (P−G(σ_v^x)) +(1/2)Σ_{u<v}w_{uv}||σ_u^x−σ_v^x||_HS² ]=o(N).  (P2)
Each summand is nonnegative. Under (H2), apply the real scalar Laplacian inequality coordinatewise in a Hilbert–Schmidt orthonormal basis of Hermitian matrices. For the conditional mean σ̄^x=N^{-1}Σ σ_v^x,
E N^{-1}Σ_v ||σ_v^x−σ̄^x||_HS²=o(1).                            (P3)
Since density space is compact, G is uniformly continuous (with 0log0=0 and continuous eigenvalues). From (P3), by splitting sites at any fixed small Hilbert–Schmidt distance and using Markov's inequality, E |N^{-1}Σ G(σ_v^x)−G(σ̄^x)|→0. Then (P2) implies E[P−G(σ̄^x)]→0. A compactness gap away from the closed maximizing set K_a of G proves
dist_HS(σ̄^x,K_a)→0 in probability.                              (P4)
This use of conditional near-optimality plus spectral expansion is why a mere pressure approximation can here yield the actual zero-field ordered law.

## 5. Exact maximizer spectrum, including first-order tie

For completeness, write p for the eigenvalue vector of σ. The maximum of
g_a(p)=−Σ p_i log p_i+(a/2)Σ p_i²
is attained in the interior of the simplex: if p_i=0, transfer ε from a positive coordinate to i; entropy increases by ε log(1/ε)+O(ε), dominating finite energy change. At an interior stationary point log p_i−a p_i is constant in i. Because x↦log x−ax is strictly concave and increases then decreases, at most two distinct values can occur. If x>y are two, the identity log(x/y)=a(x−y) and the mean value theorem give 1/x<a<1/y. If at least two coordinates equal x, perturb them oppositely: the second derivative of g_a on that direction is 2(a−1/x)>0, impossible at a local maximum. Hence every nonuniform maximizer has exactly one large entry x, all others y. Put z=x−y, so x=(1+(q−1)z)/q, y=(1−z)/q, and 0<z<1.

The stationary condition is a=A(z):=ℓ(z)/z where ℓ(z)=log[(1+(q−1)z)/(1−z)]. We have
ℓ'(z)=q/[(1+(q−1)z)(1−z)].
For q=2, ℓ''(z)>0 on z>0; thus A strictly increases from 2 to ∞, and the uniform state uniquely maximizes at a≤2 (the derivative in z is a positive factor times z(a−A(z)), strictly negative for z>0); above 2 exactly one nonuniform maximizer.
For q≥3, ℓ'' changes sign once, negative before z0=(q−2)/(2(q−1)), positive after. The numerator zℓ'−ℓ of A' therefore first decreases from zero then strictly increases to infinity, crossing zero exactly once. Thus A decreases then increases; among positive stationary roots at most the upper root can be a local maximum (a−A crosses from positive to negative there). At the turning-root itself there is no local maximum because derivative is nonpositive on both sides. At
z_*=(q−2)/(q−1),
A(z_*)=a_c(q), and A'(z_*)>0: its numerator is
q(q−2)/(q−1)−2log(q−1)>0
by x−1/x>2log x for x=q−1>1 (differentiate the difference, derivative (x−1)²/x²). At z_*, the density spectrum is ((q−1)/q,1/[q(q−1)],…,1/[q(q−1)]). Its entropy loss relative to uniform is (q−2)/q log(q−1), and its squared norm difference is (q−2)²/[q(q−1)]. Thus at a_c exactly the two possible maximizers (uniform and this ordered profile) tie. For a<a_c every nonuniform profile has strictly smaller excess over uniform than it had at a_c, so uniform uniquely wins. For a>a_c the old critical ordered profile already strictly beats uniform, and only one positive stationary root can be a maximum. This proves all claimed spectral profiles and resolves the equality tie without relying on any source assertion of uniqueness at equality.

Consequently K_a consists of I/q in the disordered phase, and all unitarily conjugate matrices of the form
σ_*=(1−z)I/q+z |e_1><e_1|
in the strictly ordered phase. At q≥3 exactly critical K_a is the union of these two disjoint sets. These elementary Potts facts are classical, included to secure all factors and quantifiers.

## 6. Actual global spin limit via conditional covariance and Haar averaging

For fixed Hermitian A with ||A||≤K, define \bar A=N^{-1}Σ_v A_v. For each S define the commuting truncated observable \bar A_{S^c}=N^{-1}Σ_{v∉S} A_v. Its eigenvalue at any product measurement in an eigenbasis of A differs from that of \bar A by at most K k/N. Thus for every Lipschitz real test f the expectation of f under spectral measurement of these two observables in R_N differs by at most Lip(f) K k/N. This follows also by simultaneous diagonalization; it does not require a general operator-Lipschitz assertion.

The nonselective POVM on S leaves the unmeasured marginal unchanged. Consequently the measurement law of \bar A_{S^c} in R_N is the mixture of its conditional measurement laws in R^x. Its conditional mean is
m_A^x=N^{-1}Σ_{v∉S}Tr(A σ_v^x),
differing from Tr(A σ̄^x) by at most K k/N. Its conditional variance is bounded by
Var_{R^x}(\bar A_{S^c})≤K²/N + 2K² N^{-2}Σ_{i<j} Δ_{ij}^x.
Indeed the single-site variance is bounded by K² and every unequal-site covariance by K² Δ. Cauchy–Schwarz and (R1) give expected variance O(K²(N^{-1}+k^{-1/2})). Chebyshev or conditional Jensen then bounds the expected Lipschitz distance to the conditional mean by Lip(f) times sqrt of this expected variance. Combining all errors,
| E_{R_N} f(\bar A) − E_{S,x} f(Tr A σ̄^x) |
≤ C_q,K Lip(f) [k/N+N^{-1/2}+k^{-1/4}]=o(1).                   (M1)
This is a statement about ordinary scalar measurement distributions, valid uniformly for every A with fixed operator-norm bound, not a joint measurement of noncommuting spin directions.

For any unitary U, global conjugation implies E_{R_N} f(\bar A)=E_{R_N} f(overline{U^*AU}). Since (M1) is uniform over U, integrate it over independent Haar U∈U(q):
E_{R_N} f(\bar A) = E_{S,x,U} f(Tr A U σ̄^x U^*)+o(1).           (M2)
Under (P4) and the explicit spectrum, in a strict phase the inner Haar average converges uniformly on near-K_a density matrices to its common value on K_a. More formally the continuous function σ↦∫ f(Tr A UσU^*)dU is constant on the maximizing orbit and uniformly continuous on compact density space; convergence of the distance and boundedness suffice. Thus for any fixed Hermitian A,
\bar A under R_N ⇒ Tr(A U σ_* U^*).                              (M3)
At first-order equality, continuity instead yields along every subsequence whose probability of proximity to the two maximizing components converges, the corresponding convex mixture. Components have positive separation and all errors vanish; a further subsequence always exists. In the strict ordered phase with σ_* above,
Tr(A U σ_* U^*) = (1−z)Tr(A)/q+ z <u,A u>,
where u=Ue_1 is a Haar uniform complex unit vector. The squared absolute entries |u_j|² have uniform Dirichlet(1,…,1) law, by normalizing the squared magnitudes of independent standard circular complex Gaussians, which are iid standard exponential. For diagonal A, (M3) and exact bridge representation identify every linear projection of C_N. Cramér–Wold proves (C); boundedness gives all moments. Individual rank-one projections recover exactly the prior complete-graph BFU law, now on the whole expanding weighted family. In the ordered phase (M3) also gives the arbitrary Hermitian A law without requiring commutativity of different A.

## 7. Giant cycles: rigorous zero-field inference

Fix a color, say color one. Let Y_N=C_{N,1}−1/q. Conditional on the cycle lengths, it is a sum of independent centered weights |C|/N times (Bernoulli(1/q)−1/q). Thus
E(Y_N² | cycles)= (q−1)/q² Σ_C |C|²/N² ≤ (q−1)/q² (L_N/N).       (L1)
Under the strict ordered limit (C), Y_N ⇒ z(D_1−1/q), a continuous law with no atom at zero. For any ε∈(0,1), by conditional Chebyshev, on E_ε={L_N≤εN},
P(|Y_N|>ε^{1/4}, E_ε)≤ (q−1)/q² ε^{1/2}.
Hence
limsup_N P(E_ε) ≤ P(|z(D_1−1/q)|≤ε^{1/4}) + C ε^{1/2}.
The right side tends to zero as ε↓0, proving the exact high-probability double limit of the source's Thm1.1, now at every a>a_c(q) and without any graph geometry beyond expansion and weak rates. This is not inferred from symmetry-breaking derivative at h=0.

Taking unconditional expectations in (L1) as an equality before the ≤ and using bounded convergence of second moments in (C), Dirichlet variance Var(D_1)=(q−1)/(q²(q+1)) proves (S). In particular (S) fixes the asymptotic zero-field probability that two independent uniform vertices lie in the same cycle for every strict phase, not merely a threshold. It is consistent with, but does not establish, Poisson–Dirichlet(q) ordered macroscopic cycle mass z.

## 8. Exponentially little mass in diverging cycles on the disordered side

For A=|e_1><e_1|−I/q, mean zero in the unique disordered one-site optimizer. The finite-field pressure computed in §4 gives
N^{-1}log E e^{h N Y_N} = P(a,hA)−P(a,0)+o(1)
for each fixed h, because \bar A commutes with H_N (as all swaps commute with the total field), and the exact cycle-color trace holds. The right-hand side at h→0 is o(h): if σ_h maximizes the continuous compact variational problem, any limit point as h→0 must be the unique I/q optimizer, and 0≤P(a,hA)−P(a,0)≤h Tr A σ_h for h>0; the upper ratio tends to zero. Thus for every fixed t>0 choose h>0 small enough to obtain P(Y_N≥t)≤exp(−c_t N) for sufficiently large N by Chernoff. At q=2,a=2 the optimizer is still unique, so this argument includes equality.

Given cycles with X_N(k)≥ε, let the long cycles have lengths ≥k, number at most N/k. The probability all long cycles choose color one is at least q^{−N/k}. Their centered contribution to Y_N is at least c0 ε with c0=1−1/q. The other independent centered contributions S_short have mean zero and lie in [−1,1]. For t=c0 ε/2, P(S_short≥−t)≥t/(1+t): if p is that probability, 0=E S_short≤p−(1−p)t. Thus conditional on the original cycle partition with X_N(k)≥ε,
P(Y_N≥t | cycles)≥ q^{−N/k} t/(1+t).
Combining with Chernoff yields
P(X_N(k)≥ε) ≤ [(1+t)/t] exp[N log q/k−c_t N].
For any k_N→∞ this is ≤e^{-c_t N/2} for sufficiently large N, even when k_N is comparable to or exceeds N. This establishes (i) without (H2). Same mechanism on the complete graph is already in Björnberg's 2016 Proposition 1.3; the transfer is prior-derived using the uniform product pressure.

## 9. Audit scope and open boundaries

The key new logical step is §4–§7: weighted conditional-product *near-optimality* of the actual Gibbs state and expander penalty imply an exact Haar average of one-site optimizers is the limit law of zero-field empirical color fractions. Verify each of (R1)–(R3), including conditioning on a random-size subset of finite classical outcomes, positivity and consistency of conditional quantum marginals, per-site normalization and entropy, product swap identity, Laplacian gap, and the scalar measurement comparison (M1) using only commuting copies of a fixed A. This route avoids an unproven operator Lipschitz assertion, simultaneous noncommuting measurements, or an extrapolation from field-pressure differentiability.

The source family for arbitrary real theta remains only partly resolved (q must be an integer to use spin tensor dimension and positive cycle coloring). The graph family with vanishing normalized spectral gap is not covered on the supercritical side; no claimed sharp finite-size critical mixing for q≥3. The actual Poisson–Dirichlet law of ranked cycles is not established by finitely many color aggregates. Three separate cold mathematical audits passed, including claim-only reconstruction, and exact primary/prior source comparisons. External review and worldwide priority remain provisional.
