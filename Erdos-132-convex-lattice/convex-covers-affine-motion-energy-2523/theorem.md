# Convex covers at the fifth power up to a logarithm

Let $P$ have $n$ distinct sites in the plane and $D$ distinct positive distances. Let $H$ be the maximum number of sites on a positive-radius circle, and $\mathcal R$ the number of positive distances each occurring on at most $n$ unordered pairs. A strictly convex set consists of vertices of its own convex hull. Use natural logarithms.

**Theorem.** Fix $0<\alpha\le1$ and $C\ge1$. For all sufficiently large $n$ depending only on $\alpha,C$, suppose $D\le Cn$ and at least $\alpha n$ sites are covered by $k$ strictly convex subsets of $P$ (overlaps allowed), where
$$
             k\le c_*\frac{\alpha^3}{C^2}\,
                    \frac{n^{1/5}}{(\log n)^{2/5}} .             \tag{1}
$$
Here $c_*>0$ is an absolute constant specified below in terms of two primary incidence constants. Then $H\ge n^{31/40}$. In particular the set, apart from a possible site at their common center, lies on $b=O_C(1)$ concentric circles and
$$
       D-\mathcal R=O_C(n^{2/3}),\qquad
       \mathcal R\ge (b+1)(n-1)/4-O_C(n^{2/3}).
$$
There is **no** bound on translation multiplicities and no arithmetic hypothesis. Without any distance cap the cover alone at $C=1$ gives $\mathcal R\ge n/2-2$ eventually. Under (1) and $D\le(3/4-\delta)n$ for fixed $\delta>0$, eventually one regular polygon contains every site except possibly its center, with more than two-thirds of its vertices occupied.

