# Three rational relations among planar squared distances

**2697.** Let $n$ distinct sites in the Euclidean plane determine $d$ distinct positive distances. Let $\lambda=(\lambda_1,\ldots,\lambda_d)$ be the list of their **squares**. Put
$$
       L=\operatorname{span}_{\mathbb Q}\{\lambda_i\},\qquad
       s=\dim_{\mathbb Q}L,\qquad r=d-s .
$$
Thus $r$ is the dimension of the space of rational linear relations on the squared distances. There is no constraint on the sum of coefficients.

**Theorem.** If $r=3$, then
$$
    n\le 2d+1\quad\text{for }s\ge7,\qquad
    n\le 2d+2\quad\text{for }s=6 .
$$

**Corollary.** In either of the ranges
$$
  d\ge10,\quad n\ge2d+2,
       \qquad\text{or}\qquad
  d=9,\quad n\ge21,
$$
every such set has $s\le d-4$. Indeed the theorem excludes $r=3$, and [2691][f] excludes $r\le2$: its two alternatives both have $n=2d+1$. In particular twenty-one sites with nine distances have squared-distance rank at most five; twenty-two sites with ten distances have rank at most six.

No multiplicities, convexity, field of definition or diameter graph are assumed. These are restrictions on any potential [Erdős–Pach #132](https://www.erdosproblems.com/132) failure in these ranges, not an exclusion of all failures. The upper bounds are not claimed sharp.

**Background and proof strategy.** We use the affine-kernel and field lemmas of [2496, §§1–2][a]. [2506][b] proved the odd polygon bound at exact defect two, including the regular 25-gon exception; [2510][c] treated the even boundary at larger ranks. [2691][f] unifies the cases through defect two and independently rederives the defect-two result of 2506. The rank-four circle argument is from [2506, §5][b]. We use methods from [2520][d] (nonfield descent and moments) and [2565][e] (projective label directions, Schur corrections and quadratic evaluations), both of which concern particular nineteen-site problems. We rederive what is needed with varying $s$ and $n$; their nineteen-site conclusions are not extrapolated. We also use the projection estimate of [2691, §2][f]. The proof below includes the projective quadrangle test, a reduction of the three-direction case by pure moments, and a small-support argument for the most deficient projections. No historical priority claim is made.

## 1. Affine weights, full actions and moments

Assume for contradiction $r=3$ and either $s\ge7,\ n\ge2d+2$, or $s=6,\ n\ge2d+3$. A line contains at most $d+1$ sites by counting from an extreme site. In particular the sites $p_a$ are noncollinear. Put
$$
 \mathcal H=\mathbf 1^\perp\subset\mathbb Q^n,\quad
 \mathcal T w=\sum_a w_a p_a,\quad V=\mathcal T\mathcal H,\quad W=\ker\mathcal T,
 \quad v=\dim_{\mathbb Q}V,\quad q=\dim_{\mathbb Q} W .
$$
Polarization puts $V\cdot V\subset L$, so pairing with two independent differences gives $v\le2s$. Write $e=2s-v$. By [2496, part 1][a] at $r=3$,
$$
 7+e\le q=n-1-2s+e\le13,\qquad
 q\ge8+e\ \text{if }s=6.                                    \tag{1}
$$
In particular $v\ge2s-6$ and $v\ge7$ (use the stronger bound in (1) for $s=6$).

Let $A_l$ denote the zero-diagonal adjacency matrix of label $\lambda_l$. For a row of weights $c$ define a symmetric bilinear form on $\mathcal H$, extending scalars as needed, by
$$
                  C(c)=\left.\sum_l c_l A_l\right|_{\mathcal H\times\mathcal H}.
$$
All forms, including over $\mathbb C$, are bilinear, not Hermitian. The $s$-dimensional space $\mathcal F$ of rows $(f(\lambda_l))_l$ for rational-linear $f:L\to\mathbb Q$ gives forms killing $W$ against all of $\mathcal H$: on rational weights the second-power identity is
$$
               C(\lambda)(w,u)=-2\mathcal T w\cdot\mathcal T u .
$$
Applying $f$ when $w\in W$ proves the assertion. On the **three-dimensional** label quotient modulo $\mathcal F$, the maps
$$
 T(c)=C(c)|_{W\times\mathcal H}:W\to\mathcal H^*,
 \qquad R(c)=C(c)|_{W\times W}:W\to W^*
$$
are therefore well-defined. We call them the full action and compression. The row $-\mathbf1$ represents the dot product, so its full action is the usual inclusion under the dot-product identification. Write
$$
 b_j=[\lambda^{\circ j}],\quad D_j=C(\lambda^{\circ j}),\quad
 T^{[j]}=T(b_j),\qquad R^{[j]}=R(b_j),\qquad j\ge1,
$$
where powers are coordinatewise. The positive powers span the label space by Vandermonde. We have $b_1=0$.

Here are the precise moment facts used below (compare [2520, §1][d]). Identify the physical sites with complex numbers $z_a$. For a real subspace $U\subset W_{\mathbb R}$ let
$$
 M_{i,j}(w)=\sum_a w_a z_a^i\bar z_a^j,\qquad
 \mathcal M_l(U)=\{w\in U:M_{i,j}(w)=0\ \text{when }i+j<l\}.
$$
Write $W_l=\mathcal M_l(W_{\mathbb R})$. Thus $\mathcal M_2(U)=U$. Call $\dim \mathcal M_l(U)-\dim \mathcal M_{l+1}(U)$ the jump at $l$, and call $j$ a pivot on $U$ if $T^{[j]}|_U$ is not in the span of its predecessors as maps into $\mathcal H^*$. For $w\in \mathcal M_l(U),\ l/2<j\le l$, put $u_a=w_a|z_a|^{2(l-j)}$. Then $u$ has sum zero, $D_k(w,u)=0$ for $k<j$, and
$$
  (-1)^l D_j(w,u)
    =\sum_{\substack{i+t=l\\i,t\le j}}
               \binom ji\binom jt |M_{i,t}(w)|^2 .             \tag{2}
$$
Indeed in the expansion of the distance power times the radial weight, each site degree must be at least $l$ for a nonzero pairing. At power $j$ both degrees must be exactly $l$, leaving the indicated conjugate products.

* At $j=l$, the restriction of $D_l$ to $\mathcal M_l(U)$ has rank equal to the jump, with radical $\mathcal M_{l+1}(U)$. If all powers compress to scalar multiples of the dot product on $U\ne0$, a single jump has size $\dim U$: the first nonzero compression is invertible and the preceding zero ones kill all lower moments in turn. The jumps account for all dimensions by interpolation using powers of the distinct $z_a$.
* Any nonzero moment displayed in (2) forces $j$ to be a pivot. Thus at the first nonzero full action, if its index $k$ is at least three, the compression has rank at most two. Earlier moments vanish and $j=k-1$ rules out all mixed moments of degree $k$. In particular if $T^{[2]}|_U=0$ and **all full actions** there are scalar multiples of inclusion, then $\dim U\le2$.
* With at most two pivots, $\dim U\le7$. Indeed the first has jump at most three, at most two if its index exceeds two. The second has jump at most four except possibly at degree four (size at most five): at $l\ge5$ a moment with both exponents at least two would force the three pivots $l-2,l-1,l$. A jump of five at four needs the middle moment, forcing pivots 3 and 4, so the first jump is then at most two.

Write $\mathcal X$ for the two-dimensional space of physical coordinate evaluations modulo constants, represented by centered real vectors. Let $U=W_3$ using real weights. By (2), $U=\ker R^{[2]}$ and $\operatorname{rank}R^{[2]}\le3$. The fourth-power expansion on $w\in U$ gives the covector
$$
 T^{[2]}w=\left[-4p_a\cdot\sum_l w_l p_l |p_l|^2\right]_a
                             \pmod{\text{constants}}\in\mathcal X.             \tag{3}
$$
The two components of the sum are the real and imaginary parts of $M_{2,1}$. Thus on any subspace of $U$, a nonzero image in (3) forces a nonzero cubic jump, of size at most two plus the image dimension.

A nonzero vector of $\mathcal X$ has entry rank over $\mathbb Q$ at least $v-s$. Indeed its entries and their differences have the same rational span by centering. The corresponding projection of $V$ has kernel of rational dimension at most $s$: dotting with any nonzero member of the kernel line section embeds that section in $L$. Two independent vectors of $\mathcal X$ have entry ranks summing to at least $v$, by joint injectivity.

## 2. Before the field step: $q\le10$

We use conjugation by all automorphisms of $\mathbb C$ over $\mathbb Q$ as in [2520, §2][d]. Their fixed field is $\mathbb Q$: move a nonrational algebraic element to a different root, or include a transcendental element in a transcendence basis and translate that element by one, extending the respective automorphisms to the algebraic closure. In the algebraic case first work on $\overline{\mathbb Q}$, then fix a transcendence basis over it. Hence an invariant subspace of a rationally based space is defined over $\mathbb Q$, by uniqueness of its reduced row-echelon basis. The dimension of the span of a vector's orbit is the rational rank of its entries, by taking rational annihilators. In particular the conjugates of $\lambda$ span $\mathcal F_{\mathbb C}$. We transfer ranks and identities, never real positivity.

Let $h$ be the dimension of the orbit span of $b_2$ in the label quotient. Suppose $q\ge11$.

**Case $h=3$.** The dot product on $W$ is a combination of three compressions of rank at most three, impossible.

**Case $h=2$.** The common kernel of the compressions of the orbit is rationally defined; let $N$ be its real part. Then $N\subset U=W_3$ and $\dim N\ge q-6\ge5$. All powers compress to scalars on $N$ since the two-dimensional orbit span kills it under compression and the remaining dimension supplies the dot product. For rational $w\in N$, the entries of the centered representative of $T^{[2]}w$ have rational rank at most two by rationality of the full-action map. By (3) this image on $N$ has dimension at most one: two independent such vectors would give $v\le4$. If nonzero, the cubic jump is positive and at most three, contradicting the single jump of size at least five. If zero, two spanning orbit directions kill $N$ as full actions by conjugation. Then all full actions on $N$ are scalar multiples of inclusion, so $\dim N\le2$, also impossible.

**Case $h=1$.** The class $b_2$ is rational up to scale. Thus $U$ is rationally defined, of dimension $m\ge q-3\ge8$, and $T^{[2]}(U)\subset\mathcal X$ has a rational basis, so dimension at most one. If this image vanishes then there are at most two full-action pivots on $U$, impossible by §1. Otherwise $v-s\le1$ by the entry-rank bound, so
$$
         q=n-1-v\ge13 .
$$
Indeed for $s\ge7$ the bound is at least $2s+7-(s+1)=s+6$, and for $s=6$ use $2s+8-(s+1)$. In particular $m\ge10$. The cubic jump $j$ on $U$ is between one and three.

The class $b_3$ modulo the line of $b_2$ is a nonzero rational direction. Otherwise two conjugate classes in this two-dimensional quotient would be independent. Their compressions on the rationally defined $U$ have rank $j$, and would have to span the dot product, contrary to $2j<m$. Thus $W_4$ is rationally defined by the compression radical, and has dimension $m-j\ge6$. All powers compress to scalars on it since $b_2,b_3$ compress to zero there. Its only jump must have degree at least five, because the degree-four list has length five. Hence all moments through degree four vanish on $W_4$. The sixth-power expansion then gives $T^{[3]}(W_4)\subset\mathcal X$ since at most linear terms survive modulo constants. This image is rationally defined, using the rational direction of $b_3$ modulo $b_2$ and $T^{[2]}|_{W_4}=0$ by (3). Its dimension is at most one. Its kernel in $W_4$ has dimension at least five, yet both $b_2,b_3$ kill that kernel as full actions, so all full actions there are scalar multiples of inclusion. This contradicts §1.

**Case $h=0$.** We recall the codimension-three product argument of [2520, §3][d] to check its scope here. We claim
$$
 \mathcal F+\operatorname{span}_{\mathbb Q}
       \{c\circ d': c,d'\in\mathcal F\}=\mathbb Q^d.               \tag{4}
$$
Otherwise let a nonzero rational row annihilate both summands. On its support of size $m$ let the restriction of $\mathcal F$ have dimension $k$. It has codimension at most three there and is totally isotropic for the nonsingular diagonal form with this row as diagonal. Hence $m-3\le k\le m/2$.

Choose $k$ conjugates of $\lambda$, including $\lambda$, giving a basis on this support. Their columns and the zero column give $m+1$ distinct points in $\mathbb C^k$. On these points each coordinate square is a linear combination of the coordinates since $b_2=0$, also after conjugation. Monomials therefore reduce to square-free ones by lowering degree. The first coordinate alone interpolates all values, so $m+1\le2^k$. Together with the preceding inequalities and $k\ge1$, only $(m,k)=(6,3)$ remains.

There is now exactly one dependence up to scale among the eight square-free monomials on the seven points. There cannot be a nontrivial dependence of degree at most two: multiply it by the monomial complementary to the indices of a highest-degree term. That term gives the cubic with nonzero coefficient, while the others have lower degree or acquire a square, reducing the degree. This gives a second independent dependence. But the original annihilator extended at the zero column by the negative sum of its entries annihilates all constant, linear and quadratic evaluations, giving just such a dependence by singularity of the square evaluation matrix on the seven lower monomials. This proves (4).

Consequently the compression space is generated by the compressions of products $\lambda^\sigma\circ\lambda^\tau$ of conjugates. Each has rank at most four. Indeed $b_2=0$ implies all second moments on $W$ vanish by (2), also after conjugating the site coordinates on rational inputs. In the product of two squared-distance expansions only the product of the two cross dot products can survive pairing with $W$ on both sides. It factors through four mixed coordinate products, one coordinate from each conjugate at the same site. This identity extends by bilinearity. Since $q\ge11$ the compression space must have dimension three to supply the dot product, so compression is injective on the label quotient. At the first nonzero full action, of index at least three, its compression is nonzero and has rank at most two by §1. Completing this compression to a basis with two of the mixed products gives $q\le2+4+4=10$, impossible.

This proves
$$
       q\le10,\qquad e\le3,\qquad e\le2\ \text{if }s=6.          \tag{5}
$$

## 3. Conjugate blocks and the required obstruction

Now $v=2s-e>3s/2$. By the field lemma in [2496, §2][a], after a similarity $L$ is a real number field $K$ of degree $s$. All dimensions, including $h$ and the moment ranks, are unchanged: scaling multiplies each power row by a nonzero scalar and leaves its rational-linear label space $\mathcal F$ unchanged. Use the $s$ embeddings $\sigma_i$ of $K$ into a normal closure in $\mathbb C$, with the physical embedding first. Write
$$
 f_i=\sigma_i(\lambda),\quad g_i=f_i^{\circ2},\quad
 G_i=C(f_i),\quad H_i=C(g_i),\quad B_i=[g_i],\quad
 T_i=T(B_i),\quad R_i=R(B_i).
$$
In particular $B_1=b_2$ and $T_1=T^{[2]}$. The rows $f_i$ form a basis of $\mathcal F_{\mathbb C}$ by the invertible evaluation matrix of a power basis. The orbit of $b_2$ consists of the $B_i$; they span dimension $h$. Write $b=\operatorname{rank}R_i$, independent of $i$ by conjugation. The case $h=0$ will be disposed of separately.

Take two real-independent site differences as a basis; after translating one site to the origin, all site coordinates in this basis lie in $K^2$ by solving against the invertible Gram matrix, whose entries lie in $K$. On extension to $\mathbb C$, $K^2$ as a rational space splits into planes $P_i=\mathbb C^2$ by the embeddings. Thus
$$
      Z=\mathcal H_{\mathbb C}/W_{\mathbb C}
                \subseteq\bigoplus_i P_i,\qquad
           \operatorname{codim}Z=e ;
$$
we use the extended point sum to identify these spaces. Each projection $Z\to P_i$ is onto by the two chosen differences. Write $Y=Z^*$ inside $\mathcal H_{\mathbb C}^*$, so it annihilates $W$, and $U_i\subset Y$ for the pullback of $P_i^*$. In this section and below a subspace is extended to the relevant scalar field without changing notation. Put
$$
     \widehat\Delta_i=\operatorname{ann}_{\mathcal H_{\mathbb C}} U_i,
      \qquad \Delta_i=\{z\in Z:z_i=0\},\qquad
      \Delta_{ik}=\Delta_i\cap\Delta_k .
$$
Then $G_i$ descends to $Z$, the pullback of $-2$ times the conjugate Gram form on $P_i$. These planes and $Z$ are preserved as a system by the semilinear Galois action, transitive on the indices: the embedding tuples of rational inputs are fixed and span $Z$.

By the physical moment identity (2) with $l=j=2$ applied to **all real weights of zero sum and zero physical point sum**, and (3),
$$
   b\le3,\qquad
   \operatorname{rank}(H_i|_{\widehat\Delta_i})\le3,\qquad
                   T_i(\ker R_i)\subset U_i .                    \tag{6}
$$
Indeed at index 1 the three real second moments control the restriction, with common kernel exactly its radical by positivity; (3) handles the kernel on $W$. The rank and inclusion then transfer in algebraic bases under conjugation.

**Geometric obstruction.** We will contradict
$$
                    \operatorname{rank}(H_1-cG_1)>4
                               \qquad(c\in\mathbb R).             \tag{7}
$$
For clarity, the proof of (7) uses no rank assumption about the label list. As in [2506, §5][b] and [2691, §6][f], let $t$ be the evaluation rank of quadratics above affine functions, and $u$ the additional rank of $x(x^2+y^2),y(x^2+y^2)$ above quadratics, in orthonormal coordinates. Then $t\ge2$: use products of lines to interpolate five sites if no three are collinear, or interpolate three collinear sites and two off the line by first restricting to it and then adjusting by affine multiples of its equation. We have
$$
                     \operatorname{rank}(H_1-cG_1)\ge t+2u.
$$
In fact on weights annihilating affine functions the rank is $t$ by (2), with radical annihilating all quadratics. This radical pairs with the whole zero-sum space with rank $u$ by (3), whose expansion applies to all real weights annihilating quadratics. After eliminating a nonsingular $t$-block, this pairing is unchanged, providing rank at least $2u$ by a zero block paired with an invertible $u$-square block.

If the rank is at most four and $t=2$, a nontrivial quadratic and a cubic with leading form $A(x,y)(x^2+y^2)$ vanish on the sites, for a nonzero linear form $A$. The quadratic divides the cubic: in the irreducible case use the intersection test below; in the reducible case the two lines must each contain at least $n-(d+1)>3$ sites, hence both divide the cubic. Therefore the leading quadratic is proportional to $x^2+y^2$, giving a circle through the sites. If $t=3$, both displayed radial cubics agree with quadratics on the sites. The two resulting equations have a nonconstant common real factor, whose leading form necessarily divides $x^2+y^2$. The remaining linear factors have independent leading terms. Thus the common factor gives a circle through at least $n-1$ sites. In both cases the intersection test used is that coprime polynomials of degrees $i,j\le3$ cannot vanish on these $n>ij$ sites: their multiples in degree at most $n-1$ have sum of codimension $ij$ by counting monomials and subtracting the multiples of the product, but the sites admit independent interpolation by products of $n-1$ lines.

On a circle the $m\ge n-1\ge2d+1$ sites have angular set $A$ with $m\le |A-A|\le2d+1$, since each chord gives at most two oriented differences. Equality forces a full regular $(2d+1)$-gon: every translate $A-a$ for $a\in A$ is the same difference set, which is thus closed under subtraction. This exhausts the palette. There must be an extra site. The center would require a chord subtending a sixth of a turn, impossible at odd order. Any other off-circle site sees at least $d+1$ distances to the polygon by circle intersection. This proves (7).

## 4. Deleting planes

For a set of indices $I$ let $\delta(I)$ be the dimension of the space of equations of $Z$ supported on $I$, equivalently the codimension of the projection to those planes. We use
$$
                          \delta(I)\le\lfloor e|I|/s\rfloor .    \tag{8}
$$
Indeed on the $e$-dimensional space of equations take $e$ independent scalar coordinate functions. Projection of the equations to the complement of $I$ has rank at least the number of chosen coordinates there. Averaging over Galois translates gives at least $e(s-|I|)/s$, since the projection rank is invariant and the indices transitive. Its kernel has dimension $\delta(I)$. This proves (8). In particular any two $U_i,U_k$ are independent by (5).

Projecting $Z$ onto $l$ specified planes after imposing zero in one or two **other** planes loses at most $\delta(I)$ dimensions, where $I$ is the union of the specified and zeroed indices. This follows by first projecting to $I$ and then intersecting with the zero constraints. Thus a sum of $l$ block forms $G_j$ with nonzero coefficients on the specified planes retains rank at least $2l-2\delta(I)$ on the deletion: restriction to codimension $a$ loses at most $2a$ ranks.

**A single surviving coefficient.** On $\Delta_{ik}$, no nonempty sum of block forms with nonzero coefficients outside $i,k$ vanishes. For $l\ge2$ this follows from $e/s\le3/7$ and $3(l+2)<7l$. For $l=1$ it suffices to consider an equation supported on the triple $i,k,j$ with $j$ the contributing index. We justify why even such an equation cannot erase the entire form.

By (8), a triple carrying an equation carries just one up to scalar, involving all three indices. Consider the Galois orbit of its line. Choose representatives from this orbit forming a basis of its span, of size $a\le e\le3$. Their supports cover all $s$ indices by transitivity. If $a=2$, then $s=6$ and the two supports are disjoint. If $a=3$, then $s\ge7$ by (5), and distinct triples meet in at most one index since $\delta$ on any four indices is at most one. A combination using two basis vectors has at least four noncancelling indices. A combination using three has at least five, since nine occurrences cover at least seven indices, at most two of which can be repeated. Thus the chosen lines are the entire orbit in either case. By transitivity the covering multiplicities are equal, so $s\mid 3a$; necessarily $s=3a$, with disjoint triples and $a=e$.

Consequently the full space of equations projects onto a line in each $P_j^*$. Its kernel line in $P_j$ is nonisotropic for the conjugate metric: for the physical index the projected line is stable under complex conjugation, hence defined over the reals, and the physical metric is definite there. Transfer by transitivity. The projection of $\Delta_{ik}$ onto $P_j$ is exactly this kernel line by the disjoint supports. Thus $G_j$ remains nonzero, proving the assertion.

**If $h=0$.** Write $H_1$ as a combination of the $G_j$ using the unique label-row expansion. If $l\ge3$ coefficients outside index 1 are nonzero, the rank on $\widehat\Delta_1$ is at least $2l-2\lfloor 3(l+1)/7\rfloor\ge4$ by (8), contrary to (6). Hence subtracting the coefficient at $G_1$ gives rank at most four. That coefficient is real by conjugation and uniqueness, contradicting (7).

## 5. Projective directions of the fourth powers

Assume now $h>0$. The nonzero classes $B_i$ give a transitive set of points in the projectivization of their span. Each direction occurs at the same number of indices. We show that there are exactly $h$ such directions.

**Dimension two.** Put $N=\bigcap_i\ker R_i$. It is rationally defined, with dimension at least $q-2b$. On rational inputs from $N$ the centered entries of $T_1$ have rational rank at most two, as in §2. Since $v-s=s-e>2$, (3) implies $T_1|_N=0$, and then $T_i|_N=0$ for all $i$ by conjugation. All remaining full actions on $N$ are scalar multiples of inclusion. Thus $\dim N\le2$ by §1. It follows from (1) that $b=3,\ q\in\{7,8\}$.

Two orbit classes spanning this pencil have compression supports of dimension three each, spanning dimension $q-\dim N\ge5$ together. Here the support of a bilinear form means its image in the covectors. A combination with both coefficients nonzero has rank at least four: on the formal direct sum of the two three-dimensional sets of variables the form is nonsingular, and the space of joint evaluations has codimension at most one. Thus there are exactly two projective directions.

**Dimension three.** In this case the identity compression is in the span of three rank-$b$ compressions, hence $b=3$ and $7\le q\le9$. On the projective plane of the quotient the determinant of the compression is a nonzero homogeneous polynomial of degree $q$. It has multiplicity at least $q-3$ at every orbit point, since the compression there has rank three. Every line through two of these points contributes a linear factor with multiplicity at least $q-6$, because along the line the rank is at most six. For both assertions use column multilinearity: in coordinates with the line given by $z=0$, terms with fewer than $q-6$ columns from the $z$-term vanish identically, and similarly at a point.

There is no projective quadrangle of orbit points (four with no three collinear). Otherwise six different joining lines contribute degree at least $6(q-6)$, already too large if $q\ge8$. At $q=7$ removing one copy of each leaves a nonzero linear polynomial. Each of the four points lies on only three of the six lines, and the required multiplicity is at least four. The linear polynomial would have to vanish at all four, impossible.

A finite spanning transitive configuration in a projective plane with no quadrangle consists of just three points. Indeed take three noncollinear points. Every other point must be on a side. If two sides each contain an extra point, the two extras and the two endpoints other than the common vertex of these sides form a quadrangle. Otherwise all extras lie on one side, and if any exist the vertex off that side is distinguished by the unique line with at least three points, violating transitivity. This proves the assertion.

Together with the immediate case $h=1$ we now have exactly $h$ directions. Each has at least two indices since $s\ge6$. For proportional classes at different indices, the full actions are proportional and the compression kernels are identical. Thus (6) and $U_i\cap U_k=0$ give
$$
                             T_i(\ker R_i)=0 .                   \tag{9}
$$

**Eliminating $h=3,\ q\ge8$.** Use representatives from the three directions, numbered 1, 2, 3 for this paragraph. Their compression supports $E_i\subset W^*$ are three-spaces spanning dimension $q$. Every two are independent. Otherwise by transitivity on the three unordered pairs every two would intersect nontrivially, giving total dimension at most $3+2+2=7$. On $U=\ker R_1$ of dimension $q-3$, the restrictions of $R_2,R_3$ therefore each have rank three. Indeed their covector supports project injectively modulo $E_1$. Their restricted supports together span $U^*$ of dimension at least five, so as in the two-dimensional case a combination with both coefficients nonzero has rank at least four.

But $T_1|_U=0$ by (9), and the three directions span the quotient. Thus on $U$ a nonzero full action must have compression rank at least three: the two remaining compressions are independent by the preceding bounds. The first such power action exists by the dot product and Vandermonde, has index at least three, and has compression rank at most two by §1. This contradiction eliminates the case.

## 6. A common Schur correction

Let $I$ be the indices in the physical projective direction. For them normalize the rows $g_i$ by nonzero factors $\eta_i$ so that $\eta_i B_i=B_1$ and $\eta_1=1$. On $W$ the forms $\eta_i H_i$ have identical full action $T_1$ and compression $R_1$. Put $U=\ker R_1$. Choose a real complement to $U$ in $W$ and eliminate its nonsingular $b$-block in all these forms. Subtracting the common Schur correction $F$ of rank $b$ gives forms
$$
                  M_i=\eta_i H_i-F\quad(i\in I)
$$
descending to $Z$. Explicitly $F$ is the matrix of pairings with the chosen complement, times the inverse compression there, times its transpose, or zero when $b=0$. Its support is $T_1(W)$. The complement rows vanish after subtraction, and the $U$ rows vanish by (9). Since the complement lies in every $\widehat\Delta_i$, the same elimination on that deletion gives
$$
          \operatorname{rank}(M_i|_{\Delta_i})\le p=3-b.          \tag{10}
$$
Differences of normalized label rows lie in $\mathcal F_{\mathbb C}$, so write
$$
                       M_i=M_1+\sum_j a_{ij}G_j                 \tag{11}
$$
using those unique row expansions, with $a_{1j}=0$. For a pair $i,k\in I$, call an index $j\ne i,k$ with $a_{ij}\ne a_{kj}$ an outside disagreement. On $\Delta_{ik}$ the difference in (11) has rank at most $2p$ by (10).

If $p=0$ there are no outside disagreements by §4. This includes all surviving cases $h\ge2$. Thus each column $j$ is constant outside its own row, say with value $a_j$, and
$$
                M_i=A+c_iG_i,\qquad A=M_1+\sum_j a_j G_j .
$$
We record a completion principle also for use below. If $A$ has rank at most $p$ on each $\Delta_i$ for $i\in I$, and $|I|>p+2+e$, then $\operatorname{rank} A\le p$. Solve the $e$ independent equations defining $Z$ for $e$ pivot coordinates. In the resulting basis, any $l$ basis vectors together use at most $l+e$ planes. If a symmetric matrix has rank above $p$, it has a nonsingular principal submatrix of size $p+1$ or $p+2$: repeatedly pivot on a nonzero diagonal entry or, when all diagonals vanish, on a nonzero off-diagonal pair, taking Schur complements until the size exceeds $p$. A deletion in $I$ misses all the involved planes, contradicting the restriction bound.

For $p=0$ the required size holds:

* If $h=1$, $|I|=s\ge6$ and $e\le3$.
* If $h=2$, $q\le8$, so $e\le1$ and $|I|=s/2\ge3$. At $e=1$ we must have $s\ge7$ by (1), hence $|I|\ge4$.
* If $h=3$, then $q=7$, so $e=0$ and $s\ge7$, giving $|I|=s/3\ge3$.

Thus $A=0$, yielding $\operatorname{rank}(H_1-c_1G_1)=b=3$. Here $c_1$ is real: complex conjugation preserves the normalized class and index 1 and permutes the other indices, hence fixes the common value in column 1. This contradicts (7).

## 7. One direction: the seven-dimensional radical

We are left with $h=1,\ b\le2$, so $I$ is all $s$ indices. The common line of classes is rationally defined, and $U=\ker R_1$ is rationally defined. By (9), at most two full-action pivots remain on $U$. In particular
$$
                      m=\dim U=q-b\le7,\qquad e\le b.             \tag{12}
$$
For $m=7$ we show that on $\Delta_{ik}$ the differences in (11) have rank at most $p$ rather than $2p$. This is the common-quadratic-space method of [2565, §4][e].

Suppose $m=7$. In the two-pivot count of §1, the first pivot has index at least three, hence jump at most two. To reach seven, the second must have jump five at degree four. Consequently the pivots are 3 and 4, the cubic jump is two and $W_4\subset U$ has dimension five, with all five quartic moments independent. The full action $T^{[3]}|_U$ is rational up to scale: the space of full actions on $U$ is rationally defined of dimension at most two, and two independent conjugates of this action would have to span inclusion, impossible by their compression ranks two. Its compression radical $W_4$ is therefore rationally defined.

Put
$$
        B=T_1(W)+T^{[3]}(W_4)\subset\mathcal H_{\mathbb C}^*,
                      \qquad B_0=B\cap Y .
$$
This is rationally defined, since both maps on the indicated domains are rational up to scale. Restriction of $B$ to $W$ has rank exactly $b$: all its members kill $U$, and $T_1(W)$ already has restriction rank $b$. Thus $\dim B_0=\dim B-b$.

Modulo constants, the linear and quadratic evaluations in plane $i$ span
$$
                             B+U_i,\qquad \dim(B+U_i)=5.         \tag{13}
$$
To check this at the physical index, any quadratic relation modulo affine functions would, on multiplication by a nonzero homogeneous quadratic, contradict independence of the quartic moments on $W_4$. Both summands defining $B$ are polynomial evaluations of degree at most two: terms of degree below two in the summed site vanish for $T_1(W)$, and below four for $T^{[3]}(W_4)$. The latter action supplies all three quadratic directions modulo linears, since its coefficients at $z^2,z\bar z,\bar z^2$ are respectively $3M_{1,3},9M_{2,2},3M_{3,1}$ on $W_4$, by expansion of $(z-z_l)^3(\bar z-\bar z_l)^3$. This proves (13), which transfers by conjugation in the algebraic coordinate basis since $B$ is rationally defined.

If $\dim B\ge4$, (13) forces $B_0$ to contain a nonzero vector from every $U_i$. Such choices span at least $s-e$ dimensions because the formal sum of the covector planes has kernel of dimension $e$ when mapped onto $Y$. But
$$
             \dim B_0\le5-b<s-e
$$
by (12) and $s\ge6$. Thus $\dim B=3$ and $\dim B_0=p$.

On $\widehat\Delta_i$, the fourth-power form $H_i$ is supported on the restricted quadratic evaluations by the second-moment formula. The correction $F$ is supported in $B$. Hence on that deletion $M_i$ has support in the image of $B$ modulo $U_i$. It descends to $Z$, so the support also lies in the image of $Y$ modulo $U_i$. Since $U_i\subset Y$, this intersection is exactly the image of $B_0$. Restricting further to $\Delta_{ik}$ puts the support of **both** residual forms in the same image of $B_0$ modulo $U_i+U_k$. Their difference therefore has rank at most $p$, as claimed.

## 8. Finishing the comparison

For each pair of rows let $l$ be its number of outside disagreements. The difference on the two-plane deletion has rank at least
$$
                     2l-2\lfloor e(l+2)/s\rfloor                  \tag{14}
$$
by §4.

* If $m=7$, §7 bounds this rank above by $p=3-b$. For $b=0$ we have $e=0$, so $l\le1$. For $b=1$, $e\le1$ and $l\ge2$ would give rank at least four, since $(l+2)/6<l-1$. For $b=2$, $e\le2$ and $l\ge2$ gives rank at least two since $2(l+2)/6<l$. Thus $l\le1$ in every case.
* If $m<7$ and $b=2$, then $q\le8,\ e\le1$, and the upper bound $2p=2$ again gives $l\le1$.
* The only other possibility by (1) and (12) is $m=6,\ b=1,\ q=7,\ e=0,\ s\ge7$. Here $2p=4$ gives $l\le2$.

We count disagreements among off-diagonal entries in each column of (11). The patterns of equalities are carried into each other under the transitive Galois action on the columns: a conjugate of the normalized rows is the correspondingly permuted system times a **common** nonzero scalar, because all have the same nonzero class $B_1$ in the quotient. Coefficient differences follow by uniqueness in the label basis. If one column is nonconstant all are, and each contributes at least $s-2$ unequal pairs. Thus when $l\le1$ for all pairs this is impossible, since $s(s-2)>\binom s2$.

Whenever every column is constant off its diagonal, absorb the common values as in §6 to get $M_i=A+c_iG_i$. By (10) the form $A$ has rank at most $p$ after each single deletion, hence globally by the completion principle: $p+2+e\le5<s$. Adding back $F$ gives rank at most $p+b=3$ for $H_1-c_1G_1$, with real $c_1$ as in §6. This contradicts (7).

It remains to consider nonconstant columns in the last bullet. The total allowance is $2\binom s2$. A nonconstant list of length $s-1$ not consisting of a single exception to a constant has at least $2(s-3)$ unequal pairs: with largest multiplicity at most $s-3$, agreement is maximized by grouping into sizes $s-3$ and 2. Since $2(s-3)>s-1$, the common column pattern forces one exception in each column. By transitivity each row is exceptional in one column as well. The exceptional column $\pi(i)$ of row $i$ defines a permutation without fixed points. Absorb the majority values to obtain
$$
             M_i=A+c_iG_i+d_iG_{\pi(i)},\qquad d_i\ne0 .          \tag{15}
$$
Here $Z$ is a direct sum. For $i\ne k$ with $\pi(i)\ne k,\ \pi(k)\ne i$, the difference on $\Delta_{ik}$ has rank four with support $U_{\pi(i)}+U_{\pi(k)}$. By (10) both summands have rank at most two. Therefore both of their restricted supports must lie in that four-space, since their sum of supports already contains it and has dimension at most four.

Fix arbitrary plane indices $j,l$, possibly equal. Choose $i,k$ outside $\{j,l,\pi^{-1}(j)\}$ with $i\ne k,\ \pi(i)\ne k,\ \pi(k)\ne i$. This is possible because at least four choices remain before selecting $i$, and at most $i,\pi(i),\pi^{-1}(i)$ are then forbidden. On $\Delta_{ik}$ the support just found misses the $j$th variables. Hence the pairing of $M_i$ between planes $j,l$ is zero. So are the two extra terms in (15) on this pairing. Thus $A$ vanishes on all plane pairs, and $A=0$. In row 1 the scalar $c_1$ is real, since the majority value and diagonal entry of column 1 are fixed under complex conjugation. Equation (15) gives
$$
                    \operatorname{rank}(H_1-c_1G_1)\le b+2=3,
$$
the final contradiction to (7). This proves the theorem. $\square$

This is an analytic proof. The [pin list](antecedents.sha256) is for the cited repository antecedents at [commit a428409a0cf7](https://github.com/blakestone-x/math/tree/a428409a0cf7eced224cf0c66b01667e3b9245dd). Comparisons checked December 14, 2026. No exhaustive numerical search or asymptotic threshold is a premise.

[a]: https://github.com/blakestone-x/math/blob/a428409a0cf7eced224cf0c66b01667e3b9245dd/Erdos-132-convex-lattice/rational-defect-convex-layers-2496/theorem.md
[b]: https://github.com/blakestone-x/math/blob/a428409a0cf7eced224cf0c66b01667e3b9245dd/Erdos-132-convex-lattice/defect-two-regular-twenty-five-gon-classification-2506/theorem.md
[c]: https://github.com/blakestone-x/math/blob/a428409a0cf7eced224cf0c66b01667e3b9245dd/Erdos-132-convex-lattice/defect-two-even-boundary-schur-interpolation-2510/theorem.md
[d]: https://github.com/blakestone-x/math/blob/a428409a0cf7eced224cf0c66b01667e3b9245dd/Erdos-132-convex-lattice/nineteen-site-six-label-rank-nonfield-gate-2520/theorem.md
[e]: https://github.com/blakestone-x/math/blob/a428409a0cf7eced224cf0c66b01667e3b9245dd/Erdos-132-convex-lattice/nineteen-site-two-defective-dimensions-2565/theorem.md
[f]: https://github.com/blakestone-x/math/blob/a428409a0cf7eced224cf0c66b01667e3b9245dd/Planar-Distance-Sets/rational-defect-two-2691/theorem.md
