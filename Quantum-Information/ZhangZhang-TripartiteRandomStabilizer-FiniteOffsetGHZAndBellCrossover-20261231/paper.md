# Joint finite-offset entanglement law for random stabilizer states

**Source and scope.** G. Xu and Y.-X. Zhang, *Multipartite Greenberger–Horne–Zeilinger Entanglement in Monitored Random Clifford Circuits*, arXiv:2407.03206, Phys. Rev. B 112, 184314 (2025), §III B and Fig. 2(e,f), report a partition-induced GHZ transition when a party crosses half the system and numerical finite-size scaling; Appendix C gives a qualitative upper bound in the deep unmonitored limit. Yu-Xuan Zhang and Yu-Xiang Zhang, *Typical Output States of Monitored Random Clifford Circuits: A Graph-Theoretic Approach*, arXiv:2608.03102v3 (19 December 2026, §III Eq. (28), Appendix A), derive the strict-triangle random-graph parity statistics and note the boundary transition when a triangle inequality is replaced by equality. Their graph-state GHZ rank identity and graph approximation are used explicitly, not claimed new. Zixuan He, *Tripartite GHZ laws from binary rank and marked matching*, WRS-P006582-v1 (10 December 2026), Theorem 1, already proves the same signed-offset GHZ marginal mixture in the independent fair-interparty-edge graph ensemble with smaller parties ⌊m/2⌋,⌈m/2⌉. His proof uses the same rectangular left-kernel cancellation, injective projections and uniform alternating restriction as developed below. We credit that result and mechanism, and extend the law to smaller parties of arbitrary growing unequal sizes, the full joint GHZ/Bell/local-factor centered signature, and the uniformly random stabilizer ensemble, with convergence of all fixed centered polynomial moments. The graph-mixture derivation is included for a self-contained extension, not as a novelty claim. This concerns the unmonitored uniformly random stabilizer/deep uniform-Clifford limit, not critical exponents or finite-depth dynamics in monitored circuits.

## 1. The limiting law

Let A,B,C be three parties with respectively a,b,c qubits, a,b→∞ and

  c=a+b+s,

where s is a fixed signed integer. No fixed ratio of a and b is necessary. Write p=a+b and N=a+b+c. Take a uniformly random pure stabilizer state on N qubits. Its three-party local-Clifford normal form (Bravyi–Fattal–Gottesman, J. Math. Phys. 47, 062106 (2006)) consists of g shared three-qubit GHZ factors, e_AB,e_AC,e_BC Bell pairs, and l_A,l_B,l_C isolated pure local qubits. All numbers are nonnegative integers. We use base-2 entropies.

Put

  Q_j=Π_(i=1)^j (1−2^(−i)), Q_0=1,
  Q_∞=Π_(i=1)^∞ (1−2^(−i))>0.

Define a nonnegative integer K_s having masses

  p_s(k)=2^(−k(k+s)) Q_∞/(Q_k Q_(k+s)),
  k≥max(0,−s), and zero otherwise.                      (1)

Conditional on K_s=k, let G_s be the nullity of an independent uniform alternating k×k matrix over F₂, meaning a symmetric zero-diagonal binary matrix with independent fair entries strictly above the diagonal. Explicitly for 0≤g≤k and k−g even this conditional mass is

  h_k(g)=2^(−g(g−1)/2) Q_k/[Q_g Π_(j=1)^((k−g)/2)(1−2^(−2j))],   (2)

and zero otherwise. The k=0 case has G_s=0. Then the joint GHZ and EPR crossover is

  (g,e_AB,a−e_AC,b−e_BC,l_A,l_B,l_C)
    ⇒ (G_s,(K_s−G_s)/2,(K_s+G_s)/2,(K_s+G_s)/2,0,0,s+K_s).      (3)

Convergence holds in total variation (identifying the centered variables with their integer values), and for all fixed polynomial moments of these variables. In particular the full GHZ probability law is

  Pr(G_s=g)=Σ_k p_s(k) h_k(g).                           (4)

The masses in (1) sum to one by the rank limit proved below. Formula (4) gives the entire discrete finite-size scaling profile; s=2(c−N/2). It interpolates between the strict-triangle parity laws and the no-GHZ phase.

At the exact triangle boundary s=0, the limiting mean is strictly positive. Numerical evaluation of the explicit convergent series (4) gives E G_0≈0.7125289073, with Pr(G_0=0)≈0.3529836004, Pr(G_0=1)≈0.5821602103. Thus equality at half the system is not a vanishing-GHZ state in the uniform stabilizer ensemble. The one-sided exterior vanishing occurs when the positive excess s tends to infinity, not at fixed offset.

## 2. Exact block algebra for a graph state

