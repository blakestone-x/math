# Exact unit-group classification when the quotient and Frobenius conditions both hold

Companion to Shahzamanian Open Problem 3.10; independent internal audits passed; priority provisional. 26 December 2026.

## Source and exact scope

M.H. Shahzamanian, *The Determinant of a Class of Finite Semigroups with Central Idempotents*, arXiv:2612.27017v1, 16 December 2026, [primary PDF](https://arxiv.org/pdf/2612.27017). Open Problem 3.10 (printed p.21) asks whether a finite monoid M=G⊔N with absorbing zero, abelian units G, nilpotent ideal N, all idempotents central and Frobenius contracted algebra C₀M can have a character-stabilizer set Iχ that is not an ideal. For a∈M let H_a={g∈G:ga=a} and Iχ={a:H_a is not contained in kerχ}. Proposition 3.1 identifies well-defined multiplication (Ga)(Gb)=G(ab) on the left-unit-orbit quotient with the condition Gag=Ga for all a∈M,g∈G. This is not required in Open Problem 3.10 but is imposed separately for determinant formulas. Proposition 3.9 handles a regular/fixed-orbit hypothesis. Proposition 3.19 establishes a right-to-left stabilizer implication for C4 under quotient, Frobenius, and an extra annihilator condition. Our companion treats all cyclic unit groups and characters in the quotient-preserving Frobenius subclass.

## Theorem

Let G be a finite abelian group. Among finite monoids M with absorbing zero, group of units G, nilpotent nonunit ideal N, central idempotents, Frobenius contracted algebra over C, and well-defined multiplication on the left-unit-orbit quotient M/G, there exists a monoid with Iχ not an ideal for some nontrivial character χ if and only if G is noncyclic.

Necessity is proved below; sufficiency is the separately frozen explicit truncated skew construction for every noncyclic finite abelian group (same research program, not another open-problem resolution). The theorem does not address cyclic Frobenius monoids whose left orbit quotient is not well-defined.

## 1. Frobenius trace equality and equality of orbits

Let A=C₀M, and choose a linear functional ℓ:A→C whose associative bilinear form D(a,b)=ℓ(ab) is nondegenerate; precisely the Frobenius hypothesis. For g∈G, write L_g(a)=ga and R_g(a)=ag. Associativity gives

    D(R_g a,b)=ℓ(agb)=D(a,L_g b).

If B is the invertible matrix of D in a basis, this says R_g^T B=B L_g. Consequently L_g and R_g^T are similar, so tr L_g=tr R_g. This argument does not require symmetry of D.

In the monoid basis M\{0}, L_g and R_g are permutation matrices, and their traces count the elements fixed by the respective unit multiplication. Thus the left and right actions of G on M\{0} have equal total fixed-point counts when summed over g. Burnside's lemma gives the same number of orbits for both actions (the right action can equivalently be viewed as a left action via inversion in G).

The quotient well-definedness condition implies aG⊂Ga for every a: ag∈Gag=Ga. Hence the right-orbit partition refines the left-orbit partition. Because both partitions of this finite set have the same number of parts, every left orbit is one right orbit, and

    Ga=aG for every a∈M.

The absorbing zero is fixed by both actions, so it poses no exception. This lemma in fact holds without assuming G abelian, though only the abelian case is needed below.

## 2. Cyclic units: left stabilizers increase under arbitrary multiplication

Assume now G cyclic. Fix x∈M, and put H_L={g:gx=x}, H_R={g:xg=x}. Since Gx=xG, the orbit sizes agree, so H_L and H_R have equal cardinality. Finite cyclic groups have exactly one subgroup of each possible order; thus H_L=H_R=H.

The map φ:G/H→G/H defined by

    xg = h x  iff  φ(gH)=hH

is well-defined because the left and right stabilizers are H and the orbits coincide. It is bijective by the common orbit. To see it is a homomorphism, if xg_i=h_i x, then xg₁g₂=h₁xg₂=h₁h₂x, so φ(g₁g₂H)=φ(g₁H)φ(g₂H). Thus φ is an automorphism of the finite cyclic quotient G/H. This includes x=0, where the quotient is trivial.

For arbitrary a∈M put K=H_a={g:ga=a}. If g∈K then xga=xa, so every representative h of φ(gH) satisfies hxa=xa. In other words the left stabilizer H_{xa} contains the full preimage of φ(KH/H). The subgroup KH/H of G/H is characteristic, because G/H is cyclic. Hence φ(KH/H)=KH/H and H_{xa}⊇KH⊇K. We have proved

    H_a⊂H_{xa} for all a,x∈M.

The right-sided inclusion H_a⊂H_{ax} holds for any monoid: ga=a implies g(ax)=(ga)x=ax. Consequently for any character χ, if H_a is not contained in kerχ, neither H_{xa} nor H_{ax} is contained in kerχ. Thus Iχ is closed under multiplication on both sides. For nontrivial χ it contains zero, is disjoint from the units (their left stabilizers are trivial), and is a proper two-sided ideal. For the trivial character the set is empty, as expected.

This proves necessity. More generally, the second part requires only equal left and right orbits rather than Frobenius.

## 3. Sufficiency and interpretation

The construction in the companion main theorem associates to every noncyclic finite abelian G a subgroup H moved by an automorphism σ of G. Its finite commutative base has components G/H_S over squarefree subsets of the σ-orbit of H, and its contracted algebra character blocks are multivariable dual-number algebras. A square-zero truncated skew extension by σ is Frobenius, and in that extension H_b=H but H_{tb}=σ(H), so a character trivial on σ(H) and nontrivial on H yields the required counterexample. The construction directly has Gx=xG for every x. Therefore all noncyclic groups are attained with the extra quotient hypothesis. Full construction and proof are in the companion main theorem; no unrestricted cyclic classification follows.

In particular, the two hypotheses of Proposition 3.19, Frobenius and a well-defined quotient, alone imply equality of left and right stabilizers for every cyclic unit group, and imply the ideal property for all characters. The source's separate C2 result with N³={0} does not impose quotient well-definedness and is not superseded in that unrestricted scope.

Priority remains provisional. This companion is a strengthening of the same program and must not be counted as an independent resolution.
