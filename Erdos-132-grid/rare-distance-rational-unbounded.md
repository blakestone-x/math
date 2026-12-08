# Two rare distances for every non-Eisenstein rational metric

**Theorem.** Let \(P\) be a finite set of \(n\ge3\) planar points whose squared distances are proportional to rational numbers. If \(P\) is collinear, or if its intrinsic positive squarefree rational Gram determinant class \(D\) differs from 3, then \(P\) has two distinct distances, each attained on at most \(n\) unordered pairs. No bound on \(n\), collinearity assumptions on subsets, or classification of low-distance sets is needed. Thus the only possible counterexamples with a rational squared spectrum are in the metric \(\mathbb Q(\sqrt{-3})\). The [separate 17-point theorem](rare-distance-inert-17.md) excludes that class when \(n=17\) as well, so any 17-point counterexample must have an irrational ratio of squared distances.

## Normalization and one standard geometric input

The [binary-filtration theorem](rare-distance-binary-filtration.md) proves the conclusion in all classes \(D\equiv1,2\pmod4\) (and in the collinear case). It also proves that a rational squared spectrum can be normalized by similarity to points \((x,\sqrt D y)\) with \(x,y\in\mathbb Q\) and that \(D\) is intrinsic. In any remaining \(D\ne3\), choose an odd prime \(p\mid D\), which exists since \(D>1\) is odd. Clearing a common denominator gives integers \(x,y\), with squared norm \(Q(x,y)=x^2+Dy^2\). The model also identifies these plane vectors with \(x+y\sqrt{-D}\in K=\mathbb Q(\sqrt{-D})\). An equilateral triangle forces \(D=3\), since dividing by one side vector makes the third vertex \((1\pm\sqrt{-3})/2\). A square analogously forces \(D=1\), since normalizing an edge of a square produces a vector \(i\) in \(K\).