For a graph state, let D=[[0,Γ_AB],[Γ_ABᵀ,0]] on F₂^p and M=[Γ_AC; Γ_BC] the p×c adjacency block from A∪B to C. Write the interparty adjacency matrix and a left-kernel subspace

  Γ_off=[[D,M],[Mᵀ,0]],  K=ker Mᵀ⊂F₂^p,  k=dim K.

The three party block-row left kernels in Zhang–Zhang Eq. (28) have dimensions l'_A,l'_B,l'_C, and the same equation gives g=nullity(Γ_off)−l'_A−l'_B−l'_C. For a graph state, bipartite entropy of a party equals the F₂ rank of its cross-adjacency block, so l'_A=a−S_A etc. In the normal form these are exactly the counts l_A,l_B,l_C of local pure factors. These facts also follow by the stabilizer kernel identity and local Clifford normal form in the cited sources.

Let r=rank M=p−k. Then l_C=dim ker M=c−r=s+k. A vector (x,y) of the kernel of Γ_off satisfies x∈K and M y=D x (minus equals plus in F₂). The second equation is solvable iff Dx is in ran M=K^⊥ for the ordinary nondegenerate dot pairing on F₂^p, equivalently iff x is in the radical of the alternating bilinear form D restricted to K. Each solvable x has an affine family of solutions of dimension dim ker M=s+k. Thus projection onto x gives an exact short sequence and

  nullity Γ_off = s+k+nullity(D|_K),
  g = nullity(D|_K)−l_A−l_B.                              (5)

Here D|_K denotes the restricted bilinear form, its nullity being radical dimension, not the kernel of a restriction of an endomorphism that need not preserve K. Also l_A≤dim(K∩F₂^a) and l_B≤dim(K∩F₂^b), since a null vector of the A or B block row in particular annihilates its C adjacency part and hence embeds into K. In particular both local deficits and g are bounded by k (g≥0 by the normal form).

The normal form entropy relations are S_A=e_AB+e_AC+g, S_B=e_AB+e_BC+g, S_C=e_AC+e_BC+g. Since S_A=a−l_A, S_B=b−l_B, S_C=p−k, solving gives exactly

  e_AB=(k−l_A−l_B−g)/2,
  a−e_AC=(k+l_A−l_B+g)/2,
  b−e_BC=(k−l_A+l_B+g)/2.                                 (6)

These identities hold for every graph and show that all centered random variables in (3), for fixed s, are bounded in absolute value by a constant times 1+k+|s|, with no dependence on a,b separately.

## 3. Extension of the established graph crossover conditioning

First take the uniform Erdős–Rényi graph G(N,1/2). This section adapts the conditioning argument of He WRS-P006582-v1, Theorem 1 and Eq. (4), from his equal smaller-party split to arbitrary a,b. The entries of M are independent uniform F₂ bits, independent of Γ_AB. Conditional on k, K is a uniform k-subspace of F₂^p: the distribution of M is invariant under all invertible left basis changes on F₂^p, which induce a transitive action on those kernels. Let E be the event that both coordinate projections K→F₂^a and K→F₂^b are injective. Its failure is the event that K has a nonzero vector in one of the two coordinate summands. Conditional on k, any given nonzero vector belongs to K with probability (2^k−1)/(2^p−1) by uniformity. Hence a union bound yields

  Pr(Eᶜ | k) ≤ [(2^a−1)+(2^b−1)] (2^k−1)/(2^p−1).            (7)

Averaging uses E[2^k−1]=(2^p−1)2^(-c), by counting all nonzero row-kernel vectors of Mᵀ. In fact

  Pr(Eᶜ) ≤ ((2^a−1)+(2^b−1)) 2^(-c)
           ≤ 2^(-s)(2^(-a)+2^(-b)).                        (8)

This bound is useful even when a and b grow at different rates. In particular E occurs with probability tending to one for fixed s as both grow.

On E, l_A=l_B=0 by the embedding noted above. Choose a basis of K, put its column projections in matrices U∈F₂^(a×k), V∈F₂^(b×k). Both have column rank k. Conditional on M these matrices are fixed. The restricted D-form matrix is

  Uᵀ Γ_AB V + Vᵀ Γ_ABᵀ U = H+Hᵀ, with H=UᵀΓ_AB V.

The linear map Γ_AB↦H is surjective onto all k×k matrices: choose a right inverse of Uᵀ and a left inverse of V, and insert any target H between them. Therefore H has independent fair binary entries conditional on M and on E. For each unordered pair i<j, H_ij+H_ji is fair independent of all other such pairs, and all diagonal entries vanish in characteristic two. Hence D|_K is a uniform alternating k×k matrix conditional on every fixed M satisfying E, not merely on average.

