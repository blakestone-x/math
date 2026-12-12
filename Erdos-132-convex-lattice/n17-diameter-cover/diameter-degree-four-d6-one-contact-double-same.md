# Six-chord one-contact crossings: no same-anchor double reveal at seventeen points

**Proposition.** In the six-chord, degree-four residual at seventeen points, a true crossing with exactly one extreme contact cannot have its two novel incidences at the same anchor. Together with the [contacting-only](diameter-degree-four-d6-one-contact-contact-only.md) and preceding noncontact-only exclusions, a surviving one-contact six-chord true crossing must have its two novel incidences at **different** anchors. The different-anchor and zero-contact cases are not disposed of here.

## 1. Profile and ratio covers

Use the [one-contact setup](diameter-degree-four-d6-one-contact-contact-only.md), orienting the arc so \(Q A_0=1\). The four labels \(p_i=P A_i\) increase in angleified order; \(q_i=Q A_i\) decrease, so an endpoint reveals the novel label at most once. Suppose \(p_m=q_m=n\). Since the \(Q A_0\) label is unit, the possible common slot is \(m\in\{1,2,3\}\). At \(P\), take an increasing triple of old tags and insert \(n\) in slot \(m\); at \(Q\), take an increasing pair of old tags, insert \(n\) at near-to-far index \(3-m\), and append the unit label before reversing into anchor order. Use the ten gap-order chambers, exact Fourier–Motzkin projection, and strict angle contraction inequalities of the cited one-contact proof. For each available old \(p_i\le s_i\) with \(i>0\), the same rotor inequality \(p_0+s_i>\delta\) applies; \(p_0\) is always old in this slice.

The shared-span arguments now include the **novel** tag as a shared angle value, ordered by its slot in \(P\)'s label list. For each shared pair the strict radius sign again fixes the sign of the span difference \(W\), with equality requiring \(W=0\). The inverse-derivative dominance test in the \(r_Q\le r_P\) branch remains valid, including when \(p_i=q_k=n\): if \(g=\delta-s_i-s_k\ge0\), monotone contact dominance at the same near-offset would give \(q_k>p_i\), contrary to equality. When \(g\)'s sign is not fixed on the base polygon and a label comparison \(q_k\le p_i\) follows from equal tags or two old tags, add \(g<0\) to that branch. The exact treatment of lower-dimensional equal-radius phases is unchanged: the closed weaker-radius branch covers them if present; otherwise explicitly intersect \(W=0\) with this branch's remaining inequalities, retaining a segment or point if compatible with all strict requirements.

## 2. Exact support geometry

