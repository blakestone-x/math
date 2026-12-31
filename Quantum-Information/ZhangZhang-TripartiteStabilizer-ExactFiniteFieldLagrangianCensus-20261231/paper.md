# Exact finite tripartite stabilizer entanglement distribution over finite symplectic fields

Companion to *Joint finite-offset entanglement law for random stabilizer states*, revised attribution SHA256 deea962b46bc3547876fb9fa1f84a0198a30d1288f96a3c0c2a160b8c4c45aa4. The baseline uses the latest Zhang–Zhang graph approximation, while this paper gives a direct exact finite count and a second derivation of the scaling law using only algebra. The tripartite stabilizer normal form is classical (Bravyi–Fattal–Gottesman, J. Math. Phys. 47, 062106 (2006), §VI Theorem 5; prime-qudit extension in Looi–Griffiths, Phys. Rev. A 84, 052306 (2011)). We do not claim the classification theorem as new. The proposed new result is a closed formula for the number in each complete tripartite class, for arbitrary finite dimensions, and its resulting exact probability law. We state and prove it for every finite field, as a theorem about F_q-linear Lagrangians; in particular q=2 recovers pure qubit stabilizer states, and prime q gives the standard prime-qudit stabilizer ensemble. There is no claim for every possible non-field stabilizer formalism in composite local dimensions.

## 1. Definitions and finite counting formula

Let q be any prime power and V_i a nondegenerate alternating symplectic space over F_q of dimension 2n_i for i=1,2,3. Write V=V_1⊕V_2⊕V_3 as an orthogonal symplectic direct sum, N=Σ_i n_i. A Lagrangian L⊂V is an N-dimensional isotropic subspace, so L=L^⊥.

For an isotropic subspace of dimension t in a 2n-dimensional space define the number of choices

  I_q(n,t)=Π_(j=0)^(t−1) (q^(2n−j)−q^j)/(q^t−q^j),    0≤t≤n,

with I_q(n,0)=1. Write

  S_q(d)=|Sp(2d,q)|=q^(d²)Π_(j=1)^d(q^(2j)−1),
  G_q(t)=|GL(t,q)|=Π_(j=0)^(t−1)(q^t−q^j),

and S_q(0)=G_q(0)=1. There are Λ_q(N)=Π_(j=1)^N(q^j+1) Lagrangians in V; the zero-dimensional case has one. These elementary counts follow from sequential bases, as recalled in the proof.

The complete tripartite integer signature consists of l_i local isotropic dimensions, three pair indices e_12,e_13,e_23, and a common radical dimension g. In qubit terminology these are local pure factors, Bell-pair counts and GHZ counts. More precisely:

- l_i=dim(L∩V_i). After fixing these subspaces, reduce each V_i by its local isotropic subspace to a symplectic quotient of dimension 2d_i, d_i=n_i−l_i.
- In the reduced Lagrangian with no local intersection, for i≠j let L_ij be its intersection with V_i⊕V_j (here and below, after reduction when relevant). Its projections inject into their respective parties; denote the projection onto i by U_ij.
- The radical R_i=U_ij∩U_ik (k is the remaining party) has dimension g independent of i. The quotient U_ij/R_i is nondegenerate symplectic, of dimension 2e_ij.

Section 2 proves these assertions directly, independent of the qubit normal form. Nonnegative integers l_i,g,e_ij are feasible precisely when

  0≤l_i≤n_i,   d_i=n_i−l_i=g+e_ij+e_ik   for each i.           (1)

**Theorem A.** The number of Lagrangians having any feasible signature (l_i,g,e_ij) is

  Count =
    [Π_i I_q(n_i,l_i) I_q(d_i,g)]
    × [Π_i S_q(d_i−g) / Π_(i<j) S_q(e_ij)]
    × G_q(g)^2 × q^[2g Σ_(i<j)e_ij + g(g+1)/2].               (2)

For an infeasible signature it is zero. Under the uniform Lagrangian ensemble, the exact probability is Count/Λ_q(N). For uniform pure stabilizer states on qubits (or prime q qudits) the same probability holds, since each Lagrangian has the same number of stabilizer eigenvalue assignments (2^N or q^N respectively).

Formula (2) evaluates the entire joint distribution at any finite system size, not only its GHZ marginal or expectation. It includes parties with zero size and all degenerate cases under the empty-product convention.

