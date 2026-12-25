# The Gaussian critical window for every fixed face density of random binary polytopes

Blake Stone, independent research with substantial AI assistance — December 25, 2026.

## Result
For d-dimensional cube vertices V_d={0,1}^d, choose W uniformly among the M_d-element subsets of V_d and put P=conv W. Fix k≥1, r=k+1. Write f_k(P) for its number of k-dimensional faces and φ_k(P)=f_k(P)/C(M_d,r). Let H(u)=−u log₂u−(1−u)log₂(1−u), with H(0)=H(1)=0. For B~Bin(r,1/2), define
τ_r=1−E[H(B/r)], σ_r²=Var(H(B/r)).
Both 0<τ_r<1 and σ_r>0 hold, since the entropy takes value 0 with positive probability and positive values with positive probability. If
(log₂ M_d−τ_r d)/√d → a∈R,
then
φ_k(P) → Φ(−a/σ_r)
in probability and in every positive real moment, where Φ is the standard normal CDF.

More quantitatively, for fixed r and bounded values of a_d=(log₂M_d−τ_r d)/√d,
E|φ_k(P)−Φ(−a_d/σ_r)|=O_r(log d/√d)
uniformly for a_d in a fixed compact interval. The same critical-window limit holds for independent Bernoulli inclusion of each vertex with p_d satisfying (log₂(p_d2^d)−τ_r d)/√d→a. Degenerate samples with fewer than r vertices may be assigned density 0 without affecting this limit.

In particular, k=1 has τ_2=1/2 and σ_2=1/2, so if p_d=2^(−d/2+a√d+o(√d)), the graph edge density converges in probability to Φ(−2a).

Kaibel (2004), arXiv:math/0311393v2, Theorems1–2, proved the exponential threshold at τ_r for the expected density. Gillmann (2007), §3.1 Theorem3.4 and §3.3 Theorem3.19, gave quantitative bounds away from that threshold. Here we determine its exact Gaussian window for all fixed face dimensions and the in-probability limit, not claim to be first to establish τ_r. Distinct from our companion concerning a much sparser regime, the present result concerns the density of faces, not the event that every possible pair is an edge.

## 1. Entropy of a marked tuple
Let S=(s_1,…,s_r) be an ordered list of distinct vertices, chosen uniformly from V_d. Equivalently choose iid uniform rows initially and condition on no repeats; the total variation discrepancy from iid is O_r(2^(−d)). Regard S as an r by d matrix, column patterns t_j∈{0,1}^r, with column weight w_j=|t_j|. Let
b_j=w_j/r, B_S=(b_1,…,b_d), E(S)=Σ_j H(b_j), T(S)=d−E(S).
Here B_S is the barycenter of the rows. The minimal cube face F containing S fixes precisely the constant columns t_j=0 or 1; all other columns are free. Throughout we can regard F as a smaller-dimensional cube, containing exactly its compatible original cube vertices.

For iid uniform rows the t_j are independent uniform r-bit patterns. Thus T(S) is the sum of d iid bounded variables with mean τ_r and variance σ_r², so its standardized CDF differs uniformly from the standard normal CDF by O_r(d^-1/2) by Berry–Esseen. The conditioning on row distinctness adds an exponentially small discrepancy. In particular for any deterministic v∈R, P(|T(S)−v|≤C log₂ d)=O_r(log d/√d) uniformly in v for each fixed C. Also P(T(S)>log₂ M_d)=Φ(−a_d/σ_r)+O_r(d^-1/2), with a strict inequality immaterial to the error (any atom bounded by the same CDF approximation).

With probability 1−O_r(d^-A) for any chosen fixed A, the tuple enjoys:
(i) every singleton pattern e_i occurs at least 2^(−r−1)d times;
(ii) every pattern count differs from d/2^r by at most C_r,A √(d log d).
In fact iid binomial pattern counts satisfy these by Hoeffding and union over finitely many patterns, followed by the negligible distinctness correction. Call such a tuple good. The singleton columns imply all r rows are affinely independent, and the affine hull of S contains no additional cube vertex: if x=Σ_i α_i s_i, Σ α_i=1, then the coordinates corresponding to singleton pattern e_i equal α_i. Any binary x therefore has α_i∈{0,1} and precisely one coefficient equal to one. This will let us distinguish simplex k-faces from nonsimplicial ones.

