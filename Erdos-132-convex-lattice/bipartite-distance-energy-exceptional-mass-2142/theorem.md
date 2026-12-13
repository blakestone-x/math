# A bipartite distance-energy bound with an explicit exceptional mass

Let $P,Q\subset\mathbb R^2$ be finite sets with $1\le m=|P|\le n=|Q|$. Overlap is allowed. For each **positive** length $d$ let
$$
 r_d=\#\{(p,q)\in P\times Q: |p-q|=d\}.
$$
These are ordered incidences; if both orientations occur both count. All sums below are over realized positive lengths. All implicit constants are absolute.

**Theorem.** There are integers $e_d$ with $0\le e_d\le r_d$ such that
$$
 \sum_d e_d\le n,\qquad
 \sum_d r_d^2=\sum_d e_d^2+O\big((mn)^{3/2}\log(2m)\big).             \tag{1}
$$
The incidences counted by the $e_d$ can be selected with **no repeated second coordinate** across the whole selection. In particular,
$$
                  \sum_d r_d^2\le n^2+O\big((mn)^{3/2}\log(2m)\big).  \tag{2}
$$
The leading coefficient of the first term is necessary, as shown already by one center and $n$ sites on its circle. The result differs from a distinct-distance count: a small number of exceptional circles may contribute quadratically even when many distances are represented.