## 2. Reduction to no-local Lagrangians and intrinsic pair subspaces

First choose W_i=L∩V_i of dimension l_i. Since L is isotropic, W_i are arbitrary isotropic subspaces. The number is I_q(n_i,l_i): after j independent mutually orthogonal vectors have been chosen, their span is isotropic of dimension j, and its perpendicular has dimension 2n_i−j, so choose the next vector from q^(2n_i−j)−q^j possibilities; then divide by G_q(l_i), the number of ordered bases for the same subspace. Choices across the parties are independent.

Put W=W_1⊕W_2⊕W_3. Every L containing W is contained in W^⊥, and corresponds bijectively to a Lagrangian in W^⊥/W by passing to the quotient and taking its full preimage. The quotient is the orthogonal sum of V_i'=W_i^⊥/W_i with dimensions 2d_i. The reduced Lagrangian L' has no local intersection iff L∩V_i=W_i exactly: if a quotient vector supported on party i occurs, its representative can be chosen entirely in V_i after subtracting an element of W, already contained in L. Conversely a new unquotiented local vector produces a nonzero local quotient vector. Thus we count no-local reduced Lagrangians, then multiply by Π_i I_q(n_i,l_i). For the following work omit primes on the symplectic party spaces and write L for the reduced no-local Lagrangian, D=Σ_i d_i.

For any party k the projection of L to V_k is surjective: the annihilator of its image under the nondegenerate symplectic pairing equals L^⊥∩V_k=L∩V_k=0. Therefore dim L_ij=D−2d_k=d_i+d_j−d_k. Projection of L_ij onto either party is injective, since its kernel would be a local vector on the other party. So L_ij is the graph of an invertible linear map φ_ij:U_ij→U_ji, and both subspaces have dimension d_i+d_j−d_k.

Isotropy of L implies U_ij⊥U_ik in V_i: vectors lifted from L_ij and L_ik overlap only at i in the global symplectic pairing. Their dimensions sum to 2d_i, so U_ik=U_ij^⊥. Hence the radical of U_ij and that of U_ik are the common intersection R_i=U_ij∩U_ik. Since φ_ij is an anti-isometry (its pairing on two image vectors cancels the source pairing), it identifies R_i with R_j. All three radicals thus have one dimension g; the quotient U_ij/R_i is symplectic of even dimension 2e_ij, preserved up to sign by φ_ij, so e_ij=e_ji. Dimensions give (1) and nonnegative e. This proves the intrinsic signature is well-defined for every reduced L.

## 3. Choosing the three local radical flags and decompositions

For each i choose the isotropic g-subspace R_i⊂V_i in I_q(d_i,g) ways. The quotient R_i^⊥/R_i is symplectic of dimension 2(d_i−g). In it choose a symplectic subspace of dimension 2e_ij, its symplectic orthogonal complement automatically having dimension 2e_ik. These are labeled by their two neighbors, so the choice count is

  S_q(d_i−g) / [S_q(e_ij) S_q(e_ik)].

Indeed the ambient symplectic group is transitive on such ordered orthogonal splits: choose a symplectic basis in each summand; combined they give a symplectic basis of the ambient quotient. The stabilizer of the ordered pair acts independently by the symplectic groups on its two summands. If either summand dimension is zero the quotient count is one. The order S_q(d) follows by counting symplectic ordered bases recursively, choosing a nonzero first vector in q^(2d)−1 ways, a partner pairing to 1 in q^(2d−1) ways, and then a symplectic basis of the remaining orthogonal complement; multiplying over d gives the stated formula.

Lift each chosen quotient subspace by taking its entire preimage in R_i^⊥. These are uniquely U_ij,U_ik with dimensions 2e_ij+g, radicals R_i, and U_ik=U_ij^⊥. Conversely the flags extracted in §2 have precisely these quotient splittings. Thus the count above neither loses nor double counts any choices.

## 4. Choosing the pair graphs and radical compatibility

For each unordered pair i<j choose an anti-isometry φ_ij:U_ij→U_ji. Let φ_ji=φ_ij^(-1) if reversed. After choosing once a vector-space complement of the radical in each U (only for counting), such a map is specified by:

