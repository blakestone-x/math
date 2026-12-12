# Six collinear anchors with at most seven anchor distances

**Theorem.** Let X be a planar set determining at most eight distinct positive distances, and let S be six of its points on a line L. If S itself determines five, six, or seven distances, respectively, then X has at most six, two, or four points outside L. If S determines seven distances and is not centrally symmetric, then X has no points outside L. Here central symmetry means invariance under reflection about the midpoint of the two endpoints of S.

In particular, if S is the full intersection with L, the total set has at most 12, 8, or 10 points respectively; and the first bound is sharp. If L contains more than six points, the preceding seven-collinear theorem already gives \(|X|\le9\), so for an arbitrary six-anchor choice the general total bound is at most 12, 9, or 10 respectively.

**Consequence for Erdős–Pach #132.** Any 17-point counterexample must determine at most eight distances by the [plane diameter bound](https://users.renyi.hu/~p_erdos/1946-03.pdf#page=3) and pair counting: the diameter occurs on at most 17 pairs, and at most seven other lengths can occur on 18 or more pairs each. The preceding seven-collinear exclusion then gives: if a line carries six points of a 17-point counterexample, their six-point set must already determine all eight distances of X. The [eight-distance companion](eight-distance-anchors.md) excludes that last case.

## 1. Integer anchors from the two-set 3k−4 theorem

