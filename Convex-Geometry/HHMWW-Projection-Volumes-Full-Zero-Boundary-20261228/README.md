# Codimension-two coordinate projection volumes: exact classification of the whole zero boundary

Two independent internal mathematical audits passed, including direct external priority review. This is a structural boundary classification, **not a first solution of HHMWW Conjecture 1.9**. The exact external priority is central to this editorial and supersedes any earlier originality impression.

## 1. Source and direct priority correction

D. Huang, J. Huh, M. Michałek, B. Wang, S. Wang, *Realizations of homology classes and projection areas*, arXiv:2505.08881v2, https://arxiv.org/html/2505.08881v2, Definition1.7 and Conjecture1.9, asks whether nonnegative hollow Lorentzian matrices are exactly codimension-two coordinate projection-volume tuples. Their Theorem1.4 proves d=4 and Corollary2.5 general necessity. Their separate mixed-volume formulation is not addressed.

The conjecture's negative answer is **external prior**. June Huh's direct survey *Volume polynomials*, arXiv:2601.13249v4 (4 June 2026), https://arxiv.org/html/2601.13249v4, Conjecture1.6 footnote1 lines128–129 credits Helen W.J. Zhang and Chengdong Zhao's exact nonrealizable d=5 zero-row matrix and Shouda Wang's limit realization. Moreover C. Folkerts, *Coordinate projection volumes in five dimensions*, v1 November19 DOI10.5281/zenodo.24366445, v2 December25 DOI10.5281/zenodo.25635294, p.1 explicitly cites HHMWW Conj1.9 and proves all d≥5 strictly positive rank-three Lorentzian matrices outside even the closure (Thm1.1). Its hyperplane projection formula p.3 is exactly the geometric mechanism of the present proof; credit that formula and weighted triangle obstruction explicitly. This external PDF was directly read in its entirety by the independent Prior lane. Henry Chan Jung, Transoperability Art Center No.298, Dec7, latest v1.2.3 DOI10.5281/zenodo.25383905, https://www.transoperability.com/research/298/, gives a positive pentagonal example as special case of Folkerts and quantitative extensions; related No.602 https://www.transoperability.com/research/602/ studies higher-rank nonrealizability. None is claimed here. 

The different contribution of this note is the **complete realization criterion on every tuple with at least one zero entry, in every d≥3**, including all zero patterns, a finite signed-Plücker criterion, a finite spanning-cut criterion, and constructive sufficient direction via Minkowski surface area existence. Prior lane independently reports no such complete classification in Folkerts's five-page v2. Current internal Dec24 rational d=4 packet addresses different rational-realization questions using source's d=4 theorem; this note generalizes structural zero-boundary classification but does not claim the known d4 existence theorem. Conventional/registry priority check remains provisional; no first-resolution language. The earlier 13,146-byte packet developed the exact one-zero-pair sector with integer negative example independently, before finding this external prior. Here that example is only an illustrative consequence, not a newly solved conjecture.

## 2. The theorem

Let d≥3 and p=(p_ij) a real symmetric nonnegative zero-diagonal matrix with at least one off-diagonal zero. We ask whether 
p_ij = vol_(d−2)(P_ij A)
for a nonempty compact convex A⊂R^d, with P_ij the Euclidean orthogonal projection forgetting coordinates i,j. Volumes are ordinary Euclidean in the target (d−2)-plane, so may be zero if projection lower-dimensional.

If p≡0 it is realized by a point. Otherwise p is realizable if and only if at least one of the following two finite criteria holds:

**I. Absolute Plücker criterion.** There exist signs of its upper triangular nonzero entries such that the resulting real skew-symmetric matrix R, |R_ij|=p_ij, has rank two. Equivalently R satisfies all signed quadratic 2-minor Plücker relations and is nonzero. This is precisely existence of a realization of affine dimension d−2.

**II. One zero-clique plus spanning-cut criterion.** There is a proper subset Z⊂{1,...,d} of size ≥2 such that the vanishing off-diagonal pairs are exactly the pairs inside Z. Let K={1,...,d}\Z, nonempty. The positive rectangular array (p_zk)_{z∈Z,k∈K} must have rank one, say p_zk=a_z b_k with all a_z,b_k>0. The following condition is independent of common positive rescaling of the factors. Set q_kl=p_kl/(b_k b_l) on K. Require a finite nonnegative cut decomposition
q_kl = Σ_(∅≠S⊊K) c_S |1_S(k)−1_S(l)|, c_S≥0,
such that the classes of 1_S for c_S>0 span the space R^K/R1 of functions on K modulo constants. This is precisely existence of a realization of affine dimension d−1. When |K|=1 the quotient space is zero-dimensional and the cut decomposition and span requirements are empty. This criterion imposes no full-dimensional condition in ambient R^d, which would be impossible for zero projection volumes.

