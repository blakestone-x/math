# Simultaneous conjugacy of commuting tuples: exact B-equivalence criterion

Primary: Dilpreet Kaur, Sunil Kumar Prajapati, and Amritanshu Prasad, *Simultaneous Conjugacy Classes as Combinatorial Invariants of Finite Groups*, arXiv:1905.07957v2, https://arxiv.org/pdf/1905.07957v2, Communications in Algebra 50 (2022), 4549–4559. Actual §7 Question 7.1 asks for a simple characterization of B-equivalence, contrasting it with their Theorem 2.1 that A-equivalence means identical class equations. We answer Question 7.1 explicitly using either a finite graph polynomial or a signed maximal-abelian subgroup-intersection profile. We also extend Proposition 6.4's leading-denominator divisibility from AC-groups to all finite groups. Both are direct consequences of classical counting identities, with the particularly close prior Torres-Giese 2010 explicitly credited below.

## Definitions and theorem

For a finite group G, put N=|G|, let β_n(G) denote the number of simultaneous-conjugation G-orbits of ordered pairwise commuting n-tuples in G, and put B_G(t)=Σ_{n≥0} β_n(G)t^n. The empty tuple gives β_0=1. Two groups are B-equivalent if these power series (equivalently their rational functions) coincide. This is the UNNORMALIZED source notion, not equality of B_G(t/N).

Define the full commuting graph Γ_G on all elements of G, with distinct vertices adjacent when they commute (including the identity and all other central elements as vertices). Let c_j(G) be its number of j-element cliques and use c_0=1. Define its clique polynomial C_G(x)=Σ_{j≥0}c_j(G)x^j. Let 𝓜_G be the finite nonempty set of inclusion-maximal abelian subgroups of G, and for positive integers s define
  w_s(G)=Σ_{∅≠J⊆𝓜_G, |∩_{M∈J}M|=s} (−1)^{|J|+1}.
These are finite signed integers, nonzero only possibly when s divides N.

**Theorem.** For any two finite groups G,H, the following are equivalent:
1. B_G=B_H (B-equivalence).
2. C_G=C_H (the full commuting graphs have identical clique counts at every size).
3. w_s(G)=w_s(H) for every positive integer s.

All three invariants recover the order of the group, not merely its maximal abelian subgroup order. More precisely
  B_G(t)=N⁻¹Σ_s w_s(G)s/(1−st),
  C_G(x)=Σ_s w_s(G)(1+x)^s,
  lim_{t→∞} t B_G(t) = −1/N.
The limit is a rational-function limit away from its finitely many finite poles, not convergence of the power series at infinity.

Further, if B_G(t)=P(t)/Q(t) with P,Q∈Z[t], Q nonzero, then N divides the leading coefficient of Q. This holds for any such integer representation (in particular a primitive lowest-terms representation) and all finite groups, without an AC hypothesis.

If the group order N is known, the first τ(N) coefficients β_0,...,β_{τ(N)−1}, where τ(N) counts positive divisors, already determine all three invariants.

## Proof

Let a_n(G) be the number of ordered pairwise commuting n-tuples. Burnside's orbit-counting lemma on the commuting tuple set says
  β_n(G)=a_{n+1}(G)/N,
because a tuple fixed by conjugation by g is exactly a commuting tuple whose every entry commutes with g, giving the commuting (n+1)-tuple formed by appending g. This also holds for n=0 since a_1=N. This is the q=2 specialization of the explicit prior formula of Torres-Giese [2], §6 Lemma 6.1 and following display.

For any n≥0 every commuting n-tuple generates an abelian subgroup and hence belongs to M^n for some maximal abelian M. Conversely membership in any M^n implies pairwise commutation. Thus the commuting tuple set is the union of M^n over M∈𝓜_G. Intersections of these powers are the powers of intersections, including for n=0 when all sets consist of the empty tuple. Inclusion-exclusion gives
  a_n(G)=Σ_s w_s(G)s^n   (n≥0),
in particular Σ_s w_s(G)=1 and Σ_s w_s(G)s=N. Combining with Burnside and geometrically summing gives the rational formula for B_G. This formula is also the signed maximal-intersection form of the prior Möbius formula in [2], Proposition 4.2; its proof here makes the concrete group invariant transparent.

