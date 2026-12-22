# Exact universal-DP classification for irreducible cyclic affine groups

**Theorem (independently internally audited).** Let Γ=V⋊H, V=F_p^d, d≥1, and H a finite nontrivial cyclic group of order m coprime to p acting faithfully and irreducibly. Then all finite simple graphs of clique fundamental group Γ have eventually quasipolynomial ordinary DP-color function **if and only if** m is a prime power and H acts transitively on the projective lines (one-dimensional subspaces) of V. Otherwise some such graph has non-eventually-quasipolynomial DP-color function. This extends the exact prime-complement theorem, including scalar stabilizers and reducible proper-complement actions. For d=1 it agrees with the prior cyclic Frobenius classification.

## 1. Group structure and subgroup profiles

Let A generate the cyclic action. The irreducible F_p[A]-module is isomorphic to the additive finite field F_(p^d), with A multiplication by some element ζ of order m (faithfulness). Hence every nonidentity h∈H acts fixed-point-freely on V. In particular every element outside V is conjugate by V to the unique H-element with its projection (solve (1−h)v=u), and its order equals that projection's order. All elements in the V-coset of h form exactly one conjugacy class since H abelian.

If m has two prime factors, the quotient H itself is negative by the audited cyclic dichotomy and quotient lifting, so assume m=l^h. Write U_j for the unique complement subgroup of order l^j, 0≤j≤h. Every subgroup K of Γ is conjugate to B⋊U_j for a subspace B≤V invariant under U_j. Indeed projection to H is U_j; intersection B is invariant under projection's conjugation on V. Schur–Zassenhaus gives a complementary l-subgroup, conjugate by V to U_j (apply Schur–Zassenhaus to V⋊U_j, or the explicit fixed-point-free equation to a generator). Conversely these semidirect products are subgroups. B's conjugacy under H and j determine type (V conjugation fixes B and H-action preserves the projection). The normalized fixed fraction of a nonidentity g outside V with projected order l^w is
 u_K(g)=p^(dim B−d) if j≥w, and 0 otherwise,
because class is the full V-coset and K contains exactly |B| elements with that projection when present. For a nonzero v∈V its conjugacy class is precisely the H-orbit; its fixed fraction is the proportion of that orbit contained in B.

## 2. Transitive projective lines imply positive

Every H-orbit of nonzero vectors then intersects every projective line (send the line of its representative to the given line), and spans V. Consequently for each g∈V nonidentity, its profile minimum 0 is attained exactly on B=0, while maximum 1 exactly on B=V. (This includes d=1: if class is nonzero it spans the line.)

Invoke the audited weak simultaneous-extrema criterion [profile interval criterion](../finite-group-families-4424/profile-interval-positive.md). Starting with all subgroup types, any reachable set by repeated simultaneous filtering either:
(a) is all types with 0≤j≤J and arbitrary invariant B (J≤h); or
(b) is a subchain of the types with B=0 or B=V.
Indeed a set of type (a) has least 1 and greatest V⋊U_J. A variable order-p profile minimum restricts to B=0 chain, maximum B=V chain. An outside profile of projected order l^w, if w>J, is identically zero; otherwise minimum is exactly j<w, preserving (a) with truncated J, and maximum is exactly B=V,j≥w, a chain. (On the full set and truncations we always have j=0 available and V⋊U_J available.) Identity constant. Intersecting simultaneous minimum conditions yields either truncated sets (a) or truncated B=0 chains; simultaneous maximum conditions yield chains with B=V. On any chain, monotonicity of all profiles makes every extremal level set a subchain. Thus all reachable sets have least/greatest; the criterion proves eventual quasipolynomiality. No transitivity on higher subspaces, and no irreducibility of proper U_j, is needed.

## 3. Nontransitive projective lines imply negative

Choose a proper projective line orbit O. Allow identity, all nonzero vectors of the lines in O, and all outside elements (forbid remaining kernel elements). For each allowed subgroup K=B⋊U_j, the dimension k_B of B is bounded by some k<d, since O proper. There exists a dimension-k subspace all of whose nonzero vectors lie in O; at least j=0 available. For j=h, invariance under all H and irreducibility force B=0 (B=V forbidden); full-projection subgroup thus unique complement type. Let J<h be the largest j achievable by an allowed B of dimension k. Let F1 consist of all subgroup conjugacy types with (dim B,j)=(k,J), and F2 the unique complement H.

Construct nonnegative rational class weights, then scale to integer. Give each allowed nonzero kernel element a weight M>0, and each outside element with projection not generating full H weight 1; give each outside element projecting to a generator of H weight x≥0. For j<h, scores are
 M(p^dim B−1)+p^dim B(l^j−1).
Choose integer M>|Γ|, so lexicographically largest dimension k uniquely maximizes first, then j=J (strictly increasing in j), with maximum S=M(p^k−1)+p^k(l^J−1). Complement H has score l^(h−1)−1 + φ(l^h)x: among its l^h−1 nonidentity elements, exactly l^(h−1)−1 are nongenerators. Choose x=(S−l^(h−1)+1)/φ(l^h)>0, so exact tie. Every other allowed type strictly below. Every F1 type has same index |Γ|/(p^k l^J), F2 index p^d; no uniqueness of subspace conjugacy needed.

Take a nonzero vector a on a line of O, and b a generator of H. The H-orbit of a meets each line of O in the same strictly positive number of vectors, by transitivity on O (orbit-stabilizer). Therefore every F1 subgroup contains exactly the same fraction u(a)=(p^k−1)/((p−1)|O|) of the class, because B contains precisely (p^k−1)/(p−1) lines, all in O. F2 has u(a)=0. For b we have u(b)=0 on F1 as J<h, and u(b)=1/p^d on F2. Since the orbit span of a under generator b is V by irreducibility, <a,b>=Γ, so its joint fixed fraction zero on every proper winning stabilizer. The strengthened two-profile-face selector [two-profile-face selector](two-profile-faces.md) applies, proving negative.

## 4. Parameter form

The projective-line action is multiplication by ζ modulo F_p^×. Thus transitivity is exactly
 m/gcd(m,p−1)=(p^d−1)/(p−1),
since H∩F_p^× has order gcd(m,p−1) in the cyclic field multiplicative group. This gives an explicit finite arithmetic test in the theorem. For d=1 both sides 1. For h=1,d≥2 irreducibility prevents nontrivial scalar action, so this reduces to l=(p^d−1)/(p−1). All previous affine prime and sparse-orbit cases subsumed. The theorem only covers faithful irreducible semidirect products with cyclic p'-complement; nonsplit solvable groups, nonlinear kernels, and noncyclic complements not asserted.

Proof dependencies: previous audited finite repair/interval criterion; newly generalized two-face selector independently cold audited; the group-theoretic ingredients above are elementary standard, including Schur–Zassenhaus for conjugacy of complements. Independent internal audit of the group-theoretic extension passed; external review remains.
