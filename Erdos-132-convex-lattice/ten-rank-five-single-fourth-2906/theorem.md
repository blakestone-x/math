# Ten distances at squared rank five: excluding fourth-power span one

For a set of $n\ge21$ distinct sites in the Euclidean plane with exactly ten positive distances, let $\lambda_1,\ldots,\lambda_{10}$ be their **squares**. Define
$$
 s=\dim_{\mathbb Q}\langle\lambda_i\rangle_{\mathbb Q},\qquad
 h=\dim_{\mathbb Q}\left\{\sum_i c_i\lambda_i^2:
           c\in\mathbb Q^{10},\ \sum_i c_i\lambda_i=0\right\}.
$$
Thus $h$ counts the span of fourth-power values of relations on the squares; there is no zero-sum condition on the coefficients. A distance is *rare* if at most $n$ unordered pairs realize it.

**2906. Theorem.** If $s=5$ and $h=1$, two distinct distances are rare.

**Corollary.** For $s=5$, failure to have two rare distances requires rational affine dimension six and $h=2$.

The corollary uses [2890]. This note does **not** exclude $h=2$, resolve rank five or order 21 in general, or prove the unrestricted [Erdős–Pach conjecture][ep]. The proof combines the rational moment method of [2890] with quadratic multiplication on rational kernels, a radial trace calculation, and sign and support arguments. The new arguments are analytic; imported results include computer-assisted dependencies. No historical priority claim.

## 1. The rational quadratic space

Assume failure, with $s=5$ and $h=1$. We specify the inputs from [2890, §§1–3][2890]. The rational span $V$ of all physical differences has dimension six. At most six points are on a line. The squared diameter is the only rare label and no partition into at least two parts with some nonsingleton can have disjoint within- and between-part palettes. In the notation below, the physical centered coordinate plane contains no nonzero rational vector; moreover two real independent centered physical linear coordinates cannot both have their entries in a single rational space of real numbers of dimension at most three. These are the rank-one projection exclusion and the last observation of [2890, §1][2890].

Write $\mathbf1$ for the constant vector and
$$
 \mathcal H=\mathbf1^\perp,\qquad
 W=\{w\in\mathbb Q^n:\ \sum w_i=0,\ \sum w_i p_i=0\},
 \quad q=\dim W=n-7\ge14,\qquad Y=W^\perp .
$$
Here $p_i=(x_i,y_i)$ are the sites, and **$Y$ includes constants**, so has dimension seven. We extend spaces to the reals and use complexifications as needed. A rational space in site coordinates means one defined over $\mathbb Q$, not that every vector in its real span has rational entries. Pairings including complexified ones are bilinear. Use $P_E$ for orthogonal projection onto a real space $E$. Write $X\subset Y$ for the plane of centered physical linear coordinates. Constants and the conjugates of $X$ span $Y$ over $\mathbb C$ by the rational definition of $W$. Conjugation always uses all automorphisms of $\mathbb C$ over $\mathbb Q$, as in [2890]; in particular an invariant complex subspace is rational by its unique reduced row echelon basis. Conjugation preserves algebraic identities and ranks but need not preserve positivity.

For a label row $c$ let $D(c)$ be the matrix with off-diagonal entries prescribed by the labels and diagonal zero. As in [2890, §2][2890] the full action $P_{\mathcal H} D(c)|_W$ factors through a rational quotient of dimension five, by the rows of rational-linear functions on the squares. Write $B_k$ for the class of the row $(\lambda_i^k)_i$, $D_k$ for its original matrix, $T_k=P_{\mathcal H} D_k|_W$ for the full action and $R_k=P_W T_k$ for the compression. We have $B_1=0$; the powers span by Vandermonde. On any subspace $E$ of $W$ the compression space contains identity by using the negative all-ones row. The conjugates of $B_2$ span a rational line since $h=1$.

For site evaluations use $P_i$ for polynomials of degree at most $i$, and $H_i$ for **formal** homogeneous degree $i$ polynomials in two variables. For $E\subset W$ the filtration $E_l=E\cap P_{l-1}^\perp$ has jumps of size $\dim E_l-\dim E_{l+1}$ at degree $l$. These telescope to $\dim E$. A pivot on $E$ is an index $k$ where $T_k|_E$ is not in the span of the preceding full actions there. We use the following facts from [2890, (2)–(4)][2890]:

