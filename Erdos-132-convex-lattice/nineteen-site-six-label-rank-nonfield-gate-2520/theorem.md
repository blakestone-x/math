# A nonfield moment obstruction at nineteen sites of squared-distance rank six

Let $S=\{p_1,\ldots,p_{19}\}$ be distinct planar points with exactly nine positive distances. Let $\lambda=(\lambda_1,\ldots,\lambda_9)$ list the distinct **squared** distances. Assume
$$
 L=\operatorname{span}_{\mathbb Q}\{\lambda_1,\ldots,\lambda_9\},
 \qquad \dim_{\mathbb Q}L=6.
$$
Define $V=\operatorname{span}_{\mathbb Q}(S-S)$, $v=\dim_{\mathbb Q}V$, and
$$
 W=\{w\in\mathbb Q^{19}:\ \sum_a w_a=0,\ \sum_a w_a p_a=0\},
 \qquad q=\dim_{\mathbb Q}W=18-v .
$$
The label space $\mathcal F\subset\mathbb Q^9$ consists of all rows $(f(\lambda_i))_i$ for rational-linear $f:L\to\mathbb Q$. Let $b_j$ be the class of the row $(\lambda_i^j)_i$ modulo the real span of $\mathcal F$; the quotient has a rational structure and dimension three. In particular $b_1=0$.

**Main theorem.** If $q\ge9$, then $q\le10$, and the fourth-power class $b_2$ is zero or proportional to a rational vector. Equivalently, on all rational relations $\sum_i c_i\lambda_i=0$, the quantities $\sum_i c_i\lambda_i^2$ have rational rank at most one.