## 2. Shallow exposing plane with no entropy loss on the central-limit scale
For a tuple with singleton counts as in (i), and α in the probability simplex Δ_r, define
L(α)=Σ_j H(α·t_j).
Constant patterns contribute zero for all α. Let α⁰=(1/r,…,1/r). Then L(α⁰)=E(S). On the interior of Δ_r every nonconstant coordinate α·t_j lies strictly between zero and one. Since H''(u)=−1/[(ln2)u(1−u)]≤−4/ln2, the singleton columns alone give for any direction v tangent to Δ_r,
vᵀ D²L(α) v≤− (4/ln2) min_i N_{e_i} ||v||² ≤−c_r d||v||².
Integrating the Hessian bound along the segment from α⁰ to α (up to but excluding a boundary endpoint, then by continuity) gives
L(α)≤L(α⁰)+g·(α−α⁰)−(c_r d/2)||α−α⁰||²,
where g is the orthogonal projection of ∇L(α⁰) onto the tangent subspace {Σ_i v_i=0}. The contribution of each nonconstant column type to the gradient at α⁰ is the finite vector H'(w/r)t; constant types are omitted. Under exactly uniform pattern proportions the sum gradient has equal coordinates by permutation symmetry, so g=0. Under condition (ii), ||g||≤C_r,A'√(d log d). It follows that every maximizer α* over the compact simplex satisfies ||α*−α⁰||≤2||g||/(c_r d)=O_r,A(√(log d/d)), hence for large d is interior. Completing the square gives
0≤L(α*)−E(S)≤||g||²/(2 c_r d)=O_r,A(log d).
Thus for good tuples the maximized entropy differs from barycenter entropy by at most logarithmic order, rather than discarding the O(√d) imbalances of column types.

For each free coordinate j set u_j=α*·t_j and v_j=H'(u_j)=log₂((1−u_j)/u_j); on fixed coordinates work within F. The interior maximizing condition says for all i,
Σ_{j free} v_j s_{ij}=β, where β=Σ_{j free} v_j u_j,
because the simplex partial derivatives (computed ignoring constant columns) have equal values and their α*-weighted average is β. Thus all rows lie on the same level of the functional v within F. For every binary vertex z of F, the independent product measure with Bernoulli(u_j) on free coordinates assigns mass
Π_{j free} u_j^{z_j}(1−u_j)^{1−z_j}
=2^[−L(α*)−Σ_{j free} v_j(z_j−u_j)].
Consequently each z in the closed threatening halfspace {v·z≤β} has mass at least 2^(−L(α*)); because the total product mass is 1, at most 2^L(α*) such vertices exist. This count includes all selected r vertices; if v=0 it is simply the entire minimal cube face, of size exactly 2^L(α*)=2^(number free coordinates). In that case all u_j=1/2 and the argument below still works.

Condition on the marked tuple S being in the uniform M_d-subset W; the remaining M_d−r vertices are a simple random sample without replacement from the other 2^d−r cube vertices. If
log₂ M_d ≤ T(S)−C_r log₂ d
with C_r sufficiently large (take above A≥3), the expected number of other selected vertices in the threatening halfspace within F is at most
(M_d−r) 2^L(α*)/(2^d−r) ≤ O_r(d^-3).
The event there are none has probability 1−O_r(d^-3) by Markov's inequality. On that event v exposes conv S in P∩F (choose −v to maximize; if v=0, P∩F consists of conv S itself). F is a face of the original cube, so P∩F is a face of P by its fixed-coordinate exposing functional, and its face conv S is a face of P. The tuple is good so it is a simplex face of dimension r−1=k. This proves the lower-side success uniformly for good tuples with the stated margin.

## 3. Every halfspace through the barycenter contains many cube vertices
For this direction, no optimizing α is needed. Write N_t for number of columns of each r-bit type t. Within each free block of identical pattern t, put u_t=|t|/r∈[1/r,1−1/r]. Thus the barycenter coordinate is u_t throughout that block. Let a be any real vector on the free coordinates. Consider the closed halfspace a·(z−B_S)≥0. Write A_t for the sum of the coefficients a_j over the type block t. In that block choose the number of ones m_t to be ceil(N_t u_t) if A_t≥0 and floor(N_t u_t) otherwise. Then m_t is an integer in [0,N_t], and A_t(m_t/N_t−u_t)≥0 when N_t>0. Omit empty blocks.

Let U be all binary vertices of F with exactly m_t ones in each free block. The uniform average vector over U has each coordinate m_t/N_t in its block, hence its a-score relative to B_S is nonnegative. We need a lower bound on the count in the halfspace, not merely existence.
For every block, cyclically rotate its coordinates by a permutation that cycles all N_t coordinates. Let the product of these cyclic groups act separately on blocks; it preserves U. On each finite orbit, the average of the vertices is again exactly the vector of block coordinate means m_t/N_t, because the product group acts transitively on each coordinate within its block and uniform averaging over an orbit equals uniform averaging over the group. Thus every orbit contains at least one vertex with a-score≥0. Orbit size is at most Π_{t:N_t>0}N_t≤d^(2^r), so the closed halfspace contains at least |U|/d^(2^r) vertices of F. If there are no free blocks the group is trivial; in our application good patterns ensure many free blocks.