* A jump at $l$ forces a pivot at $l$, and the compression of $D_l$ on $E_l$ has rank that jump and radical $E_{l+1}$. If every compression on nonzero $E$ is scalar, there is just one jump, of size $\dim E$.
* For $l\ge3$ a jump of size at least three forces pivots $l-1,l$. For $l\ge5$ a jump of size at least five forces $l-2,l-1,l$. Indeed the pure complex moments have at most two real dimensions, and the pure ones together with the moments having a smaller exponent one have at most four. At most two pivots starting at four or later allow at most six dimensions; one starting at three or later allows at most two.
* Write $\rho=x^2+y^2$, $U=W_3=\ker R_2$ and $b=\operatorname{rank}R_2\le3$. Then $T_2(U)\subset X$. Also $T_3(W_6)=0$, and for $w\in W_4$,
$$
 T_3w=P_{\mathcal H}\left(3\operatorname{tr}(M)\rho+12p^\top M p
                             -6p\cdot\sum_i w_i\rho_i^2p_i\right),
 \qquad M=\sum_i w_i\rho_i p_i p_i^\top .                           \tag{1}
$$
Here a polynomial on the right denotes its evaluations at the sites.

As $B_2$ spans a rational line, $R_2,T_2$ are rational up to the same scale. Thus $U$ is rational and $T_2(U)=0$, since there is no rational line in $X$. It follows that
$$
             F=T_2(W)\subset P_2,\qquad
             \dim F=b,\qquad Z=U^\perp=Y\oplus F=Y+P_2
$$
are rational spaces, with $P_W$ mapping $F$ isomorphically to $S=\operatorname{im}R_2=P_W P_2$. The last image description follows from the moment rank. Indeed the full expansion for $w\in W$ is
$$
 T_2w=P_{\mathcal H}\left(2\operatorname{tr}(M_2)\rho+4p^\top M_2p
                              -4p\cdot\sum_i w_i\rho_i p_i\right),
 \qquad M_2=\sum_i w_i p_i p_i^\top .                               \tag{2}
$$
In particular $\rho H_1$ annihilates $U$ by noncollinearity. We have $b\ge1$: otherwise $T_2=0$, excluded by the argument at the end of [2890, §2][2890], which needs only that vanishing, the conjugate description of $Y$, and the size, line and circle bounds proved there.

## 2. Multiplication and jumps

Let $j$ denote the cubic jump on $U$, at most two because $\rho H_1$ annihilates $U$. For $j>0$ let $d$ be the dimension of the span of the conjugates of $B_3$ **modulo** the line of $B_2$. It is positive by the cubic compression rank on $U$. Let $C$ be the image of that compression, equivalently $P_U P_3$, and let $t$ be the dimension of the sum of all its conjugates. Put
$$
             N=U\cap\left(\sum_\sigma C^\sigma\right)^\perp,
       \qquad \dim N=q-b-t,\qquad \ell=\dim N-\dim N_5 .
$$
If $j=0$ use $C=0,\ t=0,\ N=U$ without defining $d$. In all cases $N$ is rational, $N\subset W_4$, and $\ell$ is its quartic jump. For $j>0$, at most $d$ conjugate compressions suffice to span them all, so $t\le dj$. We have $d\le3$: four directions together with $B_2$ would span the quotient, giving identity on $U$ using matrices of total rank at most eight, whereas $\dim U\ge11$. When $d=1$, $N=W_4$ since $C$ itself is rational.

Here and below products in site space are entrywise; a product of subspaces denotes the span of the products. We have
$$
                              F Y\subset N^\perp .                    \tag{3}
$$
Indeed $F$ times each physical coordinate belongs to $P_3$, and $F,N$ are rational; take all conjugates and include constants. Choose quadratic representatives for a basis of $F$; their leading forms span a $b$-space $A\subset H_2$ by independence modulo $Y$. The forms in $H_2$ whose evaluations belong to $Y$ form a $(3-b)$-space $A_0$.

* If $b<3$, $\ell\le3$: (3) kills the two independent quartic leaders in $A A_0$ on $N$, since one factor space has dimension one and the other two. If $b=3$, we have $\ell\le5$ and $N_5$ is rational, as it is the annihilator in $N$ of $F F$, whose leading products span $H_4$.
* For $w\in N_5$ and $f\in F$ we have $fw\in U$. Indeed (3) puts the product in $W$, and its moments through degree two vanish. Thus the quintic leaders $A\rho H_1$ annihilate $N_5$, so the quintic jump there is at most $5-b$. If $j=0$ then $U=W_4$ and the larger list $A H_3$ gives a bound $3-b$ instead. We used $\dim A H_k\ge b+k$, obtained by choosing a basis with different leading monomials and multiplying by the $k+1$ monomials of degree $k$.

