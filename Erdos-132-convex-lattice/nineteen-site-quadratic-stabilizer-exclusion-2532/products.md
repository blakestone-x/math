# Products within a Gram net

All notation and the moment gates are in [the main file](theorem.md). We use the selected parameter sets obtained in [Gram nets](geometry.md). The map $f\circ g$ is the entrywise product of **label rows**, not composition of matrices.

## 1. A common vanishing space

First assume $b_2\ne0$. Work in $F_+$. Let $N\subset W$ be the seven-dimensional radical of $R(\lambda^{\circ2})$. Choose a three-dimensional complement $Y\subset W$, so the form $C(\lambda^{\circ2})$ is nonsingular on $Y$. Put
$$
       Z=\{w\in\ker\pi_+: C(\lambda^{\circ2})(w,Y)=0\}.
$$
Then $N\subset Z$ and $\pi_-(Z)=\mathbb C^4$. For the latter, first lift any prescribed second coordinate block with first block zero by joint surjectivity, then subtract a member of $Y$ to kill its three pairings.

For each selected $f\in F_+$, the difference
$$
                 f^{\circ2}-\beta_f\lambda^{\circ2}
                      \ \in\ F_+\oplus F_-,\qquad \beta_f\ne0, \tag{1}
$$
has zero full action on $W$. Hence $C(f^{\circ2})$ pairs $Y$ with $Z$ to zero, and its restriction to $Y$ is nonsingular. On $\ker\pi_+$, formula (3) of the main file factors this form through the three-dimensional space $\operatorname{Sym}^2 U_f^*$ by $M_{ff}$. Thus $M_{ff}(Y)$ is that entire space, the pairing there is nonsingular, and
$$
                   M_{ff}(Z)=0,\qquad C(f^{\circ2})|_Z=0. \tag{2}
$$
The same holds for $\lambda$. Applying (2) of the main file to (1) on $Z$ shows that its $F_-$ component is zero: $\pi_+$ vanishes and $\pi_-$ is onto. This proves
$$
                f^{\circ2}\ \in\ F_++\mathbb C\lambda^{\circ2}
                      \quad\text{for every selected } f\in F_+. \tag{3}
$$

For the other gate $b_2=0$ use $Z=W$. Then $M_{ff}(Z)=0$ and $R(f^{\circ2})=0$ for every selected row of either sign, directly by the main file.

## 2. Extension to products

We claim the following two alternatives, according to which gate holds.

* If $b_2\ne0$, all products of two rows in $F_+$ belong to $F_++\mathbb C\lambda^{\circ2}$.
* If $b_2=0$, all products within $F_+$, and all products within $F_-$, have zero compression to $W$.

For the six points in the four-triples configuration the claims already follow: their symmetric squares span the full symmetric square, and the entrywise product is symmetric bilinear. Below we need only the rotating and four-point configurations. For these nets [Gram nets](geometry.md) shows in particular that there is no member of rank one.

Here is a sufficient criterion for a selected pair $f,g$ in one group (the first group in the nonzero case). Suppose the map
$$
                          M_{fg}|_Z: Z\to U_f^*\otimes U_g^*
$$
has rank at most one. The two trace terms of (3) of the main file vanish on $Z$ by §1. Thus $C(f\circ g)|_Z$ has rank at most one. In the zero gate, the compression space on $W=Z$ has no nonzero form of rank one. This gives the claim for this pair.

In the nonzero gate the same reasoning on $N\subset Z$ gives $C(f\circ g)|_N=0$, since no nonzero form there has rank one. Its kernel statement from §3 of the main file then gives
$$
                    f\circ g=\alpha\lambda^{\circ2}+x_++x_-,
                    \qquad x_\pm\in F_\pm .
$$
On $Z$ only the $x_-$ term survives, and its restriction has rank $\operatorname{rank}\Gamma(x_-)$ by surjectivity. No rank-one member exists, so $x_-=0$, proving the criterion.

It remains to show that the squares and products covered by this criterion span all products in the relevant group. For $w\in Z$ the symmetric form $M_\pm(w)$ on the four-dimensional dual coordinate space vanishes on $U_f\times U_f$ for every selected support in that group. We work over $\mathbb C$.