1. an invertible radical map R_i→R_j;
2. an anti-symplectic isomorphism of the e_ij-pair quotient spaces, of which there are S_q(e_ij), since composing one fixed anti-isometry with all symplectic isomorphisms is transitive;
3. an arbitrary radical-valued shear from the 2e_ij-dimensional source complement into R_j, giving q^(2g e_ij) options.

There is no other parameter: preserving the alternating form requires radical preservation and quotient anti-isometry, and a shear into the radical does not affect the form. The rough count of anti-isometries of the full spaces without compatibility would be G_q(g) S_q(e_ij) q^(2g e_ij); in characteristic two an anti-isometry is an ordinary symplectic isometry.

Use the orientation 1→2, 1→3, 2→3. For a Lagrangian without local intersections, the radical maps must satisfy

  φ_23 φ_12 u = −φ_13 u   for all u∈R_1.                  (3)

To see this, for u∈R_1 subtract the two vectors (u,φ_12 u,0) and (u,0,φ_13 u) in L. The resulting vector (0,φ_12 u,−φ_13 u) belongs to L_23, whose graph is φ_23. Hence (3). Conversely, impose (3) on the three chosen radical maps: the first two are independent arbitrary invertible maps, and the third is uniquely determined. This contributes G_q(g)^2, not a third G_q(g) factor. The quotient anti-isometries and all radical shears remain independent; (3) concerns only restriction to the radicals. Thus the total compatible map choices, for fixed flags, equal

  G_q(g)^2 Π_(i<j) S_q(e_ij) q^[2g Σ_(i<j)e_ij].          (4)

Define the pair graphs P_ij from these maps, embedded in the full reduced V, and let L₀=P_12+P_13+P_23. Each graph is isotropic by anti-isometry. Distinct graphs are perpendicular by the chosen orthogonal projections at their shared party. Therefore L₀ is isotropic.

The sum map from the direct sum of the three graphs to L₀ has kernel of dimension exactly g. To check, a relation is

  (u,φ_12u,0)+(u',0,φ_13u')+(0,v,φ_23v)=0.

The first slot requires u'=−u, so u∈U_12∩U_13=R_1; the second then forces v=−φ_12u; the third automatically vanishes by (3). Conversely each u∈R_1 gives such a relation. Hence dim L₀=Σ_(i<j)(2e_ij+g)−g=2Σe+2g=D−g by (1).

We also have L₀∩V_i=0 for each i. For example if a sum of the three graph vectors is supported only on V_1, its second slot forces v=−φ_12u in U_21∩U_23=R_2, so u∈R_1. Its third slot similarly forces u'∈R_1 and, by radical compatibility (3), φ_13u'=−φ_13u, whence u'=−u. The first slot then vanishes. The same argument with permuted indices gives the other parties (the relation (3) is equivalent to the corresponding oriented compatibility after permutation and inversion). Thus these choices introduce no unwanted local vector.

## 5. Completing to a Lagrangian: exactly q^(g(g+1)/2) options

Since L₀ is isotropic of dimension D−g in the 2D-dimensional global symplectic space, the quotient Z=L₀^⊥/L₀ is symplectic of dimension 2g. Lagrangians L containing L₀ correspond bijectively to g-dimensional Lagrangians T⊂Z.

Each local radical R_i embeds injectively in Z: a vector supported on i and in R_i is perpendicular to both incident graph projections, so lies in L₀^⊥, and L₀∩V_i=0 ensures injectivity. The images of the three R_i agree because the pair-graph relations identify one radical image with the negative of the other. Call their common image R. It is a g-dimensional isotropic, hence Lagrangian, subspace of Z.

An extension is no-local iff T∩R=0. Indeed any local vector in L lies in L₀^⊥ and must be perpendicular to U_ij+U_ik=R_i^⊥, so belongs to R_i. Its image lies in T∩R and is nonzero if the vector is nonzero. Conversely a nonzero element of T∩R has a representative supported on a single party i in R_i; since L contains L₀ and is the full preimage of T, that local representative lies in L.

Every transverse extension has exactly the chosen pair graphs, not just a subspace containing them. For example let (u,v,0) lie in L. Orthogonality to P_13 and P_23 forces u∈U_13^⊥=U_12, v∈U_23^⊥=U_21. Subtract (u,φ_12u,0)∈P_12⊂L. The difference is supported solely on party 2; since the extension has no local intersection, it is zero. Hence L∩(V_1⊕V_2)=P_12, and the other cases are identical. Thus completing by T transverse to R retains all exact chosen flags and pair maps, so distinct choices made earlier cannot lead to the same completed L.