For clarity let $h_i=\dim P_i$, $\Delta_i=h_i-h_{i-1}$, $h_{-1}=0$. A jump on any $E\subset W$ is bounded by the corresponding $\Delta_i$. Once $\Delta_i<i+1$, the increments cannot increase: the nonzero space of leading forms of relations of degree $i$ has dimension $i+1-\Delta_i$, and multiplying by $H_1$ gives at least one more independent relation at the next degree. Thus $h_5\le17$ implies $\Delta_k\le3$ for $k\ge5$; otherwise the first six increments would be at least $1,2,3,4,4,4$.

**Zero cubic jump.** If $j=0$ then $h_5\le\dim W_6^\perp\le7+b+\ell+3-b\le15$. The case $\Delta_5=3$ would need $h_5=15$ with increments $1,2,3,3,3,3$, so $\ell\le\Delta_4=3$ and the same bound gives $h_5\le13$. Thus $\Delta_k\le2$ from five on. Also $\Delta_4\le4$, since otherwise $h_4=15$ and $h_5$ cannot equal $h_4<n$ (stagnation would persist to all degrees). There are at most four full pivots on $U$, since $B_2$ kills it. This gives
$$
                         q\le b+4+3\cdot2\le13,
$$
impossible.

**One cubic direction.** If $d=1$ then
$$
                   h_5\le\dim W_6^\perp\le7+b+j+\ell+5-b=12+j+\ell.
$$
Suppose $b<3$ or $\ell\le3$ or $(j,\ell)=(1,4)$. Then $j+\ell\le5$, so jumps from degree five on are at most three. There are at most four jumps on $U$. If $\ell=0$, $q\le b+2+3\cdot3\le14$. Otherwise $q\le b+j+\ell+2\cdot3\le14$. Equality in either bound requires $b=3$ and every available later jump to have size three. But at degree five the jump is at most $5-b=2$, so the first later jump is at least at degree six and also forces the preceding pivot with zero jump. This exceeds the four available pivots. Hence
$$
          d=1:\qquad b=3,\quad \ell=5\ \text{or}\ (j,\ell)=(2,4).     \tag{4}
$$

## 3. Two or three cubic directions

On $N$ the $1+d$ classes used for $B_2$ and an independent basis from the cubic orbit all compress to zero. Moreover on a rational subspace of $N$ contained in $W_6$ all those classes vanish as full actions: use $T_3(W_6)=0$ and conjugation.

If $d=3$, $\dim N\ge8-b$ and all compressions on $N$ are scalar. Its sole jump cannot be at five, by the $5-b$ bound. A later jump would leave only one full pivot by the preceding observation. Thus the jump is at four. Since $\ell\le5$, equality forces
$$
               d=3:\qquad b=3,\quad \ell=5,\quad j=2,\quad t=6.       \tag{5}
$$

Let $d=2$. Here $\dim N\ge10-b$ and its compression space has dimension at most two, including identity. Whenever a nonzero compression there has rank smaller than half the dimension, it is a rational direction: otherwise two conjugates would have to span identity. In particular its radical is rational.

Suppose $\ell=0$. If the quintic jump is also zero, $N\subset W_6$ has at most two full pivots starting at four or later, impossible as $\dim N\ge7$. Otherwise $D_5$ compresses on $N$ to rank at most $5-b<(10-b)/2$, so $N_6$ is rational. It has dimension at least five and scalar compressions because $B_5$ supplies an additional independent class vanishing under compression there. Its sole jump is at least at degree six and has size at least five, needing three full pivots, but at most two remain.

Thus $\ell>0$. Now $N_5$ is rational: for $b=3$ use §2 and otherwise $\ell\le3<(10-b)/2$. It has scalar compressions since $B_4$ is independent of the $1+d$ classes by its compression on $N$. If $\dim N_5>5-b$, its sole jump is at a degree $l\ge6$. Again there are at most two full pivots on $N_5$. Since the jump has size at least three, these must be $l-1,l$. Thus $T_4$ kills $N_5$ as well, leaving at most one pivot by that same independence, a contradiction. Consequently
$$
             10-b-\ell\le\dim N_5\le5-b.
$$
We conclude
$$
               d=2:\qquad b=3,\quad \ell=5,\quad j=2,\quad t=4.       \tag{6}