Let d be the number of positive differences on S. There are \(2d+1\) signed differences, and \(d\ge5\). Apply the two-set integer \(3k-4\) theorem in [Grynkiewicz, Theorem A](https://arxiv.org/pdf/1911.12858#page=2) to the anchor coordinates and their negatives. When \(d\le6\), \(2d+1\le13\) is below the uniform threshold \(3\cdot6-4=14\). When \(d=7\) and S is not centrally symmetric, \(2d+1=15\) meets the two-set nontranslate threshold \(3\cdot6-3=15\): S and its negative are translates of each other precisely in the centrally symmetric case. The resulting progression has at most \((2d+1)-6+1=2d-4\) terms.

For clarity this theorem is only invoked over integers. Normalize the real anchor endpoints to 0 and 1 and impose the affine equations asserting every equality between their signed differences. Consistency of this rational affine system makes rational solutions dense, by Gaussian elimination. In a sufficiently small neighborhood, the original ordering and every strict comparison between unequal differences persist. For the seven-distance nontranslate case, at least one opposite pair of anchors does not sum to 1, another strict inequality that persists. Choose rational approximants in that neighborhood, scale to integers, apply the integer theorem, and renormalize the endpoints. The approximants belong to the fixed finite set of possible endpoint-normalized configurations from progressions of at most \(2d-4\) terms, so their limit is in that same finite set. Hence we may use integer anchors
\[
  S\subseteq\{0,\ldots,m-1\},\quad \{0,m-1\}\subseteq S,\quad 6\le m\le2d-4.
\]

## 2. Finite extensions of integer anchors

Let D be the old squared distances of S and let \(q=8-d\) be the budget for distinct new squared distances. A point \(P=(x,y)\) outside the line is at any given distance from at most two anchors, since a circle meets a line in at most two points. Thus it has at least \(6-2q\) old incidences. Whenever there are two old incidences, choose their distinct anchors \(i<j\) with respective old squares \(a,b\in D\). Allow \(a=b\). Then
\[
  v=2(j-i),\quad N=j^2-i^2+a-b,\quad
  x=N/v,\quad H=av^2-(N-iv)^2=v^2y^2.
\]
Require \(H>0\); the scaled squared distance to an anchor s is \(H+(N-sv)^2\). This represents every point having two old incidences by one of finitely many exact rows. Compare these values with \(\{v^2w:w\in D\}\), retaining at most q distinct new values.

The five-distance case is the six-term arithmetic progression by Section 1, so take \(S=\{0,1,2,3,4,5\}\) and \(q=3\). If a point has exactly one old incidence, its other five incidences give at most three lengths, so some length repeats. The two tied anchors i,j force \(x=(i+j)/2\). Choosing one anchor k that has an old squared distance a now gives \(y^2=a-(x-k)^2\). This gives a finite second list, which also harmlessly includes some duplicates from the first. Every point on either list has **at least one new distance**: on this six-term progression no off-line point can have six old incidences. Indeed each consecutive pair with two old incidences has equal distances from P, since those distances are integers and their difference is strictly less than the unit gap; P cannot lie on more than one of the five perpendicular bisectors. The checker also confirms that the two lists contain no empty novel spectrum.

If a point on this progression has zero old incidences, all six anchor incidences are grouped into three pairs of equal distances, since at most three new values are available. That pairs the entire progression by reflection about x, so \(x=5/2\). Its three new squared distances are
\[
  m_0,\quad m_0+2,\quad m_0+6,\qquad m_0=y^2+\tfrac14.
\]
If all off-line points have zero old incidences, the full three-value new spectrum fixes \(m_0\) by its minimum and there are at most two points (one on each side). Otherwise some off-line point is already on a finite positive-old list, and one of its novel squares must be one of these three values. That determines \(m_0\) from a finite list by subtracting \(0,2,\) or 6. After filtering \(y^2>0\) and ensuring all three lengths are genuinely new, all zero-old points that can coexist with a positive-old point have thus been put into the finite pool too.

### Exact packing and replay

In the size-five and size-six cases, the companion integer checker identifies each unsigned candidate profile by \(X_0=2x,\ Y_0=4y^2\); the search verifies both are integers for every retained candidate. An actual solution has the profiles' anchor-novel spectra contained in some q-element subset of the union of their possible lengths (or in the whole union if smaller); this observation groups the candidate profiles without assuming all novel distances are realized on anchor edges. The checker tries both signs in each group, and refuses a subset unless the union of all new pair distances, including off-line pairs, has size at most q. Everything is exact: multiplying pair squares by four gives
\[
  (X_0-X'_0)^2+Y_0+Y'_0-2\epsilon\epsilon'\sqrt{Y_0Y'_0}.
\]
Pulling out all square factors gives either an integer or the unique \(A+B\sqrt C\) representation, with integral A,B and squarefree \(C>1\). Thus equality tests require no floating point approximations.

The seven anchor patterns with \(d\le6\) are exhaustive in Section 1. The middle columns count unsigned profiles; the last column is exact signed packing on the fixed anchors (for the possible zero-old-only AP6 case the separate upper bound is 2).

| Anchors | d | Positive-old | Added zero-old | Maximum signed off-line points |
|---|---:|---:|---:|---:|
| 0,1,2,3,4,5 | 5 | 70 | 24 | 6 |
| 0,1,2,3,4,6 | 6 | 5 | 0 | 2 |
| 0,1,2,3,5,6 | 6 | 5 | 0 | 2 |
| 0,1,2,4,5,6 | 6 | 14 | 0 | 2 |
| 0,1,3,4,5,6 | 6 | 5 | 0 | 2 |
| 0,2,3,4,5,6 | 6 | 5 | 0 | 2 |
| 0,2,3,4,5,7 | 6 | 13 | 0 | 2 |

The bound of twelve is attained by the anchors 0 through 5 and the six points with \(x=3/2,5/2,7/2\) and \(y=\pm\sqrt3/2\). Their eight squared lengths are \(1,3,4,7,9,13,16,25\).

Among the 26 integer patterns of Section 1 with d=7 (checking all such patterns, symmetric or not), the only off-line profiles occur for \(S=\{0,1,3,4,6,7\}\) and \(S=\{0,3,4,5,6,9\}\). Both are centrally symmetric. Thus a nonsymmetric seven-distance anchor set has no off-line extension. The checker also tests the isolated symmetric ratio in the next section separately.

## 3. Centrally symmetric anchors with exactly seven distances

Write the six anchors as \(-c,-b,-a,a,b,c\), and use positive gaps \(p=a,\ q_0=b-a,\ r=c-b\). The nine possibly distinct positive differences have coefficient vectors, on \((p,q_0,r)\),
\[
 (2,0,0),(2,2,0),(2,2,2),(0,1,0),(0,0,1),(0,1,1),(2,1,0),(2,1,1),(2,2,1).
\]
Seven distinct values require two identifications. Differences of these vectors can be normals of equality planes meeting the positive octant only if the normal has both signs. After removing proportional duplicates, the normals, with the number of vector pairs giving each, are
\[
 (2,-1,0)[1],\ (2,0,-1)[2],\ (2,-1,-1)[1],\
 (2,2,-1)[1],\ (2,1,-1)[2],\ (0,1,-1)[2].
\]
If all active normals are proportional, use one having multiplicity at least two. This gives one of the families \(r=2p,\ r=2p+q_0,\ r=q_0\). If two normals are independent, their cross product gives an isolated possible positive gap ratio. The positive primitive ratios are \((1,2,2),(1,2,6),(1,2,4),(1,1,1)\); only \((1,2,6)\) gives seven different values. Its integer anchors, after translation, are \(0,6,8,10,12,18\). The preceding integer algorithm gives only \(x=9,\ y^2=63\), at most two points of opposite sign.

For each continuous family rescale to \(p=1\) and put \(T=q_0/p>0\). The anchor coordinates and seven generically distinct old (unsquared) lengths are integer-linear polynomials in T. Their squares are exact polynomials. We exclude phases where two of those seven squared values coincide, because this section assumes exactly seven. An off-line point must have at least four old anchor incidences (only one new square can occur and it contributes at most twice). For every set of four anchors and every assignment of their four old squared values, compute \(v,N,H\) from the first two assignments as above. The third and fourth assignments are the equalities
\[
 H+(N-sv)^2-v^2w=0
\]
with their assigned anchor s and old squared value w. The two unchosen anchors must either include another old hit or have equal squared distances, since at most one new value is permitted. Thus we impose one of those additional polynomial equalities.

For each row, the checker uses exact integer polynomial arithmetic by a fraction-free Euclidean algorithm. It discards identically zero H and may retain other nonpositive-height profiles as an overcount. It takes the gcd of the third and fourth assignment conditions, then strips factors shared with H (height zero) or with any difference of the seven old squares (a collision), repeating the removal until the factors are gone. Constant gcds rule out a row. It also discards factors forcing \(T=0\), and polynomials with all nonzero coefficients of the same sign, which cannot vanish at \(T>0\). It takes the gcd with each of the additional conditions for the two remaining anchors. There is no row with an identically-zero polynomial after all these conditions and exclusions. Denominators from the reconstruction cause no spurious exclusions, since for \(T>0\) the chosen anchor gap is strictly positive.

Every surviving nonconstant polynomial is stored with all of its possible rational-function profiles \((N,v,H)\). At any actual phase, all simultaneous profiles are among rows whose polynomials have a common positive zero. The checker recursively takes their common gcd, cutting a branch whenever no such zero is possible by the constant or coefficient-sign test. It overcounts the profiles by adding their logged row sizes, so any upper bound returned is rigorous even if two rows specify the same point. This uses neither root approximation nor an assumption that phase roots are rational. For each family there are \(\binom64 7^4=36,015\) first-stage rows:

| Family | Rows reaching extra tests | Rows wholly ruled out by extra tests | Passing extra-test branches | Distinct surviving phase polynomials | Upper bound on unsigned profiles per phase |
|---|---:|---:|---:|---:|---:|
| \(r=2p\) | 37 | 12 | 25 | 22 | 2 |
| \(r=2p+q_0\) | 18 | 10 | 8 | 7 | 2 |
| \(r=q_0\) | 25 | 10 | 15 | 13 | 2 |

The two sides of the line at most double the unsigned bound, giving at most four off-line points in the seven-distance case.

## Replay and scope

Run [`integer.js`](integer.js) and [`symmetric.js`](symmetric.js) with Node.js 16 or later. There are no dependencies. Their separately frozen receipts report the raw coverage counts and the sharp example. The remaining eight-length scope is handled in the [companion proof](eight-distance-anchors.md).