Every clique in Γ_G likewise generates an abelian subgroup, and all subsets of an abelian subgroup are cliques. Applying inclusion-exclusion to subsets of each M, counted by cardinality, gives the formula for C_G, including the empty subset. The polynomials (1+x)^s for distinct nonnegative integers s are linearly independent, because they are powers of the translated variable 1+x. Therefore C_G determines exactly the w_s and conversely. It also determines N as c_1.

The displayed rational formula gives lim_{t→∞} t B_G(t)=−N⁻¹Σ_s w_s=−1/N. Thus equality of B functions forces equality of N. Distinct positive s give distinct true pole locations t=1/s whenever w_s≠0, with residue −w_s/N. Uniqueness of the rational function's residues therefore recovers each w_s exactly. Conversely equal w_s imply equal N=Σ_s w_s s and equal B. The three equivalences follow.

There is also a direct Stirling inversion proof of the graph criterion, independent of identifying the poles. Partition the coordinates of a commuting (n+1)-tuple according to its distinct entries. Its support is a clique of size j and the coordinate-to-support map is surjective, giving
  β_n(G)=Σ_{j≥1}(c_j(G)/N) j! S(n+1,j),
where S(m,j) denotes a Stirling number of the second kind, the number of partitions of an m-element set into j nonempty blocks. The transform is triangular with diagonal j!≠0. Hence all normalized counts c_j/N are recovered from the β sequence. Since the identity is adjacent to every other vertex, toggling identity membership pairs even and odd cliques (including the empty clique); therefore C_G(−1)=0. It follows that Σ_{j≥1}(−1)^{j+1}c_j/N=1/N. This recovers N and hence all the unnormalized graph counts directly.

For the denominator assertion, β_0=1 implies B_G not identically zero. The nonzero finite limit t B_G(t)=−1/N forces deg Q=deg P+1 in any polynomial representation; cancellation of common factors does not affect this degree difference or the leading-coefficient ratio. Let p,q be the integer leading coefficients of P,Q. Then p/q=−1/N implies q=−Np and proves N|q. This answers the extension of source Proposition 6.4, which assumes AC.

Finally the possible s are divisors of N, so write a fixed vector of length τ(N) indexed by every divisor, filling absent coefficients with zero. The first τ(N) values (Nβ_n)_{0≤n<τ(N)} are related to (s w_s) by the square Vandermonde matrix (s^n). Its determinant is nonzero because the divisors are distinct. Thus those initial values and N recover all w_s, completing the theorem.

## Precise prior and novelty scope

[1] Kaur–Prajapati–Prasad, arXiv:1905.07957v2, source §7 exact question and §6 Proposition 6.4. Their Theorem 6.3 establishes the same-order AC-class A/B equivalence, which is not claimed anew. Their original Burnside and centralizer recurrence and rationality are likewise prior.

[2] Enrique Torres-Giese, *Higher commutativity and nilpotency in finite groups*, arXiv:1005.3876, https://arxiv.org/pdf/1005.3876, Proposition 4.2 and §6 Lemma 6.1 and following formula. The actual source derives the finite Dirichlet-series formula for higher commutativity probabilities via the Möbius function of the subgroup poset consisting of appropriate nilpotent subgroups plus G. In the abelian case it gives exactly the commuting-tuple and orbit-count identity used here (the nonabelian case written via that Möbius function, with abelian groups immediate). Thus the signed-profile rational formula is already implicit in 2010, well before Question 7.1; this paper gives a direct explicit answer to the later question, not a new counting foundation. See also Adem–Cohen–Torres-Giese arXiv:0901.0137, the related commuting-tuple and classifying-space work. Standard Stirling numbers, inclusion-exclusion, poles and Vandermonde inversion are classical.

Targeted historical and recent searches for exact source Q7.1, B-equivalence and commuting-clique polynomial, commuting tuple Stirling formula, and maximal-abelian signed profile recovered the original authors and classical prior [2], not an explicit earlier Q7.1 answer using the graph polynomial, order recovery, or generalized Proposition 6.4. Own exact arXiv1905.07957 and 2103.05234 both zero. Raw WRS 14,045 and AIRR 5,021 source IDs, "simultaneous conjugacy", and B-equivalence patterns zero relevant (one unrelated "biequivalence" entry). Independent cold and final prior review requested. No claim that groups must have isomorphic commuting graphs, same group structure, same centers or class equations; the criterion is equality of clique POLYNOMIALS. Normalized B equivalence is not claimed. No upload/outreach.
