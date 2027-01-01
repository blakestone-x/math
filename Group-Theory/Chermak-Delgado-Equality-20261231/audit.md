# Equality proof and Question 1 audit

[Paper](manuscript.pdf) · [Lean report](lean/README.md) · [Earlier divisor paper](https://github.com/blakestone-x/math/tree/f9c87be58db2f5167faa21e0cbf609f897b4d4ca/Group-Theory/Chermak-Delgado-Divisor-Bound-20261231)

The [follow-up factor audit](factor-audit.md) records a counterexample to deleting the internal-maximality hypothesis and the Lean proof for prime cubes and their coprime products. It separates the formal argument from the finite generator-pair test.

## Mathematical checks

The [preceding version](https://github.com/blakestone-x/math/tree/75063e7cf38555c1c9da42b6bb659c5f440b3f1c/Group-Theory/Chermak-Delgado-Equality-20261231) proved the classification through excess two. Its closing question overlooked the nonabelian group of order 125 and exponent 25. Its deficit is six and its order has four divisors, so its excess is three. Theorem 1.1 now excludes all other groups at this level except $C_3^2$.

1. **Counting without overlap.** Choose a largest cyclic maximizer $X$ and a maximal cyclic overgroup $A$ of order $p^e$. These are different maximality conditions. Write $p^m$ for the maximum measure and $k=m-a$. The $k$ smallest subgroups in $A$ are omitted. Count all further misses in $A$ by $s$. Every subgroup outside $A$ crosses exactly one step. Equation (1) is an equality before imposing the bound of three.
2. **The first extension.** Whenever $A$ maximizes and $A^p$ is central in the extension, each omitted level in $A$ costs $p$ additional omissions. Intersection with $A$ distinguishes the levels. At a positive level there are $p-1$ cyclic groups and one noncyclic group, distinguished in the two-dimensional quotient. Level zero gives $p$ lines. At two the square cancellation needs $e\ge3$.
3. **Larger measures.** First exclude an omitted $A$ by taking a step in the centralizer of $X$. At two, centralization of a cyclic subgroup of order at least eight excludes the inversion branch. For $m-2e\ge2$, a cyclic quotient subgroup of order $p^2$ would lift to too large an abelian subgroup. A plane in the quotient then gives too many lines. At $m=2e+1$ and prime three, the norm argument needs $e\ge3$. The boundary case uses centralizers directly.
4. **Odd primes.** For $m=2e$ at three the second extension permits four omissions. It is insufficient to find three translates. The families obtained by translating generators by $W$ are equal or disjoint, and conjugation preserves the unique family missing $W$ of the specified order. This forces the power of $v$ to commute with $x$. At five the number of translates already exceeds the allowance.
5. **At two when $A$ moves.** The full half-coset count includes both $x^iy$ and $x^iby$ with $i$ odd. When $e\ge4$, two involutions leave too few generator slots even with five groups. At $e=3$ the norm argument fails. Here both $\langle y^2,xy\rangle$ and $\langle y^2,x^3y\rangle$ would be quaternion if $s_0$ is odd and the common square is nontrivial. Their intersections with $H$ exclude $x^2$, so the groups are different. If either maximized, $P/K$ would be abelian, contrary to the commutator in $bW$.
6. **At two when $A$ is preserved.** Two square values give four omitted subgroups. The third extension is essential. We use the characteristic subgroup $B'=\langle c\rangle$ of $B$. We do not assume the new element $z$ preserves $A$ or $H$. The parity count forces the $v$-coordinate of $zxz^{-1}$ to be even. At $e=4$ an automorphism of $C_8$ cannot square to a nontrivial automorphism. For $e\ge5$, $c$ belongs to $A^8$ and commutes with $z$. Translating by $c$ and by $w$ gives four distinct groups because $c$ has order four but the intersection $\langle h,w\rangle\cap H$ has exponent two.
7. **Order-four maximizers.** The quadratic form may be degenerate. Nondegeneracy is used only when $D=P$. Otherwise the measure of a noncentral order-four maximizer bounds all cyclic orders by $2^{\lfloor a/2\rfloor}$. Equality of a larger cyclic subgroup's measure with the maximum would contradict the assumed largest order. At $a=6$ the last step alone is one omission short, so the penultimate term is checked too.
8. **Products.** The original estimate $|L(A)|\ge a+3$ is sharpened by one for noncyclic $p$-groups other than $Q_8$ and $C_2^2$, using Lemma 2.2. The two small ordinary factors $C_2^2$ and $M_{27}$ are counted directly. For a quaternion factor, equality at excess four requires a cyclic odd complement with four divisors.
9. **Order $p^2q$.** The independent proof uses all Sylow subgroups for a nonnormal Sylow prime. At Sylow number three the prime is two. The proof counts one more omission distinct from those three and the identity. Lean checks this distinction, both prime assignments, and the whole-group maximizer case.

## The extra unit at mixed orders

- **Cyclic Sylow subgroups.** The proof in [ZBound](lean/ZBound.lean) independently verifies the classical singleton result and the existence of subgroups of every divisor order. [ZGap](lean/ZGap.lean) counts the extra subgroups of one order and, if different, their normalizers of another order. A cyclic Sylow 2-subgroup at index three can have proper subgroups in common with its conjugates, so the converse uses their intersections. [ZClass](lean/ZClass.lean) states the order criterion in both directions.
- **Smaller noncyclic coordinate.** In the first extension of a nonabelian coordinate, any two cyclic maximal subgroups would put a central subgroup of index $p$ in that coordinate. This yields an extra noncyclic subgroup distinct from the prescribed chain. For an abelian coordinate one instead uses lines missing the minimal maximizer. A nontrivial action on a four-group can have surplus only one, so that coordinate is treated separately.
- **Full coordinates.** With nonnormal $P$ one counts additional conjugates only if $P$ centralizes its complementary factor. Otherwise its orbit was already used and the improvement comes from the size of that orbit. A quaternion Sylow subgroup acting as the entire kernel cannot maximize if acted on nontrivially by an odd-order complement, since its centralizer would have index at least twelve.
- **Changing the kernel.** When a normal $P$ replaces $T$, $T$ need not lie inside $P$. The count adds every subgroup of $P$ and every cyclic subgroup outside $P$, then subtracts a bound on all nilpotent maximizers, wherever located. Subtracting only those inside $P$ would leave a gap.
- **Boundary values.** In the full run through 127 there were 502 nonnilpotent groups with a noncyclic Sylow subgroup, including 40 nonnilpotent groups maximizing in themselves. The strengthened nilpotent counts held throughout. Neither finite count is a premise of the proof.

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

The [larger check](screen.g) first uses element conjugacy classes. A class of size $s$ with representative of order $d$ yields measure $dn/s$ for its generated cyclic subgroup. Compare with the largest such measure and the whole group's measure. All classes strictly below this benchmark contribute $s/\varphi(d)$ each. Individual summands can be fractional, but the sum is integral because every generator of a given cyclic subgroup has the same measure. This gives a certified lower bound on nilpotent omissions. If it reaches $\tau(n)+4$, all inequalities under test hold, and the program also verifies that no predicted extremizer is being skipped. Every group with cyclic Sylow subgroups is fully enumerated regardless of the lower bound to test the singleton assertion. Across 7,012 groups of orders 1–255 the lower bound settled 6,396 and 616 were fully enumerated. The initial release used the weaker threshold $\tau(n)+2$ and enumerated 304 groups. The revised tests check all families through excess three and the mixed nilpotent excess-four families explicitly. They recognize the modular group of order sixteen by noncommutativity, exponent eight and center of order four. Indeed an order-eight subgroup then has index two and the outside action has exactly four fixed points in it, forcing fifth powers. Square cancellation gives a complement. Of the groups with excess one, exactly one occurs, at order 27. The two runs overlap and their sizes should not be added.

**Failed test and repair.** An early test treated all odd factors of order $q^2$ as cyclic. SmallGroup(200,39) is $Q_8\times C_5\times C_5$. Its odd factor has eight subgroups and deficit seven, so its total deficit is $8+5\cdot7=43$. The software's predicted family was too broad. Both programs now require a cyclic odd Sylow subgroup for that family. The corrected check passed at order 200. An initial missing TransGrp dependency was also supplied before the reported runs.

The first run of the new Sylow test stopped at order one because the factor list contained 1. The scripts now explicitly filter the factor list by primality. Full runs were split by order for execution, concatenated in order and checked against the earlier columns.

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
14. Prime-power groups at excess two
15. Nonnilpotent groups with a noncyclic Sylow subgroup
16. Groups at excess three

## Scope of the literature check

The comparison used [the original questions](https://amj.math.stonybrook.edu/pdf-Springer-final/023-0237.pdf#page=14), [the prime-dependent small-deficit classification](https://arxiv.org/abs/2307.13946) and [the classification through six omissions](https://doi.org/10.3934/era.2025256). Searches used cyclic minimization, proper divisors, cyclic maximal subgroups, noncyclic prime-power groups and equality in the deficit bound. No matching general equality theorem was located. [Burrell, Cocke and McCulloch, Theorem 5.8](https://amj.math.stonybrook.edu/pdf-Springer-final/023-0237.pdf) identifies $M_{27}$ at deficit four. The new comparison is with the order-dependent value $\tau(n)$, which can be arbitrarily large. This search does not establish priority. Earlier classifications include individual examples. [Tărnăuceanu](https://doi.org/10.1007/s00025-017-0735-z) obtained the singleton Chermak–Delgado lattice of groups with cyclic Sylow subgroups in 2017.