$$
In particular in (5) and (6) two conjugates of the cubic image $C$, one the physical image, have zero intersection: the $d$ independent classes chosen including the physical one give $d$ images of dimension two spanning $2d$.

## 4. Recovering the radial direction

We now always have $b=3$. Use $S$ as a rational three-space. Regard $R=R_2$ as a symmetric tensor in $\operatorname{Sym}^2 S$, hence a map from the dual to $S$ (via the ambient pairing). It is invertible in these dimensions and positive definite. For $q'\in S$ let $f_{q'}$ be its unique preimage in $F$ under $P_W$. This is a rational linear identification. The physical parametrization of $S$ uses
$$
               p=P_W x^2,\qquad u=P_W(xy),\qquad r=P_W y^2,
               \qquad a=p+r.
$$
Here $p$ without an index in tensor formulas is a vector in $S$, separate from the physical sites $p_i$. Products inside $P_W$ are pointwise. Formula (2) gives
$$
 R=2aa^\top+4(pp^\top+2uu^\top+rr^\top),\qquad a^\top R^{-1}a=1/4.    \tag{7}
$$
The second equality follows by inversion in the basis $p,u,r$, where $R$ has diagonal $6,8,6$ and the only nonzero off-diagonal pair is $2$ in the $p,r$ positions. The harmonic plane $\langle p-r,2u\rangle$ is perpendicular to $a$ for $R^{-1}$, and those two generators are orthogonal with equal square $1/2$.

For $w\in N$ define the symmetric form
$$
              Z_w(q',q'')=\sum_i w_i f_{q'}(i) f_{q''}(i) .
$$
The rational space $\mathscr Z$ of these forms has dimension $\ell$, since the products span all leading quartics and $N$ annihilates cubics. For instance $Z_w(u,u)=Z_w(p,r)$. Thus
$$
      \operatorname{tr}(RZ_w)=6Z_w(a,a),\qquad
      P_W T_3 w=3(R-aa^\top)Z_w a
              =3\left(RZ_w-\tfrac16\operatorname{tr}(RZ_w) I\right)a . \tag{8}
$$
Indeed $Z_w a$ gives the three entries $M_{11},M_{12},M_{22}$ of (1) in the dual basis; multiply out (7).

**Normalization.** We can assume $R$ rational by a positive rescaling, since $B_2$ spans a rational line. If $\ell=5$ the annihilator of $\mathscr Z$ is the line of $R-6aa^\top$, which has rank three by (7). Therefore $a$ is a rational projective direction: for any conjugate of this tensor, comparing it with a proportional copy first forces the scalar to be one (a difference of two rank-one terms cannot have rank three), then $a^\sigma=\pm a$.

If $\ell=4$ then $d=1$. The map
$$
          v'\longmapsto\left(w\longmapsto
             \left(RZ_w-\tfrac16\operatorname{tr}(RZ_w)I\right)v'\right)
$$
is rational and injective. Indeed subtracting one sixth of the trace times identity is an invertible transformation on the six-dimensional space of endomorphisms self-adjoint for $R^{-1}$. Those killing a given nonzero vector have dimension three by symmetry, too small for $\mathscr Z$. But $P_W T_3|_N$ is rational up to scale, since $B_3$ modulo $B_2$ spans a rational line and $B_2$ kills $N$. Thus again $a$ is a rational direction.

Choose a further positive scaling to make $a$ rational. Then $R$ stays rational by the normalization $a^\top R^{-1}a=1/4$: multiplying the Gram form by $c$ multiplies $a$ by $c$ and $R$ by $c^2$, and $c^2$ is rational here. These rescalings preserve every projective orbit and every subspace used here, since the original and conjugate classes only rescale. The class $B_2$ itself is rational since its rational line maps nontrivially to $R$.

For each symmetric two-by-two matrix $H$ write $Q_H(p_i)=p_i^\top H p_i$ and use $f_H$ as shorthand for $f_{P_W Q_H}$. We have unique linear corrections
$$
                         f_H=P_{\mathcal H}(Q_H+L(H)\cdot p_i),
$$
with $L$ a real linear map to the plane; uniqueness uses noncollinearity. Translate so that $L(I)=0$, possible by completing the square. Thus $f_a=P_{\mathcal H}\rho$. All projected quadratic leaders are unchanged by translation.

For $w\in N$, the vector $w\rho$ lies in $W$ since $f_a\in F$ and (3) gives $wf_a\in W$, to which we need only add a multiple of $w$. Formulas (1) and (2) give
$$
                        T_3w-\tfrac32 T_2(w\rho)
                                  =6P_{\mathcal H}Q_M.                \tag{9}
