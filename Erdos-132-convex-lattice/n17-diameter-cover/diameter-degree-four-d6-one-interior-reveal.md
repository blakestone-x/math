# Six-chord double contacts: a single interior novel reveal cannot extend to seventeen points

**Proposition.** In the degree-four, six-chord case of the seventeen-point Erdős–Pach reduction, let \(P Q\) be a true crossing with both opposite extreme contacts. It is impossible that exactly one of its two endpoints has a novel arc incidence and that incidence is to one of the two interior anchors. This excludes the single-interior-reveal slice; it does not address a single near-extreme reveal, two reveals, or supports without two contacts.

The setup and shared-spectrum notation are in [the degree-four structural reduction](diameter-degree-four-structure.md), [the all-old exclusion](diameter-degree-four-d6-all-old.md), and the [novel profile ledger](diameter-degree-four-d6-novel-profiles.md). Write the increasing angular gaps \(x,y,z\), orienting \(x<z\), let \(\delta=x+y+z<\pi/3\), and write \(\ell_u=2\sin(u/2)\) for a chord length and \(S_u=\ell_u^2\). We use angle labels \(x,y,z,x+y,y+z,\delta\) for the six old short labels and \(n\) for the single novel angle label. For \(P\), read incidences in arc order \(A_0,A_1,A_2,A_3\); for \(Q\) increasing order is reversed. In the specific patterns below the \(Q\) labels are listed **directly in anchor order**.

## 1. Exact profiles and support tests

