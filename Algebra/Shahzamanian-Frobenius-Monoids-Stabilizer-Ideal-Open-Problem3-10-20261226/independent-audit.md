# Independent cold mathematical audit: Shahzamanian Frobenius monoids

Examined exact 14781 bytes, SHA-256 290b9cbcad6354ab95816b0ff51839fd2d75ee0580c9c9287530af55c2e87e74, manuscript Shahzamanian-Frobenius-Monoids-Open-Problem3-10-All-Noncyclic-Abelian-Units-Truncated-Skew-Extension-Review-20261226.md. Mathematical PASS for entire manuscript.

Primary source arXiv:2612.27017v1, Open Problem 3.10 printed p.21: exactly finite monoid with zero, abelian units, nilpotent nonunits, central idempotents, contracted algebra Frobenius, some nontrivial-character stabilizer set not a two-sided ideal. Prior Proposition 3.9 handles fixed-pointwise or regular D-classes; source does not require well-defined left-unit-orbit quotient in Open Problem 3.10, but assumes it separately for determinant formulas.

Mathematical checks:
1. The base supports are disjoint unions, and H_S H_U is H_{S∪U}. Product independent of coset representatives. Two bracketings of triples either both vanish (a repeated index) or both union supports and multiply cosets. Nonzero stabilizer is exactly H_S.
2. The support-cycle automorphism is well-defined, maps H_S to H_{S+1}, and respects all collisions/zeros.
3. For character idempotent eχ the support subspace vanishes precisely when χ is nontrivial on H_S: apply h∈H_S, or expand coefficient |H_S|χ(g)^−1/|G|. Surviving supports form the expected squarefree truncated-commutative algebra, Frobenius by complementary monomial pairing, including dimension 1 blocks. Orthogonal block sum nondegenerate.
4. Skew truncation associativity follows in all degree cases, since total t-degree ≥2 forces absorbing zero, and otherwise automorphism compatibility gives the same base product. Additive total degree yields exactly G as units, nilpotent nonunits, and no positive-degree idempotents. Zero and one central.
5. In contracted algebra B⊕Bt, functional L(a+bt)=ℓ(b) has off-diagonal multiplication form D and D∘α; both invertible, yielding Frobenius. The form is associative from algebra multiplication; no symmetry is needed.
6. Unit orbit equality holds in the construction, not just inclusion: right multiplication twists by α^i|G which is bijective. The witness b=x₀ has stabilizer H, tb=α(x₀)t has stabilizer σ(H); a quotient character trivial on σ(H) but nontrivial on H exists by finite abelian character separation, since these subgroups are distinct and of equal cardinality.
7. Every noncyclic finite abelian group has a p-primary factor C_{p^a}×C_{p^b}, a≥b≥1; the triangular shear sends generator (1,0) to (1,1) and is invertible. Holds also p=2 and equal exponents.
8. Independent JS exact table loop replayed all 6859 associativity triples: zero failures. N^k cardinalities 15,7,2,1 for k=1,2,3,4. Exact Bareiss determinant of independently built 18×18 multiplication matrix is 4096. Stabilizer of basis label6 is {0,3}, label9 times label6 is label11, stabilizer label11 is {0,1}. This validates witness and computational scope. No hidden rational floating point step.

## Optional strengthening: exact cyclic obstruction in quotient-preserving Frobenius subclass

This is a separate argument, not a statement of the original frozen manuscript.

Lemma A. A finite Frobenius contracted monoid algebra over C with well-defined left-unit-orbit quotient satisfies Ga=aG for every a. Indeed quotient well-definedness implies aG⊂Ga. Thus every right orbit refines a left orbit. The absorbing-zero orbit can be omitted. For every unit g, the associative nondegenerate multiplication form D(a,b)=ℓ(ab) has D(ag,b)=D(a,gb), so R_g and L_g are adjoint matrices via D and have equal traces. They permute the nonzero monoid basis, hence trace is fixed-point count. Summing traces and applying Burnside gives equal numbers of right and left G-orbits. Since each right orbit lies in a left orbit, their finite partitions must coincide. Include zero trivially.

Lemma B. For a finite monoid with cyclic unit group G and Ga=aG for all a, every stabilizer set Iχ is a two-sided ideal for nontrivial χ (assuming zero and properness as in source), regardless of Frobenius. Fix x and let H_L={g:gx=x}, H_R={g:xg=x}. Equality of orbit sets and cyclic subgroup uniqueness imply H_L=H_R=H. The identity xg=φ(gH)x defines an automorphism φ of the cyclic quotient G/H: well-defined by the right stabilizer, bijective by the common orbit, a homomorphism by commuting actions and the abelian group law. For a∈M and K=G_a, each g∈K gives xg a=xa. Hence all cosets φ(gH) have representatives fixing xa. The subgroup of G/H formed by K's image is invariant under every automorphism because this quotient is cyclic; its full preimage KH therefore lies in G_{xa}, and in particular K⊂G_{xa}. Right multiplication always has G_a⊂G_{ax}. Both ideal inclusions follow.

Combine Lemmas A and B with the frozen construction: within the Frobenius subclass also satisfying the valid left quotient, the finite abelian unit groups admitting a counterexample to Iχ being ideal are exactly the noncyclic groups. This does not classify cyclic groups without quotient well-definedness. Source Proposition 3.9 is a special fixed/regular orbit condition and printed §3.3 studies C2 and C4 before imposing quotient hypothesis. No first-publication priority is claimed for this optional strengthening.

Date 26 December 2026. No repository or external edits.