The theorem does not assume that $L$ is a field up to scaling, or even that the squared-distance ratios are algebraic. It gives $v\ge8$ in all cases. The condition $v>9$ of the field lemma in [2496, §2](https://github.com/blakestone-x/math/blob/f17812d58a8cba53e9fe08ea1256c15f4e4de18b/Erdos-132-convex-lattice/rational-defect-convex-layers-2496/theorem.md) is **not** met in the range under study. The theorem uses that paper's radial moment idea and its bound $q\le13$, but not its field conclusion. For a different arithmetic method compare [Nozaki's prime-ideal bounds](https://alco.centre-mersenne.org/articles/10.5802/alco.272/). No priority claim is made. No multiplicity hypothesis is needed, and the result is only a necessary condition, not a solution of [Erdős–Pach #132](https://www.erdosproblems.com/132).

**Separate refinements.** For $q\ge9$:

* If $b_2=0$, no nontrivial parallelogram occurs, even allowing a three-term arithmetic progression as a degenerate parallelogram. The first nonzero centered radial map on $W$ has compression of rank at most two, and its label class is a rational direction.
* If $b_2\ne0$, there are three nonzero moment jumps on $W$ (defined below), at degrees $2,k,k+1$ for some $k\ge3$. For $q=10$ their ranks are $(3,2,5)$ with $k=3$. For $q=9$ their ranks are $(2,2,5)$, $(3,1,5)$ or $(3,2,4)$; only the last allows $k>3$ by this argument. These are necessary profiles, not existence assertions.

## 1. Full actions, compressions and moments

Write $H=\mathbf1^\perp\subset\mathbb Q^{19}$ and let $P$ be orthogonal projection onto it. The adjacency matrix $A_i$ has a one for each ordered pair with squared distance $\lambda_i$ and zero elsewhere. For a label row $c$, use its class modulo $\mathcal F$ to define
$$
 T(c)=P\Big(\sum_i c_i A_i\Big)|_W:W\longrightarrow H,\qquad
 R(c)=P_W T(c):W\longrightarrow W ,
$$
where $P_W$ is orthogonal projection; extend scalars as needed. We use the same notation for a row and its class when applying these maps. They are well defined: with rational $w\in W,h\in H$ the identity
$$
 \sum_i\lambda_i h^\top A_i w=-2\Big(\sum_a h_a p_a\Big)\cdot\Big(\sum_a w_a p_a\Big)=0
$$
can be evaluated by every rational-linear functional on $L$. The negative all-ones label row gives the inclusion $W\hookrightarrow H$, with compression the identity. Write $D_j=\sum_i\lambda_i^j A_i$, $T_j=T(b_j)$, $R_j=R(b_j)$, for $j\ge1$. The powers $1,\ldots,9$ span all label rows by the Vandermonde determinant since the labels are distinct and nonzero.

Use planar complex coordinates $z_a$ and work with real weights when using positivity. For a real subspace $U\subset W_{\mathbb R}$ let
$$
 U_l=\{w\in U:\ M_{a,b}(w)=0\ (a+b<l)\},\qquad
 M_{a,b}(w)=\sum_t w_t z_t^a\overline{z_t}^{\,b}.
$$
The jump at $l$ is $\dim U_l-\dim U_{l+1}$. In particular $U_2=U$. For $w\in U_l$, $l/2<j\le l$ and $t_a=w_a |z_a|^{2(l-j)}$, the vector $t$ has sum zero and
$$
 t^\top D_i w=0\quad(i<j,\ i\ge1),\qquad
 (-1)^l t^\top D_j w=
 \sum_{\substack{a+b=l\\ a,b\le j}}
 \binom ja\binom jb |M_{a,b}(w)|^2. \tag{1}
$$
This is [2496, §1](https://github.com/blakestone-x/math/blob/f17812d58a8cba53e9fe08ea1256c15f4e4de18b/Erdos-132-convex-lattice/rational-defect-convex-layers-2496/theorem.md): in the two-site expansion both degrees must be at least $l$, so only degrees $(l,l)$ survive at $i=j$. Consequences used below:

1. At $j=l$ the restricted bilinear form of $D_l$ on $U_l$ is definite up to sign modulo $U_{l+1}$, with rank equal to the jump. Thus if all powers compressed to a nonzero space $U$ are scalars, the first nonzero compression occurs at one degree $l$ with jump $\dim U$. Indeed zero earlier forms inductively kill the lower moments.
2. Call $j$ a pivot on $U$ if $T_j|_U$ is outside the span of the preceding **full actions** into $H$. A nonzero moment of degree $l$ on $U_l$ forces every index $j$ covered by (1) for that moment to be a pivot. In particular if the first nonzero full action occurs at $l\ge3$ and its compression to $U$ is nonzero, only the two pure moments of degree $l$ can survive, by using $j=l-1$ to kill the mixed terms. The jump is at most two. This also applies when all actions on $U$ are scalar multiples of inclusion and $T_2|_U=0$.
3. With at most two pivots on $U$, $\dim U\le7$. With at most three, $\dim U\le13$. These are the counts in 2496, §1: the jump at the $i$th pivot is at most $2i$ except for one possible bonus of one. The counting argument applies to any $U$ since (1) uses just $w\in U_l$ and $t\in H$. For clarity, at degree $l>2i$ the moments with $\min(a,b)\ge i$ would force at least $i+1$ pivots from $l-i$ to $l$. At $l<2i$ the raw bound $l+1$ suffices. At $l=2i$ a bonus needs the middle moment, forcing the first $i$ pivots to be $i+1,\ldots,2i$, so the first pivot determines the only possible bonus. All dimensions are counted since the distinct complex sites give a Vandermonde matrix.

Since $q\ge9$, the full-action space has dimension exactly three, and $T$ is injective on the quotient. Also $q\le13$, so $5\le v\le9$.

Let $\mathcal X$ be the real span of the centered coordinate vectors, of dimension two (nineteen collinear sites give at least eighteen lengths). Every nonzero vector in $\mathcal X$ has entries of rational rank at least $v-6$. Indeed the kernel on $V$ of a nonzero planar projection lies on a line and has rational dimension at most six: dotting with one nonzero member injects it into $L$ by polarization. The rank of the projection equals the rational rank of its centered site values, since these and their pairwise differences span the same rational space. Two independent vectors of $\mathcal X$ have entry ranks summing to at least $v$, by joint injectivity on $V$.

Put $U=W_3$ over the reals, the radical of $R_2$ by (1). For any $w\in U$, the fourth-power expansion gives
$$
 T_2w=-4P\big(p_a\cdot\sum_b w_b p_b|p_b|^2\big)_a\in\mathcal X. \tag{2}
$$
Thus on any subspace of $U$ the mixed cubic moment list has the same real rank as $T_2$: its two components are the real and imaginary parts of $M_{2,1}$. In particular the cubic jump there is at most $2+\operatorname{rank}T_2$ on that subspace. Also $T_2$ kills $W_4$.

## 2. Descent without algebraicity

We take conjugates under all field automorphisms of $\mathbb C$ over $\mathbb Q$. The fixed field is $\mathbb Q$: an algebraic nonrational number can be moved to a different conjugate by separability, and a transcendental number can be included in a transcendence basis and moved, for instance by adding one to that basis element. In the algebraic case first extend the embedding to the algebraic closure of $\mathbb Q$ and fix a transcendence basis over that closure. In either case the resulting base-field automorphism extends to an algebraic closure, here $\mathbb C$. This extension fact follows by adjoining one algebraic element at a time with a root of its transformed minimal polynomial and using a maximal extension; its image is algebraically closed and the whole target is algebraic over it, giving surjectivity.

The complex span of the orbit of any vector is therefore defined over $\mathbb Q$: its reduced row-echelon basis is unique and fixed by every automorphism. Its dimension is precisely the rational rank of the entries of the original vector, by taking the annihilating rational linear relations. The same descent applies to invariant subspaces, hence to intersections of kernels. In particular the conjugates of $\lambda$ span $\mathcal F_{\mathbb C}$. No conjugation will be used to preserve real positivity.

Apply this to $b_2$ in rational quotient coordinates. Let $h$ be the dimension of its orbit span. We show $h\le1$.

### Two-dimensional orbit span

Suppose $h=2$. The compressions of two independent conjugate classes each have rank at most three, by (1) and preservation of ranks under conjugation. Their common kernel is the kernel common to the entire orbit. It is defined over $\mathbb Q$ and its real form $N\subset U$ has dimension at least $q-6\ge3$. On $N$ all powers compress to scalars, since two of the three quotient directions kill $N$ under compression and the identity remains.

For rational $w\in N$, the coordinates of $T_2w$ have rational rank at most two, as $T$ is rational-linear and $h=2$. By (2) and the projection bounds, the real image on $N$ has dimension at most one since $v\ge5$. When $q=9$ it vanishes, since then $v-6=3$. If the image is zero, both orbit directions kill $N$ as full actions by rationality of $N$. This gives scalar full actions there, so $\dim N\le2$ by §1. If it is nonzero, then $q\ge10$ and the cubic jump on $N$ is nonzero and at most three by (2). But it must equal $\dim N\ge4$ since the compressions are scalar. This is also impossible.

### Three-dimensional orbit span

Suppose $h=3$. Choose three independent classes from the orbit, beginning with $b_2$. Their compressions, each of rank at most three, span the identity. Hence $q=9$, each rank is three, and the three ranges are a direct sum. Normalize the full actions $J_1,J_2,J_3$ with nonzero scalars so that their sum is the inclusion of $W$; write $E_i$ for the ranges of the corresponding compressions. By uniqueness of the direct sum decomposition the compressions are projections to $E_i$ along the other two. Thus the rank of any linear combination is three times the number of nonzero coefficients. In particular **every** conjugate class is proportional to one of the three: its compression has rank three, and the compression is injective as a map of the three-dimensional quotient.

The normalized actions are permuted transitively by the automorphisms, by uniqueness of the expansion of the inclusion. The projections are symmetric for the complex bilinear extension of the dot product. Complex conjugation cannot exchange two of them: for a nonzero symmetric projection $D$ in a real orthonormal basis, $\operatorname{tr}(D\bar D)=\sum_{ij}|D_{ij}|^2>0$, whereas two different projections have product zero. Thus the projections and the corresponding full actions are real, and we can use the real spaces $E_i$.

Let $Z_i$ be the image under $J_i$ of the kernel of its compression. Then $Z_1\subset\mathcal X$ by (2). Each $Z_i$ has a basis of vectors of entry rank at most three over $\mathbb Q$: take the unique reduced row-echelon basis of the subspace, whose orbit has at most three members, then apply the descent observation separately to each basis vector. These bases are real by conjugation. Since $v=9$, this gives $\dim Z_1\le1$ by the two-projection bound, hence the same for all $i$.

If the spaces vanish, each $J_i$ acts as inclusion on its own $E_i$ and vanishes on the other two, because their sum is inclusion. All powers then act by scalars on $E_2$, with $T_2$ zero there, impossible since $\dim E_2=3$. So they are lines. These lines are pairwise distinct: by transitivity on three indices the equality classes have equal sizes, and a common line would be rational by descent, impossible in $\mathcal X$ since $v-6=3$.

Now $U=E_2\oplus E_3$. Its cubic jump is positive and at most three by (2), since $Z_1$ is a line. Write $T_3=a_1J_1+a_2J_2+a_3J_3$. Its compression on $U$ has rank three times the number of nonzero coefficients among $a_2,a_3$. Relabel so $a_2\ne0$ and $a_3=0$. Thus $W_4=E_3$, and $J_1$ kills $E_3$ by (2), so $J_1(E_2)=Z_1$. The transitive group on these three indices contains a three-cycle, so conjugation gives $J_2(E_3)=Z_2$.

For $w\in E_3$, $D_3w$ is the evaluation of a polynomial of degree at most two: all terms of degree below four in the summed site vanish because $w\in W_4$. Also $T_3w$ is orthogonal to $W$ by its compression. No nonzero homogeneous quadratic part of this polynomial is possible: the quadratic moment list on $W$ has full rank three by the rank of $R_2$. Hence $T_3(E_3)\subset\mathcal X$. But $T_3(E_3)=a_2 Z_2$. This would put two distinct lines with entry ranks at most three in $\mathcal X$, contrary to $v=9$. This finishes the proof that $h\le1$.

## 3. Zero fourth-power class

Assume $b_2=0$, so that $U=W_{\mathbb R}$ and every rational weight in $W$ kills all quadratic evaluations. We first prove
$$
 \mathcal F + \operatorname{span}_{\mathbb Q}
      \{f\circ g:f,g\in\mathcal F\}=\mathbb Q^9, \tag{3}
$$
where $\circ$ is entrywise multiplication. The linear summand is important.

Otherwise take a nonzero rational row annihilating both summands and restrict to its support of size $m$. Let $k$ be the dimension of the restriction of $\mathcal F$. Its codimension there is at most three. This restriction is totally isotropic for the nonsingular diagonal form with the chosen row as diagonal on the support. Hence $m-3\le k\le m/2$, giving $m\le6$.

Take $k$ conjugates of $\lambda$ whose restrictions form a basis over $\mathbb C$, including the physical row. Their columns on the support and the zero column give $m+1$ distinct points in $\mathbb C^k$, since the physical entries are nonzero and distinct. On these points every coordinate square $x_i^2$ is a homogeneous linear combination of the coordinates: this follows by conjugating $\lambda^{\circ 2}\in\mathcal F_{\mathbb C}$ and restricting. Thus all monomials reduce to squarefree ones by decreasing degree. Since polynomials interpolate all values on these points (even using the physical coordinate alone), $m+1\le2^k$. Only $(m,k)=(6,3)$ remains.

In this case the eight squarefree monomials have exactly one linear dependence up to scale on the seven points. The seven squarefree monomials of degree at most two are independent. Indeed, if there were a nonzero dependence among them, take a term of maximum degree with support $I$ and multiply the relation by the monomial on the complementary indices. Reduction of squares gives a dependence with a nonzero cubic term: the chosen term contributes that term, terms of lower degree cannot, and every other term of the same degree has a square, reducing the degree. This contradicts uniqueness. But the annihilating row, extended at the zero point by the negative sum of its entries, annihilates the constant, all linear and all quadratic evaluations. This contradiction proves (3).

Apply (3) and descent to see that the compression space is spanned by the compressions of products $\lambda^\sigma\circ\lambda^\tau$ of conjugate rows. Each of these has rank at most four. In fact use the two planar coordinates of $p_a^\sigma$ and $p_a^\tau$ obtained by applying the automorphisms to real coordinates. Rational $w\in W$ kills all affine and quadratic evaluations in each of the two coordinate systems separately, by conjugating the identities. In the product of the two squared-distance expansions, the only terms surviving the pairing with $W$ on both sides come from the product of the two cross dot products. These factor through the four mixed moments
$$
             \sum_a w_a (p_a^\sigma)_i(p_a^\tau)_j
                  \qquad (1\le i,j\le2).
$$
The pairing and rank statement extend complex-linearly.

The compression space thus has dimension three: two such generators cannot span the identity of rank $q\ge9$. Consequently compression of the three-dimensional full-action space is injective. Let $l$ be the **first nonzero full action** $T_l$ on $W$. It has $l\ge3$, all earlier $D_iw$ are constant across sites, and its compression is nonzero by injectivity. By (1), $\operatorname{rank}R_l\le2$. Complete this compression to a basis using two of the mixed-product generators. We obtain
$$
                             q\le 2+4+4=10 .
$$
Also $b_l$ is a rational direction: otherwise two independent conjugates of $R_l$ of rank at most two could be completed by one mixed product, giving $q\le8$.

For the parallelogram assertion, if all four vertices with side vectors $a,b\ne0$ occur, put $A=|a|^2$, $B=|b|^2$, $C=a\cdot b$. The diagonal squares are $A+B\pm2C$. Their sum is $2A+2B$, a rational relation in the squared labels, even with repetitions or a zero term. Squaring each label in this relation must still give zero because $b_2=0$, but it gives $4AB+8C^2>0$. Taking $a=b$ includes a three-term arithmetic progression.

## 4. Nonzero fourth-power class: reducing a possible exception to $q=11$

By §2, $b_2$ is now proportional to a nonzero rational vector. Thus $T_2$ is rational up to scale, and $U=W_3$ is defined over $\mathbb Q$. Let $r=\operatorname{rank}R_2\le3$ and $m=\dim U=q-r$. The real image $T_2(U)$ lies in $\mathcal X$ and has a rational basis, so has dimension at most one by $v\ge5$. When $q\le10$ it is zero because $v-6\ge2$.

Suppose $q\ge11$, hence $m\ge8$. The cubic jump $j$ on $U$ is at most three by (2). If it were zero, $T_2$ would kill $U$, leaving at most two full-action pivots on $U$ since $b_2\ne0$. This gives $m\le7$ by §1, a contradiction. Hence $j>0$.

The class $b_3$ modulo the line spanned by $b_2$ is a nonzero rational direction. Indeed, in this two-dimensional rational quotient, restriction followed by compression to $U$ is defined over $\mathbb Q$ and the image contains the identity. If two conjugates of the class were independent, two rank-$j$ compressions would span the identity on $U$, impossible as $2j<m$. Thus
$$
 b_3=\theta c+\rho b_2,\qquad
             c\ \text{rational},\quad \theta\ne0. \tag{4}
$$
In particular $W_4$ is rational by taking the radical of $D_3$ restricted to $U$. On $W_4$ we have $T_2=0$ and $T_3=\theta T(c)$, and all powers **compress** there to scalars because the two independent classes $b_2,b_3$ compress to zero there.

Write $m'=\dim W_4=m-j\ge5$. The first nonzero jump on $W_4$ must occur at degree four. Otherwise $W_4=W_5$, so $T_3(W_4)\subset\mathcal X$ by expanding the sixth power (terms below degree five in the summed site vanish). This image is rational by (4), so has dimension at most one. Its kernel inside $W_4$ has dimension at least four; on this kernel all **full actions** are scalar multiples of inclusion since both $b_2,b_3$ kill it. This contradicts §1. Therefore the scalar jump at degree four gives $m'\le5$. Since $q=r+j+m'$, the only remaining possibility is
$$
 q=11,\qquad v=7,\qquad (r,j,m')=(3,3,5).
$$

## 5. Excluding the $q=11$ exception

Since $j=3$, (2) implies that $T_2(U)$ is a nonzero rational line of centered coordinate evaluations. By rotating, uniformly scaling and translating a site to the origin, use coordinates $(x_a,y_a)$ with $y$ rational and nonconstant. Such changes preserve $W$ and its moment filtration, and multiply each power class by a scalar. Keep notation (4) for the new scaling and write $b_2=\eta c_2$ with $\eta\ne0$ real and $c_2$ rational. The image in (2) is the line of $y$.

For rational weights $w\in U$, denote the four cubic moments in the order $x^3,x^2y,xy^2,y^3$ by $A,B,C,D$. Thus
$$
              A+C=0,\qquad B+D=\eta R
$$
for a rational linear functional $R$ on $U$, by (2) and rationality of $y$. The three forms $C,R,D$ are independent over the reals since the cubic rank is three, and $R,D$ are rational. The expansion at degree three is
$$
 \begin{aligned}
 -w^\top D_3 w
 &=12\big[(A+C)^2+(B+D)^2\big]
      +8(A^2+3B^2+3C^2+D^2)\\
 &=32C^2+36\eta^2R^2-48\eta R D+32D^2 . \tag{5}
 \end{aligned}
$$
For the first line only $-12|p_a|^2|p_b|^2(p_a\cdot p_b)-8(p_a\cdot p_b)^3$ survives the two-sided pairing. By (4) the resulting form is rational after division by $\theta$.

Choose rational $w_0\in U$ with $R(w_0)=D(w_0)=0$, $\gamma=C(w_0)\ne0$. This is possible since the common kernel of the rational forms is rational and $C$ is independent of them. Evaluating (5) there and polarizing against $w_0$ gives $\gamma^2/\theta\in\mathbb Q^\times$ and $C/\gamma$ a rational functional. Subtract the $32C^2$ term after dividing by $\theta$. The coefficients of the remaining form in $(R,D)$ must be rational, since $R,D$ are independent rational forms. Comparing $D^2$ and $RD$ shows
$$
          \theta,\ \eta,\ \gamma^2\ \in\mathbb Q^\times .
$$
Thus $T_2$ itself is rational in the current scaling.

For weights in $W$ let $X,Y,Z$ denote second moments in the order $x^2,xy,y^2$. The quadratic form
$$
                   w^\top D_2w=6X^2+4XZ+6Z^2+8Y^2
$$
is now rational. For rational $w\in U$ the coordinatewise product $yw$ lies in $W$ since the moments through degree two vanish. Its second moments are $(B,C,D)=(\eta R-D,C,D)$. As $w$ ranges over rational $U$, these cover $\mathbb Q\times\gamma\mathbb Q\times\mathbb Q$ by independence of the three rational functionals $R,C/\gamma,D$. Polarizing against such products shows that on rational $W$ one has $X\in\mathbb Q$ and $Y\in\gamma\mathbb Q$: use $Z\in\mathbb Q$ and $\gamma^2\in\mathbb Q^\times$.

The full fourth-power expansion for weights in $W$ is, up to a constant,
$$
 (D_2w)_a=(6X+2Z)x_a^2+8Y x_a y_a+(2X+6Z)y_a^2
            -4(x_a,y_a)\cdot\sum_b w_b p_b|p_b|^2 .
$$
Its differences are rational for rational $w$. Use weights realizing $(X,Y,Z)=(1,0,0)$ and $(0,\gamma,0)$, subtract the entry at the origin, and write $u=\gamma x$. Since $\gamma^2$ and $y$ are rational we obtain
$$
         u^2=a u+b y+f,\qquad u y=c u+d y+g,                \tag{6}
$$
where products of site vectors are entrywise, $a,b,c,d$ are real, and $f,g$ are rational site vectors.

The identity
$$
 (y-c)^2 f+a(y-c)(dy+g)+b y(y-c)^2-(dy+g)^2=0
$$
follows from (6). Pair it with a rational $w\in U$. All terms of site degree at most two vanish. In dot-product notation we have
$$
 w\cdot(y^2 f-g^2)
   =2c\,w\cdot(y f)+(2d-a)\,w\cdot(y g)-b\,w\cdot y^3 .
$$
On $U$ the three functionals on the right, before the displayed coefficients, are the moments of $u^2y,uy^2,y^3$, namely $\gamma^2 B,\gamma C,D$. These are independent and rational, and the left side is rational. Therefore
$$
                     c,\ 2d-a,\ b\in\mathbb Q .
$$

A site with $y=c$ must exist. Otherwise (6) gives $u=(dy+g)/(y-c)$ everywhere, so that $u$ has entry rank at most two and $y$ at most one, contradicting $v=7$. At such a site $cd=-g_a$ is rational. With $s'=u-d$, $\alpha=a-2d\in\mathbb Q$, (6) becomes
$$
      s'(y-c)=g+cd,\qquad (s')^2-\alpha s'=by+f+d^2+\alpha d .
$$
Hence $s'$ is rational off that level. There is at least one such site since $y$ is nonconstant, so $d^2+\alpha d$ is rational. At every site $s'$ is now a root of a rational quadratic. Thus all squared lengths, of the form
$$
      (s'_a-s'_b)^2/\gamma^2+(y_a-y_b)^2,
$$
belong to one finite compositum of quadratic extensions of $\mathbb Q$, of degree a power of two.

But $V$ has a horizontal subspace of rational dimension six since its vertical projection has rank one. Let $X_0$ be the rational space of horizontal coordinates on this kernel. By polarization $X_0X_0\subset L$, in the current scaling. For $0\ne t\in X_0$ one has $tX_0=L$ by equal dimensions, so $X_0/t=L/t^2$ is closed under multiplication and contains one. It is a field by injectivity and hence surjectivity of multiplication by any nonzero member on this finite-dimensional space. Since $t^2\in L$, this degree-six field lies inside the above extension of power-of-two degree, contradicting the tower law. This proves the main theorem.

## 6. Optional profiles for a nonzero fourth-power class

Return to $q=9$ or $10$, with $b_2\ne0$. As in §4, $T_2$ kills the rational space $U=W_3$ of dimension $m=q-r\ge6$. Thus the full actions on $U$ are generated by the rational quotient of dimension two modulo $b_2$, and there are at most two pivots. They have exactly two dimensions since one pivot permits at most three dimensions of weights by §1. Let $k\ge3$ be the first nonzero full-action index there.

Its compression to $U$ is nonzero. Otherwise the entire compression space on $U$ would consist of scalars. The single jump at degree $l$ would have size $m\ge6$, so $l\ge5$. But at such a degree any moment with both exponents at least two would force the three pivots $l-2,l-1,l$ by (1). Hence only the two pure and two once-mixed moments would remain, at most four real dimensions. This is impossible.

Therefore the jump $p$ at $k$ has $1\le p\le2$ by §1. As in (4), $b_k$ modulo $b_2$ is a rational direction since $2p<m$. On the $m-p\ge4$ dimensional radical $W_{k+1}$ of this compression on $U$, all compressed powers are scalar since $b_2,b_k$ compress to zero there. Its single jump has degree $l>k$. Because its size exceeds two, there is a nonzero mixed moment. This forces $l-1,l$ to be pivots on $U$, so $l=k+1$. If $l\ge5$ the preceding three-pivot argument bounds the jump by four, and if $l=4$ the raw bound is five.

In summary $r+p+(m-p)=q$, with $r\le3$, $p\le2$, $m-p\le5$ and the last bound improving to four for $k>3$. These give exactly the profile restrictions stated at the start.

## Reproduction and scope

Run **python3 -IB verify.py** with assertions enabled and compare with **replay.txt**. The checks are auxiliary: they verify the small support and profile counts, squarefree reduction on a test system, exact moment identities on rational configurations and the algebra in (6). The argument above does not rely on a numerical search. The cases $q=9,10$ are not excluded by this theorem.
