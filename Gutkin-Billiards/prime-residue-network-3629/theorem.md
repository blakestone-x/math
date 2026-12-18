# A prime-residue matrix test for Gutkin irreducibility

December 18, 2026. This theorem concerns the remaining Gutkin irreducibility conjecture, not the previously resolved disjoint-resonance question.

Let n≥5 be odd, A=(n−1)/2, B=A+1 and let Q_n be the primitive Gutkin polynomial after removing (X−1)^3(X+1), as in the [exact factor evaluation](https://github.com/blakestone-x/math/blob/5c321d522ab15d3969a01e44ea17829f3f242e6f/Gutkin-Billiards/exact-factor-evaluation-3626/theorem.md). Write A=∏_{j=1}^r q_j^{e_j} with distinct primes q_j and positive exponents. That theorem states that any irreducible rational factor has an integer primitive representative of positive leading coefficient L>1; the L's partition the full prime-power blocks of A. In particular every factor corresponds to a nonempty block S with L=∏_{j∈S}q_j^{e_j}. It satisfies L^{2A}≡1 modulo both B and A/L.

## Rank criterion

Fix a prime ℓ. For each prime p dividing A or B with v_ℓ(p−1)>v_ℓ(2A), choose a primitive root g_p modulo p and define χ_p(u)∈F_ℓ for p-units u as the discrete logarithm to base g_p modulo ℓ. This exists since ℓ divides p−1. Form a matrix M_ℓ over F_ℓ with r columns as follows.

- For p=q_i dividing A, the entry in column j≠i is e_j χ_p(q_j). Choose the diagonal entry to make the row sum zero.
- For p dividing B, the entry in column j is e_j χ_p(q_j) for every j.

The number of irreducible rational factors of Q_n is at most dim ker M_ℓ. In particular rank r−1 suffices for irreducibility. No converse is asserted. A different primitive root rescales just its row by a nonzero field element.

**Proof.** The pointwise congruence u^{2A}≡1 modulo a row prime p implies χ_p(u)=0: p−1 divides 2A times a discrete logarithm of u, and v_ℓ(p−1)>v_ℓ(2A). For a row p=q_i and a block S not containing i, apply this to its L modulo A/L, which is a multiple of p, to obtain zero dot product with the indicator of S. The indicator of the block containing i is the all-one vector minus the sum of the other block indicators, so its dot product is zero by the zero row sum. For p dividing B apply the congruence to every L directly. This proves that all block indicators belong to the kernel. They are linearly independent, being nonempty and disjoint, which yields the claimed bound. The p|B rows also have sum zero: χ_p(A)=χ_p(−1)=0, by the same valuation test on (−1)^{2A}. Thus rank cannot exceed r−1. Changing primitive root changes the logarithm by multiplication by the inverse of an element coprime to p−1, so the rank is well defined.

## Spanning-tree parity specialization

Suppose A is odd, all e_j are odd, and all q_j are congruent to 1 modulo 4, with at most one exception to the latter condition. Put an edge ij in a simple graph G if the Legendre symbol (q_j/q_i) is −1, equivalently (q_i/q_j) is −1 by quadratic reciprocity (at least one of the two primes is 1 modulo 4). If τ(G), the number of spanning trees of G, is odd, then Q_n is irreducible. This includes any tree, any odd cycle, and complete graphs of odd order. For a single vertex use τ(G)=1.

**Proof.** Here v_2(2A)=1. At every q_i congruent to 1 modulo 4 its row belongs to M_2, and the parity of a primitive-root logarithm equals the quadratic nonresidue indicator. Since e_j is odd, these A-rows are exactly the corresponding rows of the graph Laplacian over F₂. If one prime is 3 modulo 4, only its row is absent. The Laplacian of an undirected graph has zero column sums, so the absent row is the sum of the remaining rows over F₂ and dropping it does not change the rank. By the matrix-tree theorem the determinant of any principal cofactor is τ(G) reduced modulo 2. Hence if τ(G) is odd those rows already have rank r−1, even without the additional B-rows. This proves the assertion.

Equivalently, a possible factor block S induces an even cut in G: every vertex has an even number of neighbors across S and its complement. On a tree every nonempty set of crossing edges is a forest, and such a forest has a vertex of odd degree, illustrating why those blocks cannot split. More generally the number of factors is at most the binary nullity of the Laplacian in this specialization. Even spanning-tree count says only that the Laplacian test does not by itself give full rank, not that a factor exists.

## Instances and infinite realization

For A=5·13·17 the residue graph is the path 13–5–17, proving irreducibility at n=2211. For A=5·13·37 it is a triangle, so τ=3 and n=4811 is irreducible. Every positive odd choice of the individual prime multiplicities retains each result, with n=2A+1 and those same prime factors of A.

More generally fix any labeled graph on r vertices, and construct distinct primes q_i≡1 mod 4 with that graph. Once earlier primes are chosen, prescribe q_i modulo 4 to be 1 and prescribe a nonzero square or nonsquare residue of q_i modulo each previous q_j according to the requested edge. The Chinese remainder theorem gives a coprime residue class modulo 4∏_{j<i}q_j; Dirichlet's theorem gives infinitely many possible primes there. Quadratic reciprocity gives the prescribed graph. In particular any fixed odd-spanning-tree graph is realized by infinitely many prime choices, and the irreducibility theorem applies to all its realizations and all positive odd exponents. The theorem therefore handles arbitrarily many leading prime blocks, without requiring a single large exceptional prime.

## Credit and scope

[Feng, Non-congruent numbers, odd graphs and the Birch–Swinnerton-Dyer conjecture, Acta Arith. 75 (1996), §2](https://matwbn.icm.edu.pl/ksiazki/aa/aa75/aa7513.pdf) gives the Legendre graph construction and the odd spanning-tree/even-cut equivalence in a different number-theoretic setting; both are classical ingredients, not claimed as new here. The Gutkin-specific step is that the exact factor-evaluation congruences force every possible leading block into the nullspace. [Borisov–Filaseta–Lam–Trifonov, Acta Arith. 90 (1999)](https://doi.org/10.4064/aa-90-2-121-153) state the full conjecture and their Theorem 4 gives density-one irreducibility; this is an explicit sufficient condition at every qualifying index rather than an asymptotic or full irreducibility theorem. Targeted search did not identify the same Gutkin criterion; no priority claim is made.