These alternatives cover all tuples in the stated zero sector, including multiple distinct zero classes, a zero row, degenerate cut distances, and arbitrary other positive entries. They are constructive (including an explicit polytope realization), not merely necessary inequalities. If both alternatives hold, both affine dimensions are possible; if neither, no compact convex set exists. If input is rational, the criterion is finite exact decidability: enumerate signs and rank tests for I; for II test zero pattern, cross block rank, compute q with a fixed reference row, and solve finite rational linear feasibility for cut coefficients. To test existence of a spanning positive support, test separately whether each cut can have strictly positive coefficient in *some* feasible decomposition (linear programming with maximization of that one coefficient, or feasibility with strict inequality). Take the average of one feasible decomposition per individually possible cut, obtaining exactly their union as positive support. Therefore one span check on all individually possible cuts suffices. No claim polynomial in dimension or rational vertices in every case.

## 3. dimension reduction and the absolute Plücker proof

For nonzero p, some projection has positive (d−2)-volume, so dim aff A≥d−2. At least one zero implies dim aff A≤d−1 by projection of an interior ball. Thus exactly two possible dimensions.

Suppose dim A=d−2; translate it to its linear span L. Let U be a d×2 orthonormal frame of L^⊥ and u_i its rows. Then
p_ij=V |det(u_i,u_j)|, V=vol_(d−2)(A)>0.
Proof: project an orthonormal basis of L onto E_ij and compare determinants; complementary minors of the full orthogonal matrix have equal absolute determinants, by Hodge star or Jacobi's complementary minor formula. Works for zero minors. Thus R_ij=V det(u_i,u_j) is a rank-two skew matrix and |R|=p. Conversely every nonzero skew matrix satisfying Plücker relations is decomposable into a wedge of two independent vectors. Elementary verification: if R_ij≠0, permute to R_12≠0 and take row vectors w1=(1,0), w2=(0,R12), w_k=(-R2k/R12,R1k) for k≥3. Their determinants agree with all prescribed entries using R12 Rkl−R1k R2l+R1l R2k=0. Equiv. any rank-two real skew matrix has such a representation directly by its two-dimensional range. Let W have rows w_i, L=col(W)^⊥, D=√det(W^T W)>0. The orthonormal frame U=W(W^T W)^(-1/2) has minors exactly R_ij/D; choose a simplex A in L of ordinary volume D. The projection determinant formula gives all p exactly. Its affine dimension is d−2.

## 4. Hyperplane formula, zero-pair topology and rank-one rectangle

Suppose dim A=d−1 and translate it into its linear span H=n^⊥, |n|=1. Its homogeneous brightness on H is
B_A(v)=|v| vol_(d−2)(proj_(H∩v^⊥) A), for v≠0, B_A(0)=0.
By Cauchy's formula B_A(v)=1/2 ∫|⟨v,u⟩|dS_A(u), where S_A is surface area measure in H. This is a norm because A contains a relative interior ball, and the formula gives triangle and homogeneity.

Folkerts's hyperplane formula is
p_ij=B_A(n_j e_i−n_i e_j).
For completeness its elementary normalization: let v=n_j e_i−n_i e_j. If v=0, P_ij|H rank d−3 and volume vanishes. Otherwise kernel=span(v), factor projection onto H∩v^⊥ followed by an isomorphism into E_ij. For T=P_ij|H, TT*=I_{E_ij}−n_{E_ij} n_{E_ij}^T has determinant n_i²+n_j², so the latter isomorphism has absolute determinant |v|. This gives exactly B_A(v) with no constant.

Brightness positivity says p_ij=0 iff n_i=n_j=0. Thus the entire zero pattern is exactly the unique clique on Z={i:n_i=0}, |Z|≥2 from hypothesis and K=Z^c nonempty. All other off-diagonal entries positive. Independent coordinate reflections preserve all Euclidean projection volumes, so WLOG n_k>0 on K. For z∈Z,k∈K,
p_zk=n_k B_A(e_z).
This proves rank-one factorization. For any positive factors p_zk=a_z b_k, normalization forces n_k=b_k/N where N=||b||=√Σ_K b_k² and B_A(e_z)=N a_z. Let H0=H∩span{e_k:k∈K}. Then H=span{e_z:z∈Z} orthogonally plus H0, with dim H0=|K|−1. For k∈K set z_k=e_k/b_k. Though z_k may not lie in H0, all differences do and span H0, since these are affinely independent points of the affine hyperplane ⟨n,x⟩=1/N in span K. The formula gives
B_A(z_k−z_l)=N q_kl,
since n_l e_k−n_k e_l=(b_k b_l/N)(z_k−z_l).