**Three pairwise complementary supports.** This includes the rotating case and the four-point graph of degree three. Choose two supports $A,B$ as a direct sum. The symmetric form has zero diagonal blocks and an off-diagonal two-by-two matrix $D$ giving its pairing on $A\times B$. A third support is the graph of an invertible map $L:A\to B$, so $DL$ is skew-symmetric. Since such two-by-two matrices have dimension one, the whole symmetric form varies in a space of dimension at most one. Every restriction $M_{fg}|_Z$ has rank at most one.

**Four-point graph of degree two.** This graph is a four-cycle. Choose adjacent (complementary) $A,B$. One other support is disjoint from $B$ but meets $A$ in a line, so is the graph of a rank-one map $L:A\to B$. The last support is similarly the graph of a rank-one map $J:B\to A$. Thus $DL$ and $J^{\mathsf T}D$ are skew-symmetric of rank at most one, hence zero. The pairing factors through
$$
                        (A/\operatorname{im}J)\times
                        (B/\operatorname{im}L),
$$
again leaving at most one dimension.

**Four-point graph of degree one.** The graph is a matching. For any noncomplementary pair, the distinct two-spaces $U_f,U_g$ meet in a line. The restriction to $U_f\times U_g$ vanishes when either argument belongs to the intersection, since both diagonal restrictions vanish. It factors through two one-dimensional quotients, so the criterion applies to all four noncomplementary pairs. Label the matching $12,34$. Since no three parameter points are collinear,
$$
                         f_4=a f_1+b f_2+c f_3,\qquad abc\ne0 .
$$
The known products $f_1\circ f_4,f_1^{\circ2},f_1\circ f_3$ therefore give $f_1\circ f_2$ as well. We have all six basis products on $f_1,f_2,f_3$, as required.

These arguments prove both claims, using the analogous support statements for the second group in the zero gate.

## 3. Excluding the nonzero gate

Consider the nine coefficient columns in $K^3$ from the main file together with the origin. These are ten distinct points, because evaluation at the physical parameter gives distinct values including zero. Their polynomial evaluations of total degree at most two have dimension at most five over $\mathbb C$: the three coordinate rows span $F_+$, the products add at most the one direction $\lambda^{\circ2}$ by §2, and we add the constant row. Linear and homogeneous quadratic evaluations extend by zero at the origin.

Choose an affine basis of four of these points including zero; this is possible since the coefficient columns span $K^3$. Write the four affine barycentric coordinates as $b_0,\ldots,b_3$ with sum one. The six pairwise products $b_i b_j$ for $i<j$ vanish at the four basis points. Since evaluation there already has rank four on constants and affine-linear functions, these six products on the ten points span a space of dimension at most one. Thus their vectors of values at the six remaining points are all proportional and nonzero: the zero vector would mean at most one nonzero barycentric coordinate, hence a basis point.

The support of such a vector determines which barycentric coordinates are nonzero. With at least three nonzero coordinates, taking ratios of products sharing a third coordinate determines all their ratios, then their sum fixes the point. This would violate distinctness. Therefore all six remaining points lie on the same affine line through two basis points, with barycentric support exactly that pair.

If this line passes through the origin, the eight points on it are in a one-dimensional $K$-space, contributing rational rank at most two, and the two others give at most two more dimensions. Otherwise those eight are in the $K$-span of two vectors, contributing rational rank at most four, while of the last two points one is zero. Either way the rational rank is less than six, contradicting the coefficient spanning property. This excludes $b_2\ne0$.

## 4. The zero gate when two lines do not suffice

By §2 all products within a group have zero compression. Thus the cross products of selected rows from the two groups span the three-dimensional compression space. Each compression is either zero or a nonzero multiple of one of the three projections $P_2,P_A,P_B$ from the main file. Denote the ranges by $E_2,E_A,E_B$. Restrict the compressed **operators** to $E_A\oplus E_B$. The values are then zero or on two fixed independent axes, those of $P_A$ and $P_B$, and both axes must occur.

Suppose neither selected projective set is covered by a union of two lines. For any fixed selected $f$ in the first group, the linear function of $g\in F_-$ given by the two surviving coefficients has rank at most one. Otherwise the selected second set must lie in the union of the two distinct projective kernel lines of the coefficients. Each nonzero row of this table therefore uses a single axis, and vanishes at most on one projective line in the second group. The same statement holds for columns. Any two nonzero rows share a column in which neither vanishes, since two lines do not cover the second set. They must then use the same axis by the column statement. This contradicts the requirement that both axes occur.

This covers the rotating family and the six selected points with four triples. The remaining four-point table in the zero gate is treated in [Four by four](colors.md).