A *color* is one attained positive distance. Call it rare if its multiplicity is at most \(n\). Use the classical Hopf–Pannwitz fact that the diameter is rare (see the introduction to [Clemen, Dumitrescu, Liu](https://arxiv.org/html/2505.04283v5)). Suppose for contradiction that it is the sole rare color. The only geometric fact used besides these is that if all four cross distances between two ordered pairs of distinct points coincide, then their chords have the same midpoint and are perpendicular: each chord lies on the other's perpendicular bisector. In particular if the two chords have equal lengths their four endpoints form a square.

## The ramified \(p\)-adic tree

Since \(D\) is squarefree, \(v_p(D)=1\). On a difference vector, the valuations of \(x^2\) and \(Dy^2\) have opposite parity when both are finite, so the smaller is the valuation of their sum. Thus the norm divisibility lattices for levels \(2j,2j+1\) are
\[
 L_{2j}=p^j\mathbb Z^2,\qquad L_{2j+1}=p^j\{(x,y):p\mid x\}.
\]
Each coset (parent) has \(p\) child cosets at the next level, labeled by the free digit in \(\mathbb F_p\): the \(x\)-digit at even levels and the \(y\)-digit at odd levels, after the indicated common division. The pair level is the largest index at which the endpoints belong to the same coset. At occupied level \(\ell\), two distinct child digits differ by some \(u\ne0\). Their squared-distance norm, divided by \(p^\ell\), is congruent modulo \(p\) to \(u^2\) for even \(\ell\) and to \((D/p)u^2\) for odd \(\ell\). This multiplier is the same for all parents at the level. Consequently there are precisely \(r=(p-1)/2\) *possible residue classes* of the normalized squared norm, corresponding to the unordered step pairs \(\{u,-u\}\). A color belongs to a single level and a single such residue class.

At the deepest occupied level every occupied child has a singleton. Within a parent, each vertex has at most two neighbors of a fixed color, because its residue class fixes the two allowable digit steps. Thus every deepest color has at most \(n\) pairs globally, and this level must consist entirely of diameter pairs. Since three children occupied in the same parent would make an equilateral diameter triangle, every deepest parent has at most two points. The deepest pairs are a matching.

There must be another occupied level, since otherwise all \(n\ge3\) points would lie in one deepest parent of size at most two. At the penultimate occupied level, every occupied child has at most two points: any pair within it belongs to the deepest occupied level, where all components are isolated points or pairs. This remains valid if integer levels between the two occupied levels are skipped. In each parent, all pairs joining distinct children are at the penultimate level. Let \(k\) be the number of colors there; all are frequent (multiplicity \(>n\)), since the diameter is at the deepest level. There are at most \(p\) children and at most two vertices per child, so each penultimate vertex has degree at most \(2(p-1)\). The penultimate edge total is therefore at most \((p-1)n\), giving
\[
 1\le k\le p-2=2r-1.
\]

## A difference-set bound

For any nonempty \(S\subseteq\mathbb F_p\),
\[
 |S-S|\ge\min(p,2|S|-1).
\]
This is the difference-set form of Cauchy–Davenport, and the following elementary proof suffices. Write \(m=|S|\). If \(2m>p\), any translate of \(S\) meets \(S\), so all differences occur. Otherwise, if \(|S-S|\le2m-2\), enlarge \(S-S\) to a set \(C\subseteq\mathbb F_p\) of size \(2m-2\). The polynomial \(F(X,Y)=\prod_{c\in C}(X-Y-c)\) vanishes on \(S\times S\), but its \(X^{m-1}Y^{m-1}\) coefficient is \((-1)^{m-1}\binom{2m-2}{m-1}\ne0\) in \(\mathbb F_p\). For total degree at most \(2m-2\) that coefficient equals
\[
 \sum_{x,y\in S}\frac{F(x,y)}
 {\left(\prod_{x'\in S\setminus\{x\}}(x-x')\right)
  \left(\prod_{y'\in S\setminus\{y\}}(y-y')\right)}.
\]
Indeed the product of the two one-variable Lagrange leading-coefficient identities vanishes on every monomial in this degree range except \(X^{m-1}Y^{m-1}\), where it gives one. The supposed vanishing implies the displayed sum is zero, a contradiction.

## The number of penultimate colors is forced

Let \(b\) be the number of residue classes occupied by the \(k\) penultimate colors. Suppose \(b<r\). In any parent its set \(S\) of occupied child digits has \(S-S\) contained in 0 and the \(2b\) directed steps for these residue classes. The bound gives \(|S|\le b+1\le k+1\), because \(2b+1<p\). Each parent vertex then has at most \(2k\) penultimate neighbors, and the penultimate edge total is at most \(kn\), contradicting the \(k\) frequent colors. Therefore all \(r\) residue classes are occupied, and \(k\ge r\).

Let \(a\) be the number of residue classes occupied by two or more colors. Then \(a\le k-r\le r-1\). In a parent let \(T\) be its set of doubled child digits (children containing two points). The difference of any two distinct digits in \(T\) belongs to one of the \(a\) residue classes: if it belonged to a class with just one color, the four cross edges between the two diameter pairs would coincide, forcing a square. Hence \(|T-T|\le2a+1<p\) for nonempty \(T\), and \(|T|\le a+1\le k-r+1\). This bound holds trivially for empty \(T\). A parent therefore has at most
\[
 p+|T|\le r+k+2
\]
points. The edge count summed over parents is at most \((r+k+1)n/2\), by the complete graph bound within each parent. If \(k\ge r+1\), this is at most \(kn\), again impossible. Thus \(k=r\): there is exactly one color in each residue class and at most one doubled child in every parent.

If all parents had at most \(p\) points, the complete graph bound would give at most \((p-1)n/2=kn\) edges. So there is a parent with \(p+1\) points, using every child and doubling exactly one. For the two distinct points in the doubled child, their squared distances to any chosen point in another child have the same residue class and therefore the same actual color. The other \(p-1\) points all lie on the perpendicular bisector of the doubled pair. For \(p\ge5\), from an endpoint of these collinear points there are \(p-2>(p-1)/2=k\) distinct distances, yet all are penultimate colors. This is a contradiction. If \(p=3\), one representative from each child instead forms an equilateral triangle since \(k=1\); that is impossible for \(D\ne3\). The theorem follows.