**Inputs and scope.** We use the crossed motion lift of [Mathialagan, *On Bipartite Distinct Distances in the Plane*](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v28i4p33), especially the argument behind its regulus alternative (Lemma 26 and Propositions 40, 42; in the [preprint](https://arxiv.org/pdf/1912.01883), Lemma 4.8 and Propositions 5.14, 5.16). We give the needed quadric calculation below. We do not assume that a lower bound on the number of distances implies an upper bound on energy, or that the small-distance-set case of that argument is automatic. The deletion in §1 ensures the requisite regulus bound, while paying for the removed incidences separately. The only deep incidence input used below is [Guth–Katz, Theorems 2.10 and 2.11](https://arxiv.org/pdf/1011.4105). No priority assertion is made.

## 1. Deleting curves from the target set

When $m=1$, take $e_d=r_d$. Otherwise put $B=\sqrt{mn}$. While some line or circle contains at least $B$ current targets, remove **all** its current targets as one batch. This affects $Q$ only, even if some of its sites also belong to $P$. There are at most $n/B$ disjoint batches. Call the surviving target set $Q_0$.

Write $r_d=e_d+u_d+v_d$ as follows:

* For a circular batch whose center belongs to $P$, select its incidences from that center at that radius as exceptional. All these exceptional incidences form $e_d$ at their respective lengths. Each removed target is selected at most once, so $\sum e_d\le n$.
* All other positive-length incidences to removed targets form $u_d$. At any specified radius, each pin contributes at most two per batch by circle intersection: the coincident-circle case was precisely the exceptional one. Hence $u_d\le 2mn/B=2B$, and $\sum u_d^2\le 2Bmn$.
* The incidences to $Q_0$ form $v_d$. At any radius $v_d\le mB$ by construction. We will prove $\sum v_d^2=O(B^3\log(2m))$.

These estimates suffice: $\sum (u_d+v_d)^2\le 2\sum(u_d^2+v_d^2)$ and
$$
 2\sum e_d(u_d+v_d)\le 2n(2+m)B=O(B^3).
$$
This proves (1) once the estimate on $v_d$ is established. Then $\sum e_d^2\le n^2$ yields (2).

## 2. Motions and reguli

For two ordered pairs $(p_1,q_1),(p_2,q_2)\in P\times Q_0$ at the same positive length there is a unique direct isometry taking $p_1$ to $q_2$ and $q_1$ to $p_2$. Translations, including the identity, account for at most $m^2n$ quadruples: $p_1,p_2,q_1$ determine the translation and $q_2$. Coinciding or reversed ordered pairs are not excluded from the energy. All other isometries are rotations.

Write $J$ for the positive quarter-turn, $I$ for the identity, and parametrize a rotation by its center $o$ and $t=\cot(\theta/2)$ for angle $0<\theta<2\pi$. The rotations taking $x$ to $y$ form a line in these coordinates:
$$
              \ell_{x,y}:\quad 2o=(I-tJ)x+(I+tJ)y .
$$
This follows by solving $y-o=\exp(\theta J)(x-o)$, and includes $x=y$. The line determines $(x,y)$ from its intercept and slope. Form the set of distinct lines in both orientations between $P$ and $Q_0$, keeping a repeated line just once. Each rotation quadruple contributes an ordered intersection of **distinct** lines $\ell_{p_1,q_2},\ell_{q_1,p_2}$: equality would give $p_1=q_1$ and $p_2=q_2$, disallowed. The ordered lines recover the quadruple.

The set has at most $2mn$ lines. There are at most $2m$ families, fixing $p\in P$ as first or second argument. Within each family distinct lines are pairwise skew: they cannot meet by bijectivity of a rotation, and their slopes differ. Thus any plane or point contains or meets at most $2m$ lines (for a point we mean lines passing through it).

We claim any regulus contains $O(B)$ lines. If each family contributes at most two, this follows from $4m\le4B$. Otherwise three pairwise skew lines on it have the form $\ell_{p,y_j}$ with fixed $p$ and distinct $y_j\in Q_0$, after reflecting $t\mapsto-t$ if needed to exchange the roles. We use the elementary ruling property: a quadric vanishing on three such lines vanishes on the regulus. Indeed the three lines are in one ruling of the projective doubly ruled quadric; each line in the opposite ruling meets them at three distinct points and a quadratic restricts to zero on that line. Equivalently, homogenize to include intersections at infinity. See also the ruling discussion in Mathialagan cited above.

If the three targets lie on a circle with center $c$ and radius $R$, take the quadric
$$
           |2o-(I-tJ)p-(I+tJ)c|^2=R^2(1+t^2).
$$
It vanishes on the three lines. For another $\ell_{x,y}$ on it, put $u=x-p$, $v=y-c$. Comparing coefficients gives
$$
      |u+v|^2=|v-u|^2=R^2,\qquad (u+v)\cdot J(v-u)=0.
$$
Thus $u,v$ are both orthogonal and parallel, so one vanishes. The possibilities are $x=p$, $|y-c|=R$ or $y=c$, $|x-p|=R$. In each case the variable endpoint is from $P\cup Q_0$, with at most $m+B$ sites on its prescribed circle.

If the targets are collinear on $z\cdot y=s$, $z\ne0$, the corresponding polynomial equation is
$$
 z\cdot (I-tJ)\big(2o-(I-tJ)p\big)=s(1+t^2).
$$
On $\ell_{x,y}$ it becomes
$$
  (1-t^2)z\cdot(x-p)-2t\,z\cdot J(x-p)
                    +(1+t^2)(z\cdot y-s)=0 .
$$
Hence $x=p$ and $z\cdot y=s$, again allowing at most $m+B$ sites for the variable endpoint. This proves the claim.

## 3. The energy count

Use $N=\lceil2B\rceil$. For the exact $N^2$-line formulation one may pad the line set to this size with auxiliary lines, each skew to all earlier lines and not contained in any regulus through a triple of earlier pairwise skew lines. Such choices exist by avoiding finitely many proper algebraic conditions (a pairwise skew triple determines a unique regulus). Any plane or point involving an added line has at most one incident line of the family in the relevant sense; no new parallel pair is created. A regulus involving an added line contains at most three lines: otherwise its last added line and the others are all in one ruling, since each of the others is skew to that last line. This would violate the choice at that step. The padding adds no incidences needed for our count, and no planar sites are added.

Thus there are at most $N$ lines in a plane, at most $O(N)$ in a regulus, and at most $2m\le N$ through a point. Guth–Katz gives $O(N^3)$ intersection points and $O(N^3/k^2)$ points of multiplicity at least $k$ for $3\le k\le N$. Grouping multiplicities into dyadic ranges through $2m$, each range yields $O(N^3)$ ordered pairs of intersecting lines. Adding back translations gives
$$
             \sum_d v_d^2\ll B^3\log(2m)+m^2n\ll B^3\log(2m).
$$
This completes the proof. $\square$

**Concentration consequence.** If $m^3\log^2(2m)=o(n)$ along a sequence, energy $(1+o(1))n^2$ holds if and only if some single positive length covers all but $o(n)$ targets from the pins in $P$ (each such target is at that length from at least one pin). Indeed near equality forces $\sum e_d^2\ge(1-o(1))n^2$, hence $\max e_d\ge(1-o(1))n$ since $\sum e_d\le n$. These incidences have distinct targets. Conversely the claimed coverage suffices by (2). The pins need not be the same for different targets.