To count the transverse Lagrangians, fix any Lagrangian complement R' of R in Z (choose a symplectic basis extending a basis of R). Every g-subspace transverse to R is the graph of a unique linear map R'→R. In a dual symplectic basis for the two summands, the graph is isotropic precisely when the matrix of the map is symmetric: the pairing between two graph vectors is their arguments' bilinear difference of the two transpose entries. This statement holds in characteristic two as well, with symmetry and arbitrary diagonal. The number of symmetric g×g matrices over F_q is q^(g(g+1)/2). This is the exact number of compatible completions, including g=0.

Multiplying the local intersection choices, flag choices of §3, compatible maps (4), and completion count gives

  Π_i [I_q(n_i,l_i) I_q(d_i,g) S_q(d_i−g)/(S_q(e_ij)S_q(e_ik))]
     × G_q(g)^2 Π_(i<j) S_q(e_ij)
     × q^[2g Σe+g(g+1)/2].

Each edge symplectic denominator occurs twice in the party product and once in the numerator, yielding exactly (2). Conversely the constructions produced precisely one signature for every set of choices, and every L of that signature yields these flags, maps and quotient completion. Thus the count is a bijective enumeration rather than an unverified orbit-size ansatz. All feasible signatures give positive counts; infeasible ones were excluded by §2.

The total number Λ_q(N) follows from double-counting pairs consisting of a Lagrangian and a line it contains. Every line is isotropic, so each of the (q^(2N)−1)/(q−1) lines is contained in Λ_q(N−1) Lagrangians by symplectic quotient. Each Lagrangian contains (q^N−1)/(q−1) lines, giving Λ_q(N)=(q^N+1)Λ_q(N−1). This proves the stated product and normalized probability. QED.

## 6. Direct fixed-offset asymptotics for every finite field

The exact formula gives an independent derivation of the baseline crossover, now for every F_q-linear Lagrangian ensemble. Put n_1=a, n_2=b, n_3=c=a+b+s for fixed integer s and a,b→∞, as before. Define K=c-local formula K=a+b−d_3=l_3−s. From (1),

  e_12=(K−l_1−l_2−g)/2,
  a−e_13=(K+l_1−l_2+g)/2,
  b−e_23=(K−l_1+l_2+g)/2.

Thus K≥g+l_1+l_2≥0, and every centered count is bounded by a constant times 1+K+|s|. In the no-local-on-1,2 regime l_1=l_2=0, put K=k, l_3=s+k, g fixed, j=(k−g)/2. Feasibility for all sufficiently large a,b is exactly k≥max(0,−s), 0≤g≤k, k−g even. Then e_12=j, e_13=a−(k+g)/2, e_23=b−(k+g)/2.

For the product asymptotics write

  Q_t=Π_(i=1)^t(1−q^(−i)), E_t=Π_(i=1)^t(1−q^(−2i)),

with positive infinite limits. The exact group formulas take the form

  I_q(n,t)=q^[2nt−(3t²−t)/2] E_n/(E_(n−t) Q_t),
  S_q(d)=q^(2d²+d) E_d, G_q(t)=q^(t²) Q_t,
  Λ_q(N)=q^[N(N+1)/2] E_N/Q_N.

They follow by extracting powers of q from the products in §1 (including empty cases). Insert the fixed k,g parameters above into Count/Λ_q(N). The power of q is exactly

  −k(k+s)−g(g−1)/2.

For detail, before collecting it is Σ_i [2n_i l_i−(3l_i²−l_i)/2+2d_i g−(3g²−g)/2]+Σ_i [2(d_i−g)²+(d_i−g)]−Σ_(i<j)[2e_ij²+e_ij]+2g²+2gΣe+g(g+1)/2−N(N+1)/2; substituting d_1=a,d_2=b,d_3=a+b−k and the three e values cancels the coefficients in a,b, leaving the claimed exponent. The limiting product factor is

  Q_∞ / [Q_(k+s) Q_g E_j].