This improves the geometric cover scale of [2505][base] and removes the translation sparsity condition from [2518][prev] at a logarithmic cost. It does not prove the unrestricted [Erdős–Pach conjecture](https://www.erdosproblems.com/132) or a logarithm-free fifth-power cutoff for general covers. The new ingredient relative to those notes is an equal-edge energy estimate combining the complex affine group, rigid motions and a separation of concentrated frames by their image centers. For earlier use of the affine-group energy theorem on planar motions, see [Mansfield and Passant, on sets with few triangles](https://arxiv.org/abs/2206.09740). No priority claim is made.

## 1. The energy problem and constants

Here are the two absolute constants in our normalization, taken at least one.

* Take $C_A$ valid in [Petridis, Roche-Newton, Rudnev and Warren, Theorem 2.1](https://arxiv.org/pdf/1911.03401#page=3). For a finite nonempty set $F$ of complex affine maps $z\mapsto az+b$, $a\ne0$, viewed as points $(a,b)\in\mathbb C^2$, at most $m$ per vertical line and $L$ per arbitrary line,
  $$
    \sum_g |\{(h,l)\in F^2:l^{-1}h=g\}|^2
              \le C_A(\sqrt m\,|F|^{5/2}+L|F|^2).               \tag{2}
  $$
  This is the $E$ convention of equation (1) there, not the energy of products. The field has characteristic zero, so there is no positive-characteristic size restriction.
* Take $C_G$ valid in [Guth and Katz, Proposition 2.2](https://arxiv.org/pdf/1011.4105#page=5): for $p\ge2$ planar points the number of ordered quadruples with two equal positive lengths is at most $C_G p^3\log p$. Equivalently, for $v(g)$ counting input points that $g$ takes into that set,
  $$
      \sum_{g:v(g)\ge2}v(g)(v(g)-1)\le C_G p^3\log p            \tag{3}
  $$
  over **direct** Euclidean motions. An ordered nonzero segment maps to another of the same length by exactly one direct motion.

Set
$$
        a_0=\frac3{256\cdot10^5},\qquad
        c_*=\frac{a_0}{128(1+\sqrt{C_A C_G})}.
$$
Sources checked December 14, 2026. These formulas do not give a numerical onset.

Assume to the contrary $H<n^{31/40}$. Let $M\ge\alpha n$ count distinct covered sites, not their incidences with the cover. For $M$ large we have $H\le M^{39/50}$ and $k\le M^{1/5}(\log M)^{-2/5}$. Use exactly [2518, §§1 and 3][prev] and [its rich-conic estimates][inc]. Those sections use the cover, height split and circle bound but **not** the translation premise of its §2. In short, height-separated anchors and pins $X$ are drawn from the covered sites, after assignment to disjoint classes and taking a common quadrant of exposing normals. The anchor edges are consecutive in each selected chain, oriented by increasing horizontal coordinate, with distinct starts globally and no repeat direction within each of at most $k$ chains. Less than $M$ edges and at most $M$ pins are used. Ordered pairs of occurrences of the same nontied two-distance profile from an anchor edge to a pin are counted by $E$, split by equality or inequality of the edge lengths. The stated sections give
$$
       E\ge a_0 M^5/(kD^2),\qquad E_{\ne}\le(20+o(1))M^{14/5}. \tag{4}
$$
For the latter bound the exceptional, light and intermediate terms are $6,8,6$, plus $o(1)$ for the conic part in these units.

## 2. Complex frame pencils

Normalize each equal-length class separately. Identify the plane with $\mathbb C$. Choose a fixed ordered template segment of that length. For each anchor edge let $h_i$ be the unique direct isometry carrying it in order to the template. These maps are distinct within the class by distinct edge starts. The vertical multiplicity of their points $(a_i,b_i)$ in (2) is at most $k$: the unit complex number $a_i$ determines the oriented edge direction.

Within a class split each profile by the side of its directed segment, placing collinear pins in one fixed part. Agreement in a part forces $h_i x=h_j y$ by the two distances and side. If
$$
        \mathcal E(F)=\sum_z\left(\sum_{h\in F}
                                \mathbf1_{hX}(z)\right)^2,
$$
where only finitely many terms are nonzero, this gives $E_{=}\le2\sum_F\mathcal E(F)$ by $(u+v)^2\le2(u^2+v^2)$. The sum runs over frame classes and permits every pin.

Put $S=M^{14/5}(\log M)^{2/5}$ and
$$
                         L=M^{3/5}(\log M)^{-1/5}.
$$
In each class repeatedly remove all remaining frames on any affine line containing more than $L$ remaining points until no such line remains. This is a disjoint partition. Vertical lines never qualify as $k<L$ eventually. Each removed group consists of maps carrying some common $y$ to a common $w$: a nonvertical complex line is exactly $b=w-ay$. Group sizes are denoted by $u$. The number of groups over all classes is at most $M/L$. No two removed groups of one class come from the same line. Write $F_0$ for the remainder of each class and $F_1$ for its union of removed groups. We have
$$
                     E_{=}\le4\sum_F(\mathcal E(F_0)+\mathcal E(F_1)).
                                                                    \tag{5}
$$
Thus no intersection estimate between removed and remaining frames is needed.

## 3. Remainders

For each class of remaining size $t$ let $r(g)=\#\{(h,l)\in F_0^2:l^{-1}h=g\}$. Then $\mathcal E(F_0)=\sum_g r(g)v(g)$ where $v(g)=|\{x\in X:g x\in X\}|$. All contributing $g$ are direct motions. Those with $v(g)\le1$ cost at most $t^2$. For the rest use $v^2\le2v(v-1)$ and (2)–(3) by Cauchy–Schwarz. This gives
$$
     \mathcal E(F_0)\le t^2+
       \sqrt{2C_A C_G M^3\log M}\,
                  (k^{1/4}t^{5/4}+\sqrt L\,t).
$$
For a remainder of size zero the bound is automatic. As $\sum t\le M$, summing yields
$$
        \sum_F\mathcal E(F_0)\le M^2+2\sqrt{2C_A C_G}\, S,       \tag{6}
$$
using $k^{1/4}\le M^{1/20}(\log M)^{-1/10}$ and $\sqrt L=M^{3/10}(\log M)^{-1/10}$.

## 4. Removed groups

Consider an ordered pair of removed groups in the same class. Their frames carry $y\mapsto w$ and $y'\mapsto w'$, respectively. For fixed frames $h,l$, matches $h x=l x'$ having $x=y$ or $x'=y'$ cost at most two by injectivity. Summed across all classes this costs at most $2M^2$. Thus assume the two input radii $|x-y|, |x'-y'|$ are positive.

When $w\ne w'$, fixing $x,x'$ leaves at most two possible common images because the two positive-radius circles with these different centers have at most two intersections. An image specifies each frame uniquely by two distinct points and their images. Hence over all pairs with different image centers the cost is at most
$$
                        2M^2(M/L)^2=2 S.                      \tag{7}
$$

When the image center is the same, fix it and its frame class for now. The input centers $y$ in this subcollection are distinct, since the line is determined by $y,w$. For each such $y$, write $u_y$ for the number of frames and $m_{y,\rho}$ for the number of pins at radius $\rho>0$ from $y$. For fixed pins at matching radii, each first frame determines at most one second frame and conversely. Therefore with $U=\sum_y u_y$ the contribution is at most
$$
 \sum_{\rho>0}\left(\sum_y \sqrt{u_y}\,m_{y,\rho}\right)^2
                 \le U\sum_{y,\rho}m_{y,\rho}^2.              \tag{8}
$$
This includes matching a group to itself.

Terms with $m_{y,\rho}<M^{2/5}$ in the final sum, before multiplication by $U$, cost at most $M^{2/5}\cdot M\cdot M/L$. For larger terms use [2518, incidences (8)][inc], including $\eta=1/1000$. The number of distinct circles on at least $z\ge M^{2/5}$ pins is $O(M^\eta(M^2/z^3+M/z))$. Summing dyadically up to $H\le M^{39/50}$ gives
$$
   \sum_{m_{y,\rho}\ge M^{2/5}} m_{y,\rho}^2
                  \ll M^\eta(M^{8/5}+M H)\ll M^{1781/1000}.
$$
A given center and radius specify one circle; there is no further frame multiplicity in this sum. Summing (8) over image centers and classes uses $\sum U\le M$, giving at most
$$
                M^{14/5}(\log M)^{1/5}+O(M^{2781/1000})=o(S).
$$
Consequently $\sum_F\mathcal E(F_1)\le(2+o(1))S$.

## 5. Closing the comparison

By (4)–(7),
$$
                  E\le(8+8\sqrt{2C_A C_G}+o(1))S .
$$
On the other hand (1) gives
$$
      a_0 M^5/(kD^2)\ge (a_0/c_*)\alpha^{-4/5} S
$$
since the ratio of the left side to $S$ is at least $(a_0/c_*)\alpha^{-3}(M/n)^{11/5}(\log n/\log M)^{2/5}$, and $M/n\ge\alpha$ and $\log n\ge\log M$. This contradicts (4) for large $n$. The circle and rarity consequences now follow exactly as in [2505 §§2–3][base], applying [1799][shell] with exponent addition $1/40$. In the no-cap claim the case $D>n$ follows immediately by counting pairs at the nonrare distances.

## Checks

Run `python3 -IB verify.py` and compare [replay.txt](replay.txt). These are supplementary exact frame and exponent checks; the proof is analytic.

[base]: https://github.com/blakestone-x/math/blob/51e3fc3ee9476a283058773bf639f9dbd58b5c3e/Erdos-132-convex-lattice/convex-cover-energy-and-prime-rigidity-2505/theorem.md
[prev]: https://github.com/blakestone-x/math/blob/51e3fc3ee9476a283058773bf639f9dbd58b5c3e/Erdos-132-convex-lattice/translation-sparse-convex-covers-fifth-power-2518/theorem.md
[inc]: https://github.com/blakestone-x/math/blob/51e3fc3ee9476a283058773bf639f9dbd58b5c3e/Erdos-132-convex-lattice/translation-sparse-convex-covers-fifth-power-2518/incidences.md
[shell]: https://github.com/blakestone-x/math/blob/51e3fc3ee9476a283058773bf639f9dbd58b5c3e/Erdos-132-convex-lattice/heavy-circle-shell-structure-1799/theorem.md
