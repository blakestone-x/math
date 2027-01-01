# Equality proof and Question 1 audit

[Paper](manuscript.pdf) · [Lean report](lean/README.md) · [Earlier divisor paper](https://github.com/blakestone-x/math/tree/f9c87be58db2f5167faa21e0cbf609f897b4d4ca/Group-Theory/Chermak-Delgado-Divisor-Bound-20261231)

## Mathematical checks

1. **End points of the cyclic chain.** The bound in Section 3 can be tight only if every centralizer order from $p^e$ through $p^a$ occurs. At the low end a proper subgroup of $A$ whose centralizer is $A$ is beaten by $A$ itself. At the high end a central maximizer equals the center. This is what permits the two centralizers to be chosen successively in one chain. Merely having a large cyclic subgroup would not suffice.
2. **First step.** The nonabelian group $H$ has center $A^p$ of index $p^2$. At two, cancellation of the square uses that $1+2^{e-2}$ is odd. The case $e=2$ is excluded before this calculation. Two crossing involutions are permitted by saturation. A central subgroup of order four would give a third omission.
3. **Second step.** For any maximizing cyclic subgroup crossing $H<B$, its product with $A$ is $B$. A maximizing overgroup of index two over $A$ must lie in $H$. The square of any generator of a good crossing cyclic group therefore lies outside $A$. In the branch where conjugation moves $A$, both sets of odd-index representatives must be used. Counting only the elements $x^iy$ with $i$ odd would give just two omissions. Including $x^iby$ gives four. They need not generate disjoint families. The bound on generators per subgroup is applied to the union.
4. **Fixed squares.** An element acting nontrivially on $A^2$ and trivially on the index-two subgroup $A^4$ has precisely $A^4$ as fixed subgroup there. Its own square, if in $A^2$, is therefore in $A^4$. In the other branch two different noncentral square values each yield a pair of cyclic groups by central translation.
5. **Order four.** A single singular vector gives two involutions. The dimension-four case needs an extra argument beyond the earlier bound. One or two singular vectors can simultaneously be avoided by a hyperplane, contradicting the three-dimensional calculation. In the quaternion case maximality gives $P=D C_P(D)$, so the first index-two overgroup has exponent at most four.
6. **Products.** The mixed-order lower bound uses both $\delta(A)\ge a+1$ and $|L(A)|\ge a+3$. Dropping the latter loses one unit in the case of a complementary factor of prime order. For $Q_8$ the exact identity is $\delta(Q_8\times B)=|L(B)|+5\delta(B)$. A factor of order $q^2$ must be cyclic for the excess to equal two.

## Renewed examination of the earlier proof

The original Question 1 code was rerun with byte-identical output. Its [audit](../Chermak-Delgado-Divisor-Bound-20261231/audit.md) records the previous 1,668 multiplication tables. That run is distinct from the GAP census below.

- **Lift collisions.** The projection to the quotient by the coprime factor removes conjugation by that factor and remains injective on the selected Sylow subgroup. The reserved lift must be chosen inside the same Sylow subgroup. When the quotient is cyclic the acting lift can be reserved there. This preserves the strict unit in the simultaneous count.
- **Internal restriction.** The restriction theorem in [Burrell, Cocke and McCulloch, Lemma 2.9](https://amj.math.stonybrook.edu/pdf-Springer-final/023-0237.pdf#page=5) applies to a subgroup containing the relevant center. The product with the center is necessary before projecting. The proof also needs the separate fixed-coordinate argument for a noncyclic factor whose prime divides the quotient.
- **The whole group as a maximizer.** One cannot count the whole group without a case split. In the full enumeration through order 127 there are 40 nonnilpotent groups where the whole group maximizes. Each satisfied the extra gap in Proposition 5.4. When there is only one unit of slack in its full-coordinate case, a noncyclic external Sylow subgroup forces its complementary kernel factor to be trivial. A distinct conjugate would then be an extra omission. The replacement kernel in that proof starts a fresh count.
- **Dependencies.** The nilpotent strictness proof uses Lemma 3.5 of the divisor paper with the fixed complementary subgroup equal to 1. It does not assume the new equality classification. The mixed-order list uses the earlier nonnilpotent equality classification. The Lean proofs of the product identity, the lattice properties, the prime-power count with few cyclic maximizers, and the order-$pq$ result give separate checks. The two papers still share the unformalized cyclic-product step.

No counterexample to the stated theorems was found. These are internal mathematical checks, with neither external refereeing nor a complete formal verification.

## Independent GAP census

The calculations used GAP 4.14.0, SmallGrp 1.5.4 and TransGrp 3.6.5. The [Small Groups Library](https://docs.gap-system.org/pkg/smallgrp/doc/chap1.html) supplies isomorphism class representatives. The two programs compute directly from these groups. No previously published deficit is loaded.

The [full calculation](check.g) enumerates conjugacy classes of subgroups and weights each class by its size. It calculates every measure from the representative and its centralizer. For orders 1–127 the 1,268 groups give 63,805 subgroup classes, 118,763 subgroups and 114,300 omissions.

The [larger check](screen.g) first uses element conjugacy classes. A class of size $s$ with representative of order $d$ yields measure $dn/s$ for its generated cyclic subgroup. Compare with the largest such measure and the whole group's measure. All classes strictly below this benchmark contribute $s/\varphi(d)$ each. Individual summands can be fractional, but the sum is integral because every generator of a given cyclic subgroup has the same measure. This gives a certified lower bound on nilpotent omissions. If it reaches $\tau(n)+2$, all inequalities under test hold, and the program also verifies that no predicted extremizer is being skipped. Otherwise the full calculation is used. Across 7,012 groups of orders 1–255 the lower bound settled 6,708 and 304 required enumeration. The two runs overlap and their sizes should not be added.

**Failed test and repair.** An early test treated all odd factors of order $q^2$ as cyclic. SmallGroup(200,39) is $Q_8\times C_5\times C_5$. Its odd factor has eight subgroups and deficit seven, so its total deficit is $8+5\cdot7=43$. The software's predicted family was too broad. Both programs now require a cyclic odd Sylow subgroup for that family. The corrected check passed at order 200. An initial missing TransGrp dependency was also supplied before the reported runs.

Each row of [full-127.txt](full-127.txt) starts with the order followed by the counts below. For [screen.txt](screen.txt), the order is followed by the number settled by the lower bound and the number fully enumerated. The remaining columns in that file describe only the fully enumerated portion.

1. Groups enumerated
2. Subgroup conjugacy classes
3. Individual subgroups
4. Omitted subgroups
5. Nilpotent groups
6. Cyclic groups
7. Quaternion exceptions at order eight
8. Products of $Q_8$ and an odd prime-order group
9. Products of $Q_8$ and a cyclic group of odd prime-square order
10. Inversion family of order $3\cdot2^a$
11. Nonnilpotent groups that maximize in themselves
12. Groups with excess one
13. Noncyclic nilpotent groups of mixed order with excess three

## Scope of the literature check

The comparison used [the original questions](https://amj.math.stonybrook.edu/pdf-Springer-final/023-0237.pdf#page=14), [the prime-dependent small-deficit classification](https://arxiv.org/abs/2307.13946) and [the classification through six omissions](https://doi.org/10.3934/era.2025256). Searches used cyclic minimization, proper divisors, cyclic maximal subgroups, noncyclic prime-power groups and equality in the deficit bound. No matching general equality theorem was located. This search does not establish priority. Earlier classifications include individual examples.
