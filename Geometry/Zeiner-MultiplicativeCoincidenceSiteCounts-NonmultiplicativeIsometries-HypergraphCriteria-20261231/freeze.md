# Multiplicative coincidence-site counts without multiplicative isometry counts

## Source and precise answer

Peter Zeiner, *Multiplicativity in the theory of coincidence site lattices*, J. Phys.: Conf. Ser. 226 (2010), 012025, DOI10.1088/1742-6596/226/1/012025, arXiv:1212.4528v1, https://arxiv.org/pdf/1212.4528, §4 final question after Theorem 9 (printed p.6): does multiplicativity of the number f(m) of ordinary coincidence site lattices imply that of the normalized number f_iso(m) of coincidence isometries? Theorem 9 proves the forward implication f_iso multiplicative ⇒ f multiplicative and explicitly leaves the converse open. We give a negative answer by a four-dimensional Euclidean lattice, extend it to arbitrary many primes and unbounded multiplicativity defects, and characterize the two multiplicativity properties throughout a class of congruence-conditioned diagonal lattices. Classical definitions, the forward implication, and rational characterization of coincidence isometries are credited. There is no restriction to integral Gram matrices or crystallographic root lattices in the source question; our positive diagonal Gram coefficients are algebraic real, generally irrational.

For a full Euclidean lattice Γ in R^d and R∈O(d), R is a coincidence isometry iff Γ∩RΓ has finite index in Γ. Then Σ(R)=[Γ:Γ∩RΓ], f(m) counts distinct intersections of index m, and |P|f_iso(m) counts isometries of index m, where P={R:RΓ=Γ} is the full point group, exactly as in Zeiner p.1. The multiplicativity condition is f(mn)=f(m)f(n) for coprime positive m,n. We count this finite-Γ group exactly; in particular no unenumerated rotations occur.

## 1. Rationally independent diagonal lengths

Choose positive Q-linearly independent real numbers λ_1,...,λ_d. These can be algebraic, e.g. λ_j=√q_j for distinct primes q_j (and independence follows from independent sign automorphisms of the multiquadratic field), or powers 1,α,...,α^(d−1) with positive α=2^(1/d), whose minimal polynomial X^d−2 is Eisenstein; we use this latter explicit choice. Put D=diag(√λ_j). Given any finite-index subgroup L⊂Z^d, embed its Euclidean lattice Γ=DL⊂R^d.

Lemma. OC(Γ) consists exactly of the diagonal sign matrices in the coordinates of L, equivalently in the Euclidean coordinates of Γ because they commute with D.

Proof. A linear isometry R with finite-index Γ∩RΓ has rational coordinate matrix B=D^−1 R D, since L and BL are commensurate, and both have rational span Q^d (a finite-index intersection has the same Q-span as each full lattice, and equal covolume ensures finite index on both sides; full rank also suffices). Thus B∈GL_d(Q). Conversely if B rational and invertible, BL and L are commensurate by clearing denominators in B and B^−1. The isometry equation becomes B^T diag(λ_j)B=diag(λ_j). Its j-th diagonal entry is

    Σ_i λ_i B_ij² = λ_j.

Independence over Q and B_ij rational give B_ij²=δ_ij. Hence B is diagonal signs. Every such matrix is clearly rational, orthogonal for this Gram matrix, and gives a coincidence isometry. QED.

This proves the rational characterization directly in the setting needed (general form also known, e.g. Zeiner's related literature and Grimmer's criterion).

## 2. Congruence hypergraph lattice and exact counting formula

Let I={1,...,t} index distinct odd primes p_i. Choose subsets E_i⊂{1,...,d}, each of cardinality at least 2. Let L be the full sublattice of Z^d determined by

    x_u≡x_v (mod p_i) for every u,v∈E_i and every i.

The lattice contains P_0 Z^d, where P_0=∏_i p_i. The previous lemma applies to Γ=DL. We call i active for a sign assignment ε∈{±1}^d when the signs are not constant on E_i.

For each prime p_i, within the vector space (Z/p_i)^d, the congruence condition is the line spanned by the all-ones vector on E_i, with other coordinates free. The ε-image condition is the line spanned by (ε_u)_(u∈E_i), with other coordinates still free. When inactive, the two lines coincide. When active, since p_i is odd, they are distinct: proportionality to the all-ones vector would require all ±1 coordinates equal. Their intersection is exactly zero on E_i. Hence the intersection L∩εL is obtained by keeping the old congruence condition at inactive primes and replacing the line on E_i by the zero vector at active primes.

