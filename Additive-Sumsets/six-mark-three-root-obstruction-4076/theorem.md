# Removing the maximal-basis hypothesis for disjoint six-mark pure roots

**Theorem.** For \(0\le s\le t\le1\), in the lifted six-mark body for weights \(0,0,s,t,1,1\), every admissible full-rank lattice containing three pairwise disjoint pure roots has compressed covolume strictly greater than \(1/7\). The unit ball has norm half physical \(\ell^1\) on the zero-sum and weighted-zero-sum subspace; compressed coordinates delete one row of weight zero and one of weight one. There is no contact-basis or quotient-index hypothesis. This strengthens the [prior 4065 result](https://github.com/blakestone-x/math/blob/5e1db9c898a2fce0fae7094f09546bbd4fa2e45e/Additive-Sumsets/six-mark-disjoint-root-triples-4065/theorem.md), whose index reduction needed a maximal-volume contact basis.

## Integer root kernel

Each pair has constant weight. There is a pair of weight zero and a different pair of weight one, since every weight now occurs with even multiplicity; denote the third pair's weight by \(u\in[0,1]\). Write the pair sums as \(T_0=-(1-u)a,\ T_1=-ua,\ T_2=a\). For each pair use difference-half coordinates \(z_i\), so its actual two coordinates are \(T_i/2+z_i,T_i/2-z_i\). At fixed \(a\), the three roots add arbitrary integers to the respective \(z_i\). In compressed coordinates retaining one entry on each distinguished endpoint pair and both entries of the third pair, the change of coordinates to \((z_0,z_1,z_2,a)\) has absolute determinant one: at fixed \(a\) each of the first two retained entries is \(z_i\) plus a fixed scalar, and the transformation \((z_2,a)\mapsto (a/2+z_2,a/2-z_2)\) has determinant one. Other permissible compression choices are equivalent by the two sum relations, since the coefficient determinant for the two deleted endpoints is one.

Let \(K\) be the lattice kernel at \(a=0\). The three root directions generate \(\mathbb Z^3\) there, so \(K\) contains it and has finite quotient of order \(k\). The image of \(a\) is a rank-one discrete group \(B\mathbb Z\), where \(B>0\), by rank additivity; the covolume is \(B/k\) by a basis of \(K\) and one generator with \(a=B\).

In the torus \((\mathbb R/\mathbb Z)^3\), every nonzero member of \(K/\mathbb Z^3\) must satisfy \(\sum_i\operatorname{dist}(z_i,\mathbb Z)\ge1\). Otherwise reducing the three coordinates independently to nearest integers would give a nonzero lattice vector of physical norm less than 2. Each coordinate phase is uniform on its finite cyclic projected subgroup, and the average distance to \(\mathbb Z\) on such a subgroup of order \(d\) is \(\lfloor d^2/4\rfloor/d^2\le1/4\) (sum the circular distances from zero). Summing over all members and three coordinates gives \(k-1\le 3k/4\), hence \(k\le4\).

The possibilities for the finite group, after sign flips and possible interchange of the first two pair coordinates, are as follows. The third pair is kept distinguished.
- \(k=1\): zero only.
- \(k=2\): the nonzero binary half phase has two or three nonzero coordinates; the two-coordinate pattern can include or avoid the third coordinate.
- \(k=3\): a generator must have all three coordinates nonzero thirds, with arbitrary signs which normalize to plus.
- \(k=4\), cyclic: the double of a generator must have at least two odd numerator coordinates to meet the norm bound. Three odd coordinates have total distance \(3/4<1\) in the generator, so exactly two are odd. Then the third must be a half phase, and the signs of the odd quarters can be normalized; the half can lie on the distinguished coordinate or one of the first two.
- \(k=4\), noncyclic: it consists of binary half phases. The all-nonzero phase cannot occur, because adding any two-coordinate nonzero phase would give a prohibited one-coordinate phase. The only three allowed nonzero phases are therefore the three two-coordinate ones.

Sign changes on a difference coordinate amount to swapping the entries in that pair and do not change any norms. Interchange of the first two pairs swaps \(u\) and \(1-u\), leaving the bounds uniform in \(u\). This gives exactly the eight group models tested.

## Fixed phase cover

Assume for contradiction the determinant is at most \(1/7\), i.e. \(B\le k/7\). Let \(z=(z_0,z_1,z_2)\in[0,1]^3\) be a phase modulo \(\mathbb Z^3\) of a lattice vector with \(a=B\). For its \(m\)-fold multiple, adjusted by a kernel coset \(q/k\) and independently rounded modulo \(\mathbb Z\) in each pair, its physical norm is
\[
 \sum_{i=0}^2 \max\{mB\,c_i,\,2\operatorname{dist}(mz_i+q_i/k,\mathbb Z)\},
 \qquad(c_0,c_1,c_2)=(1-u,u,1).
\]
This follows from \(|T_i/2+z_i|+|T_i/2-z_i|=\max(|T_i|,2|z_i|)\). The right side is nondecreasing in \(B\) with all other parameters fixed, so test only \(B=k/7\). Taking \(m\ge1\) guarantees a nonzero lattice vector. It suffices to use \(mk<7\).

Cover the four variables \(z_0,z_1,z_2,u\) by dyadic cubes in \([0,1]^4\), starting with centers of the \(4^4\) cubes of side \(1/4\). At a cube with center numerators over denominator \(E\) and radius \(1/E\), each doubled distance is at most the smaller of 1 and its value at the center plus \(2m/E\). The first two caps are at most \(mB\) times their center value plus \(mB/E\), and the third is unchanged. Apply the displayed sum with these upper bounds. If no candidate proves strict norm less than 2, split into the sixteen subcubes with denominator \(2E\) and center offsets \(\pm1\). All checks are integer arithmetic after multiplication by \(7kE\); the largest \(E\) allowed is 128 and every intermediate is far below \(2^{53}\). The checker uses no unverified numerical error claim.

In the group order specified in the script, the visited-cube counts by depth are \((256,3584,27648,40448)\), \((256,3072,8192)\) twice, \((256,3072)\), \((256,1152)\), \((256,2048,512)\), and \((256,2048)\) twice. No cube remains unresolved. Run `node check.cjs`. A second exact verifier `node check-alt.cjs` uses a single larger Lipschitz allowance at each cell rather than the coordinatewise caps; it also covers all eight models without unresolved cells. This proves determinant strictly above \(1/7\).

**Implication.** Together with [the sharp four-tree theorem](../six-mark-overlapping-root-forests-4074/four-tree.md) and [the three-plus-two theorem](../six-mark-overlapping-root-forests-4074/three-two-one.md), this rules out any three linearly independent pure roots in an optimal six-mark lattice, even when they are not part of a maximal contact basis. Three independent root edges necessarily form a forest, and \((4,1,1)\), \((3,2,1)\), and \((2,2,2)\) exhaust the partitions into their three connected components. This restricts root span, not the total number of root vectors (a dependent triangle is allowed), and does not determine the optimal lattice or weight shape.

Sources on context: [Shin](https://arxiv.org/abs/2609.01690) on eventual sumset and lattice methods; Swinnerton-Dyer for critical determinants. No priority or external peer-review claim; an independent internal audit classified the finite kernel anew and replayed both exact covers.