On E, (5)–(6) give exactly the right-hand side of (3) with k and this nullity. On Eᶜ, a comparison model can instead draw a fresh independent uniform alternating k×k matrix. Its conditional law given every M is then always the same uniform alternating law; thus the comparison joint output is determined only by k and the universal conditional probability h_k, and agrees with the original on E. The total-variation coupling error is bounded by (8). This is an exact finite-dimensional probability comparison, with an explicit error, before taking the rectangular rank limit.

## 4. Rectangular rank distribution and alternating nullities

For a p×c uniform binary matrix of rank r, count its factorization as a full-column-rank p×r matrix times a full-row-rank r×c matrix, dividing by |GL(r,2)| to remove changes of basis in the middle. The factors can each be counted by sequential independent vectors, giving the well-known exact mass

  Pr(rank M=r)
   = 2^(-pc) [Π_(i=0)^(r−1)(2^p−2^i)(2^c−2^i)]/[Π_(i=0)^(r−1)(2^r−2^i)].

Set r=p−k and c=p+s. Pulling out powers of two and the finite Q products gives

  Pr(k)=2^(−k(k+s)) Q_p Q_(p+s) /
         [Q_k Q_(k+s) Q_(p−k)],                           (9)

for max(0,−s)≤k≤p (assuming c≥0). The infinite product Q∞>0 since Σ_i 2^(-i)<∞. For each fixed k, (9) converges to (1). Uniformly in the valid k, the mass is at most Q∞^(-3) 2^(−k(k+s)), a summable bound with every polynomial moment finite when s is fixed. Extending (9) by zero outside its support and dominated convergence on nonnegative integers show the limiting masses sum to one, and yield convergence in total variation and every fixed moment of k.

If a rate is desired, finite and infinite products have difference |Q_j−Q∞|≤Σ_(i>j)2^(-i)=2^(-j). Since all Q values lie in [Q∞,1], the difference of the two product factors in (9) and (1), for k≤p, is O_s(2^(-p)(1+2^k)). Multiply by 2^(-k(k+s))/[Q_k Q_(k+s)] and sum to obtain O_s(2^(-p)); the absent tail k>p of (1) is smaller. This gives TV O_s(2^(-p)) between the finite and limiting k laws.

For an alternating k×k matrix over F₂, its rank r=k−g is even by symplectic reduction. Given its radical (a g-subspace), the alternating form is a nondegenerate alternating form on the quotient; every such form pulls back uniquely with this radical. The Gaussian binomial count of radical subspaces is [k choose g]_2=2^(g(k−g)) Q_k/(Q_g Q_(k−g)). For even r, the nondegenerate alternating forms on an r-dimensional binary space form one GL(r,2)-orbit, with stabilizer Sp(r,2). Counting a symplectic basis gives |Sp(2d,2)|=2^(d²)Π_(i=1)^d(2^(2i)−1)=2^(2d²+d)Π_(i=1)^d(1−2^(-2i)). Also |GL(r,2)|=2^(r²) Q_r. Divide the product of the Gaussian binomial and the orbit size by 2^(k(k−1)/2), the number of all alternating forms. The resulting power is 2^(−g(g−1)/2), and the product is exactly (2). These alternating-form counts are standard and are also used in Zhang–Zhang §III C.

Combining (8)–(9) with the universal conditional law proves convergence in total variation of the centered seven variables for the uniform graph ensemble, with bound O_s(2^(−a)+2^(−b)+2^(−p)). For moments, all absolute centered variables are bounded by C_s(1+k), both in the original model by (5)–(6) and in the comparison model since 0≤g≤k. Uniform bounds on every moment of k follow from (9); for any fixed polynomial f, the expectation difference on Eᶜ tends to zero by Cauchy–Schwarz with these bounds and (8). The comparison model converges with all polynomial moments by dominated convergence of (9), since the conditional expectations grow at most polynomially in k. This proves the stated moment limit in the graph ensemble without requiring a or b to grow linearly in N.

## 5. Transfer to uniform stabilizer states, including moments

Zhang–Zhang Appendix A, Eq. (A5), establishes the following strong graph approximation in their canonical graph-state representation. Under a uniformly random stabilizer state and averaging over a uniform independent qubit numbering, the density F_N of the represented graph relative to G(N,1/2) satisfies

  ||F_N−1||_(L²(G(N,1/2))) = O(N^(-1)).

Their accompanying TV bound is immediate from this estimate, and Appendix A uses it for fixed GHZ moments. The represented graph is local-Clifford equivalent to the original state on the same labeled qubits (the numbering selects the canonical representation, not a new party partition). Thus the stabilizer normal-form counts relative to the fixed three parties are unchanged, since the representing local Cliffords are one-qubit operations, a subset of party-local Clifford operations. Use their exact graph approximation as a source theorem.