All these lattices contain P_0 Z^d. In the quotient Z^d/P_0 Z^d, the Chinese remainder theorem identifies the independent prime-coordinate vector spaces. Replacing a line by zero reduces order by a factor p_i (the free coordinates are unchanged), so

    Σ(ε) = ∏_(i active) p_i.                                     (1)

Moreover the lattice intersection depends only on the active subset S, not the signs within S. Distinct subsets have different indices by unique factorization. Thus f(m)=0 unless m is a squarefree divisor m_S=∏_(i∈S)p_i of P_0, and

    f(m_S) = 1 if S is realizable as an active subset, and 0 otherwise.  (2)

For exact algebraic criteria write sign ε_j=(-1)^a_j with a∈F₂^d and standard basis e_j. Define W_i⊂F₂^d by

    W_i=span{e_u+e_v : u,v∈E_i},   W=Σ_i W_i.

The assignment is inactive on E_i iff the functional induced by a vanishes on W_i. Its point group membership is exactly annihilation of W, i.e. the diagonal signs with a∈W^⊥, because Σ=1 exactly when all local lines are preserved, equivalent by CRT to εL=L. Thus OC/P is identified with W^*, and |P|=2^(d−dim W). Every functional on W extends to the ambient F₂^d, so

    f_iso(m_S) = #{φ∈W^* : φ|W_i ≠0 iff i∈S}.                 (3)

Inclusion–exclusion yields the finite rank formula

    f_iso(m_S)=Σ_(T⊆S)(−1)^|T| 2^(dim W−dim Σ_(i∈(I\S)∪T) W_i).   (4)

Indeed inactive requires annihilating the corresponding subspace sum, and excluding zero restriction on each active W_i uses inclusion–exclusion. All other positive m have f_iso(m)=0. This is an exact characterization of f and f_iso for all m in this class.

## 3. Complete multiplicativity criteria in this class

Theorem. For the lattice in Section 2,
 (i) f(m) is multiplicative iff each W_i is not contained in Σ_(j≠i) W_j.
 (ii) f_iso(m) is multiplicative iff the subspace sum W=Σ_i W_i is direct.

Proof of (i). Each W_i is nonzero (E_i has ≥2 distinct vertices), so some linear functional on W is nonzero on W_i, and there exists a realizable active subset containing i. If f is multiplicative, (2) applied to this subset forces f(p_i)=1 since the factors f(p_j) are 0 or 1. Such a singleton active subset is realizable precisely when there exists a functional vanishing on every W_j, j≠i, but nonzero on W_i, equivalently W_i not contained in their sum. Conversely if every singleton is realizable, pick a corresponding φ_i. For a required subset S choose φ=Σ_(i∈S)φ_i; restriction to W_j is φ_j|W_j if j∈S and zero otherwise. Thus every subset is realized. By (2), f is the indicator of all squarefree divisors of P_0, which is multiplicative on positive integers (including the zeros). QED.

Equivalently, in (i) deleting any hyperedge E_i must make its vertices lie in at least two distinct connectivity components of the remaining hypergraph (isolated vertices count as components). Indeed the sum of all W_j for j≠i is the direct sum of the even-coordinate-sum subspaces on those connected components: path sums express e_u+e_v for any connected pair; distinct component pairs are impossible because every generating pair has even parity within each component. Thus W_i is contained in that sum exactly when E_i lies entirely in one component.

Proof of (ii). If the sum is direct, its dual is the product of the W_i^*, with independent restrictions. Formula (3) becomes f_iso(m_S)=∏_(i∈S)(2^(dim W_i)−1), which is multiplicative including zeros.

For the converse let U_i=Σ_(j≠i)W_j and a_i=dim W_i−dim(W_i∩U_i). Singleton support functionals vanish on U_i and not on W_i. Since W=W_i+U_i, the quotient has dimension a_i and there are f_iso(p_i)=2^(a_i)−1 such functionals. If f_iso is multiplicative, summing all values over the squarefree divisors of P_0 gives

    2^(dim W)=Σ_(S⊆I) f_iso(m_S)=∏_i (1+f_iso(p_i))=2^(Σ_i a_i).

There is a natural surjective linear map W→⊕_i W_i/(W_i∩U_i): for a decomposition w=Σ_i w_i send w to the tuple of cosets of w_i. It is well defined, because the difference between any two decompositions satisfies δw_i∈W_i∩U_i, and is surjective by choosing representatives and summing. If a nonzero w∈W_i∩U_i exists, taking its decomposition supported on i shows it lies in the kernel. The equality of dimensions therefore implies every W_i∩U_i=0, which is exactly directness of the sum. QED.

