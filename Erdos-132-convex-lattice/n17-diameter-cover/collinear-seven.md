# Seven collinear points in a planar set with at most eight distances

**Theorem.** A finite planar set determining at most eight positive distances and containing seven collinear points has at most nine points. The bound is sharp, even with two points off the line.

**Consequence for Erdős–Pach #132.** A 17-point counterexample can have at most six points on any line. Indeed, its diameter occurs on at most 17 unordered pairs by the [planar diameter bound](https://users.renyi.hu/~p_erdos/1946-03.pdf#page=3). If there is no other distance of multiplicity at most 17, each other distance occurs on at least 18 pairs, and \(\binom{17}{2}=136\) permits at most seven of them. The theorem therefore applies, independently of any restriction on circles or on the diameter graph.

## 1. From a real line to finitely many integer anchor sets

Let L contain at least seven points of the set, and let \(k\) be the number on L. From the leftmost occupied point on L there are \(k-1\) distinct positive distances along L, so \(7\le k\le9\). Denote their real coordinates, temporarily with endpoints 0 and 1, by \(A=\{a_1<\cdots<a_k\}\). Each unsigned distance on this line corresponds to two signed differences. Thus
\[
  |A-A|\le 17\le 3k-4.
\]

We use the integer two-set \(3k-4\) theorem, as stated in [Grynkiewicz, Theorem A](https://arxiv.org/pdf/1911.12858#page=2). The case needed here is that if U and V are two \(k\)-element subsets of \(\mathbb Z\) and \(|U+V|\le3k-4\), then U is contained in an arithmetic progression of length at most \(|U+V|-k+1\). Indeed the general threshold is \(3k-3-\delta\), where \(\delta\in\{0,1\}\) records whether the summands are translates, so the uniform \(3k-4\) bound suffices even in the translate case.

To use this for real coordinates, impose the endpoint equations \(a_1=0,a_k=1\) and every equality between signed differences in the actual tuple. This affine system has rational coefficients. Since it is consistent, Gaussian elimination yields a rational particular solution and a basis of the real homogeneous space consisting of rational vectors. Rational solutions are consequently dense in the solution space. In a sufficiently small neighborhood of the actual tuple, all strict order inequalities and all originally unequal signed differences remain unequal, since only finitely many strict comparisons are involved.

Choose a sequence of these rational tuples tending to the actual tuple. Their difference sets all have the same cardinality \(|A-A|\). Clear denominators in each tuple and apply the integer theorem to its coordinate set and its negative. The points lie in a progression of at most \(|A-A|-k+1\le18-k\) terms. Trim to the first and last occupied term and renormalize the endpoints to 0 and 1. The rational tuples now belong to the same finite family: subsets of a progression with between \(k\) and \(18-k\) terms, containing both endpoints, then affinely normalized. A limit of this finite family belongs to it. Thus by a similarity of the plane the real anchors are
\[
  S\subseteq\{0,\ldots,m-1\},\qquad
  k\le m\le18-k,\qquad \{0,m-1\}\subseteq S,\qquad |S|=k.
\]

## 2. Exhaustive one-point extension with exact integers

Let \(D=\{(j-i)^2:i,j\in S,\ i<j\}\) be the old squared distances; skip a pattern with \(|D|>8\). At most \(q=8-|D|\) new distances can be contributed by a point \(P=(x,y)\) with \(y\ne0\). A circle centered at P meets the line in at most two points, so at least \(k-2q\) anchors are at old distances. Since \(|D|\ge k-1\) and \(k\ge7\), that is at least three. In particular choose two distinct anchors \(i<j\) and their respective old squared distance values \(a,b\in D\). Values a and b need not be distinct.

Set \(d=2(j-i)>0\). Subtracting the squared distance equations gives
\[
  u=d(x-i)=(j-i)^2+a-b,\qquad H=d^2y^2=d^2a-u^2.
\]
Require \(H>0\). For each anchor \(s\in S\), the squared distance multiplied by \(d^2\) is exactly
\[
  H+\bigl(u+d(i-s)\bigr)^2.
\]
Keep the row if at most q distinct such integers lie outside \(\{d^2w:w\in D\}\). Every possible off-line point occurs, because it supplies the listed two-anchor choice and its exact values satisfy these equations. Conversely, every kept row reconstructs a legitimate one-point extension on either side of the line: the displayed squared distances come from \(x=i+u/d,\ y=\pm\sqrt H/d\), and the number of distinct lengths is at most eight.

The dependency-free BigInt checker [`collinear-seven-check.js`](collinear-seven-check.js) produces:

| k | Anchor subsets tried | With at most 8 old lengths | Two-anchor assignments | Positive H | Passing rows |
|---:|---:|---:|---:|---:|---:|
| 7 | 210 | 38 | 48,279 | 21,316 | 9 |
| 8 | 36 | 9 | 15,708 | 6,885 | 0 |
| 9 | 1 | 1 | 2,304 | 1,002 | 0 |

A row counts a pair of increasing anchor indices and an ordered pair of values. Several rows can designate the same point up to reflection in the line. The only surviving anchor set is \(S=\{0,1,2,3,4,5,6\}\). The exact distinct extension patterns are:

| x | \(y^2\) | New squared distances to the anchors |
|---:|---:|---|
| 3 | 16 | 17, 20 |
| 5/2 | 15/4 | 6, 10 |
| 7/2 | 15/4 | 6, 10 |

## 3. Packing the surviving points

For \(k\ge8\) there is no off-line point; these cases therefore have at most nine total. If \(k=7\) and there is an off-line point, the line is the consecutive progression above, with six old squared lengths \(\{1,4,9,16,25,36\}\).

The \(x=3\) candidates cannot coexist with a point of either other type, because that would give the four new squared lengths \(17,20,6,10\). Both \(x=3\) candidates cannot coexist with each other either: their mutual squared distance 64 is a third new value. In the other group, at most one sign of y can be chosen at either x-coordinate, since opposing signs at the same x have mutual squared distance 15, a third new value. Thus the seven anchors plus at most two off-line points give at most nine total.

The two distinct x-coordinates \(5/2\) and \(7/2\) with \(y=\sqrt{15}/2\) attain nine points. Their mutual distance is 1 and their two new anchor squared distances are 6 and 10. In fact either sign independently works for these two x-coordinates, since opposite signs give mutual squared distance 16, also old. Besides the all-collinear nine-term progression, these describe every nine-point equality case with seven collinear points, up to similarity and choice of signs: for an all-collinear nine-point set the progression length bound from Section 1 is nine, so all its terms are occupied.

## Replay and scope

Run the checker with Node.js 16 or later, without external packages. Its output is frozen in [`collinear-seven-replay.txt`](collinear-seven-replay.txt). The final packing check independently verifies that the largest off-line extension has size two and counts the four signed pairs on the fixed anchors.

The conclusion is only a restriction on possible 17-point counterexamples to [Erdős–Pach #132](https://www.erdosproblems.com/132). It does not exclude counterexamples with all lines carrying at most six points.