$$
In particular if $w$ is rational, the $T_2$ term is rational as $T_2(w\rho)=T_2(w f_a)$, and the right side has rational $W$ projection by (8). Subtract its rational lift in $F$; the result is the centered evaluation of $-6L(M)\cdot p_i$.

When $d=1$, $T_3|_N$ is rational: it is rational up to scale, and its projection in (8) is rational and nonzero by the same injectivity argument (valid also at $\ell=5$). Thus $L(M)=0$ for all these $M$ by absence of a rational projection. At $\ell=5$ these matrices fill the symmetric three-space; at $\ell=4$ they span at least two dimensions, since at most two quartic moments are missed in (1).

When $d=2,3$, the entries of $T_3|_N$ in rational bases lie in one rational space of real numbers of dimension at most $d$, using the rational orbit span of $B_3$ modulo $B_2$. That space contains one since the projection (8) is rational and nonzero. By (9) and the observation about independent coordinates in §1, $L$ has rank at most one, since here $\ell=5$ and all $M$ occur.

In fact $L=0$ for $d=2,3$. To see this, put $z=x+\mathrm i y$ and
$$
          f_+=f_{p-r}+\mathrm i f_{2u}
               =P_{\mathcal H}(z^2+\alpha z+\beta\bar z),
          \qquad f_-=\overline{f_+}.
$$
The site vector $f_+ f_- - f_a^2$ is rational: the sum of the squares of $f_{p-r},f_{2u}$ is rational by (7), since the sum of the corresponding two tensor squares in $S$ equals $(R-4aa^\top)/2$ and the identification with $F$ is rational. Its degree-four terms cancel. Its projection onto $U$ is therefore a rational vector in $C$; by (5) or (6) this is zero. Modulo the terms killed on $U$, the only cubic terms are
$\bar\beta z^3+\beta\bar z^3$; $j=2$ makes these two monomials independent there. Hence $\beta=0$, and if $\alpha\ne0$ the real and imaginary parts of $\alpha z$ give correction rank two, impossible.

We are left with two possibilities:
$$
           L=0,\qquad\text{or}\qquad
           d=1,\quad j=2,\quad\ell=4,\quad\operatorname{rank} L=1.   \tag{10}
$$

## 5. No linear corrections: the sign blocks

Assume $L=0$. Every conjugate of the translated physical list $(p_i)$ has the form
$$
                          p_i^\sigma=\epsilon_i^\sigma O_\sigma p_i,
             \qquad O_\sigma\in O_2(\mathbb C),\quad
             \epsilon_i^\sigma\in\{1,-1\}.                           \tag{11}
$$
Here is the verification. In $S$ the conjugate radial vector is unchanged, and the two conjugate harmonic vectors give another orthogonal basis of the same harmonic plane with the same squares, by (7) and rationality of $R,a$. Any such change on the harmonic pair comes from a complex orthogonal transformation on the original plane: in coordinates $x\pm\mathrm i y$ these transformations rescale reciprocally or do so after swapping, and the pair of squares admits the same operations by taking square roots. Since the lift to $F$ gives the actual centered quadratic evaluations with no linear corrections, after undoing this orthogonal change the conjugate matrices $p_i^\sigma(p_i^\sigma)^\top$ equal $p_i p_i^\top$ up to one common constant symmetric matrix $A$. The determinant condition
$$
                       \det A+p_i^\top\operatorname{adj}(A)p_i=0
$$
at all sites forces $\operatorname{adj}(A)=0$ by $b=3$ and hence $A=0$. This proves (11), also preserving a possible zero site.

On nonzero sites the signs are unique up to a common sign: two choices would put all nonzero vectors in the $\pm1$ eigenspaces of a fixed nonscalar transformation, hence on at most two lines, impossible. Normalize one sign to be positive. Composition in (11) then gives a finite group of sign lists under pointwise multiplication, since the signs themselves are rational. Group the nonzero sites into blocks by equality of their sign characters on that group. With $B$ blocks there are at most $2^{B-1}$ lists. At least five are needed, since each determines the conjugate squared label row and the conjugates of that row span five dimensions by $s=5$. Thus $B\ge4$.