Indeed selecting l_3 contributes Q_(k+s)^−1, selecting the three g flags contributes Q_g^−3, the S_q quotient contributes E∞/E_j, the two G_q(g) factors contribute Q_g², and dividing by Λ_q(N) contributes Q∞/E∞. Hence the joint pointwise probability with l_1=l_2=0 tends to

  q^[−k(k+s)−g(g−1)/2] Q∞ / [Q_(k+s) Q_g E_((k−g)/2)].       (5)

This is the product of the rectangular row-kernel limit p_s(k)=q^(−k(k+s))Q∞/(Q_k Q_(k+s)) and the uniform alternating nullity mass h_k(g)=q^(−g(g−1)/2)Q_k/(Q_g E_((k−g)/2)). The counting and limit argument in baseline §4 holds with q substituted for 2, defining alternating form as skew-symmetric with zero diagonal in any characteristic; the same GL/Sp orbit proof applies. Thus (5) sums to one. Pointwise convergence on its countable support of centered signatures to a mass summing to one implies total-variation convergence of the entire centered signature distribution (by the finite-subset argument or Scheffé's lemma). In particular l_1=l_2=0 with probability tending to one, and we did not need to assume it in the finite model.

For rigorous all-fixed-moment convergence, an independent counting estimate gives a uniform tail. Write t≥0. If l_3≥t then L contains at least one isotropic t-subspace of V_3. Every such fixed subspace belongs to exactly Λ_q(N−t) Lagrangians, by the symplectic quotient bijection. Therefore, for t≤c,

  Pr(l_3≥t) ≤ I_q(c,t) Λ_q(N−t)/Λ_q(N)
             ≤ C_q q^[−t(t−s)].

The final power results from the products above: 2ct−(3t²−t)/2−[N(N+1)−(N−t)(N−t+1)]/2=(2c−N)t−t²=s t−t². The ratios of all finite Q,E products are bounded uniformly by constants depending only on q because their infinite products are positive. For t>c the probability is zero. Thus K=l_3−s has a uniform super-geometric tail for fixed s, and the centered counts are bounded by C_s(1+K). This gives uniform integrability of every fixed polynomial of those counts, and upgrades the TV limit to convergence of all fixed moments.

This verifies the qubit baseline independently without the graph-density transfer and extends the finite-offset law to any finite symplectic field. In particular it provides the exact finite joint distribution, of which the crossover is one asymptotic specialization. QED.

## 7. Attribution and limits

For qubits, Bravyi–Fattal–Gottesman arXiv:quant-ph/0504208 §VI Theorem 5 gives the normal form and invariants; Looi–Griffiths Phys. Rev. A 84, 052306 (2011) treats the analogous prime and squarefree qudit classification. The finite-field group orders, symplectic reductions and isotropic subspace counts are standard. Dahlsten–Plenio, *Entanglement probability distribution of bi-partite randomised stabilizer states*, arXiv:quant-ph/0511119, already give the exact qubit bipartite distribution; our formula with one party empty reduces to that classical scope, with no priority claim for it. Smith–Leung arXiv:quant-ph/0510232 gives typicality bounds, not the enumerated joint normal-form distribution. Zhang–Zhang arXiv:2608.03102v3 §III derives the strict-triangle graph asymptotic and Xu–Zhang arXiv:2407.03206 studies the partition-induced crossover numerically. Zixuan He WRS-P006582-v1 (10 December 2026), Theorem 1, already proves the finite-offset alternating-nullity GHZ mixture in fair interparty binary graphs with balanced smaller parties; the rectangular-kernel/alternating-form laws are classical (Fulman–Goldstein arXiv:1211.0504). These results do not enumerate the intrinsic tripartite normal-form signature of a uniform Lagrangian at finite N over arbitrary fields. The all-field direct scaling law here is an asymptotic consequence of the exact census, with no priority assertion for the binary graph marginal mixture. The present scope is the exact Count formula from the pair-graph flags and compatible extensions, and its all-field asymptotic consequence. Current/historical targeted searches for exact tripartite orbit sizes/random stabilizer GHZ–Bell count probabilities retrieved the normal form and typicality results, but no matching complete enumeration. The expanded WRS title/body audit identified the graph-law antecedent P006582 above but no exact finite Lagrangian census. Own-source checks found no exact prior in the repository. Specialist review of priority remains prudent.

No claim about four or more parties, monitored finite-depth critical dynamics, or arbitrary composite local stabilizer conventions is made.
