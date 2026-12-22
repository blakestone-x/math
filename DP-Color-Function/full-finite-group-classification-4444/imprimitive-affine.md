# Imprimitive irreducible coprime affine groups are all negative

**Theorem (independently internally audited).** Let V=F_p^d and H≤GL(V) a finite p'-group acting irreducibly. Suppose its linear action is imprimitive: V=V_1⊕...⊕V_s, s≥2, with H permuting the nonzero summands transitively. Then Γ=V⋊H has a finite graph of clique fundamental group Γ whose ordinary DP-color function is not eventually quasipolynomial.

Proof. Allow identity, all kernel vectors in the union of the individual blocks V_i, and all outside elements of Γ. This is conjugacy-invariant. An allowed subgroup K has B=K∩V a subspace contained in some single block if nonzero: vectors from two distinct blocks would have a sum outside the union. Its projection J≤H preserves B, so if B≠0 then J preserves that unique block.

Choose b∈H with no fixed block. Such an element exists because Burnside's counting lemma for the transitive action gives average fixed block count 1, identity contributes s>1, and otherwise all elements fixing at least one would contradict the average. Every conjugate of b projects to an H-conjugate of b, also a derangement. Thus every allowed K with B≠0 misses entire Γ-class C_b.

Let k=dim V_i, identical across blocks, and j=|H_i| where H_i the block stabilizer. Give each allowed nonzero kernel vector weight M>|Γ| and each outside element except C_b weight 1. Among B≠0 allowable types score is M(p^dim B−1)+p^dim B(|J|−1), uniquely maximized in parameters dim B=k, |J|=j, since both individually bounded and realized by V_i⋊H_i. Let F1 all winning-parameter types (orbits of size |Γ|/(p^k j)) and S that maximum.

Every B=0 subgroup is a p'-subgroup and conjugate inside H by Schur–Zassenhaus in V⋊J. Thus full H unique maximal pure complement type. Let c=|H∩C_b|>0 and give C_b weight (S−(|H|−1−c))/c>0, scaling all weights to integer. Full H ties S exactly and no proper pure subgroup does (every outside element now positively weighted). F2={H} with constant orbit size p^d.

Choose a nonzero vector in some V_i. Its Γ-conjugacy class is H-orbit and intersects each block in equal positive number of vectors by transitive block action; hence u(a) constant positive on F1 and zero on F2. u(b) zero on F1 and positive on F2. No winning stabilizer can contain a conjugate of <a,b> because a forces nonzero kernel, then projection must preserve a block but b deranges. Joint fixed profiles zero. The strengthened two-face [two-face selector](../all-nonsolvable-groups-4434/two-profile-faces.md) applies and proves negative. QED.

This gives a large family independent of detailed H structure, including imprimitive coprime irreducible representations of nonabelian solvable groups. It does not cover primitive linear representations or p-divisible complements. The imprimitive block condition and derangement argument are ordinary finite linear and permutation group theory; independent internal cold audit passed; external priority remains provisional.