## 5. Necessity of spanning cut decomposition

For an arbitrary direction u on the unit sphere S(H), let r_k=⟨z_k,u⟩. The layer cake
|r_k−r_l|=∫_R |1_{r_k>t}−1_{r_l>t}|dt
decomposes the finite distance array into cuts. For nontrivial S⊂K define ℓ_S(u) as the length of thresholds t with {k:r_k>t}=S; it is max(0,min_(k∈S)r_k−max_(k∉S)r_k), hence Borel and bounded on compact sphere (ties cause zero gaps). Integrate with surface area measure S_A/(2N). Then c_S=(1/(2N))∫ℓ_S dS_A≥0 and q_kl has the stated finite decomposition.

Each cut determines linear φ_S on H0 uniquely by
φ_S(z_k−z_l)=1_S(k)−1_S(l).
The correspondence functions mod constants ↔ linear functionals on H0 is an isomorphism via the affinely independent points. The same layer cake without absolute values gives for every u and v∈H0
⟨v,u⟩=Σ_S ℓ_S(u) φ_S(v)
(first on differences, then linearly). Coefficient c_S=0 implies ℓ_S=0 S_A-Almost everywhere. If classes of positively weighted cuts failed to span, choose nonzero v∈H0 annihilating their functionals. Since there are finitely many cuts, the above sum is zero for S_A-almost all u; therefore B_A(v)=0, contradicting its norm positivity. This proves the exact span condition. If |K|=1, H0=0 then this argument and condition are vacuous as required. No stronger metric assertion without spanning required.

## 6. Constructive sufficiency for the hyperplane case

Suppose criterion II holds. Define n_z=0,n_k=b_k/N and H,H0,z_k,φ_S as in §4. On H let v0 be the orthogonal projection of v onto H0. Define
B(v)=N[Σ_(z∈Z) a_z |⟨v,e_z⟩|+Σ_S c_S|φ_S(v0)|].
It is represented in the Cauchy formula by an even finite measure μ on the unit sphere in H. Put mass N a_z at each of ±e_z. For each S with c_S>0, let a_S be the Riesz vector of φ_S in H0; put mass N c_S ||a_S|| at each of ±a_S/||a_S||. Then B(v)=1/2∫|⟨v,u⟩|dμ. The norms ||a_S|| are nonzero on nontrivial cuts. Evenness ensures vector first moment zero. The support spans H: all a_z>0 and the positive φ_S span H0* by hypothesis. Hence μ is not carried on a great subsphere. Classical Minkowski existence theorem for surface area measures in dimension d−1 (≥2) gives a convex body A full-dimensional in H with surface area measure μ, even a polytope because μ finite atomic. By Cauchy's formula its brightness is exactly B. Applying Folkerts's hyperplane formula gives p_zz'=0; p_zk=(b_k/N)(N a_z)=a_z b_k; p_kl=(b_k b_l/N) B(z_k−z_l)=b_k b_l q_kl. This proves the full sufficient condition, including arbitrary |Z| and |K| singleton. No hidden constant, no appeal to Lorentzian sufficiency.

## 7. Illustration and limitations

For dimensions d≥5, take p12=0, p1k=p2k=1, p_kl=(x_k−x_l)^2 with x3=−1,x4=0,x5=1 and further distinct real x. These Gram entries come from signature(1,2) bilinear ac'+ca'−2bb' on vectors (0,0,1) for indices1,2 and (1,x_k,x_k²) otherwise, hence Lorentzian. Yet q35=4>q34+q45=2, impossible both line and cut distances. The d−2 Plücker inequality p14 p35≤p13 p45+p15 p34 independently gives the same obstruction. This is merely an elementary example in a boundary sector whose source conjecture already has the stronger external negative resolution, not a novelty count. Unlike Folkerts's positive examples which are outside the closure, no closure assertion here. Neither the all-positive realization problem nor the weaker mixed-volume formulation is settled by this classification.

Classical references: Schneider, *Convex Bodies: The Brunn–Minkowski Theory*, 2nd expanded ed., Cambridge 2014, Cauchy formula and Minkowski surface area existence; finite absolute-minor rank-two Plücker relations; finite L1 cut decomposition by layer cake, classical. Folkerts directly credited for hyperplane formula and weighted triangle obstruction. The geometry-lane December28 independent rank-three witness was independently derived before learning prior, but the only claimed distinct mathematical scope is the full zero-boundary finite exact realization classification. No external acceptance, no Lean, no public edits.