The difference between private directions (each W_i has a vector outside the sum of all others) and direct-sum independence is the mechanism behind the counterexample. This theorem characterizes both properties throughout the stated class, not all Euclidean lattices.

## 4. Arbitrarily large and high-order failures; a four-dimensional example

Let r≥2 and t≥2. Take d=r+t coordinates, r shared coordinates and one exclusive coordinate for each i. Set E_i={1,...,r,r+i}. For each i distinct odd prime p_i require equality of the r shared coordinates and exclusive coordinate i modulo p_i. Each edge has its own private coordinate, hence the criterion in (i) holds. The W_i share the nonzero even subspace on the r shared coordinates, so the sum is not direct and (ii) fails. More precisely the full hypergraph is connected, W is the even-parity hyperplane in F₂^(r+t), and |P|=2 generated by the global sign flip.

Normalize sign of shared coordinate 1 to +; every coset has a unique such representative. If all r shared signs are equal (hence + under normalization), active subset S is realized uniquely by exclusive signs − precisely at i∈S. Otherwise the shared signs themselves are nonconstant, and every prime is active no matter the exclusive signs. There are 2^(r−1)−1 such shared patterns, each with 2^t exclusive patterns. Therefore for every S⊆I,

    f(m_S)=1;
    f_iso(m_S)=1                if S≠I,
    f_iso(P_0)=1+(2^(r−1)−1)2^t.

All other positive m have both counts zero. In particular f is multiplicative, while for any nonempty proper subset S,

    f_iso(P_0) > f_iso(m_S) f_iso(m_(I\S)) = 1.

For t arbitrarily large, no violation occurs on any product with prime support a proper subset of I; all lower-prime support values and multiplicativity tests are exact. For fixed t=2, increasing r makes the defective ratio arbitrarily large. More generally it grows in both r,t.

Concrete d=4 example: r=t=2, p_1=3, p_2=5. Put

    L={x∈Z⁴ : x_1≡x_2≡x_3 (mod3), x_1≡x_2≡x_4 (mod5)}.

Take λ=(1,√2,√3,√6) (or the general λ=(1,2^(1/4),2^(1/2),2^(3/4))) and Γ=diag(√λ)L. The coincidence-isometry group is the full 16 coordinate signs, the point group exactly {I,−I}, and the counts are

    m           1   3   5   15
    f(m)        1   1   1    1
    f_iso(m)    1   1   1    5.

Zero at every other m. This directly answers Zeiner's final question negatively. The theorem does not assert dimension four is minimal among arbitrary Euclidean lattices.

Orientation-preserving variant: if a point-group reflection is available then for every CSL (and every index), right multiplication by an orientation-reversing point-group element converts its defining isometry to the opposite orientation without changing RΓ. Hence f counted by rotations agrees with f, and normalized f_rot agrees with f_iso (point group and coincidence-isometry counts each split exactly in half at every index). For any of our examples, append one new unconstrained coordinate to L and choose the enlarged diagonal lengths Q-linearly independent. Its independent sign flip is a point-group reflection. All CSLs and normalized isometry counts are unchanged: the extra coordinate is unconstrained and preserved by both of its signs. Thus in particular a dimension-five example disproves the corresponding converse for orientation-preserving rotations too. When d=r+t is odd, already −I is orientation reversing and no extra coordinate is necessary.

## Priority and limits

Source Zeiner §4 Theorem7 and8 characterize multiplicativity separately via prime-power decompositions; Theorem9 proves f_iso⇒f and states converse question. Our proof verifies all counts directly instead of using a finite diagnostic as existence proof. The general rational coincidence group characterization is standard. We do not claim that the converse fails for integral or rational Gram lattices or particular root-lattice classes; the source asks for unrestricted Euclidean lattices, and our explicit positive algebraic lengths meet that definition.

Own indexed exact ID 1212.4528 zero; raw WRS 14,045 and AIRR 5,021 all-version source/title/author terms including Zeiner and coincidence site lattices recorded zero. Direct current/historical exact source and author searches for converse theorem9, sign-change/lattice counterexamples, and alternate AI repositories (GitHub/Zenodo/Orchard) found the source open question and adjacent examples of f itself nonmultiplicative, not the present distinction. Zeiner's known cube/root-lattice results and the separate f/similar-sublattice example do not give f multiplicative with f_iso nonmultiplicative. Independent cold and updated scoped priority audit requested.