Total variation contracts under mapping a graph to the seven centered counts in (3), so the difference between the two ensembles' laws is O(N^(-1)). For any fixed polynomial f of the seven counts, the graph expectation of |f|² is uniformly bounded by the preceding bound in terms of k and (9). Consequently

  |E_stab f−E_graph f|
    = |E_graph[(F_N−1)f]|
    ≤ ||F_N−1||₂ (E_graph|f|²)^(1/2) = O_(s,f)(N^(-1)).

This proves the claimed joint total-variation and all-fixed-moment limit for uniform stabilizer states. Merely using the TV bound would not justify unbounded moments, and is intentionally not the argument used. QED.

## 6. Boundary value and far-offset asymptotics

The exact s=0 distribution (4) has p_0(1)>0 and h_1(1)=1, so its mean is strictly positive even without computing a numerical value. The displayed numerical values result from the explicit rapidly convergent series; the mass tail follows from (1). This clarifies the equality case of Xu–Zhang Appendix C, where the large-party asymptotic single dominating term in (C23) applies to strict extensive excess, not to the fixed-offset equality point. We do not dispute their strict exterior vanishing or monitored-circuit observations.

For s→+∞ in the family of limiting laws, (1) gives

  p_s(1)=2^(-s) Q∞/Q_(s+1) ~ 2^(-s),
  Σ_(k≥2) k^r p_s(k)=O_r(2^(-2s))  for each fixed r≥0.

The latter follows directly from Q_j≥Q∞ and the summable factor 2^(-k²). Since h_1(1)=1 and G_s≤K_s, the probability of any GHZ, its mean and every fixed positive moment are asymptotic to 2^(-s). In particular the exterior limit is the concentrated zero law.

For s→−∞, put t=−s>0 and j=k−t; then (1) satisfies p_(-t)(t+j)=p_t(j). In particular K_(-t)=t with probability 1−O(2^(-t)). Hence its GHZ law is within O(2^(-t)) TV of h_t, the alternating t×t nullity law. As t→∞ along a fixed parity, (2) gives the usual parity law

  h_t(g)→ 2^(−g(g−1)/2) Q∞ /
           [Q_g Π_(j=1)^∞(1−2^(-2j))]

when g has the chosen parity, and zero otherwise. Domination by a constant times 2^(−g(g−1)/2), uniformly in t, gives all fixed moment convergence. The same domination for every conditional law h_k shows any fixed moment contribution from K_(-t)≠t vanishes (sum its probability times the uniform conditional bound). Thus the deep interior limit of the crossover matches the respective even/odd parity laws of Zhang–Zhang §III, with the known means approximately 1.204 and 1.325; no new priority claimed for those strict-triangle values. At any finite signed offset s both parities occur with positive probability, since all admissible k have positive p_s(k) and h_k supports nullities of parity k.

These far-offset statements describe the limits of the fixed-offset scaling laws; they are not estimates for arbitrary simultaneous regimes of s,a,b without additional assumptions.

## 7. Prior scope

The GHZ extraction and normal form are classical stabilizer results (Bravyi–Fattal–Gottesman 2006; also Smith–Leung quant-ph/0510232 on typical entanglement bounds). Xu–Zhang arXiv:2407.03206 §III B, Fig. 2, and Appendix C report the partition-induced scaling numerically and supply typicality estimates. Zhang–Zhang arXiv:2608.03102 §III Eq. (28), Appendix A Eq. (A5) and Appendix B establish the graph identity, strong stabilizer graph approximation, and strict-triangle alternating nullity law, whose essential input formulas are credited here. He WRS-P006582-v1, *Tripartite GHZ laws from binary rank and marked matching* (10 December 2026), https://worldresearchstate.com/research/papers/WRS-P006582/v/1/, answers AFTD OP-3067 for the smaller balanced split. Its Theorem 1, Eqs. (2)–(5), proves the same fixed signed-offset graph GHZ mixture, finite rectangular weights, cancellation and projection coupling, with its stated exponential TV rate. It does not give the uniform stabilizer L² transfer, arbitrary smaller-party growth, or the full joint centered counts and moment limit. Fulman–Goldstein arXiv:1211.0504, Eqs. (1)–(2), Theorem 1.1 and §5, provide classical rectangular and alternating nullity laws, as He credits; no priority claim for these matrix distributions is made. Our contribution is the extension to the uniform stabilizer ensemble and the joint Bell/local-factor law with centered all-fixed-moment convergence for arbitrary growing smaller-party sizes, not the graph GHZ mixture itself. Own indexed source ID 2608.03102 was checked before investment; the broader public WRS title audit found P006582 and the present version explicitly corrects the priority framing. Specialist priority review remains prudent.
