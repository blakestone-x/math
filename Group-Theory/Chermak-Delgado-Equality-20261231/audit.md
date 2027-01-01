# Equality proof and Question 1 audit

[Paper](manuscript.pdf) · [Lean report](lean/README.md) · [Earlier divisor paper](https://github.com/blakestone-x/math/tree/f9c87be58db2f5167faa21e0cbf609f897b4d4ca/Group-Theory/Chermak-Delgado-Divisor-Bound-20261231)

The [follow-up factor audit](factor-audit.md) records a counterexample to deleting the internal-maximality hypothesis and the Lean proof for prime cubes and their coprime products. It separates the formal argument from the finite generator-pair test.

## Mathematical checks

1. **One spare omission.** The [first version](https://github.com/blakestone-x/math/tree/80416cab182471d09b83d5ed48039a500888d7d6/Group-Theory/Chermak-Delgado-Equality-20261231) only needed to exclude ties at prime powers. Assuming $\delta(P)\le a+1$ instead of $\delta(P)\le a$ allows a larger maximum measure. If the maximum is $p^m$, a cyclic subgroup of order $p^e$ contributes at least $m-a$ omissions when it contains a maximizer. The chain above it adds $2(a-e)$. Thus $m-2e$ is zero or one. The argument uses maximality by order for $X$ and by inclusion for $A$.
2. **The larger measure.** If $m=2e+1$, $H=C_P(A)$ is abelian with $[H:A]=p$. The order-$p$ complement exists because a generator of the quotient with $p$th power generating $A$ would generate a larger cyclic group. The two allowed omissions force $p=2$. Conjugation from the next centralizer fixes precisely $A^2$ in $H$. The map $h\mapsto h^{-1}\alpha(h)$ is a homomorphism here because $H$ is abelian. Its elementary abelian image of order four must lie in a cyclic fixed subgroup, which is impossible.
3. **The first step at the smaller measure.** Before using $Z(H)=A^p$ one needs $H$ to maximize. Otherwise $H$ and every crossing cyclic subgroup are omitted. The count of at least three such cyclic crossings uses Lemma 2.2 at two. Once $H$ maximizes, cancellation of the square at two uses $e\ge3$. If the step has three omissions, a center of order at least $p^2$ loses two further subgroups in addition to the $p$ lines. If it has two, intersecting $A$ with $U\langle b\rangle$ gives every $1<U\le A$.
4. **The second step at three.** A maximizing cyclic crossing $H<B$ has product $B$ with $A$, so the generator's cube lies outside $A$. The cube calculation takes place modulo $W$, where $H/W$ is abelian. In the exponent of $b$ the extra coefficient is $j(2+u)$, zero modulo three. The coefficient $1+u+u^2$ has valuation exactly one. Killing the $x$-coordinate leaves a noncentral line of cubes. Central translation gives three distinct cyclic omissions against an allowance of two.
5. **The second step at two.** In the branch moving $A$, counting only $x^iy$ with $i$ odd would give just two omissions. Including $x^iby$ gives four. The bound on generators is applied to the union, so the two sets need not generate disjoint families. A crossing element whose square belongs to $A^2$ must have square in $A^4$, its fixed subgroup there. In the branch preserving $A$, two different noncentral square values each yield a pair of cyclic groups by central translation.
6. **Order four.** The stronger target needs three nonzero singular vectors in dimension four and four in dimension five. At the putative lower count the vectors are independent, and a hyperplane avoiding them gives the contradiction. In dimension three the first overgroup has exponent at most eight. For $D=Q_8$, a centralizing element in the first extension rules out that extension being $P$. At $D=C_4$ the last index-two case uses noncentrality before applying the order bound.
7. **Products.** The original estimate $|L(A)|\ge a+3$ is sharpened by one for noncyclic $p$-groups other than $Q_8$ and $C_2^2$, using Lemma 2.2. The two small ordinary factors $C_2^2$ and $M_{27}$ are counted directly. For a quaternion factor, equality at excess four requires a cyclic odd complement with four divisors.
8. **Order $p^2q$.** The independent proof uses all Sylow subgroups for a nonnormal Sylow prime. At Sylow number three the prime is two. The proof counts one more omission distinct from those three and the identity. Lean checks this distinction, both prime assignments, and the whole-group maximizer case.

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

The [larger check](screen.g) first uses element conjugacy classes. A class of size $s$ with representative of order $d$ yields measure $dn/s$ for its generated cyclic subgroup. Compare with the largest such measure and the whole group's measure. All classes strictly below this benchmark contribute $s/\varphi(d)$ each. Individual summands can be fractional, but the sum is integral because every generator of a given cyclic subgroup has the same measure. This gives a certified lower bound on nilpotent omissions. If it reaches $\tau(n)+4$, all inequalities under test hold, and the program also verifies that no predicted extremizer is being skipped. Otherwise the full calculation is used. Across 7,012 groups of orders 1–255 the lower bound settled 6,657 and 355 required enumeration. The initial release used the weaker threshold $\tau(n)+2$ and enumerated 304 groups. The revised tests check the excess-one and mixed nilpotent excess-four families explicitly. Of the groups with excess one, exactly one occurs, at order 27. The two runs overlap and their sizes should not be added.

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

The comparison used [the original questions](https://amj.math.stonybrook.edu/pdf-Springer-final/023-0237.pdf#page=14), [the prime-dependent small-deficit classification](https://arxiv.org/abs/2307.13946) and [the classification through six omissions](https://doi.org/10.3934/era.2025256). Searches used cyclic minimization, proper divisors, cyclic maximal subgroups, noncyclic prime-power groups and equality in the deficit bound. No matching general equality theorem was located. [Burrell, Cocke and McCulloch, Theorem 5.8](https://amj.math.stonybrook.edu/pdf-Springer-final/023-0237.pdf) identifies $M_{27}$ at deficit four. The new comparison is with the order-dependent value $\tau(n)$, which can be arbitrarily large. This search does not establish priority. Earlier classifications include individual examples.
