# Uniform continuous-phase resolution of genuine multi-entropy across all integer replicas

Primary source: Norihiro Iizuka, *Independent q-party information and the closed-walk structure of genuine multi-entropy in spin models*, arXiv:2612.48143v1 (30 December 2026), Section II Eq. (8)–(14). The source proves that the two signs of one amplitude in a four- and general q-qubit family are indistinguishable by all proper groupings yet have different q-party multi-entropy at every integer replica index. We prove a quantitative continuous-phase strengthening for one uniform small-amplitude neighborhood independent of replica index, and establish the analytic large-replica-index limit of its phase dependence. The proof works for a larger class of colored bipartite contractions, including finite Coxeter networks. We do not assert any new stabilizer collapse theorem (the hypercube result of Eriksson and the repository's exact finite Coxeter stabilizer result are antecedents) or resolve the source's different nondegenerate transverse-field Ising ground-state question.

## 1. Statement

Fix q≥3 and write |1_i〉 for a q-bit string with its only one at i and |1^q〉 for all ones. Let

  ψ_θ(t) = [ |0^q〉 + t Σ_i |1_i〉 + t exp(iθ)|1^q〉 ] / √N_t,
  N_t=1+(q+1)t².

For any integer n≥2 set R=n^(q−1). The source's normalized q-party replica contraction Z_n(θ,t) is the complex contraction with ket vertices K_r and bra vertices B_r, r∈(Z/nZ)^(q−1), and a color-i edge joining B_r to K_{r+δ_i}, where δ_1,...,δ_{q−1} are the coordinate unit vectors and δ_q=0. This graph is simple and q-regular bipartite. The multi-entropy is

  S_n^(q)(θ,t)=−log Z_n(θ,t)/[(n−1)n^(q−2)].

The same unnormalized tensor analysis applies to any finite simple q-regular bipartite graph with one edge of each color at each vertex and an automorphism exchanging the two vertex parts and preserving the colors (permuting them uniformly is also harmless here by state symmetry). Write R for the size of one part of this graph. In that setting let Z_Γ denote the normalized contraction, with one ket or conjugate tensor at each corresponding vertex. Put C_q=q² 2^q, ρ=1/(16 C_q), and

  τ_q=min{ρ/2, ρ^((q+3)/2)/√48}.

For 0<t<τ_q the physical contractions are positive for every phase θ, each is a real analytic function of u=cos θ (including the endpoints in the sense of one-sided derivatives), and

  R t^(q+1) ≤ ∂_u log Z_Γ(u,t) ≤ 3R t^(q+1).

In particular for every n≥2,

  (n/(n−1))t^(q+1) ≤ −∂_u S_n^(q)(u,t) ≤ 3(n/(n−1))t^(q+1).

Thus for every pair of distinct cosines u,u' the q-party multi-entropy differs at every integer replica index, by at least (n/(n−1))t^(q+1)|u−u'|. The two states for θ and −θ have the same contraction by complex conjugation symmetry, and this is the only phase ambiguity of the contraction within this family. This is an exact uniform assertion, not just a leading-order perturbative coefficient for fixed n.

For any proper grouping of the q qubits into fewer than q parties, all states in this one-parameter family are locally unitarily equivalent relative to that grouping. Therefore all its local-unitary invariants, at every replica index where defined, coincide. In particular all proper-grouping entropy contributions to genuine multi-entropy coincide, and subtracting any fixed such lower-party combination preserves every q-party difference and its quantitative lower bound. All the states lie in the ground multiplet of the same ferromagnetic Heisenberg chain, as in the source's sign example, and approach a product state as t→0.

Moreover there is a real analytic phase-resolving large-integer-replica normalized free-energy limit. Specifically define

  F_n(t,z)=R^(-1) log P_n(t,z),      Z_n(θ,t)=P_n(t,exp(iθ))/N_t^R,

where P_n is the unnormalized contraction polynomial described below. For |t|≤ρ/2 and 1/2≤|z|≤2, F_n converges uniformly to an analytic function F_∞(t,z) (analytic in the interior), with an explicit bound

  |F_n(t,z)−F_∞(t,z)| ≤ 8 (|t|/ρ)^ceil(n/2).

For R=n^(q−1), this exponential-in-linear-replica-size estimate concerns the normalized free energy, not a uniform estimate on the exponentially large unnormalized contraction. In particular

  lim_{n→∞} S_n^(q)(θ,t)= log N_t−F_∞(t,exp(iθ)),

and on 0<t<τ_q the limiting entropy is strictly decreasing in u=cos θ with derivative magnitude between t^(q+1) and 3t^(q+1). No analytic continuation to replica index one is claimed.

## 2. Proper groupings and the Heisenberg ground space

Any grouping of q distinct qubits into fewer parties has at least one block containing two different qubits i,j. The two-qubit diagonal phase diag(1,1,1,exp(i(θ'−θ))) at i,j acts on every nonzero basis component of ψ_θ as identity except on the fully excited component. Hence it maps ψ_θ exactly to ψ_{θ'}, and is a local unitary for the selected grouping. The map may depend on the grouping, but the states do not. This is the source's controlled-Z observation extended to arbitrary phase. As each proper grouping admits such a unitary, all its invariants are exactly constant throughout this family. This argument concerns grouping the pure-state parties, not tracing some parties out and then examining invariants of a resulting mixed state.

The ferromagnetic nearest-neighbor spin-1/2 Heisenberg Hamiltonian H=−J Σ_{i=1}^{q−1} S_i·S_{i+1} for J>0 has the fully symmetric subspace as its ground eigenspace: each bond attains its minimum −J/4 on the symmetric triplet, and the adjacent swaps generate all permutations. Every ψ_θ is permutation invariant, even for complex θ. Thus the source's ground-multiplet realization also extends to the entire phase family. The nondegenerate-ground-state situation is not covered.

## 3. Edge-subset model as a polymer gas

Work on a general graph Γ in the statement. In the physical tensor contraction each edge carries a shared bit. Occupy an edge if that bit is one. Since the state tensor has support only on the vacuum (degree 0), singly excited states (degree 1) and the fully excited state (degree q), an occupied-edge subset E contributes if and only if every vertex has degree 0, 1 or q in E. The weight of such a subset before normalization is

  t^v(E) z^b(E),

where v(E) counts vertices incident to any occupied edge, and b(E) is the number of ket vertices of occupied degree q minus the number of bra vertices of occupied degree q. Here z=exp(iθ) physically; regarding t,z as complex variables defines the Laurent polynomial

  P_Γ(t,z)= Σ_{E admissible} t^v(E) z^b(E),      P_Γ(0,z)=1.

Normalization by (√N_t)^(2R) gives Z_Γ=P_Γ/N_t^R. This is an exact finite expression, with no approximation to the spin wavefunction.

Each nonempty connected component γ of the occupied subgraph is a polymer, with support V(γ) of size s(γ)≥2, all its occupied degrees either 1 or q, and weight w_γ=t^s z^b(γ). Two distinct polymers are compatible exactly when their vertex supports are disjoint. Conversely every vertex-disjoint collection of such components yields a unique admissible edge subset. There is no additional exclusion for an unoccupied edge between components: if one endpoint has occupied degree q, every incident edge is already in its own component, so the other endpoint would already belong to that component; otherwise both endpoints may be occupied leaves whose linking edge stays unoccupied. Hence vertex-disjointness is precisely the compatibility rule. P_Γ is the finite hard-core polymer partition function.

A polymer with no full vertex (degree q) is just one edge with s=2 and weight t². A polymer with exactly one full vertex consists of its entire q-edge star, with q distinct neighboring leaves, hence s=q+1 and b=+1 or −1 according to the part of its center. If a polymer has two or more full vertices, some two adjacent vertices are full: take a path between full vertices; its intermediate vertices have degree at least two, which forces degree q because only degree 1 or q is allowed in a nonempty component. Two adjacent full vertices have disjoint respective sets of q neighbors, lying in opposite bipartition parts. Hence the component contains at least 2q vertices. Since q≥3, 2q≥q+3. This is the key uniform gap in the t-expansion.

There is one star per vertex, so the leading z-dependent contribution in P_Γ is exactly R t^(q+1)(z+z^(-1)). Every configuration with phase-dependent weight at order q+2 or lower consists of precisely one star and no other nonempty component, since other polymers consume at least two additional vertices. Thus the coefficients at orders below q+1 and at q+2 are z-independent, while the nonconstant part at q+1 is exactly the displayed star contribution.

## 4. Uniform elementary zero-free and analytic-log bound

We give a direct bound, without needing a general cluster-expansion theorem. For any fixed root vertex v, the number of connected edge-subgraph polymers containing v and with s vertices is at most C_q^s. Indeed each connected s-vertex set is covered by some spanning tree walk from v of length 2(s−1); at most q^(2s−2) such walks exist. Choosing one walk per covered set is injective because the visited vertex set determines the set. Within a specified s-vertex set the number of allowable edge subsets is at most 2^(qs) since the graph has maximum degree q. This bounds the polymer count by q^(2s−2)2^(qs)≤C_q^s.

For |t|≤ρ and 1/2≤|z|≤2 we have |w_γ|≤(2|t|)^s, because |b(γ)|≤s. For each vertex subset U let P_U be the polymer partition function restricted to polymers whose entire support lies inside U; a polymer's admissibility is always defined in the original graph, not by recomputing the degrees of U. The empty-set partition is 1. For v∈U,

  P_U=P_{U\{v}}+Σ_{γ: v∈V(γ)⊆U} w_γ P_{U\V(γ)}.

We prove for every U,v by induction on |U| that P_U≠0 and

  |P_U/P_{U\{v}}−1| ≤ 1/2.

Assume the smaller ratios have this property. Delete the remaining s−1 vertices of V(γ) from U without v, one at a time. Each inverse ratio has modulus ≤2 by the inductive lower bound, so |P_{U\V(γ)}/P_{U\{v}}|≤2^(s−1). The recurrence thus gives absolute deviation at most

  Σ_{s≥2} C_q^s (2|t|)^s 2^(s−1)
    ≤ (1/2) Σ_{s≥2} (4 C_q ρ)^s
    = (1/2) Σ_{s≥2} (1/4)^s
    <1/2.

The induction begins with the empty set and singleton, and proves both claims. All denominators are therefore nonzero in the stated t-domain and z-annulus. Moreover each ratio lies in the disk |w−1|≤1/2, where the logarithm that vanishes at 1 is holomorphic and of absolute magnitude at most Σ_{j≥1}(1/2)^j/j=log 2<1. Telescoping ratios over a fixed vertex deletion order provides a distinguished analytic logarithm

  L_Γ(t,z)=log P_Γ(t,z),

which vanishes at t=0 and satisfies |L_Γ(t,z)|≤|V(Γ)|=2R throughout the domain. The definition uses a fixed deletion order but its analytic value is unique: two such logs differ by a locally constant integer multiple of 2πi, vanishing at t=0. In particular the log is single-valued even on the z-annulus; it was constructed as a sum of logs of ratios in a simply connected disk.

Part-swapping symmetry gives P_Γ(t,z)=P_Γ(t,z^(-1)): it bijects each allowed edge subset and negates the number difference b. The analytic log inherits that equality from its t=0 branch. Coefficients are real for real t by conjugation symmetry of the polynomial and its analytic log normalized at zero. Thus for |z|=1, real small t, the log is real (replace conjugate z by inverse z), and P_Γ=exp(L_Γ)>0. Normalization is positive as well. For the cyclic replica graph the required automorphism sends B_r to K_{−r} and K_r to B_{−r}; an edge B_r—K_{r+δ_i} maps to B_{−r−δ_i}—K_{−r}, with the same color. The q distinct shifts modulo n ensure the graph is simple for every n≥2. A finite Coxeter Cayley graph with simple-generator colored edges similarly has the part-swapping automorphism of left multiplication by any one simple reflection (in the right-generator convention) and is simple because the reflections are distinct. This verifies the advertised applications.

## 5. Quantitative monotonicity in the continuous phase

Expand L_Γ(t,z)=Σ_{j≥1} l_j(z)t^j. Since the first nonempty polymer has two vertices, the constant and linear terms are zero. The observations at the end of section 3 show that through order q+2 the only z-dependent term is R(z+z^(-1))t^(q+1). Taking the logarithm does not change this leading phase term or introduce a phase-dependent term of order q+2: in its formal power expansion, every extra nonconstant factor has order at least two. Thus

  L_Γ(t,z)= A_Γ(t) + R t^(q+1)(z+z^(-1)) + E_Γ(t,z),

where A_Γ is the z-independent part through degree q+2 and E_Γ has only t-degrees ≥q+3. Cauchy's estimate on the t-disk of radius ρ, using |L_Γ|≤2R, gives |l_j(z)|≤2R ρ^(−j), uniformly in the annulus. Therefore for |t|≤ρ/2,

  |E_Γ(t,z)|≤4R(|t|/ρ)^(q+3).

The residual inherits the z↔z^(-1) and real-coefficient symmetries. Its Laurent expansion can be written

  E_Γ(t,z)= e_0(t)+Σ_{j≥1} e_j(t)(z^j+z^(−j)),
  |e_j(t)|≤ 4R (|t|/ρ)^(q+3) 2^(−j).

The latter follows by Cauchy estimates on |z|=2 and its reciprocal; if needed take contours approaching these bounds from within the holomorphic annulus. For real t the e_j are real. On the unit circle z=exp(iθ), z^j+z^(−j)=2 T_j(u), with T_j the Chebyshev polynomial and u=cosθ. The Chebyshev derivative bound sup_{u∈[-1,1]}|T_j'(u)|≤j² follows from T_j'(cosθ)=j sin(jθ)/sinθ and the elementary inequality |sin(jθ)|≤j|sinθ| (extend by continuity at endpoints). Therefore the Laurent series and its u-derivative converge uniformly on [-1,1], and

  |∂_u E_Γ| ≤ 8R(t/ρ)^(q+3) Σ_{j≥1} j² 2^(−j)
             = 48R(t/ρ)^(q+3).

The exponential coefficient decay also gives real analyticity in a complex neighborhood of the interval, for example via the Chebyshev series on any ellipse of parameter less than 2. The leading derivative of L_Γ is 2R t^(q+1). For 0<t<τ_q, the residual bound is ≤ R t^(q+1) by the choice τ_q²≤ρ^(q+3)/48. Since normalization subtracts R log N_t independent of u, this proves

  R t^(q+1) ≤ ∂_u log Z_Γ ≤ 3R t^(q+1).

Divide by the source entropy multiplier (n−1)n^(q−2), using R=n^(q−1), to obtain the stated exact derivative and difference inequalities. The constants are intentionally simple and very conservative; sharpness of τ_q is not asserted.

All normalized contractions are therefore positive and strictly phase-resolving in the stated t-window. Every proper-grouping contraction is also positive, with no smallness condition needed: the grouping-local controlled phase of section 2 maps the state to ψ_0, whose computational amplitudes are nonnegative in the grouped basis. Every term in that replica contraction is then nonnegative and the all-vacuum term is positive. Local-unitary invariance preserves the contraction. The genuine multi-entropies built from these proper-grouping terms and the positive q-party contraction are therefore all well defined at the stated amplitudes and their differences equal the q-party differences.

## 6. Analytic large-replica-index limit

For the replica torus graph Γ_n, F_n=R^(-1)L_Γ is holomorphic with |F_n|≤2 uniformly on the domain. We prove its coefficient stabilization using the elementary formal connected-collection property of polymer logarithms.

Treat each polymer's activity as a separate formal variable. The coefficient in the logarithm of the finite hard-core partition function belonging to a multiset of polymers vanishes if its incompatibility graph is disconnected. Indeed restrict all other activities to zero; if the multiset splits into two nonempty subfamilies with no cross incompatibility, the restricted polymer partition function factors into their two independent partition functions, so its logarithm has no monomial involving both subfamilies. Repeated copies of one polymer are joined by their vertex overlap, which fits this argument. The constant term of every such formal logarithm is zero. The coefficient of a multiset depends only on this finite family and its overlap relations, not on polymers outside it, by the same formal restriction.

After activity substitution w_γ=t^s z^b, a contribution to t^j in L_Γ therefore only involves a connected overlapping collection with total support sizes j (including multiplicities). In particular its union of support vertices is connected in the underlying graph and has at most j elements. The coefficient can be written as a sum over such collections. Distribute each collection's contribution equally among its distinct support vertices, dividing by their number. Per-vertex rooted coefficient then depends only on the radius-j neighborhood of the root (including its part and incident edges). This follows because the entire connected support has diameter at most j−1, and checking admissibility of full vertices and color edges requires at most their immediate neighbors, within that radius. Polymer sizes and overlaps and the formal coefficient are determined by this finite rooted neighborhood. The argument works for any coefficient degree j, without relying on convergence of an infinite formal sum, since each finite graph has finitely many contributing collections to a fixed degree.

In the cyclic replica graph, translation of r acts transitively on vertices within each part, and the local graph lifts to the infinite bipartite graph with r∈Z^(q−1). Each coordinate of a step in this graph changes by at most one. If n>2j, the ball of radius j about any vertex in the torus with its colored rooted structure is identified with the corresponding ball in the infinite graph: two such lifted vertices cannot be identified modulo n because their coordinate differences are at most 2j, and an edge between two lifted vertices of radius ≤j has the same lift for the radius needed to determine each rooted contribution. To be explicit about a possible edge between two boundary vertices of radius j whose coordinates differ by n−1, only edges incident to a support vertex of radius ≤j−1 enter the coefficient, so their endpoint displacement is at most (j−1)+j=2j−1<n−1 for n>2j. Thus no extra wrapping edge can affect the rooted computation. Every such rooted collection can be lifted consistently, and conversely every infinite rooted collection contributing at degree j yields one on the torus without collisions. Consequently the coefficient of t^j in F_n is the sum of the two rooted coefficients (one ket root, one bra root), independent of n whenever n>2j.

Denote the stabilized coefficient functions by f_j(z). The uniform bound |F_n|≤2 and Cauchy give |f_j(z)|≤2 ρ^(−j), so Σ f_j(z)t^j defines an analytic function F_∞ on |t|<ρ and the interior of the annulus, with uniform convergence on smaller t-disks also at the closed z-boundaries. For j<ceil(n/2), n>2j holds. Thus on |t|≤ρ/2,

  |F_n−F_∞| ≤ 4 Σ_{j≥ceil(n/2)} (|t|/ρ)^j
             ≤ 8(|t|/ρ)^ceil(n/2).

This proves the bound. The uniform Laurent coefficient estimates on |z|=2 give convergence of the u-derivatives too by the same Chebyshev argument (the derivative difference is bounded by a constant times the same exponentially small tail). Passing the phase derivative inequalities of section 5 to the limit gives t^(q+1)≤∂_u F_∞≤3t^(q+1). Finally S_n^(q)= n/(n−1) (log N_t−F_n). This gives the stated large-integer-replica limit and its strict phase resolution. The result does not give a thermodynamic limit of a general spin Hamiltonian away from this explicit state family, or justify replica analytic continuation in n.

## Scope and attribution

Iizuka's Dec 30 source Eq. (8)–(14) already supplies the sign pair, star mechanism and proper-grouping controlled-phase idea for σ=±1, with the symmetric Heisenberg ground multiplet. We use that antecedent explicitly, generalizing to a continuous phase and adding a uniform analytic positivity and derivative estimate, plus the large-replica-index coefficient stabilization. Polymer partition representations and zero-free induction/cluster connectivity are classical statistical mechanics methods; the present contribution is their exact application to the stated multi-entropy phase family across every integer replica size and the broader symmetric contraction graphs. No claim of a first example of lower-party-invisible information, no generic positivity theorem for arbitrary complex tensors, no new stabilizer collapse and no arbitrary replica-index continuation. The proper-grouping statement does not imply equality of all invariants after tracing out a qubit.