The span of all conjugates of the two **uncentered** linear coordinate lists is exactly the direct sum of the spaces of physical linear evaluations separately supported on the blocks. Indeed (11) supplies both signed coordinates for every list, and averaging against each character isolates the corresponding block since different sign characters are orthogonal. This span lies in $Y$. Multiplying it by $\rho$ also gives vectors in $Y$: use (2) and $L=0$ to see that $\rho x,\rho y$ annihilate $W$ by matching the linear terms there, and use (11) to see that $\rho$ is unchanged by every conjugation. Thus the span cannot contain constants since $P_W\rho=a\ne0$. It has dimension exactly six since adjoining constants spans $Y$. The sum of the linear dimensions of the blocks, each one or two, is therefore six. In particular at most two blocks are two-dimensional and at least two are one-dimensional.

For a pair of nonzero sites $i,j$ the squared label transforms to
$$
                \rho_i+\rho_j-2\,\epsilon_i^\sigma\epsilon_j^\sigma
                                      p_i\cdot p_j .
$$
If their blocks are different and their dot product is nonzero, the set of conjugations changing this label specifies the nontrivial product of their two characters. Thus pairs with any fixed such product and nonzero dot product are a union of entire labels; a zero site, a zero dot product or a within-block pair cannot produce one of them. Block pairs for a given product are disjoint, since a block has only one possible partner.

For any occurring nontrivial product not involving a two-dimensional block paired with another two-dimensional block, the largest label in the product class is rare. Indeed in each such pair of blocks, designate a one-dimensional side. Deleting the zero dot products just removes all vertices on the other side orthogonal to that one-dimensional direction. The remaining pairs are complete bipartite. Apply [2628] to their largest cross distance and sum the two side sizes over disjoint components.

If there is a two-dimensional block, pairing it with each of two different one-dimensional blocks gives two such distinct occurring products: not all dot products in either pair can vanish, and neither product can join two two-dimensional blocks since there are at most two of the latter. If all blocks are one-dimensional and at most one such product occurs, the graph of nonorthogonality between different blocks is a matching plus isolates. Its separate components span mutually orthogonal spaces. Either some component spans the plane, hence is the only component and has at most two blocks, or all span lines and at most two such orthogonal lines occur. Hence the sites lie in at most two lines. This is again impossible. We obtain two rare labels in every case.

## 6. Rank-one correction: two rational projected directions

We now assume the second case of (10). Thus $N=W_4$, $C=P_U P_3$ is a rational plane, and the cubic compression on $U$ is rational up to scale. Define the rational map
$$
 \Theta:Y\longrightarrow\operatorname{Hom}(F,C),\qquad
                       \Theta(g)(f)=P_U(fg).
$$
It is well-defined by (3). We show that it has rank exactly two and restricts to an isomorphism from the physical coordinate plane onto its image. Translates of the coordinate lists are equivalent here since $\Theta(\mathbf1)=0$.

Choose a rational orthogonal basis of the harmonic plane for the metric $R^{-1}$. After a real orthogonal choice of site axes its vectors have the form $c(p-r),c'(2u)$ with nonzero real $c,c'$ and $k=c'/c$ satisfying $k^2\in\mathbb Q$, by (7) and the double-angle action. For $w\in U_{\mathbb Q}$ let
$$
                    z(w)=\sum_i w_i(x_i+\mathrm i y_i)^3 .
