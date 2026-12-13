# Removing circular comparisons and counting the other conics

## 1. Weighted incidence bounds used in both applications

Use [Sharir and Zahl, *Cutting Algebraic Curves into Pseudo-segments and Applications*, Definition 3.1 and Theorem 1.3, pp. 13–14](https://arxiv.org/pdf/1604.07877v1#page=13) ([journal version](https://doi.org/10.1016/j.jcta.2017.02.006)). For $a$ planar points and $b$ distinct algebraic curves of bounded degree in a fixed $d$-dimensional algebraic family of bounded complexity, no two sharing an irreducible component, their theorem gives
$$
I\ll_\varepsilon (ab)^{2/3}
+a^{2d/(5d-4)}b^{(5d-6)/(5d-4)+\varepsilon}
+a+b .
$$
We use $\varepsilon=1/5000$. The family dimension is unrelated to the local part size or degree scale. All conics counted by this theorem are nondegenerate with real points; distinct ones share no component. In degree two the full family has projective coefficient space $\mathbb{RP}^5$ ($d=5$). For the ellipse application we use the specific degree-eight relation proved in [concentration.md](concentration.md), giving $d=4$.

If positive integer curve weights total $W\le n^2$ and are at most $R$, apply the theorem to the sets of curves of weight at least $j$, $1\le j\le\lfloor R\rfloor$. If their counts are $b_j$, then $\sum_j b_j=W$ and $\sum_j b_j^\theta\le R^{1-\theta}W^\theta$ for $0<\theta<1$. Thus
$$
I_{\rm wt}\ll
a^{2/3}W^{2/3}R^{1/3}
+n^{2\varepsilon}a^{2d/(5d-4)}W^{(5d-6)/(5d-4)}R^{2/(5d-4)}
+aR+W .
\tag{Q1}
$$
For distinct lines the same estimate **without** the second term follows from the standard point–line bound, e.g. [1640, incidences (I1)](../rare-distance-quarter-power-growth-1640/incidences.md). None of these estimates assumes uniform multiplicity.

## 2. A sign depending on each triple separately

Take $P=Y$, $s=\lceil n^\sigma L^5\rceil$ and use all ordered triples in the [local parts](placements.md). Thus $M\asymp m s^2$. For each noncollinear placement let $c$ be its circumcenter and $r_c$ its circumradius. Among the narrow usable tests $z$, retain **one common weak order** between $|z-c|$ and $r_c$ across all noncollinear placements; keep the collinear placements' narrow usable tests unrestricted. The same sign is used for all placements but the centers are their own. This costs at most half the total mass.

Here are the comparison facts from [1693, conics §§1–3](../rare-distance-four-elevenths-growth-1693/conics.md) with the sign argument made explicit. For a triple translated to $0,u,b$, form $N=[u\ b]$, $G=N^T N$, $g=(G_{11},G_{22})^T$. For squared-distance records $\ell$, put $\delta=(\ell_1-\ell_0,\ell_2-\ell_0)^T$. In these coordinates
$$
\delta=g-2N^T z,\qquad
\ell_0=F_G(\delta)=\tfrac14(\delta-g)^TG^{-1}(\delta-g).
$$
The Gram matrix determines the ordered shape; the quadratic part of $F_G$ determines $G$. No three distinct such polynomials are collinear in coefficient space. Otherwise one is a strict convex combination of two others. For $j=0,1,2$ put $\delta_0=0$ and add $\delta_j$ to all three: each is nonnegative with unique zero at the difference coordinates of anchor $j$. The middle one's zero must then be common to all. There the squared-distance list equals $(-\delta_j,\delta_1-\delta_j,\delta_2-\delta_j)$. This for all three anchors forces congruence.

Accordingly for a fixed first placement and a different noncollinear shape $G'$, shared records have first tests on
$$
(F_{G'}-F_G)(g-2N^Tz)=0,
\tag{Q2}
$$
with nonproportional equations for distinct comparing shapes. The comparison with a second actual placement matches tests by an invertible affine map $z'=Tz+b_0$ determined by the two difference coordinates. The three squared-distance discrepancies are identical polynomials in $z$.

If (Q2) is a positive-radius circle then $T^TT-I$ is a nonzero scalar matrix. Thus $T=\mu U$ with $U$ orthogonal, $\mu>0$, $\mu\ne1$. Translate the two test planes to the respective centers of this circle and its image. For the first test radius $a>0$, centered anchors $p_j,p'_j$ satisfy
$$
|a v-p_j|^2=|\mu aUv-p'_j|^2\quad(|v|=1)
$$
for every $j$. Linear and constant parts give $p_j=\mu U^Tp'_j$ and $a^2+|p_j|^2=\mu^2a^2+|p'_j|^2$. Hence $|p_j|=\mu a$ and $|p'_j|=a$ for all $j$. These centers are exactly the two circumcenters. The two (test radius, circumradius) pairs are $(a,\mu a)$ and $(\mu a,a)$, in opposite strict orders. Neither the choice of a common weak order nor equality at a tie allows such a collision. This removes circular comparisons without a shared external center and without deleting any heavy shells.

## 3. Aggregate incidence cost

The comparisons involving a collinear placement cost $O(B)$ per placement pair by [placements §3](placements.md). The same holds for line or line-pair loci in (Q2), and empty or singleton loci are harmless. In the remaining case the comparison loci on both sides are noncircular nondegenerate conics: the affine comparison is invertible and the circular argument applies to either side. Such a conic has at most eight Euclidean symmetries, by [1693, conics §3](../rare-distance-four-elevenths-growth-1693/conics.md). Its quadratic part has distinct eigenvalues, so a preserving isometry permutes its two eigendirections. Two with the same linear part would give a preserving nonzero translation, impossible on a nondegenerate conic.

Call a shape light if its number of placements is at most $\sqrt M$. For any pair with at least one light shape, put such a shape second, allowing a factor two for order. For each fixed first placement the comparing shapes give distinct conics by (Q2). Weight them by the number of placements of that shape. Apply (Q1) with $a=m$, $d=5$, $W\le M\le n^2$ eventually, $R\le\sqrt M$. This bounds the shared-record sum per first placement by $O(M C)$ where
$$
C=1+\frac m{\sqrt M}
 +m^{2/3}M^{-1/6}
 +n^{2\varepsilon}m^{10/21}M^{-1/21}.
\tag{Q3}
$$

For two distinct shapes of multiplicities $r_1,r_2>\sqrt M$, take the first triple in canonical position. Comparison to the second shape gives a fixed conic there. The actual first-side conics are its images under the isometries sending that canonical triple to the first placements, allowing reflections. These isometries are distinct because the ordered placements are distinct, **even if their owners repeat**. Thus each conic occurs at most eight times. Apply (Q1) with $W=r_1$, $R\le8$ to get $O(r_1 C)$ incidences: after division by $r_1$, use $r_1>\sqrt M$ in each decreasing power. Multiply by $r_2$ and sum over ordered pairs of shapes. Together all contributions are $O(M^2(B+C))$.

Thus in [placements (A3)](placements.md) take $C_*=B+C$. In the contribution of $m^{2/3}M^{-1/6}$ to $Xs C_*/n$ use $M\asymp ms^2$ and [theorem (4)](theorem.md):
$$
\frac{Xs}{n}\,m^{2/3}M^{-1/6}
\ll\frac{X s^{2/3}}{\sqrt{qn}}
\ll n^{\alpha+2\sigma/3-1/2}L^{-7/2+10/3}=L^{-1/6}.
$$
For the terms $B,1,m/\sqrt M$ and the final term in (Q3), the powers of $n$ before logarithms are respectively
$$
2\alpha+\sigma-1,\quad
\alpha+\sigma-1,\quad
\alpha-\tfrac12,\quad
\alpha+\sigma-1+\frac{9-2\sigma}{21}+2\varepsilon.
$$
All are negative. This proves (A3) for the unrestricted extraction.