For each nonconstant type, the usual type class binomial bound C(N,m)≥2^[N H(m/N)]/(N+1) holds: take Bernoulli(m/N), under which a binomial mass at m is maximal (at boundary the degenerate law has mass one), hence at least 1/(N+1), and rearrange. Rounding m from Nu_t changes N H(m/N) by O_r(1) uniformly when N≥2r, since all involved proportions stay within [1/(2r),1−1/(2r)] and H' bounded there. Finitely many small N have trivial uniform bound N≤2r, so the same bound holds. Multiplying over at most 2^r−2 free blocks gives
|U| ≥ 2^[E(S)−C_r log₂(d+1)]
for some constant depending only on r. Consequently for every a the halfspace a·(z−B_S)≥0 contains ≥2^[E(S)−C_r' log₂(d+1)] vertices of F, uniformly in the normal, even if all A_t are zero. Fixed-coordinate values are assigned those of S. This is a purely combinatorial lower bound at entropy precision O_r(log d), including equality cases, circumventing a loss on the √d scale.

For a good tuple, E(S)≥c_r' d because each singleton pattern appears linearly often and H(1/r)>0. Removing the r marked rows from any such halfspace therefore changes this lower bound by at most a factor two for sufficiently large d.

## 4. Barycenter in the other vertices' hull on the high side
Continue to condition on good S. If
log₂ M_d ≥ T(S)+C_r'' log₂ d
with C_r'' sufficiently large, every closed halfspace through B_S relative to F contains at least 2^[E(S)−C_r' log₂(d+1)]/2 unmarked vertices. For any fixed such halfspace, the probability that the other M_d−r selected vertices miss it is at most exp(−(M_d−r)H_F/(2^d−r)), where H_F is its unmarked vertex count, by the stepwise product for sampling without replacement (if no avoiding sample exists probability zero). This is at most exp(−d^4) for all sufficiently large d, by choosing C_r'' larger than C_r'+5. Here M_d≥2^(τ_r d+a_d√d) is exponential in the claimed window; M_d−r≥M_d/2, and the algebra uses exactly M_d 2^(E(S)−d)=2^[log₂M_d−T(S)]. The same proof works with direct Bernoulli sampling conditioned on marked vertices (probability miss ≤e^(−p_d H_F)).

A union over finitely many induced halfspace subsets is valid even though normals range continuously. On a finite point set with at most 2^d vertices, the number of subsets induced by affine halfspaces in dimension at most d is at most (2^d+1)^(d+1). Indeed parameters (a,b) in dimension d+1 define the sign pattern relative to each of the hyperplanes a·z=b; arbitrary weak-inequality subsets can be realized as strict sign patterns by shifting b a sufficiently tiny amount to include all equality points while not crossing any strict value. The usual region-count bound Σ_{i=0}^{d+1} C(2^d,i) ≤(2^d+1)^(d+1) follows inductively by adding hyperplanes (new regions at most the number of regions induced in the new hyperplane by the previous arrangement, with coincident/degenerate cases only reducing the number). Restricting to halfspaces through a given barycenter cannot increase this count. Union bound thus gives probability exp(−d^4+O(d²)) that any such halfspace has no unmarked sample vertex of F.

If every such halfspace contains an unmarked included vertex, then B_S lies in the convex hull of those included unmarked vertices in F. Otherwise strict separation from that compact finite convex hull would give a normal a with all those scores a·(z−B_S)<0, contradicting the conclusion. The empty-set case automatically violates the halfspace-hitting property. Since B_S is a convex combination with all r marked vertices given equal positive coefficients, any face containing them must contain every vertex occurring in every convex representation of B_S. In particular at least one other included vertex of F belongs to that face. But affine hull of a good tuple contains exactly the r marked cube vertices; therefore no such other vertex lies in aff S. So there is no k-dimensional face containing S at all. This proves the high-side failure uniformly for good tuples outside the logarithmic transition strip. No strict interior containment of B_S in the unmarked hull is needed.

## 5. Empirical face density and Gaussian window
For each realized W and unordered r-subset S thereof (form any ordering for our symmetric quantities), define A(S)=1 if S spans a simplex k-face of P, B(S)=1 if S is contained in some k-dimensional face of P, and I(S)=1_{T(S)>log₂M_d}. Clearly A(S)≤B(S). For an affinely independent tuple S in a k-face, that face is unique because it is P∩aff S. Every k-face has at least one spanning affine-independent r-tuple, hence
average_S A(S) ≤ φ_k(P) ≤ average_S B_ind(S)
where B_ind(S)=1 if S is affinely independent and in some k-face (dropping independence gives only a larger upper bound). The lower bound counts each simplex k-face exactly once; the upper bound counts at least one distinct spanning tuple per k-face, and no spanning tuple can count two faces. This avoids assuming all random k-faces are simplicial.

A uniformly selected distinct r-tuple of W is unconditionally uniformly distributed in V_d. For every good tuple outside the strip |T(S)−log₂M_d|≤C log₂ d (C max of constants in Sections2 and4), both A and B equal I with conditional probability ≥1−O_r(d^-3). The bad-tuple probability is O_r(d^-3) and the strip probability O_r(log d/√d) by Berry–Esseen. Thus
E average_S |A−I| + E average_S |B−I| = O_r(log d/√d).
Consequently E|φ_k(P)−U_d(W)|≤O_r(log d/√d), where U_d(W)=average_S I(S), by sandwiching φ_k between the two averages.

To prove concentration of U_d, condition on W and choose two independent uniform r-subsets of W. The chance they intersect is at most r²/M_d. When disjoint, unconditionally their combined ordered lists are uniform distinct cube vertices; compared to independently sampled two iid lists of r rows, the total variation discrepancy is O_r(2^-d) because at most C_r pairs can coincide. The two iid lists produce independent values of I. The unconditional one-list expectation has the same discrepancy from its iid value. Hence Var U_d=O_r(M_d^-1+2^-d), which tends to zero exponentially in this window. Its expectation is P(T(S)>log₂M_d)=Φ(−a_d/σ_r)+O_r(d^-1/2). Cauchy–Schwarz then gives
E|φ_k(P)−Φ(−a_d/σ_r)|=O_r(log d/√d)
as claimed, uniformly when a_d is bounded (the variance term is exponentially small uniformly in that case). Since φ_k is between 0 and 1 (each face has a spanning affine-independent tuple unique to it), convergence in probability to a constant in [0,1] implies convergence of every positive real moment by boundedness.

For the Bernoulli model, actual number of selected vertices N is binomial with mean μ=p_d 2^d exponential in the critical window, so N/μ→1 in probability by elementary variance bound. Conditional on N, W is a uniform subset of that cardinality. On the event N∈[μ/2,2μ], the normalized log size differs from (log₂μ−τ_r d)/√d by at most 1/√d; this event has probability tending to one. Uniform fixed-size error bound on the resulting compact range and continuity of Φ yield Bernoulli-model convergence. For k=1, H(B/2) equals one with probability 1/2 and zero otherwise, giving τ_2=1/2 and σ_2=1/2.

## Source and priority
- Volker Kaibel, Low-Dimensional Faces of Random 0/1-Polytopes, arXiv:math/0311393v2 (2004), https://arxiv.org/pdf/math/0311393 , Theorems 1 and 2 exact exponential threshold τ_k=1−(1−2^{-k})H_{k+1}=1−E H(Bin(k+1,1/2)/(k+1)). Section2 fixed/free coordinate reduction, Sections4–5 shallow halfspace on a perfectly balanced type block and Dyer–Fűredi–McDiarmid entropy method are prior. In particular their proof controls type deviations at order √d then discards excess columns, acceptable at fixed exponential slack but not an exact critical-window proof. We use actual type counts and strong-concavity perturbation to keep the entropy error O(log d), and directly bound lower halfspace counts via product slices and rotation orbits.
- Volker Kaibel and Anja Remshagen, On the graph-density of random 0/1-polytopes, 2003, arXiv:math/0306246, original k=1 exponential threshold and projected antipodal edge probability. Babecki–Elling–Ferber 2026 BLMS DOI10.1112/blms.70456 Theorem1.3 gives simpler edge-density threshold and Theorem1.6 gives separate clique exponential threshold, both prior.
- Rafael Gillmann, 0/1-Polytopes: Typical and Extremal Properties, TU Berlin dissertation 2007, https://d-nb.info/983177910/34 . Direct Theorem3.4 treats edge threshold away from the √d window and §3.1 explicitly discusses ψ(d)/√d→∞ concentration requirement; Theorem3.19 gives quantitative k-face probability bounds at fixed exponential slack and Theorem3.35 shallow cut for uniform blocks. These are credited refinements of Kaibel's proof. They do not state exact Gaussian k-face density window or in-probability limiting density here.
- M. Dyer, Z. Fűredi, C. McDiarmid, Volumes spanned by random points in the hypercube, Random Structures & Algorithms 3 (1992), 91–106: classical entropy/halfspace machinery credited by Kaibel and Gillmann. Our order-logarithmic typewise orbit estimates only require fixed tuple size and its rational barycenter, not a claim of a general improvement to arbitrary cube points' absorption.
Indexed searches December 25, 2026 for precise Kaibel title, Gaussian/critical window/face density identified these works and Gillmann's thesis but no matching Gaussian law. Direct registry gate requested separately. Priority remains provisional, no external peer review or Lean claim. The result is a substantial refinement of established threshold theorems, not a claimed resolution of an explicitly numbered open conjecture.
