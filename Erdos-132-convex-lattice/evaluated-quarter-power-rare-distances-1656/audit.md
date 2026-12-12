# Independent internal audit: evaluated quarter-power transfer

**PASS.** I reconstructed the explicit bipartite estimate, three-dimensional rich-point estimate, numerical transfer, and inverse estimate. The conclusion evaluates the earlier asymptotic order. It is not a stronger asymptotic exponent, a proof for every finite size, an originality determination, a formal verification or external peer review.

Frozen inputs (SHA-256):

* theorem.md: 2a50f39c1909578a9d36b4f8ba49a0c1c628b4293701703f177cc79a0c873eba
* bicliques.md: abbc389b70420fa41608d054366f552f4d54ec250971a9f5dde75fd04ead01c6
* lines.md: 40528a3fe71cd840fa4405baca3a1b4205376f4fe58508e36858542db33826c8
* verify.py: 6bb8846cbf0f883eef0285de39300d983d27dd04372327863347dd0cd1b47f5a
* replay.txt: 27cc93233ffe5242a3d525e48d073520f5464a800cf856fbc40829c911557304
* separately reviewed transfer theorem: 9393846909ffcceb73e0a2ab9706a5395a52d8745b77b40fc3f50fc8ba03706c

I ran the supplied checker cold in isolated Python 3 and obtained the exact frozen output. [independent.py](independent.py) uses only the standard library, no code imported from the supplied checker. Compare [independent.out](independent.out). All finite checks are diagnostics.

## 1. Ordered energy and exceptional quadrics

Write $U,V$ for the two disjoint sets, $a\le b$ their sizes and $J$ a bound on their cross-distance count. It suffices to handle $J<\sqrt{ab}$. Each line has at most $2J$ sites of $V$ by pinning a site of $U$. For a circle choose a pin different from its center. Two distinct pins give $b\le 2J^2$. The hypothesis $a\ge2$ is used here.

The direct motion in an ordered energy comparison sends the first pair to the **reversal** of the second. Both lengths are positive, so there is exactly one such motion. In the motion line formula, the intercept gives $p+q$ and applying $-R$ to the slope gives $q-p$. The two orientations are disjoint; interchanging endpoints negates the slope. The sign convention for $t=\cot(\theta/2)$ gives the stated positive $tR(q-p)$ after solving for twice the center. Parallel lines from the two orientations have equal displacement, exactly the translation case. For each shift $s$ its multiplicity is at most $a$ and the sum of multiplicities is $ab$, giving the translation bound $a^2b$. A real parameter point carries at most $a$ lines in each orientation by fixing the smaller-part endpoint and using the motion or its inverse.

The complex-extension condition can be checked with real equations: a complex polynomial vanishing on a real line gives vanishing of both real coefficient parts there, and at least one is nonzero as a polynomial. For a plane the two constraints in the variable endpoint have perpendicular normals unless the plane equation is independent of the first two coordinates, in which case it contains no full parameter line. I reconstructed the quadric rank cases as follows:

* For a nonscalar symmetric block, the coefficient matrix on $x^2-y^2,xy$ has determinant $-8(u^2+v^2)\ne0$. On the common roots both expressions are affine. Multiplying the first relation by $x$ and by $y$ and using the second one reduces both pure cubes to degree at most two. All higher powers then reduce by induction, as do mixed terms since $xy$ reduces. The restrictions of all polynomials have dimension at most four. Five distinct real roots would give five independent restrictions by univariate interpolation after a separating linear projection.
* For a nonzero scalar block the linear part of the constant-minus-quadratic coefficient is $4hp+A-R^TB$. It can vanish at just one pin. All other fibers are intersections of a circle (possibly degenerate or empty) with a line. The one exceptional fiber is bounded by $2J$, without asserting it is finite as an algebraic set.
* For a zero block the row vectors are $A,B-RA,-RB$. If $A=0$ and $B\ne0$ the last two already have rank two. For $A\ne0$, rank one first forces $B$ parallel to $RA$ and then $B=RA$. The two remaining equations have normals $A,RA$ in the fixed pin, determining that pin uniquely. The opposite endpoint lies on a line. Rank zero leaves a nonzero polynomial in $t$ alone and no contained line. This exhausts reducible quadrics as well.

The one-orientation bound is thus $\max(4a,2a+2J)\le4\sqrt{ab}$, and the same applies after $t\mapsto -t$. This suffices for the stated caps in terms of $L=2ab$. Independently, I restricted quadrics to the motion lines by evaluation at $t=-1,0,1$, grouping equal evaluation triples. Each bucket tests a common real offset polynomial of degree at most two in $t$, so no offset producing any root on the tested grid was skipped. The 964,026 evaluations include exceptional line and circle fibers of sizes seven and eight. I also recovered the energy directly by grouping transverse parameter-line intersections and counting parallel cross-orientation pairs, including collinear sets and a $2$-by-$42$ unbalanced test.

## 2. External inputs checked in their original scope

