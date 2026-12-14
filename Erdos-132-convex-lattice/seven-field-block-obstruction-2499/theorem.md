# A seven-field-block obstruction for nineteen planar sites

**Theorem.** There is no set of nineteen distinct planar sites satisfying all three conditions:

1. exactly nine distinct positive distances;
2. the rational span of their **squares** has dimension seven;
3. the rational span of the point differences has dimension fourteen.

No multiplicity assumption is used. This excludes only the largest possible rational affine dimension in this case. In particular it does not settle the smaller-dimensional cases or [Erdős–Pach #132](https://www.erdosproblems.com/132).

The argument combines the rational coordinate construction in [2488, §§1–3](https://github.com/blakestone-x/math/blob/ad1a0a4421033530ce3e755367daac66ef63b9cd/Erdos-132-convex-lattice/rational-affine-squared-distance-rigidity-2488/theorem.md) with radial moments as in [2493, §3](https://github.com/blakestone-x/math/blob/87a262cb999481aace92545498dd5171b95ac811/Erdos-132-convex-lattice/nineteen-point-squared-distance-rank-seven-2493/theorem.md). The mixed-moment shortcut in §3 below is due to a separate internal referee. All needed steps are given here. We make no claim of priority.

## 1. Seven independent blocks

Suppose $S=\{p_a:1\le a\le19\}$ satisfies the three conditions. It is not collinear, as nineteen points on a line give at least eighteen lengths. Let $V=\operatorname{span}_{\mathbb Q}(S-S)$ and let $L$ be the rational span of the squared lengths. Polarization after translation of one site to the origin shows that $x\cdot y\in L$ for all $x,y\in V$. For a real basis $b_1,b_2$ chosen among the differences, the map
$$
 \Psi x=(b_1\cdot x,b_2\cdot x)^\top
$$
injects $V$ into $L^2$ and is onto by the dimensions $14=2\cdot7$. If $G=(b_j\cdot b_k)$ then $x\cdot y=(\Psi x)^\top G^{-1}\Psi y$. Taking just the first components nonzero shows that $cuv\in L$ for all $u,v\in L$, where $c=(G^{-1})_{11}>0$. Thus $K=cL$ is closed under multiplication. Multiplication by any nonzero member is injective and hence onto the finite-dimensional rational space $K$, giving first $1\in K$ and then the inverses. So $K$ is a degree-seven real number field.

Rescale squared lengths by $c$, writing $\ell=(\ell_1,\ldots,\ell_9)\in K^9$ for the resulting positive labels. Put $\psi=c\Psi$. Then $V$ is identified over $\mathbb Q$ with $K^2$ and
$$
 c(x\cdot y)=(\psi x)^\top J(\psi y),\qquad J=G^{-1}/c.
$$
This nonsingular matrix has entries in $K$ by evaluating the form on the two standard coordinate vectors of $K^2$.

Write $H=\mathbf1^\perp\subset\mathbb Q^{19}$ and $T:H\to V$, $Tu=\sum_a u_a p_a$. It is onto, with kernel $W$ of dimension $q=18-14=4$. For $v\in\mathbb C^9$ use the symmetric **bilinear form** on $H_{\mathbb C}$ given by
$$
 C(v)(u,w)=-\tfrac12 u^\top \Big(\sum_l v_l A_l\Big)w,
$$
where $A_l$ is the symmetric adjacency of squared label $\ell_l$. Thus $C(\mathbf1)$ is half the ordinary dot product on $H$, and $C(\ell)(u,w)=c(Tu)\cdot(Tw)$ on rational vectors.

Let $\sigma_i$ be the seven embeddings $K\hookrightarrow\mathbb C$, with $\sigma_1$ the given real embedding. These are distinct: a nonrational generator has degree seven by primality, and its minimal polynomial has distinct complex roots. The Galois group of its splitting field acts transitively on the seven embeddings. Put
$$
 f_i=\sigma_i(\ell),\qquad h_i=\sigma_i(\ell^{\circ2}),
 \qquad G_i=C(f_i),\qquad H_i=C(h_i),
$$
where $\circ2$ means entrywise squaring.

After extending scalars from $\mathbb Q$ to $\mathbb C$, the maps $u\mapsto\sigma_i(\psi Tu)$, first defined on rational vectors, together induce an isomorphism
$$
 H_{\mathbb C}/W_{\mathbb C}\ \simeq\ \bigoplus_{i=1}^7\mathbb C^2.
$$
Indeed, in a power basis of $K$ the evaluation on its seven embeddings is an invertible Vandermonde matrix. Choose a linear splitting of the quotient to write $H_{\mathbb C}=W_{\mathbb C}\oplus\bigoplus_i U_i$ with each $U_i$ a lifted two-dimensional coordinate block. Then $G_i$ is supported only on $U_i$, where it is represented by the nonsingular $\sigma_i(J)$. This follows by applying the embedding to the rational-input pairing above and extending bilinearly. In particular a combination of the $G_i$ has rank twice the number of nonzero coefficients. No orthogonality of the chosen splitting is required.

The seven label rows $f_i$ are independent and span a space $\mathcal F$ defined over $\mathbb Q$. Indeed write the nine labels in the power basis of $K$; their rational coefficient matrix has rank seven, and its row space is unchanged over $\mathbb C$ by the invertible evaluation matrix.

## 2. The fourth-power restriction

For the physical plane put $z_a=\sqrt c\,p_a$ in real coordinates. On the real subspace $\ker G_1=\{w\in\mathbf1^\perp:\sum_a w_a z_a=0\}$, expansion gives
$$
 -2H_1(w,w)=
 2(\operatorname{tr} M_w)^2+4\operatorname{tr}(M_w^2),
 \qquad M_w=\sum_a w_a z_a z_a^\top. \tag{2}
$$
Thus the restriction has rank at most three, with radical given by $M_w=0$. The same **rank bound** holds for $H_i$ restricted to
$$
 \Delta_i=\ker G_i=W_{\mathbb C}\oplus\bigoplus_{j\ne i} U_j.
$$
For example, take a basis of the kernel of $G_1$ over the splitting field by elimination in rational coordinates on $H$. Its conjugates are bases of the corresponding kernels, and every vanishing four-rowed minor of the restricted form remains zero. Positivity in (2) is used only at the original real embedding.

We will prove that for some real $a$,
$$
                    \operatorname{rank}(H_1-aG_1)\le3. \tag{3}
$$

First, if $h_1\in\mathcal F$, expand $H_1$ in the $G_j$. Apart from $G_1$ at most one block can occur by the rank bound on $\Delta_1$. Subtracting the $G_1$ term gives (3), even with rank at most two. Its coefficient is real by complex conjugation and uniqueness. This covers the zero-normalization case.

Now suppose $h_1\notin\mathcal F$. The all-ones label vector is outside $\mathcal F$ since its form is nondegenerate on the rational space $W$ whereas all $G_j$ vanish there. Choose a rational label vector $v$ completing $\mathcal F,\mathbf1$ to a basis. Uniquely write
$$
 h_1=\alpha\mathbf1+\beta v+\sum_j d_j f_j.
$$
Here $\alpha,\beta\in K$ since the quotient by $\mathcal F$ and the two selected complementary vectors are defined over $\mathbb Q$. If $\beta=0$ then $\alpha\ne0$, contradicting the rank bound on the four-dimensional $W$. So $\beta\ne0$.

The number $\tau=\alpha/\beta$ makes $C(v)+\tau C(\mathbf1)$ singular on $W$. Its determinant there is a polynomial of degree exactly four over $\mathbb Q$, since $C(\mathbf1)$ is nondegenerate on $W$. As $\tau\in K$ and $[K:\mathbb Q]=7$ is prime, $\tau$ must be rational. Set $B=C(v+\tau\mathbf1)$. Conjugating and dividing by $\beta_i=\sigma_i(\beta)\ne0$ gives
$$
 M_i'=H_i/\beta_i=B+\sum_j c_{ij}G_j. \tag{4}
$$
All coefficients belong to the splitting field. For every Galois automorphism $\gamma$, uniqueness gives $\gamma(c_{ij})=c_{\gamma i,\gamma j}$, where the indices denote the permuted embeddings.

## 3. At least two units of common rank

Let $r=\operatorname{rank}(B|_W)\le3$, and let $W_0$ be the rational radical of that restriction; $\dim W_0=4-r$. For rational $w\in W_0$, (2) gives $M_w=0$. The vector representing the covector $H_1(w,-)$ on the real $\mathbf1^\perp$ therefore lies in the span of the two centered coordinate vectors. Indeed expansion of $\sum_a w_a|z-z_a|^4$ leaves only a constant and a linear polynomial in $z$ once the zeroth, first and second moments vanish.

By (4) the same covector equals $\beta_1 B(w,-)$, since all $G_j$ kill $W$. The vector representing $B(w,-)$ by the dot product on $\mathbf1^\perp$ is rational. There is no nonzero rational vector in the span of the two centered coordinate vectors: such a vector would give a nonconstant real linear projection of the sites with rational differences, hence a projection of $V$ of rational dimension at most one. But the kernel of any nonzero real projection on $V$ has rational dimension at most seven, since it lies on a line and dotting with any nonzero member injects that subspace into $L$. This would contradict $\dim_{\mathbb Q}V=14$.

It follows that $B(w,-)=0$ on **all** of $H$. By linearity this holds on the real span of $W_0$ too. Thus on this span every centered label matrix acts by a scalar: in the basis $\mathbf1,v+\tau\mathbf1,f_1,\ldots,f_7$ only the all-ones term can act nontrivially. This assertion concerns the action into $\mathbf1^\perp$, not only its projection back to $W_0$.

Here are the moment details giving $\dim W_0\le2$. Identify the $z_a$ with complex points, and put $D_k=(|z_a-z_b|^{2k})_{a,b}$ for $k\ge1$. Let $P=I-\mathbf1\mathbf1^\top/19$. If $W_0$ is nonzero there is a first $k$ with $P D_k$ acting on it by a nonzero scalar: powers $1,\ldots,9$ of the distinct nonzero labels form a basis by Vandermonde, and the all-ones label matrix acts as $-I$ after centering. We have $k\ge3$ by (4) and the vanishing just proved.

Every real $w$ in this space annihilates polynomials below degree $k$. Indeed, assuming moments below degree $j$ vanish, expansion in the two sites gives
$$
 w^\top D_j w=(-1)^j\sum_{u=0}^j \binom ju^2
   \left|\sum_a w_a z_a^u\bar z_a^{j-u}\right|^2 .
$$
Starting with the constant moment, this gives the claim for $j<k$ and injectivity of the degree-$k$ moments. Also $D_{k-1} w$ is constant, so
$$
 0=\sum_a w_a |z_a|^2(D_{k-1}w)_a
 =(-1)^k\sum_{u=1}^{k-1}
 \binom{k-1}{u}\binom{k-1}{k-u}
 \left|\sum_a w_a z_a^u\bar z_a^{k-u}\right|^2.
$$
For the first equality use $2<k$. For the second, only terms of degree $k$ at each site survive, with the first site's degree raised by the factor $z_a\bar z_a$. All mixed moments vanish. The remaining two pure moments are conjugate, giving at most two real dimensions. Hence
$$
                              2\le r\le3. \tag{5}
$$

## 4. Galois consistency of the other blocks

Choose a complement $Y$ to the radical of $B|_{W_{\mathbb C}}$ inside $W_{\mathbb C}$. It has dimension $r$, with $B|_Y$ nonsingular. For distinct $i,k$ restrict $M_i'$ and $M_k'$ to
$$
                 Y\oplus\bigoplus_{j\notin\{i,k\}}U_j .
$$
Both restrictions have rank at most three by §2. They have identical $Y$ rows and columns by (4). Eliminate the common invertible $Y$ block, subtracting the same Schur correction in both matrices. Each remaining rank is at most $3-r$. Their difference is still the direct sum of $(c_{ij}-c_{kj})G_j$ on the indicated blocks. Thus
$$
 \#\{j\notin\{i,k\}:c_{ij}\ne c_{kj}\}\le3-r\le1. \tag{6}
$$

If any column has nonconstant off-diagonal entries, transitivity and (4) force this in every column. Six entries not all equal give at least five unequal unordered pairs. There would be at least $7\cdot5=35$ disagreements, but (6) allows only $\binom72=21$. So each column $j$ has a common off-diagonal value $c_j$.

Put $B'=B+\sum_j c_jG_j$. For each $i$ it agrees with $M_i'$ on $\Delta_i$, hence has rank at most three there. The whole $W_0$ is in its radical by §3. Eliminate $Y$ as before on the remaining space. The Schur matrix on the seven blocks has rank at most $3-r$ after deleting any one block, and therefore has that bound globally: any minor of order $4-r\le2$ uses at most four blocks among its row and column indices, so survives a deletion. We conclude $\operatorname{rank} B'\le3$. Finally
$$
 H_1-\beta_1(c_{11}-c_1)G_1=\beta_1 B'.
$$
The coefficient is real, because complex conjugation fixes the first embedding and permutes the other indices while respecting the coefficients. This proves (3).

## 5. Low rank forces eighteen cocircular sites

Return to the real plane and use the scaled sites $(x,y)=z_a$. Denote the evaluation space of polynomials of degree at most $j$ by $\mathcal P_j$. Put
$$
 t=\dim\mathcal P_2-3,\qquad
 u=\dim\bigl(\mathcal P_2+\operatorname{span}\{x(x^2+y^2),y(x^2+y^2)\}\bigr)-\dim\mathcal P_2.
$$
These symbols denote dimensions of spaces of vectors of site values. We have $t\ge2$. If no three sites are collinear, any five can be independently interpolated by quadratics using products of lines pairing the other four. If a line contains at least three sites it has at most ten by the nine-length bound. Use three of its sites and two off it: restrictions to the line interpolate three values, and multiples of its equation by linear polynomials adjust both off-line values independently.

For $F=H_1-aG_1$ one has
$$
                       \operatorname{rank} F\ge t+2u.
$$
Indeed on $\mathcal P_1^\perp$ its rank is $t$ with radical $\mathcal P_2^\perp$ by (2). Pairing a vector $w\in\mathcal P_2^\perp$ against the rest of $\mathbf1^\perp$ uses only the linear part
$$
                 -4z\cdot\sum_b w_b z_b |z_b|^2
$$
of the fourth-power expansion, up to the common factor $-1/2$; the squared-distance form vanishes on such a vector. The two centered coordinate vectors are independent, so this pairing has rank $u$. After eliminating the nonsingular $t$-dimensional part inside $\mathcal P_1^\perp$, the pairing is unchanged because $\mathcal P_2^\perp$ is its radical there. A zero block paired by an invertible $u$-by-$u$ block with a complementary subspace contributes rank $2u$.

By (3), $u=0$. Thus the sites lie on both real cubics
$$
        x(x^2+y^2)-Q_1(x,y)=0,\qquad
        y(x^2+y^2)-Q_2(x,y)=0,\qquad \deg Q_j\le2 .
$$
They have a nonconstant common factor. Otherwise their multiples of degree at most $18$ would span dimension $2\binom{17}{2}-\binom{14}{2}$, since by coprimality the intersection consists of multiples of their product. This would leave dimension only $\binom{20}{2}-2\binom{17}{2}+\binom{14}{2}=9$ for evaluations of degree at most $18$, whereas products of eighteen lines interpolate the nineteen sites independently.

The leading homogeneous part of a common real factor divides both leading cubics and thus divides $x^2+y^2$, irreducible over $\mathbb R$. The factor is therefore a circle equation after normalization; it cannot have empty or singleton real locus because the two residual linear factors have independent leading terms and meet in at most one point. At least eighteen sites lie on the circle.

## 6. A short circle count

Write $A$ for the angular parameters of the sites on this circle, modulo $2\pi$. Then $|A|\ge18$ and $|A-A|\le1+2\cdot9=19$, since each positive chord length has at most two oriented angular differences. For $x\in A-A$ two translates of $A$ by negatives of appropriate members of $A$ are subsets of $A-A$, giving
$$
 |A\cap(A+x)|\ge 2|A|-|A-A|.
$$
For $x,y\in A-A$ the triple intersection $A\cap(A+x)\cap(A+y)$ is therefore nonempty. Thus $x-y\in A-A$, so $A-A$ is a finite subgroup of the circle, of order $18$ or $19$.

All nine chord lengths of the corresponding regular polygon occur, exhausting the palette. For order $18$, after division by the squared circumradius all squared chords belong to the rational span of $1,b,b^2$, where $b=2\cos(\pi/9)$ satisfies $b^3-3b=1$; use the cosine recurrence. For order $19$ their rational rank is nine by the prime-polygon argument of 2488, §4. Neither dimension is seven. This contradiction proves the theorem.

## Exact diagnostics

Run **python3 verify.py** with assertions enabled. The program checks the disagreement count, the polynomial dimension and cyclic-subset arithmetic, and a split-prime specialization of a degree-seven coordinate example with more than nine lengths. It also tests the low-rank circle boundary with and without a central point. The finite-field calculations concern identities only, not real positivity or existence of the forbidden set. There is no dependence of the proof on a computational search.
