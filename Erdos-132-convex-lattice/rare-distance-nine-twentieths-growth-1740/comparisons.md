# Comparing a single layer of ordered triangles

Let $P$ be a set of $m$ planar test sites. Use $M\le n^2$ distinct ordered noncollinear triples as placements; they need not be disjoint. A test at a placement gives the ordered record of three squared distances. Take any subcollection of these incidences, without repetition. Fix $1\le b\le n^2$. Suppose at most $b$ ordered shapes occur up to Euclidean isometry including reflection, and for any one shape and record there are at most $2D_*$ incidences of that shape carrying that record.

**Lemma.** The number $Q$ of ordered pairs of these incidences having the same record, including identical incidences, satisfies for fixed $\varepsilon>0$
$$
Q\ll_\varepsilon MD_*
\left(m+b+(mb)^{2/3}+n^{2\varepsilon}m^{10/21}b^{19/21}\right).
\tag{1}
$$
This lemma assumes no bound on the number of tests on a line.

## 1. Equations for the different shapes

Fix the first placement. We recall the Gram description from [1712, conics §2](../rare-distance-forty-one-over-102-growth-1712/conics.md#2-a-sign-depending-on-each-triple-separately). For a triple translated to $0,p_1,p_2$, write $N=[p_1\ p_2]$, $G=N^T N$ and $g=(G_{11},G_{22})^T$. For its squared-distance record $\ell$ at $z$ put $\delta=(\ell_1-\ell_0,\ell_2-\ell_0)^T$. Then
$$
\delta=g-2N^T z,\qquad
\ell_0=F_G(\delta)=\tfrac14(\delta-g)^TG^{-1}(\delta-g).
$$
The ordered shape and the positive definite Gram matrix determine one another. The quadratic part of $F_G$ determines $G$, and $\delta$ is an invertible affine coordinate system for $z$.

No three of the polynomials $F_G$ for distinct shapes are collinear in coefficient space. Otherwise one is a strict convex combination of the two others. Add $\delta_j$, where $\delta_0=0$, to all three. Each resulting polynomial is a squared distance to anchor $j$ in its own test coordinates, nonnegative with unique zero. At the middle polynomial's zero the others must vanish. The full squared-distance record there is $(-\delta_j,\delta_1-\delta_j,\delta_2-\delta_j)$ for each shape. Doing this for $j=0,1,2$ gives all inter-anchor distances and thus congruence, a contradiction.

For each different comparing shape $G'$ its shared records at the fixed first placement have tests on the nonzero quadratic locus
$$
(F_{G'}-F_G)(g-2N^Tz)=0.
\tag{2}
$$
Distinct comparing shapes give nonproportional equations by the preceding paragraph. Hence nondegenerate real conics here are distinct and share no irreducible component. This includes positive-radius circles: no similarity exception or circumcenter order is needed. Empty and singleton loci cost at most one test each.

## 2. Why each line has at most three opposing shapes

Let a fixed real line $\ell$ be contained in the comparison locus (2). Choose any canonical ordered triple $p'_0,p'_1,p'_2$ of the comparing shape. Equating the two squared-distance differences gives an invertible affine map $z'=Tz+c$ from first to second test coordinates. For every $z\in\ell$, not just the original finite tests,
$$
|z-p_j|^2=|Tz+c-p'_j|^2\qquad(j=0,1,2),
$$
where $p_0=0$. Indeed (2) gives equality at $j=0$ and the two differences agree identically.

Parametrize $z=z_0+tu$ along the line with $|u|=1$. The quadratic coefficient in $t$ gives $|Tu|=1$. Postcompose the affine map with a Euclidean isometry taking $Tz_0+c$ to $z_0$ and $Tu$ to $u$ in its linear part. The resulting map fixes the line pointwise. Each correspondingly transformed anchor $p'_j$ therefore has the same distances on the line as $p_j$. The linear and constant coefficients in $t$ give the same orthogonal projection and the same absolute perpendicular distance, so its only possibilities are $p_j$ and the reflection of $p_j$ in $\ell$.

There are at most $2^3$ choices. Complementary choices are congruent by reflecting the entire triple in $\ell$, and the original triple is one of the resulting at most four shapes. Thus there are at most three **different** opposing shapes per line. An anchor on the line or a collinear reflected triple only reduces the possibilities. This also treats line pairs and repeated line components, one line at a time.

## 3. Incidences and the frequency cap

Take the plane curves from (2) for the at most $b$ opposing shapes at this first placement. The line components give at most $2b$ distinct lines, each counted at most three times by §2. Their incidences cost $O((mb)^{2/3}+m+b)$ by the planar point–line theorem (e.g. [1703, §6, (20)](../rare-distance-four-elevenths-manuscript-1703/rare-distances.pdf)). The empty or singleton loci cost $O(b)$. For the nondegenerate real conics, the full projective degree-two coefficient space gives a fixed five-dimensional family of bounded complexity. Use [Sharir and Zahl, Theorem 1.3](https://arxiv.org/pdf/1604.07877v1#page=5), [family definition and precise version](https://arxiv.org/pdf/1604.07877v1#page=13) ([journal](https://doi.org/10.1016/j.jcta.2017.02.006)). Its no-common-component hypothesis was checked in §1. The incidence bound is
$$
O_\varepsilon\left((mb)^{2/3}+m+b+m^{10/21}b^{19/21+\varepsilon}\right).
$$
Use $b^\varepsilon\le n^{2\varepsilon}$.

For this first placement and one first test there is only one record. For any counted opposing shape compatible with that record, there are at most $2D_*$ choices of second incidence, **by the record frequency hypothesis**, not the number of placements of that shape. The same shape as the first also contributes at most $2D_*$ per test without any comparison locus. Multiplying by the frequency bound and summing over first placements proves (1).