* [Kollár, arXiv:1405.2243v3, Definition 1 and Theorem 6](https://arxiv.org/pdf/1405.2243v3#page=2) counts excess $r-1$ at multiple points of distinct complex lines. The coefficient really is $29.1+c/2$; the [end of the proof](https://arxiv.org/pdf/1405.2243v3#page=9) also exhibits the linear $c$ term. It must not be confused with the quadratic dependence in the separate point-line theorem. On a nonempty subfamily of size $s$ the inherited plane and quadric bounds give $c=4\sqrt{L/s}$. Thus the excess is at most $29.1s^{3/2}+2s\sqrt L<32s\sqrt L$. Adding at most one incidence per selected real point proves (L2), simultaneously for the entire exceptional union. The empty family is trivial.
* [Guth–Katz, arXiv:1011.4105v3, Corollary 4.4](https://arxiv.org/pdf/1011.4105v3#page=20) supplies simultaneous finite bisection with the stated binomial dimension. Their [Lemmas 4.19 and 4.21](https://arxiv.org/pdf/1011.4105v3#page=29) give the critical- and flat-line bounds. I also checked [Elekes–Kaplan–Sharir, Propositions 3 and 8](https://www.math.tau.ac.il/~michas/incjoinfin.pdf#page=3) for the squarefree and no-linear-factor hypotheses. In particular irreducibility of the residual polynomial is not required.
* [Mathialagan, Theorems 1.3 and 1.4](https://arxiv.org/pdf/1912.01883#page=2) cover the two regimes on either side of $a=b^{1/3}$, with a stronger no-log inequality in the smaller regime. These motivate the rate; none of their implicit constants enters this numerical theorem. The projected planar bound is the evaluated crossing estimate in the independently reviewed transfer.

## 3. Strict signs and the exception count

Take the least $S=2^u\ge\sqrt L/k$ with $u\ge0$ integral. When $k\le2\sqrt L$ this works even for $S=1$, with no partition rounds. For $3u$ rounds, the degree sum is at most $3(S-1)/(2^{1/3}-1)<12S$; the chosen degrees allow all current strict-sign classes to be bisected together. Passing to the squarefree product preserves the union of zero sets. One must still use the **original sign vectors**, not the sign of the new product. Between roots of the product on any noncontained line, every original sign is constant. This proves the $d+1$ bound even at tangencies, shared roots, repeated factors and disconnected sign classes. The separate sign diagnostic includes all these effects.

The off-surface estimate follows since the number of classes is at most $S^3$, the largest point count is $N/S^3$, and the line-count sum is at most $13LS$. Generic projection of the finite configuration neither loses incidences nor identifies needed points or lines. Hölder gives $16\cdot13^{2/3}<128$ for the leading coefficient.

On the surface the noncontained lines cost $dL$ incidences. Remove plane factors and set aside lines in these planes or critical or flat for the residual squarefree polynomial. The union has size at most $\min(L,4d\sqrt L+4d^2)\le8d\sqrt L$. Applying (L2) once gives $N+256dL$. On a remaining line the gradient is not identically zero. At a point of three remaining lines the Hessian vanishes as a quadratic form on the regular tangent plane since it has three distinct projective zeros there, or the point is singular. In either case all nine displayed tangent-form polynomials vanish. At least one restricts nontrivially on the line since otherwise it is critical or flat. This limits such multiple points to $3d$ per line; all other points cost at most two incidences each. The argument does not assume a general bound on the number of lines on a ruled surface. For constant residual polynomial the family is empty.

Therefore $I_{\rm on}\le3N+260dL$. Since $208+12\cdot260<4096$, absorption for $k\ge40$ leaves either $N\le(4\cdot128)^3L^2/(Sk^3)$ or $N\le2^{14}LS/k$. The lower and upper bounds on $S$ respectively give (L1); $k<40$ follows directly from excess and $k>2\sqrt L$ is empty. I checked every integer endpoint through $L=8192$, including the odd values of $\lfloor2\sqrt L\rfloor$ missed by stopping at $2\lfloor\sqrt L\rfloor$; this does not change the analytical estimate.

## 4. Transfer and numerical scale

The dyadic rotation energy per scale is at most $2^{29}L^{3/2}$ and there are at most $\log_2(2a)$ scales. Including translations, $1+3\cdot2^{29}<2^{32}$ suffices after replacing $L$ by $2ab$. Comparing to the ordered energy lower bound and using $\log_2(2a)\le2\log_2(2J)$ gives the exponent $66$ on two in (B1). Substituting $M=2^{26}J\log_2(2J)$ into the reviewed transfer allows exponent $15+2\cdot26=67$ in the product, one bit of slack. With $D=J=16K$ the numerical threshold exponent becomes
$$
1240+20\cdot26+(20-16)\cdot4=1776.
$$
At this threshold $K\le n/128$ and $n>2J^2+2$, so two-center intersection ensures the top prefix exists. At most $K$ rare values would put strictly more than $15Jn/16$ edges there. For the inverse statement, flooring $x\ge1$ and using $32\lfloor x\rfloor\le n$ meets the forward hypothesis; an integral count strictly greater than $\lfloor x\rfloor$ is strictly greater than $x$. This is a lower estimate only.