$$
For any rational $f\in F$, the vector $\sum_i w_i f(i)p_i$ lies in $V$ because $\sum_i w_i f(i)=0$. For the two basis lifts, in complex physical coordinates these vectors are
$$
                   (c/2)\,z(w),\qquad
                   -(\mathrm i c'/2)\,z(w),
$$
respectively. Indeed lower terms vanish on $U$ and both mixed cubic moments vanish. The radial lift gives zero. These vectors span over $\mathbb Q$ a subspace $V_0\subset V$ of dimension equal to the rank of $\Theta$: $Y$ modulo constants is naturally the rational dual of $V$ by evaluating rational linear functions on differences from a fixed site, and the displayed sums are precisely the resulting transpose functionals. The two physical outputs for a nonzero $z(w)$ are perpendicular; in particular $\Theta$ is injective on the physical plane.

Take $w_1,w_2$ in the rational $U$ so that $z_1=z(w_1),z_2=z(w_2)$ are real-linearly independent, possible since $j=2$. The cubic compression evaluated on rational weights is $-2\operatorname{Re}(z(w)\overline{z(w')})$ by the cubic moment formula. Since it is rational up to scale, all inner products after dividing the vectors by $z_1$ are rational. Consequently $z_2/z_1$ is a nonreal element generating an imaginary quadratic field $J$ (its real part and squared norm are rational), and every $z(w)/z_1$ lies in $J$ by taking inner products with this basis. After a similarity, $V_0$ is therefore the rational span of $J$ and $\mathrm i k J$.

If $\mathrm i k\in J$ this has dimension two, as required. Otherwise it is biquadratic, of the form $E+\mathrm i k E$ for a real quadratic field $E$: write $J=\mathbb Q(\mathrm i\sqrt e)$ with $e>0$ rational and use $E=\mathbb Q(k\sqrt e)$. We exclude this second possibility.

In the physical coordinates $x+\mathrm i k y$, the subspace $V_0$ would be $E^2$ with metric $x^2+k^2 y^2$. Pairing with the two axes of this subspace shows that the $E$-span of all individual coordinates of $V$ is contained in the rescaled five-dimensional rational span of the squared labels, by polarization. It contains one and has $E$-dimension exactly two, since $V$ has rational dimension six. Write it as $E+E\tau$. Then $\tau^2\notin E+E\tau$, since otherwise the squared labels would span at most four dimensions. Project each site difference to its pair of coefficients of $\tau$. This projection has rational image dimension two, its kernel on $V$ being exactly $E^2$. The squared length in this projected plane, still with the above positive metric, is the coefficient of $\tau^2$ in the original square in $E+E\tau+E\tau^2$. Thus it is determined by the original label. Its rational span has dimension one, since the original squared span contains $E+E\tau$.

If there are coincident projected sites their fibers give a prohibited separating partition by vanishing versus nonvanishing of this coefficient. Otherwise we have $n$ distinct projected sites with at most ten distances of squared rank one. [2866, Theorem B and its at-most-ten extension][2866] supplies two rare distances there. Each consists of entire original labels, giving two original rare distances. This contradiction proves the assertion about $\Theta$.

## 7. The small support

Put
$$
     Y'=\ker\Theta=\{g\in Y:Fg\subset Y+F\},\qquad
     D=\{g\in Y:Fg\subset Y\}.
$$
We have $\dim Y'=5$. For $g\in Y'$ let $M_g$ be the endomorphism of $S$ given by the $F$ component of multiplying by $g$ on $F$, using the splitting $Y\oplus F$. This endomorphism is self-adjoint for **every** $Z_w$ from §4:
$$
                   Z_w(q',M_g q'')=Z_w(M_g q',q'').
$$
Both sides equal $\sum_i w_i f_{q'}(i) f_{q''}(i) g_i$ by (3).

This forces $M_g$ to be scalar. Indeed for $M=M_g$ the map
$$
        q'\wedge q''\longmapsto q'(M q'')-q''(M q')
              \quad\text{from }\bigwedge^2 S\text{ to }\operatorname{Sym}^2 S
$$
(with symmetric products on the right) has image in the two-dimensional annihilator of $\mathscr Z$, since $\ell=4$. Its kernel contains a nonzero bivector, necessarily decomposable in dimension three. For that independent pair the identity of symmetric products forces $M q'=c q', M q''=c q''$ for the same $c$, by comparing coefficients in a basis starting with the pair. If $M-cI$ is nonzero it has rank one. In that case the image of the displayed map is two-dimensional, consisting of products of a fixed vector with the kernel plane of $M-cI$ (substitute $M-cI=v\otimes\phi$). These products all have rank at most two. But the annihilator contains the rank-three tensor $R-6aa^\top$ of §4, a contradiction.

Subtracting scalar multiples of $\mathbf1$ now shows
$$
               Y'=D\oplus\langle\mathbf1\rangle,\qquad
               \dim D=4,\qquad Y=Y'\oplus X.                         \tag{11a}
$$
The last equality uses §6. We will show that $D$ is invariant under multiplication by $F$.

Write $L(H)=\operatorname{tr}(H_0 H)\,e_0$ for a nonzero traceless real symmetric $H_0$ and a nonzero vector $e_0$, using $L(I)=0$. Comparing the linear terms in (2) with the formula defining the correction gives, as a pair of evaluations,
$$
                   \rho p_i+ e_0 Q_{H_0}(p_i)\ \in Y^2.               \tag{12}
$$
Indeed (2) has quadratic matrix $2\operatorname{tr}(M_2)I+4M_2$ and correction $4\operatorname{tr}(H_0 M_2)e_0$; the linear terms are unique by noncollinearity. Hence $\rho Y\subseteq Y+F$ by (11a), since $P_{\mathcal H}\rho=f_a$. The map $T:Y\to F$ given by its $F$ component has rank two: one direction comes from constants and one from (12), independent since $H_0$ is traceless and $b=3$. The map vanishes on $D$.

For $g\in D$ we have $\rho g\in Y'$: it lies in $Y$ and for each $f\in F$,
$$
                        P_U(f\rho g)=P_U(\rho(fg))=0
$$
since $fg\in Y$. Write $\rho g=g'+c\mathbf1$ with $g'\in D$. Now $T(fg)=cf$ for every $f\in F$, impossible at nonzero $c$ since $\operatorname{rank}T=2<3$. Thus $\rho D\subseteq D$ and $FD\subseteq\ker T$.

For fixed $g\in D$ let $A_g:F\to X$ be the $X$ component of $fg$ in (11a). Its rank is at most one, since $\ker T$ has dimension five and contains $D$. It kills $f_a$ by the preceding paragraph. On the two-dimensional harmonic part of $F$ choose a nonzero $f$ killed by $A_g$. For any $f'\in F$,
$$
             \Theta(A_g(f'))(f)=P_U(ff'g)=\Theta(A_g(f))(f')=0 .
$$
Multiplication by such a nonzero harmonic $f$ followed by $P_U$ is injective on $X$: the calculation in §6 with the two orthogonal harmonic generators gives a nonzero real linear combination of the identity and a quarter-turn acting on cubic moments, which span the real plane. Thus $A_g=0$. Since also $T(fg)=0$ and $\ker T\cap Y'=D$, this proves $FD\subseteq D$.

Group sites by their common tuple of values of a basis of $F$. At most four such fibers can meet the support of $D$. Indeed the indicator of each fiber acts on $D$ by multiplication: take a linear combination separating the finitely many tuples and interpolate. Nonzero restrictions to different fibers are independent. Rotate the physical axes so $H_0$ is off-diagonal. The fiber data are then equivalent to
$$
                          x^2,\quad y^2,\quad xy+\alpha x+\beta y
$$
for real constants $\alpha,\beta$, by the correction formula. Each fiber has at most two sites except for at most one fiber of size three. To see this, when both coordinates are nonzero, the four possible sign choices cannot agree on the third value, by taking their alternating sum. A triple has two equal $x$ with opposite $y$, forcing $x=-\beta$, and two equal $y$ with opposite $x$, forcing $y=-\alpha$. This fixes the two squares and only one triple can occur among the four choices. A zero coordinate already permits at most two choices.

Thus at most nine sites support $D$. On the other at least twelve, all members of $Y$ are physical affine evaluations by (11a). The two components of (12) give actual cubic equations there with leading terms $x\rho,y\rho$. They have a common real factor since twelve exceeds nine by the coprime intersection bound of [2746, §5][2746]. Its leading form divides $\rho$, irreducible over the reals, so normalize the factor to $\rho+U_1+c$ with $U_1$ linear homogeneous. Comparing the two quadratic terms gives
$$
      e_{0,x} Q_{H_0}=xU_1+c_1\rho,\qquad
      e_{0,y} Q_{H_0}=yU_1+c_2\rho .
$$
Eliminating $Q_{H_0}$ forces $U_1=0$, since a product of real linears cannot equal a nonzero multiple of $\rho$ and $e_0\ne0$. This contradicts the nonzero traceless $H_0$. The last case of (10) is excluded, proving the theorem. $\square$

## Dependencies

The [hash list](antecedents.sha256) identifies the exact theorem files below by batch. The small coprime intersection bound in §7 counts the codimension of the two spaces of multiples in sufficiently high degree and uses polynomial interpolation at the common sites. There is no further computational test for this note.

[ep]: https://www.erdosproblems.com/132
[2890]: https://github.com/blakestone-x/math/blob/ce9d32267032cc05bee7b15ac939df5e5032cd23/Erdos-132-convex-lattice/ten-rank-five-orbit-reduction-2890/theorem.md
[2746]: https://github.com/blakestone-x/math/blob/43f3b314a1445d52ef153c5dcdaa79de3435879e/Planar-Distance-Sets/nine-distances-rank-five-quintic-2746/theorem.md
[2866]: https://github.com/blakestone-x/math/blob/abfdf7f48f37f70a015d32fae1281cace75813dc/Erdos-132-convex-lattice/ten-minimum-dyadic-layer-2866/theorem.md
[2628]: https://github.com/blakestone-x/math/blob/aa50762ab6282d7e755a55ffc46aed6c0e3403ca/Erdos-132-convex-lattice/strictly-convex-bichromatic-max-2628/theorem.md
