# General p-kernel cyclic-orbit obstruction and complete abelian-kernel classification

**Theorem (independently internally audited).** Let Γ=P⋊H be a Frobenius group, P a nontrivial finite p-group, H cyclic of prime-power order m=l^h coprime p, acting fixed-point-freely. Suppose H acts irreducibly on the Frattini quotient P/Φ(P). If there exists x∈P\Φ(P) such that the union of Γ-conjugates of its cyclic subgroup C=<x> is a proper subset of P, then Γ is negative for universal eventual quasipolynomiality of ordinary DP-color functions.

Proof. Let |x|=p^e, and F=Φ(P). Allow identity, all kernel elements in the union O of conjugates of C, and all outside elements of Γ. This is conjugacy-invariant, with some forbidden elements in P. Every subgroup K≤Γ has B=K∩P and projection U≤H of order j; K is conjugate to B'⋊U by Schur–Zassenhaus (apply complement conjugacy inside P⋊U). In particular |K|=|B|j. If j=m and B is not contained in F, then the nonzero H-invariant image of a conjugate B' in P/F must be all of P/F. The Frattini generation property gives B'=P, contrary to forbidden kernel elements. Hence every allowed full-projection subgroup has B⊂F.

Fix b a generator of H. Its Γ-conjugacy class is the entire coset Pb, since conjugation by P has trivial centralizer by fixed-point-freeness and quotient H is abelian. Thus a full-projection K meets C_b in exactly |B| elements, and a proper-projection K misses C_b.

For an allowed K, define n=|B\F|, z=|B∩F|, j=|U|. Give each allowed kernel element outside F weight M, each nonidentity allowed element of F weight W, each outside-P element except C_b weight 1. If j<m its score is exactly M n+W(z−1)+(n+z)(j−1). Choose W>|Γ| and integer M>W|Γ|+|Γ|. This lexicographically maximizes first n, then z, then j among proper-projection allowed subgroups: the maximum has n>0 since C itself is allowed and proper projection. Let its parameters be (n*,z*,j*) and score S. Define F1 all types with these parameters and j<m. Their sizes |K|=(n*+z*)j* constant.

If j=m, n=0, and score before assigning C_b weight is W(z−1)+z(m−2) (since one full coset removed). Select maximum z among full-projection allowed types, z0≥1, and give C_b positive rational weight
 x_b=[S−W(z0−1)−z0(m−2)]/z0>0
by choice of M. Scale all weights by common denominator. The full-projection score is strictly increasing in z (W+m−2+x_b>0), so its only winners F2 are types with j=m,z=z0, tying S. F1∪F2 exactly all winners. F2 orbit size constant |Γ|/(z0m).

Now a=x. Every allowed B element outside F must be a conjugate of a generator of C: nongenerator powers lie in F because P/F elementary abelian; F characteristic in P and P normal. Each such element generates a cyclic order-p^e subgroup conjugate to C, and each such cyclic subgroup contains exactly φ(p^e) generators, all outside F; distinct cyclic subgroups have disjoint generator sets. Thus number of cyclic subgroups generated outside F in B is n/φ(p^e). Each contains exactly the same positive number c_a of elements in the Γ-conjugacy class of a, and these elements are generators. Hence u_K(a)=n c_a/[φ(p^e)|a^Γ|], constant positive on F1 and zero on F2. The profile of b is zero on F1, z0/|P|>0 on F2. Finally no winning stabilizer can contain a conjugate of <a,b>, because that would require both B not contained in F and projection full, already ruled out. So the joint fixed fraction is zero on both faces. Apply the strengthened two-face selector 1116. This proves the theorem.

If e=1 (some order-p element outside F) and F nontrivial, the union of conjugates of C misses all nonidentity elements of F, so the hypothesis always holds. This includes every non-elementary exponent-p P with such irreducible complement action, not merely class two.

## Complete abelian-kernel corollary

Every finite Frobenius group with nontrivial abelian kernel P is universal-positive exactly in the following cases:
(1) P cyclic prime-power, H cyclic prime-power acting faithfully modulo p;
(2) P elementary abelian of prime-power order, H cyclic prime-power acting irreducibly and transitively on projective lines.
Overlap of cyclic order-p cases harmless.

Indeed any mixed-prime abelian kernel has incomparable characteristic Sylows, negative. Any complement not cyclic prime-power is negative by 1119 complement restriction (its proof only needs a fixed-point-free linear representation). For general abelian kernel, reduce to P a p-group, and use action on P/pP: fixed-point-free descends there. For completeness, if h∈H nontrivial and a coset v pP fixed, the additive sum of all h^i v is fixed in P and equals |h|v mod pP; since |h| invertible mod p, the coset must vanish. Faithfulness follows. Thus it is a fixed-point-free linear representation of H, and quotient Γ→H transports negative complement result. If H cyclic prime-power but action on P/pP reducible, Maschke gives complementary nonzero H-invariant subspaces and their inverse images are incomparable normal subgroups, hence negative.

If irreducible, P homocyclic: write largest invariant factor exponent p^e; the subgroup of elements of order dividing p^(e−1) has image in P/pP precisely the span of invariant factors of smaller exponent. Irreducibility forbids a nonzero proper such span, so all factors have exponent p^e. Thus P=(C_(p^e))^d. For d=1 use previous cyclic Frobenius exact classification; for e=1 use [elementary exact theorem](elementary-kernel-Frobenius.md). In remaining d,e≥2, every x outside pP has order p^e. The number of cyclic subgroups generated outside pP is
 (p^(ed)−p^((e−1)d))/φ(p^e)=p^((e−1)(d−1))(p^d−1)/(p−1),
which is divisible by p. Since P abelian, Γ conjugation on these subgroups is through H, of order prime to p; cannot be transitive on a set of size divisible by p. A single conjugacy union of C misses generators of some other cyclic subgroup, hence is proper. The theorem gives negative.

For nonabelian P, this criterion still leaves cases where every primitive cyclic subgroup's conjugacy union equals P. This is not vacuous: Suzuki-type 2-kernels can have all noncentral cyclic order4 subgroups conjugate in the Frobenius group, with their squares covering the center. No positive or negative claim for those saturated cases. Independent internal cold audit passed. The saturated nonabelian cases are classified in [full Frobenius theorem](all-Frobenius.md).