Filter the [three-phase profile ledger](diameter-degree-four-d6-novel-profiles.md#1-the-shared-novel-angle-and-exact-projection) to both contacts and one interior novel tag. There are 166 strict-contraction profiles. The two near values are old. If they are equal, the opposite units give symmetric reversed pairs, and [the symmetric-support theorem](diameter-degree-four-d6-symmetric.md) excludes extension to seventeen. This disposes of 34 profiles; the other 132 are exactly the asymmetric slice tested below.

In diameter coordinates \(P=0,Q=1\), if the two near labels are \(\alpha,\beta\), the extreme anchors have coordinates
\[
 A_0=1-e^{-i\alpha},\qquad A_3=e^{i\beta}.
\]
As in [the double-contact certificate](diameter-degree-four-d6-double-contact-old.md), \(\delta>\pi/5\), and the oriented arc is clockwise. Put \(D=2-2\cos\delta\), \(V=e^{-i\delta}-1\), \(\Delta=A_3-A_0\). The center and two interior anchors follow from
\[
 VO=A_0V-\Delta,\qquad VA_i=A_0V+\Delta(e^{-is_i}-1),
 \quad(s_1,s_2)=(x,x+y).
\]
We test the chord equation, the known anchor incidences, their coordinate-difference identity when both are known, the side tests, and the two radial squared values against the palette. The novel squared value is recovered from the missing incidence itself and constrained between its two known neighbours in the increasing list. All squared identities can be tested in numerator form after multiplication by \(D\). The closed gap-ratio polygons are triangulated, and \([3/5,22/21]\) covers the scale. The interval arithmetic uses the outward-rounded integer arithmetic and alternating sine/cosine Taylor bounds from the prior certificates.

## 2. Rigorous enlargement tests on regular cells

Narrowed valid-looking cells do not count as proof of support existence and need not have their exact roots solved. Instead use the complete eight-label palette in interval form to bound their possible extensions. Pick from \(O,A_0,\ldots,A_3\) a reference \(B=(B_X,B_Y)\) whose vertical coordinate interval omits zero; otherwise make no deduction by this test. For each assignment of squared labels \(a,b,c\) to the distances from \(P,Q,B\), its possible coordinates obey
\[
 X=(a-b+1)/2,\qquad
 Y=(a-c+|B|^2-2 B_X X)/(2B_Y).
\]
This gives a unique point for each physical realization of the cell and each of the 512 assignments. The checker takes outward-rounded quotients only with denominators separated from zero. It rejects an assignment if the proposed norm interval is disjoint from \(a\), or if a squared distance to another reference is disjoint from every palette interval. Overlapping intervals are merely inconclusive and are counted conservatively. If fewer than ten assignments survive, the seven-reference support cannot be extended to seventeen points anywhere in that cell. This enables exact exclusions even near genuine crossing-support roots.

## 3. Boundary refinements when \(z\) dominates

The necessary derivative inequalities below are used only in the named profiles in the chamber \(x<y<z,\ z>x+y\). For an endpoint of radius \(r<1\), its angleified incidence function \(F\) satisfies for an interval where its minimum value is \(\lambda>0\)
\[
 F'(\theta)\le r/\sin\lambda,\qquad
 F'(\theta)^2\ge 1-\tfrac43 A-A^2/S,
 \quad A=(1-r^2)/2,\quad S=\sin^2\lambda .
\]
The derivative is taken in the increasing deviation direction. The second bound follows directly from \(F'^2=1-2A/(1+\cos F)-A^2/\sin^2F\). In particular, a consecutive-gap mean slope can be substituted for \(F'\) at some point by the mean value theorem.

* For \(P=(z,n,y+z,1)\) and \(Q=(1,\delta,y+z,x+y)\) the increasing change of \(P\) over the first two gaps together is \(y/(x+y)>1/2\), so \(r_P>\sin z/2\).
* For \(P=(y+z,n,\delta,1)\) and \(Q=(1,\delta,y+z,x+y)\), write \(S=\sin^2(y+z)\). The \(P\) mean slope from \(A_0\) to \(A_2\) is \(x/(x+y)\). Either \(r_P\ge\sqrt S/4\), or this slope is below \(1/4\), so the \(Q\) mean slope \(x/y\) from \(A_2\) to \(A_1\) is below \(1/3\). In the latter case \((4/3)A_QS+A_Q^2>(8/9)S\).
* For \(P=(x,y,n,1)\), with \(Q=(1,\delta,y+z,x+y)\) or \(Q=(1,\delta,y+z,z)\), contraction gives \(y<2x\) and therefore \(r_Q>\sin(y+z)/2\) from \(Q\)'s same mean slope. A second estimate rules out the limit \(r_Q\to1\). In counterclockwise \(O\)-centered coordinates take \(A_0=1\), \(A_1=e^{ix}\), and write \(q=Q-O\). The unit sides \(Q P,Q A_0\) and chord \(P A_0=\ell_x\) imply \(P=Q+e^{-ix}(A_0-Q)\). The positive rotation has positive imaginary part, whereas \(P\) lies below the first ray; the negative sign is forced. Thus
\[
 R=\ell_y/\ell_x=|2\cos(x/2)-e^{-ix/2}q|.
\]
Since \(y>x\), the sine-over-angle inequality gives \(x/y<1/R\). Therefore the lower derivative bound for \(Q\) also implies
\[
 (1-4A_Q/3-A_Q^2/S)R^2<1,\qquad S=\sin^2(y+z).
\]
The implementation clears all denominators using \(D\) and tests this via interval multiplication. In diameter coordinates the numerator of \(\operatorname{Re}(e^{-ix/2}q)\) when multiplied by \(D\) is \(\operatorname{Re}(-V(O-Q)\overline\Delta\,e^{ix/2})\): the counterclockwise \(O\)-centered orientation is the conjugate of the clockwise diameter arc.

## 4. Boundary refinements when \(y\) dominates

Only apply the clustering bounds in the selected profiles in chamber \(x<z<y\), and only inside cells whose intervals establish the stated numerical gates. Every large label has length at least \(3/4\); every small one has length at most \(1/4\). Short-distance adjacency is an equivalence relation, since two short steps cannot reach the large range. There are at most three resulting **primary clusters**. Indeed, four representatives all pairwise at least \(3/4\) in a unit-diameter set are impossible: a convex quadrilateral has an angle at least \(90^\circ\) giving an opposite chord at least \(3\sqrt2/4>1\), while a point inside a triangle has two other points subtending an angle at least \(120^\circ\) and gives a longer opposite chord. Collinear cases are no harder.

The program uses two small metric certificates, also checked exactly in its replay:

1. A planar set on at most two distances has at most five points. On a proposed six-point set, label its 15 squared distances by \(1,t\), where \(t>1\) after scaling. For every four-point subset the doubled three-vector Gram determinant vanishes. The 64 possible labelled determinant polynomials have four eligible irreducible factors with a root \(>1\). All 32,768 assignments on six points have empty intersection of eligible factors across the four-point subsets. A one-distance set is equilateral and has at most three points.
2. Four points cannot have **all** six squared distances, after scaling, within \(1/50\) of \(1\) or \(4\). For every one of the 64 assignments to exact centers \(1,4\), expand the doubled Gram determinant in the six perturbations. Its integer constant is nonzero, and the sum of the absolute nonconstant coefficients times \((1/50)^{\rm degree}\) is smaller than the absolute constant, as checked exactly.

The tested cases are as follows.

* If \(P=(x,z,n,1)\) and \(Q\)'s tags are \((1,\delta,x+y,y)\) or \((1,\delta,y+z,x+y)\), and the novel tag is also large, there are only two small labels \(x,z\). Hence each primary cluster has at most five points, and the total is at most fifteen.
* For the remaining cases the small labels are \(a=\ell_x,b=\ell_z,c=\ell_n\). The interval gates additionally require \(x,z\le1/1000\), \(\sin y\ge1/2\), and the specified endpoint radius at most \(1/2000\).

  - If \(P=(x+y,y+z,\delta,1)\), \(Q=(1,\delta,n,z)\), and \(r_P\le1/2000\), the first \(P\) mean slope gives \((z-x)/x\le r_P/\sin y\le1/1000\). The unit triangle at \(P\) rotates \(A_3\) to \(Q\) by angle \(+z\) (when \(A_3=1\), the negative sign puts \(Q\) below its spoke). Comparing with the corresponding unit-circle rotation gives \(|c-\ell_{2z}|\le r_P b\). Therefore the small squared labels divided by \(b^2\) lie in the certified \(1/50\) neighborhoods of \(1,4\).
  - If \(P=(u,n,\text{old},1)\) with \(u=x\) or \(z\), and \(Q=(1,\delta,y+z,x+y)\), and \(r_Q\le1/2000\), the last \(Q\) mean slope gives \((z-x)/z\le1/1000\). The unit triangle at \(Q\) similarly rotates \(A_0\) to \(P\) by angle \(-u\), giving \(|c-\ell_{u+x}|\le r_Q\ell_u\). Again the small squared labels divided by \(b^2\) fall within \(1/50\) of \(1,4\). In both runs of this binary argument \(x/z>999/1000\); the sine-over-angle and elementary Taylor inequalities give \(\ell_x/b>999/1000\) and \(1.997<c/b<2.001\). Then each primary cluster has at most three points.
  - With \(P=(u,n,\text{old},1)\) as above but \(Q=(1,\delta,x+y,y)\), and \(r_Q\le1/2000\), the last \(Q\) mean slope gives \(x/z\le1/1000\), and hence \(a/b<1/500\). If \(u=x\), the two still smaller labels \(a,c\) satisfy \(|c-\ell_{2x}|\le r_Q a\), so their ratios to \(a\) are close to \(1,2\) with the same binary certificate. Inside each primary cluster they form **secondary clusters**, with exactly \(b\) between different clusters. There are at most three secondary clusters. At most one can have two or more points: if two vertices of one cluster have separation below \(b\), their two common radius-\(b\) circle intersections have separation greater than \(b\) and cannot both be in a second (small) cluster. Each secondary cluster has at most three points by the binary certificate, so each primary cluster has at most five.
  - In the last case \(u=z\), the secondary small distance is \(a\) alone. The two larger distances \(b,c\) satisfy \(0.95a<c-b<a\). To see this, put \(q=Q-O\) in the \(O\)-centered frame \(A_0=1\). Then \(\operatorname{Re}q=r_Q^2/2\) because \(|Q-A_0|=1\), and \(P=Q+e^{-iz}(1-Q)\) as above. Expanding \(|P-A_1|^2\) gives
\[
 c^2=\ell_{x+z}^2-ab\bigl(r_Q^2\cos((x+z)/2)+\ell_{x+z}\operatorname{Im}q\bigr).
\]
Thus \(c\le\ell_{x+z}<b+a\); also
\[
 \frac{c^2-b^2}{ab}
 \ge 2\cos(z/2)-r_Q^2-\ell_{x+z}r_Q >1.999,\qquad
 \frac{c+b}{b}<2.002
\]
by the gates. These imply \(c-b>0.95a\).

In this last two-scale case there are at most three secondary clusters, because their representatives are mutually at least \(b\) apart in diameter at most \(c<1.01b\). If \(U,V\) are in one subcluster with length \(a\) between them, and \(W\) in another, the absolute cosine between \(V-U\) and \(W-U\) is either less than \(0.005\) or greater than \(0.93\). The equal cross-length case gives \(a/(2|W-U|)\); the unequal case has absolute cosine at least \(((c-b)(c+b)-a^2)/(2ac)>0.93\). Two unit directions satisfying either of these alternatives relative to one fixed direction cannot have mutual cosine between \(0.45\) and \(0.55\): both near perpendicular or both near parallel give absolute cosine greater than \(0.55\), and a mixed pair gives absolute cosine below \(0.45\). By the cosine law any triangle with edge lengths in \([b,c]\) has every cosine between \(0.45\) and \(0.55\). Thus with three subclusters none can contain a pair, by considering representatives of the two other clusters. With exactly two subclusters neither can contain an equilateral triangle of side \(a\), by comparing two triangle-side directions at a vertex to a representative of the other cluster. Each primary cluster therefore has at most four points in this last case. All the cluster alternatives give fewer than seventeen points in all.

## 5. Replay scope

The exact replay exhausts the 166 checks stated above, visiting 156,687 interval cells at maximum depth 43 on the asymmetric profiles. An interval cell is discarded by a violated support condition, by the bound of fewer than ten possible extensions, or by one of the rigorous boundary refinements; a cell at the depth limit without such a check is declared a failure. No floating-point value or numerical root assumption is used. Counts of asymmetric rows closed by chamber are \(32,20,15,7,58\); symmetric exclusions by the previous theorem are \(10,4,5,1,14\). The code regenerates the profile counts and performs both small-cluster determinant certificates.

**Replay.** Python 3 and SymPy 1.14 (only the small-cluster certificate uses SymPy):
`python diameter-degree-four-d6-one-interior-reveal.py | diff -u diameter-degree-four-d6-one-interior-reveal-replay.txt -`.