In diameter coordinates \(P=0,Q=1\), all anchors are above the real axis and \(O\) is below. Three anchors are completely specified in terms of the three gaps using their two known squared distances. Recover \(VO\) and every \(VA_i\) using \(B=A_0\) and the furthest completely known anchor as \(B'\), as in the [one-contact support checks](diameter-degree-four-d6-one-contact-contact-only.md#3-a-direct-exact-support-test). The remaining anchor lies on the perpendicular bisector of \(PQ\); directly require
\[
 2\operatorname{Re}(VA_m\,\overline V)=|V|^2.
\]
Its two squared distances must be common and in the recovered novel-angle box, and both radial labels must lie in the resolved eight-label palette. When \(m=3\), the redundant full-span reconstruction uses \(A_3=1/2+i\sqrt{S_n-1/4}\), where \(S_n=2-2\cos n\) is interval-enclosed. At least one interior anchor has two old nonunit tags, yielding \(1<2\ell_\delta<2\delta\); hence the same closed scale range \([1/2,22/21]\) covers all physical supports. Directed exact intervals are used throughout, and all unresolved cells are hard replay failures.

## 3. Three certified palette boundaries

Three interval boundary tests use the assumption of at least seventeen points, not additional angular pruning. They suffice where an arc gap collapses in the closed phase cover.

* **Two tiny labels.** If \(\ell_x,\ell_z\le1/4\) and all other lengths are at least \(3/4\), relation by a short distance is an equivalence relation: a two-step path of short lengths cannot reach a large length. There are at most three primary classes, since four representatives with all lengths at least \(3/4\) are impossible in the plane at diameter one. A convex quadrilateral has an angle at least \(90^\circ\), so the opposite side of that angle is at least \(3\sqrt2/4>1\); a point inside a triangle gives an even larger angle, and collinear cases only strengthen the bound. Within each class the two-distance bound is five, giving at most fifteen points.

  The standalone exact certificate for the two-distance bound scales the two squared distances to \(1,t\), \(t>1\), and checks all \(2^{15}\) possible assignments on six points. For a four-point subset with squared distances \(a,b,c,d,e,f\) in lexicographic pair order, the doubled Gram matrix for three planar difference vectors has diagonal \(2a,2b,2c\) and off-diagonal \(a+b-d,a+c-e,b+c-f\); its determinant vanishes. The checker divides each of 64 possible polynomial determinants in \(\mathbb Q[t]\) completely into factors. Only \(t^2-4t+1,t-3,t^2-3t+1,t-2\) have a real root \(>1\), and these are pairwise coprime (both quadratics are irreducible over \(\mathbb Q\)). No assignment retains a common eligible factor across the fifteen four-point restrictions.

* **Three tiny labels at two scales when \(z\) dominates.** The live profile is \(p=(z,y+z,n,\delta)\), \(q=(\pi/3,\delta,n,x+y)\). Require \(x,y\le 1/1000\), \(\sin z\ge1/2\), short lengths \(\ell_x,\ell_y,\ell_{x+y}\le1/4\), every other length at least \(3/4\), and \(r_P\le1/250\). That last gate is checked directly or via the sector inequality \(r_P(2\sin\delta-1)<1-S_z\), with positive coefficient. To see it, the argument of \(P\) from the first ray is in \((\delta-\pi/2,0)\) because \(P A_3<1\), giving \(\cos\arg P>\sin\delta\); expand \(S_z=P A_0^2\) using \(r_P<1\).

  The first \(P\) mean angular slope is \(y/x\), so \(y/x\le r_P/\sin z\le1/125\), by \(\lambda'=r_P\sin\theta/\sin\lambda\). With \(a=\ell_y,b=\ell_x,c=\ell_{x+y}\), this implies \(a/b<1/100\), using \(\ell_x\ge (999/1000)x\). Also \(0.95a<c-b<a\): integrate \(\cos(t/2)\) over the chord-length increment from \(x\) to \(x+y\), using \(\cos((x+y)/2)>0.95\) for the lower bound and the strictly larger integral from \(0\) to \(y\) for the upper bound. The [aligned two-scale clustering lemma](diameter-degree-four-d6-one-interior-reveal.md#4-boundary-refinements-when-y-dominates) applies with these \(a,b,c\). It gives at most four points per primary class, hence at most twelve. Its proof uses only the quoted inequalities on the lengths, not which arc gaps or labels produced them.

* **One tiny label and two separated bands.** Here \(\ell_z\le1/4\), the squared labels \(S_x,S_y,S_{y+z}\) lie within \(1/200\) of \(267949/10^6\), and the squared labels \(S_{x+y},S_\delta,S_n,1\) lie within \(1/200\) of \(1\). For \(S_n\), the code only needs the lower bound since the actual squared diameter is \(1\). Short-distance classes are again equivalence classes, as \(2\cdot(1/4)\) is below the least medium length. Within each class the only length is the tiny one, allowing at most three points. Among class representatives the standalone band replay rules out six: for each of 64 band assignments to a four-point subset, outward rational intervals for the same doubled Gram determinant leave 28 possible assignments. None of the \(2^{15}\) band assignments on six points agrees with all fifteen local tests. Thus there are at most five classes and at most fifteen points.

## Replay

| Common novel anchor | Raw contraction profiles | After rotor | Order/span exclusions | Exact interval closures |
|---|---:|---:|---:|---:|
| \(A_1\) | 3 | 1 | 0 | 1 |
| \(A_2\) | 265 | 163 | 59 | 104 |
| \(A_3\) | 27 | 2 | 0 | 2 |
| Total | 295 | 166 | 59 | 107 |

There are 124 checked radius branches and 18,514 exact cells, at maximum depth 33. The three size gates close 28, 11, and 23 cells respectively. No later-point extension count is used. The checker requires only the Python 3 standard library:

`python diameter-degree-four-d6-one-contact-double-same.py | diff -u diameter-degree-four-d6-one-contact-double-same-replay.txt -`
