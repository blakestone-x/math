# Ten planar distances of squared rank five: the remaining fourth-power spans

Let $S=\{p_1,\ldots,p_n\}$ consist of $n\ge21$ distinct Euclidean plane sites realizing exactly ten positive distances. Denote their **squares** by $\lambda=(\lambda_1,\ldots,\lambda_{10})$ and write
$$
 V=\operatorname{span}_{\mathbb Q}(S-S),\qquad
 L=\operatorname{span}_{\mathbb Q}\{\lambda_i\},\qquad
 v=\dim_{\mathbb Q}V,\qquad s=\dim_{\mathbb Q}L .
$$
Define
$$
 h=\dim_{\mathbb Q}\left\{
       \sum_i c_i\lambda_i^2:\ c\in\mathbb Q^{10},\quad
                         \sum_i c_i\lambda_i=0\right\}.                    \tag{1}
$$
These are fourth powers of the **distances**. No coefficient-sum constraint enters (1). All three dimensions are unchanged by similarities. Call a realized distance rare if it occurs on at most $n$ unordered pairs.

**2890. Theorem.** Suppose $s=5$. If fewer than two distances are rare, necessarily
$$
                        v=6,\qquad h\in\{1,2\}.
$$
In addition, for any real linear projection onto a line which has at most three projective conjugates on the sites, the projected sites have rational affine dimension exactly three. Here a projection on the sites means the vector of projected coordinates modulo constants, and conjugation and projective classes are specified below.

Thus, in particular, the dimension in (1) can be tested without constructing any conjugate sites. This is a **reduction**, not a resolution of the rank-five case, the order 21 case, or the general [Erdős–Pach problem][ep]. The proof uses the field, pivot and rational descent ideas of [2496], [2644] and [2746] and the geometric exclusions in [2806], [2851] and [2866], including their computer-assisted inputs. The new arguments here are analytic. We include the transfers of the numerical hypotheses; in particular we do not apply the nine-distance conclusion of 2746 to ten distances. No historical priority claim.

## 1. Geometry and projection rank

Assume failure throughout, always with $s=5$. The preliminary geometry of [2806, §1][2806] before its rank restriction (also recorded in [2866, §1][2866]) gives a sole rare label, the squared diameter, with at least four pairs. Its graph is not a union of stars and isolated vertices. No partition into at least two parts with some nonsingleton can have disjoint within-part and between-part palettes. A line contains at most six sites: the line analysis in [2866, §1][2866] shows that seven collinear sites in a failure give nine labels in a rational space of dimension three, impossible at $s=5$. In particular $S$ is noncollinear.

A circle contains at most sixteen sites. Indeed, for $m\ge17$ sites on one circle the oriented angle differences $E=A-A\subset\mathbb R/\mathbb Z$ have size at most 21. Any difference occurs at least $2m-|E|>m/2$ times by intersecting two translates of $A$ inside $E$. Thus any two differences have a common starting point, so $E-E\subseteq E$ and $E$ is the whole cyclic subgroup of some order $k=17,\ldots,21$. All the chord types occur. In unit circumradius the squared chords $2-\zeta^j-\zeta^{-j}$, with $\zeta$ primitive of order $k$, span the real cyclotomic field: their sum over $j\bmod k$ is $2k$, and the symmetric powers $\zeta^j+\zeta^{-j}$ span that field by taking real parts. By the cyclotomic degree formula their ranks at $k=17,18,19,20,21$ are $8,3,9,4,6$. These either exceed five or cannot reach it even with the $10-\lfloor k/2\rfloor$ remaining labels.

We have $v\ge6$ by [2806] and [2851]. By [2644, Theorem 1][2644], $L$ cannot be a scalar multiple of a field: that field would contain the squared ratios and have odd degree five, so $-1$ has negative norm and zero finite valuations. Consequently $v\le6$ by the field argument of [2746, §1][2746]. We recall the details for clarity.

### Product spaces

By polarization $V\cdot V\subset L$. The large-span lemma [2496, §2][2496] excludes $v>3s/2$. If $v=7$, choose two perpendicular nonzero elements of $V$ (pairing with the first has rank at most five). In orthonormal coordinates along them take the rational projection spaces $X,Y$ with $x=\dim X\ge y=\dim Y$, and the pure sections $X_0,Y_0$ of $V$ on the axes. Scale to put $1\in X_0$. Then $x,y\le5$ by pairing with the axis vectors, $x\ge4$, and $X_0 X,Y_0 Y\subset L$, where products of spaces denote pointwise products.

We use the following device several times. For $0\ne A_0\subseteq B_0$ with $A_0B_0\subset L$, maximize $\dim B$ subject to
$$
 0\ne A\subseteq A_0,\quad B\supseteq B_0,\quad AB\subset L,\quad
 \dim A+\dim B=\dim A_0+\dim B_0.
$$
For $a\ne0$ in $A$, $b\ne0$ in $B$, put $z=b/a$. The replacement $A\cap z^{-1}B,\ B+zA$ preserves the sum of dimensions and the product inclusion, since $z(A\cap z^{-1}B)\subseteq B$. The intersection contains $a$. Thus $zA\subseteq B$, so the stabilizer $\{t\in\mathbb R:tB\subseteq B\}$ contains $A/a$. This stabilizer is a field since nonzero multipliers act bijectively; its degree divides $\dim B$.

Apply this to $X_0,X$, whose dimension sum is $7-y+x\ge7$. If $\dim B=5$ the stabilizer has degree at least two and hence five, making $L=aB$ a scalar field multiple. If $\dim B=4$ then $X=B$ is a quartic field by the same argument and $1\in X$. Now $Y_0$ has dimension three. For any nonzero $b,b'\in Y$ some nonzero $w\in Y_0$ has $wb,wb'\in X$, two conditions of codimension at most one. Thus $Y\subset bX$, and $b^2\in X$ since $w/b\in X$. All squares belong to $X$, impossible. Hence $v=6$.

Here is also a consequence for a three-dimensional rational space $T\subset\mathbb R$ containing one. If $E=\operatorname{span}_{\mathbb Q}TT$ has dimension three or four, it is a field. For three use $T=E$; for four apply the device with $E$ as target and initial pair $T,T$. The final $B$ cannot be three-dimensional, since then $T$ would be a cubic field. Thus $B=E$ with stabilizer of degree two or four. In the quadratic case take $z\in T$ outside the stabilizer; $1,z$ span $E$ over it and $z^2\in E$, as needed.

### Low-rank projections

A nonzero real linear projection of the plane gives, after centering, a nonzero site vector. Its rational entry rank is at most the number of projective conjugates when finite, by normalizing one entry to one and the field interpretation below. Its rational entry rank equals the rational dimension of the span of projected differences. Conjugates refer to all automorphisms of $\mathbb C$ over $\mathbb Q$, taken entrywise. A projective class identifies nonzero vectors up to a common nonzero scalar. Having $g$ projective conjugates, for finite $g$, means the field generated by entry ratios has degree $g$: normalize a nonzero entry to one and use all embeddings of the resulting field. A transcendental entry would give infinitely many conjugates by extending a transcendence basis and changing that entry.

Suppose a projection of entry rank at most two has at most three projective conjugates. Take it for the $X$-axis using orthonormal coordinates as before. Then $\dim Y_0=6-\dim X\ge4$, so $\dim Y\le5$ by pairing with a nonzero vector on this axis. If $\dim Y=5$, the stabilizer of $Y$ contains $Y_0/b$ for $0\ne b\in Y_0$ since $bY=L$; this makes $L$ a scalar field multiple. Thus $Y=Y_0$ has dimension four and $V=X\times Y$ with $\dim X=2$. The product device with $Y,Y$ gives $Y$ a scalar multiple of a quartic field $E$: a final dimension five would again force $L$ a scalar field multiple, and a final dimension four gives stabilizer degree four. This argument excludes rank one even without the conjugate restriction.

Up to a factor, $X=\langle 1,\alpha\rangle$ with $\mathbb Q(\alpha)$ of degree two or three. In degree three the span of $XX$ is a scalar cubic field, whose intersection with the scalar quartic span of $YY$ has dimension at most one by taking ratios. This gives $s\ge6$. In degree two the spans must intersect in a line, and dividing by any nonzero element of it makes $L$ the sum of the quadratic and quartic fields. Thus the squared ratios lie in their compositum. This compositum admits a dyadic place of absolute residue degree one, two or four: choose such a place of the quartic by the degree sum as in [2866, §5][2866]. At degree one or two adjoining a quadratic extends the residue field by degree at most two. At degree four the unramified quartic completion already contains the unramified quadratic over $\mathbb Q_2$: a root of $T^2+T+1$ in the four-element residue subfield lifts by Hensel, giving that same quadratic as in any unramified quadratic completion. Adjoining a ramified quadratic instead remains ramified over the unramified quartic (the absolute ramification index must be even). Thus [2866, Theorem A][2866] is a contradiction. Thus the only possible rank under the conjugate restriction is three, proving the projection assertion.

We need a related observation. Two real independent centered physical projections cannot have all their entries in one rational space $T$ of dimension at most three. Their joint projection is injective, so the dimension would be exactly three and the joint image of $V$ would be $T\times T$. Normalize $1\in T$ by common scaling. In these coordinates squared length is a positive definite binary form with real symmetric matrix $C$. Thus $L$ is the sum of the spaces $c_{ij}E$ where $E=\operatorname{span}_{\mathbb Q}TT$, by polarization. If $E$ has dimension three or four it is a field as above and $s$ must be divisible by its degree. Hence $E$ has dimension five and trivial stabilizer field $\mathbb Q$, since otherwise $L$ is a scalar field multiple. Each $c_{ij}$ is therefore rational up to a common nonzero factor.

On a basis tuple $t$ for $T$ there is exactly one independent rational homogeneous quadratic relation, by the dimension five. In the site coordinates (translating a site to zero) replace $t$ by a nearby real tuple satisfying this relation. All pair-label equalities persist: they are rational homogeneous quadratic equations up to the common metric scale. Nonvanishings and distinctions persist sufficiently near $t$. We can choose the new tuple in a real field of degree at most two. The quadric is smooth at $t$, since a zero gradient would give a nontrivial rational linear relation. Take a real line meeting it transversely there, and approximate the line's base point and direction by rational triples. A real simple root persists nearby, solving an equation of degree at most two over $\mathbb Q$. The new planar set has the same coloring and squared ratios in a real field of degree at most two, contrary again to [2866].

## 2. Actions and moments

We set up the descent of [2746, §2][2746] with a **five**-dimensional quotient. Write
$$
 \mathcal H=\mathbf 1^\perp\subset\mathbb Q^n,\qquad
 W=\{w\in\mathcal H:\sum_a w_a p_a=0\},\qquad
 q=\dim W=n-7\ge14,\qquad \mathcal Y=\mathcal H\cap W^\perp .
$$
Here $W$ initially uses **rational** weights. Hence $\dim\mathcal Y=6$. Use real extensions or complexifications as needed, always with bilinear pairings and with rational orthogonal projections onto the rationally defined spaces. Let $\mathcal X\subset\mathcal Y_{\mathbb R}$ be the plane of centered linear coordinate evaluations.

Let $\mathcal F\subset\mathbb Q^{10}$ be the space of rows $(f(\lambda_i))_i$ for rational-linear $f:L\to\mathbb Q$. It has dimension five. For any label row $c$, let $D(c)$ be the symmetric matrix giving $c_i$ on pairs of label $\lambda_i$, with zero diagonal. Define the full action and compression
$$
 T(c)=P_{\mathcal H}D(c)|_W,\qquad R(c)=P_W T(c) .
$$
These maps factor through the five-dimensional quotient by $\mathcal F$: for $w\in W$ and $u\in\mathcal H$ rational,
$$
 u^\top D(\lambda)w=-2\left(\sum_a u_a p_a\right)\cdot\left(\sum_b w_b p_b\right)=0,
$$
so apply any $f$. The negative all-ones row gives inclusion and identity.

Write $B_j=[\lambda^{\circ j}]$ in the quotient, with entrywise powers, $D_j=D(\lambda^{\circ j}), T_j=T(B_j),R_j=R(B_j)$. Then $B_1=0$ and the positive powers span by Vandermonde. The span of the conjugates of $B_2$ has dimension exactly $h$ by (1). Indeed any conjugation-invariant complex subspace is rational by its unique reduced row echelon basis and the fixed field $\mathbb Q$. The orbit span of a vector therefore has dimension its rational entry rank, by taking rational annihilators. Apply this with the quotient coordinates given by a rational basis of the relations on $\lambda$. For the fixed-field assertion one can move any irrational algebraic number to a different conjugate or include a transcendental element in a transcendence basis, as in [2746, §2][2746]. In particular the conjugates of $\lambda$ span $\mathcal F_{\mathbb C}$ and those of $\mathcal X$ span $\mathcal Y_{\mathbb C}$ by the definition of $W$.

We collect the precise moment facts used here. For a real subspace $E\subset W_{\mathbb R}$ put $E_l=\{w\in E:w\text{ annihilates evaluations of degrees below }l\}$. Write $W_l$ when $E=W_{\mathbb R}$. Thus $W_2=W_{\mathbb R}$. A jump at $l$ has size $\dim E_l-\dim E_{l+1}$; these dimensions telescope to $\dim E$ by interpolation. A pivot on $E$ is an index $k$ where $T_k|_E$ is outside the span of earlier full actions.

Put $z_a=x_a+i y_a$ in orthonormal coordinates, $\rho=x^2+y^2$ and $M_{i,t}(w)=\sum_a w_a z_a^i\bar z_a^t$. For $w\in E_l,\ l/2<k\le l$ let $u_a=w_a\rho(p_a)^{l-k}$; then $u\in\mathcal H_{\mathbb R}$. Expanding each distance power, both degrees must reach $l$ to survive weighting by $w$ on both sites, giving
$$
 u^\top D_j w=0\quad(j<k),\qquad
 (-1)^l u^\top D_k w=
 \sum_{i+t=l,\ i,t\le k}\binom ki\binom kt |M_{i,t}(w)|^2 .            \tag{2}
$$
Consequently:

* At $k=l$ the compression of $D_l$ to $E_l$ has rank the jump and radical $E_{l+1}$. If all powers compress to scalars on $E\ne0$, there is a single jump of size $\dim E$ (until the first nonzero compression the moments vanish, and the first nonzero one is invertible).
* Every nonzero moment in (2) forces a pivot at $k$. In particular every jump is at a pivot. With one pivot starting at index at least three the dimension is at most two: using $k=l-1$ at the jump excludes all mixed moments.
* Two pivots allow at most seven dimensions. The first jump is at most three at degree two and at most two if the first pivot is later. A jump of five at degree four needs the middle moment, forcing pivots 3 and 4. At degree $l\ge5$ any moment with both exponents at least two would force three pivots $l-2,l-1,l$, leaving at most four real directions. Thus if the first pivot is at least four, the total is at most six.

Use $U=W_3=\ker R_2$. Its codimension $b$ in $W$ is at most three. Direct expansion gives
$$
 T_2w=-4P_{\mathcal H}\left(p_a\cdot\sum_c w_c p_c\rho(p_c)\right)_a
          \in\mathcal X \qquad (w\in U).                              \tag{3}
$$
The components in the sum are the two mixed cubic moments in real coordinates. On any subspace of $U$, a nonzero image forces a cubic jump and that jump is at most two plus the image rank. The map $T_2$ kills $W_4$.

For $w\in W_4$ the centered evaluations $T_3 w$ have degree at most two, with quadratic matrix and linear part
$$
       3\operatorname{tr}(M) I+12 M,\quad
        -6p_a\cdot\sum_c w_c p_c \rho(p_c)^2,
       \qquad M=\sum_c w_c\rho(p_c)p_c p_c^\top .                       \tag{4}
$$
Indeed cubing the squared-distance formula gives these terms, all lower moments at the summed site vanishing. Hence $T_3(W_5)\subseteq\mathcal X$. Write $S_1=\operatorname{im}R_2$, the $b$-dimensional space of quadratic evaluations projected to $W$ by (2). The projection $P_W T_3$ on a subspace of $W_4$ is contained in $S_1$. A quartic jump of size $J$ there gives $M$ rank at least $J-2$ as a function of $w$: its three entries use three independent homogeneous quartics out of five. The transformation of $M$ in (4) is invertible. Thus at $b=3$ the projected image has dimension at least $J-2$, and at $J=5$ it is $S_1$ for any $b$.

We will also use two geometric consequences of [2746, §§5–6][2746]. First,
$$
                  \dim(P_3+\rho P_2+\rho^2 P_1)\ge11                 \tag{5}
$$
on our sites, with $P_i$ denoting polynomial evaluations through degree $i$. The proof there following (8) needs only $n\ge21$, at most ten sites on a line and at most sixteen on a circle. These were checked in §1; all uses of the cubic and quartic intersection bounds therefore apply. In particular if $U=W_4$ and $T_3|_U=0$, (4) paired with $w_a\rho(p_a)$ gives $3(\operatorname{tr}M)^2+12\operatorname{tr}(M^2)=0$, so $M=0$ and the linear part also vanishes. Then $U^\perp$ in site space contains the space in (5), impossible since $\dim U^\perp=7+b\le10$.

Second, $h=0$ is impossible. Indeed $T_2=0$ would give $W=U$ and by (3) the rational space $W^\perp$ of dimension seven in site space would contain $P_2+\rho P_1$. It is spanned over $\mathbb C$ by constants and all conjugate coordinate vectors, whose squares it also contains. These are exactly (9) and the conjugate-square hypotheses of [2746, §6][2746], with the same size, line and circle bounds as there. To recall the contradiction: a quadratic relation must be an irreducible real noncircular conic. The indicated evaluations on it have rank seven by coprimality of its leading form with $\rho$. Each conjugate coordinate has a representative in that space, with cubic part $\rho B$ for a linear form $B$; the same holds for its square. Divisibility of the difference by the conic forces the leading quadratic to divide $B^2$ if $B\ne0$. This allows at most one cubic direction, not the two needed. With no quadratic relation there must be a cubic one with leading term $\rho A$. If irreducible the evaluations again have rank seven, and divisibility now forces $A\mid B^2$, so every cubic part can be removed. In the reducible case the sites are on a line and a circle; on the circle conjugate coordinates and their squares restrict to quadratics. Divisibility by the circle equation then reduces every conjugate coordinate there to an affine function, insufficient to span the quadratics. The intersection tests here use $n>18$ and at least eleven sites on the circle in the reducible case, with at least five off it as in the cited proof.

## 3. Orbit and metric lemmas

Take $h$ independent conjugates of $B_2$ including the physical one. Use a subscript in parentheses for any such conjugate, e.g. $R_{(i)},T_{(i)}$ for the corresponding compression and full action, $R_{(1)}=R_2$. Let
$$
 S_i=\operatorname{im}R_{(i)},\quad t=\dim\sum_i S_i,\quad
 D=3h-t,\qquad N=\bigcap_i\ker R_{(i)},\quad m=\dim N=q-t .
$$
All the conjugate compressions belong to their span, so $N$ and the sum of the images are rationally defined. Use the real form of $N$ for moment arguments; $N\subset U$. Rank identities and inclusions transfer to conjugates, not order or positivity.

**Small deficiency.** Suppose $h\ge3$ and $D\le2$. Then $b=3$, the compressions are independent and their projective orbit consists of **exactly** these $h$ directions. Indeed $t\le hb$, and dependence would give $t\le3(h-1)$. A linear combination of $l$ of the compressions with nonzero coefficients and collective image span of dimension $d'$ has rank at least $2d'-3l$: factor it as $A H A^\top$ using the $3l$ image basis columns grouped in $A$ and an invertible block diagonal $H$, and apply the rank inequality. Since $d'\ge3l-D$, a rank-three combination with $l\ge2$ requires $l=2,D=2,d'=4$. This pair alone consumes the deficiency of two; the other image spaces are direct complements to their sum and each other. Thus every further projective orbit member would be supported on that unique pair. A new direction would make a dependent triple, whereas none of the remaining basis directions could belong to a dependent triple. This contradicts transitivity on the orbit.

In these cases each projective compression direction defines a **group** of conjugate Gram forms: the associated compression, quotient class and full action each determine the same projective group index since the compression map on the orbit span is injective.

**Gram forms.** Write $G=x^2+y^2\in\operatorname{Sym}^2\mathcal Y$ for the physical Gram form, where $x,y$ are the centered coordinate vectors on the sites. We work over $\mathbb C$ when speaking of conjugates. Here $x^2$ as a symmetric tensor is $xx^\top$, and $xy$ as a tensor means $(xy^\top+yx^\top)/2$. Evaluation on pair differences means contraction against $e_a-e_b$ twice. The conjugates of $G$ span a rational space $\mathcal A$ of dimension five: the evaluation gives their conjugate label rows, and is injective on centered forms by polarization. Every element of $\mathcal A$ therefore gives pair values depending only on the original label. A **lift** is a projective conjugate of $G$. It determines its projective compression direction by taking squared label values; scaling $G$ by $c$ scales this compression and the full action by $c^2$. Its image plane is a conjugate of $\mathcal X$.

Use the rational map $M_0:\operatorname{Sym}^2\mathcal Y\to W$ taking tensor products to projected pointwise products, i.e. taking the diagonal and projecting to $W$. For a lift in group $i$ with plane $\mathcal X'$, $M_0$ is an isomorphism $\operatorname{Sym}^2\mathcal X'\to S_i$ when $b=3$. This follows for the physical plane from (2). More explicitly, expand the fourth powers on $W$ and write
$$
 p=M_0(x^2),\quad u=M_0(xy),\quad r=M_0(y^2),\quad a=p+r .
$$
Then
$$
                  R_2=2aa^\top+4(pp^\top+2uu^\top+rr^\top).          \tag{6}
$$
For any conjugate compression $R$ of rank three, use on its image the nondegenerate bilinear form $(Ru,Rv)_R=u^\top Rv$. This is well-defined even over $\mathbb C$. In the corresponding basis $p,u,r$ its matrix is the inverse of
$$
                   \begin{pmatrix}6&0&2\\0&8&0\\2&0&6\end{pmatrix}.
$$
Thus $a=M_0(G)$ has square $1/4$. For $l=\alpha x+\beta y$ the pairing of $a$ with $M_0(l^2)$ is $(\alpha^2+\beta^2)/8$, and the latter vector has square $3(\alpha^2+\beta^2)^2/16$.

In particular lifts in the same group with the same plane are identical projectively. Indeed the last quartic recovers the dual quadratic form on that plane up to scalar by taking its polynomial square root up to scalar, and hence recovers the Gram form. Also, lifts in a group with the same nonzero $a$ have equal compressions by the square $1/4$. Thus they assign the same dual quadratic norm to any common coordinate $l$ in their planes. These observations apply to scaled representatives as well, with the corresponding induced rescaling of (6).

In the cases $h=3,4$ there must be at least two lifts per group by transitivity and $\dim\mathcal A=5$. Thus
$$
                            \dim T_2(U)\le1                         \tag{7}
$$
when the small-deficiency lemma applies: by (3) this image is contained in every plane in the physical group, since $U$ is their common compression kernel and their full actions are proportional. A common plane would preclude multiple lifts. For $h=5$, too, there must be multiple lifts per group: otherwise the field of squared ratios has degree five by the projective orbit count, contrary to [2644].

## 4. Five or four orbit dimensions

At $h=5$ the identity is a combination of the conjugate compressions, giving $t=q\ge14$ and $D\le1$.

At $h=4$, $m\ge2$ and all compressions on $N$ are scalar: the four orbit directions vanish under compression there and the last direction supplies identity. If $T_2|_N=0$, all four directions kill $N$ even as full actions by rationality, so (2) gives $m\le2$. Otherwise the sole jump on $N$ is cubic, giving $m\le4$ by (3). Hence $t\ge10$ and $D\le2$, so the orbit lemma and (7) apply. In the cubic case we now have $m\le3$. Thus also here $D\le1$.

The $M_0(G')$ for lifts in each group span exactly one direction. Indeed if that dimension is $g$, it is the same for every group, and
$$
                 5\ge \dim M_0(\mathcal A)\ge hg-D ,
$$
since the deficiency of any subspaces of the $S_i$ is at most $D$. Thus $g=1$. Normalize lifts within each group to have the same $M_0(G')$, and take the span $\mathcal K$ of all within-group differences. It is rationally defined (the choice of common normalization just rescales the differences in each group), and
$$
              1\le\dim\mathcal K\le 5-h+D\le2 .                     \tag{8}
$$

Suppose $\dim\mathcal K=1$. Take a nonzero difference $\Delta$ in the physical group. Its image is rationally defined. At rank three or four this image is the sum of the two lift planes: when the planes span dimension four the difference has rank four by the same factorization as in §3. Thus a rational space of dimension at most four would contain $\mathcal X$, impossible since its conjugates span six dimensions. Rank one is impossible since distinct lifts have different planes and the rank bound for a difference on a three-dimensional sum is $2\cdot3-4=2$. At rank two let $Z=\operatorname{im}\Delta$. Each conjugate lift plane meets $Z$ nontrivially: the original pair spans three dimensions and contains $Z$ in its sum, and then use conjugation. Thus each $S_i$ contains a nonzero vector $M_0(l_i^2)$ for $l_i\in Z$ in such a plane. These belong to a space of dimension at most two, since $M_0$ kills $\Delta$ on $\operatorname{Sym}^2 Z$. This gives deficiency at least $h-2>1$, impossible.

Hence $\dim\mathcal K=2,\ h=4,\ D=1$ and $m=3$ by the earlier bounds. We have $T_2(N)\ne0$, a line contained in all planes in the physical group. Choose a common real unit coordinate $x$ along it, so $G=x^2+y^2$. The dual-norm comparison following (6) gives every normalized lift in that group the form $x^2+z^2$: extend the nonisotropic unit vector to an orthonormal basis for its dual form. Different lifts have independent second coordinates, since proportional ones would have the same square by $M_0(z^2)=M_0(y^2)\ne0$. Thus the differences in this group, and likewise in every group, have rank two and their images contain both second coordinates.

Let $Z$ be the sum of all these images. We have $\dim Z\le4$ by choosing two differences spanning $\mathcal K$. Choose one lift $G_i=x_i^2+y_i^2$ per group by conjugation, with the common coordinate $x_i$ and $y_i\in Z$. All other lifts in that group have $M_0$-normalized difference from it in $\mathcal K$. Hence $\mathcal A$ is spanned by $\mathcal K$ and the four chosen lifts. There is exactly one relation
$$
                            \sum c_iG_i\in\mathcal K
$$
up to scale; all coefficients are nonzero by transitivity. The $x_i$ span $\mathcal Y/Z$ after projection since every lift's second coordinate lies in $Z$. Moreover $\sum c_i x_i^2$ is supported in $\operatorname{Sym}^2 Z$. Projecting one factor to $\mathcal Y/Z$ and using the rank inequality on the matrix with columns $x_i$, the invertible diagonal $(c_i)$ and the transposed projected columns gives
$$
                    \dim\langle x_i\rangle+6-\dim Z\le4 .
$$
Consequently $\dim Z=4$ and $\dim\langle x_i\rangle=2$, this span complementary to $Z$. Then $\sum c_i x_i^2=0$ and $\sum c_i M_0(y_i^2)=0$. Together with $\sum c_i M_0(x_i^2)=0$ this gives two independent relations among the $S_i$, by injectivity of $M_0$ on each plane's symmetric square, contradicting $D=1$.

## 5. Three orbit dimensions: the cubic action

Let $h=3$. Now $m\ge5$ and the compression space on $N$ has dimension at most two, including identity. Write $j$ for the cubic jump on $N$.

We first restrict the case $j>0$ when the compression of $D_3$ to $N$ is rational up to scale. Indeed
$$
                   N'=N\cap W_4
$$
is then rational as the compression radical. On it the compressions are scalar: the three $B_2$ orbit directions and the independent class $B_3$ compress to zero there. The three orbit directions kill $N'$ as full actions by (3) and rationality, leaving at most two full pivots.

For this argument note first that $T_2(N)$ has dimension at most one even before applying (7). On rational inputs the outputs are rational combinations, entry by entry, of the same three quotient coordinates for $B_2$. By (3) two independent outputs would violate the last observation of §1. Hence $j\le3$.

Set $m'=\dim N'=m-j$. If $m'\ge3$ then $T_3|_{N'}$ cannot vanish, since that would leave one pivot. It is a rational direction: among at most two full-action dimensions on $N'$ it belongs to the kernel of compression, which has codimension at least one. The sole jump must then be quartic. Otherwise by (4) the nonzero image of this rational direction would lie in $\mathcal X$, contrary to §1. Thus $m'\le5,\ m\le8,\ t\ge6$. But $P_W T_3(N')$ is a rational subspace contained in $S_1$ and hence in every $S_i$. If $t=6$ we need $m'=5$, giving the whole $S_1$ by (4) and forcing $t=b$, impossible. At $t\ge7$ the three spaces each have dimension three, so their common intersection has dimension at most one, zero at $t\ge8$. At $t=7$ we have $m'\ge4$, while in all cases the projected rank is at least $m'-2$ by (4). This is a contradiction. Thus a positive $j$ with rational compression direction requires $m'=2$, i.e. $m=5,j=3$.

### Nonzero $T_2(N)$

Here $j>0$. If $m>2j$ the compression of $D_3$ on $N$ must be a rational direction: two independent conjugates of rank $j$ could not supply identity on $N$. The preceding argument rules this out. Thus $j=3$ and $m=5$ or $6$, giving $t\ge8$. The small-deficiency lemma applies. There are exactly three projective compression groups with pairwise disjoint $S_i$ (zero intersection of any two), since any nonzero pair intersection would give deficiency at least two by transitivity.

If $m=6$ the cubic compression on $N$ cannot be a rational direction by the preceding argument. It has exactly two projective conjugates: in a two-dimensional space containing identity, each rank-three direction on a six-space supplies a distinct three-dimensional eigenspace of a common nonscalar matrix. Their radicals are complementary. Galois action on the three groups and the two cubic directions is transitive on the six pairs: each orbit size must be divisible by three and by two. But $T_2$ kills the radical of its cubic compression on $N$ by (3). Conjugating, each full action in a fixed group kills both radicals, hence $N$, a contradiction. Thus here $m=5,\ t=9$.

### Zero $T_2(N)$

All three conjugate actions kill $N$, so it has at most two pivots, $m\le7$ and $t\ge7$. Here $j\le2$; a positive $j$ gives rational compression direction by $m>2j$, already excluded. Thus $N\subset W_4$.

In fact $T_3|_N=0$. Otherwise this is a rational direction since it compresses to zero and the full actions on $N$ have dimension at most two. One pivot is then used at three with zero jump, so there can be only one jump of size $m$. If quartic, $m=5$, giving a rational $S_1$ by (4), impossible. If later, $T_3(N)\subseteq\mathcal X$, also impossible.

Thus $N$ needs exactly two pivots starting at four or later. By §2 we have $m\le6$, so $t\ge8$, again with three groups whose $S_i$ are pairwise disjoint. Moreover $B_3$ must lie in the orbit span of $B_2$, since its vanishing as a full action on $N$ would otherwise leave at most one pivot.

Look now at the cubic jump $j_0$ on **all** of $U$. By (3) and (7), $j_0\le3$. Express $B_3$ in the three orbit directions. If both nonphysical coefficients are nonzero, its compression to $U$ has rank at least four. Indeed the columns from $S_2,S_3$ after projection to $U$ together span dimension $t-3\ge5$, and the rank bound of §3 gives at least $2\cdot5-6=4$. Here $S_1=U^\perp$ inside $W$. If both coefficients are zero, $T_3$ is proportional to $T_2$ and $U=W_4$ by (2), contradicting (5). Thus exactly one is nonzero and $j_0=3$, since the other image space of quadratic evaluations has zero intersection with $S_1$. By (3), $T_2(U)$ is nonzero.

### Common conclusion

In both cases $t\ge8$, $T_2(U)$ is a line, and the cubic jump on $U$ has size three. In the nonzero $T_2(N)$ case use $N\subset U$ and $j=3$. Choose real orthonormal coordinates $x,y$ with $x$ along the common line, identifying linear forms with their centered site evaluations. Since $T_2(U)=\langle x\rangle$,
(3) shows that $y(x^2+y^2)$ vanishes as a functional on $U$. Thus the restrictions of $x^3,xy^2,x^2y$ to $U$ are independent. The projective orbit of $x$ has at most three elements by the group description; by §1 it has exactly three and entry rank three.

## 6. The two lifts of each group

Continue with these $x,y$. Write $X,Y$ for their rational projection spaces of the site differences and $X_0,Y_0$ for pure sections as in §1. By the preceding rank calculation $X$ is a scalar cubic field. Since $\dim Y_0=3$, pairing and the product device of §1 exclude $\dim Y=5$. If $\dim Y=4$, maximizing for $Y_0,Y$ of total dimension seven makes $Y$ a scalar quartic field, as in §1. Now $\dim X_0=2$, so $X_0 X$ spans a scalar cubic field. Its sum with the span of $Y_0Y$ has dimension at least six as before. Thus $\dim Y=3$ and $V=X\times Y$.

Consequently the covectors in $\mathcal Y$ decompose as the direct sum of the rational three-spaces of the $x$ and $y$ projections, denoted $\mathcal Y_x,\mathcal Y_y$. Indeed the orbit of $x$ spans the first and that of $y$ the second by rational entry ranks; together they span $\mathcal Y$. Each group has just one $x$ direction, and the three such directions are independent. Normalize every lift in the physical group to
$$
                            x^2+z^2
$$
where $z\in\mathcal Y_y$ (apply conjugation first, then scale so the first term is $x^2$). In particular the physical lift has $z=y$. The other groups have the analogous form by conjugation.

**Counting lifts.** The projection of $\mathcal A$ to $\operatorname{Sym}^2\mathcal Y_x$ has dimension three. Its kernel is a rational two-space of symmetric matrices supported on $\mathcal Y_y$, containing all within-group differences in the indicated normalizations. Every group has at least two lifts. In one group their second-coordinate directions are distinct by plane uniqueness in §3.

Suppose there are three in the physical group. The squares of three pairwise nonproportional vectors are independent: if the vectors span only a plane, use the first two as axes and the nonzero mixed coefficient in the third square. Their differences therefore span the kernel two-space above. Its total image is all of $\mathcal Y_y$ by rationality, since the image of a difference includes the two second coordinates and in particular the physical $y$. Thus the three chosen directions form a basis there. In this basis the kernel consists of diagonal matrices of coefficient sum zero. Its rank-two members have exactly the three coordinate pairs as image planes. The same argument for a triple in another group forces its directions to be the very same three axes, by intersecting these pairs of planes. This contradicts the pairwise disjointness of $S_i$, since $M_0$ sends the square of a shared direction to a nonzero common vector. There are therefore exactly two lifts per group.

The three within-group differences $\Delta_i$ are pairwise nonproportional. Otherwise all three are proportional by transitivity on the three groups, and their common image two-plane would be rational and contain the physical $y$, impossible. They satisfy one relation
$$
                          \sum_{i=1}^3 c_i\Delta_i=0                     \tag{9}
$$
with all coefficients nonzero.

### Agreement of the projected moments

Take the other lift $x^2+z^2$ in the physical group. Its compression is equal to $R_2$, not just proportional: the inverse metric in (6) gives the same nonzero square $3/16$ to $M_0(x^2)$ in both. Its full action is also equal by the injectivity in §3.

We claim
$$
                       M_0(z^2)=M_0(y^2),\qquad
                       M_0(xz)=\pm M_0(xy).                            \tag{10}
$$
For any $w\in W$, let $a,b',d$ be its moments against $x^2,y^2,xy$. Modulo affine functions of $x,y$, the full fourth-power action gives
$$
                     (6a+2b')x^2+(2a+6b')y^2+8d\,xy .                 \tag{11}
$$
The coefficients range freely since $b=3$. Thus the centered full-action image, taken modulo affine functions of $x,y,z$, is the span of these three quadratic evaluations there, and equally the span with $z$ in place of $y$. In particular $z^2-y^2$ agrees on all sites with a linear combination of $x^2,y^2,xy$ plus an affine function of $x,y,z$.

On $U$ the full action has the formula (3) for both lifts. Since $x,y,z$ are linearly independent, equality of the $x$ coefficient shows that $x(z^2-y^2)$ annihilates $U$. Multiplying the preceding representation by $x$, the affine part contributes nothing on $U$ because $M_0(xz)\in S_1$. By the cubic independence at the end of §5 all three quadratic coefficients vanish. This gives the first equality in (10). Subtracting (6) for the two lifts gives the second one. Choose the sign of $z$ to make it positive, so $M_0(xz)=M_0(xy)$.

Put $u=y-z,\ v'=y+z$. Here and below these letters for covectors may also denote their site evaluations. Then
$$
            uv'=y^2-z^2=\Delta_1,\qquad xu=x(y-z)
$$
are both affine functions of $x,y,z$ on the sites: indeed both vanish upon projection to $W$, and the full-action representation modulo affine functions just used, together with (11), gives the assertion for $xz-xy$ as well as $z^2-y^2$. We have $M_0(xv')=2M_0(xy)\ne0$.

## 7. Centering and the final contradiction at $h=3$

For each group choose conjugate coordinates $x_i,u_i,v'_i$ as above (rescale the differences in (9) correspondingly). The evaluation of $u_i v'_i$ on the sites is affine in those three coordinates. Applying (9) shows that the coefficient of $x_i$ in each expression vanishes, since the $x_i$ are independent and belong to the complementary space $\mathcal Y_x$.

We may translate simultaneously in the three-dimensional space dual to $\mathcal Y_y$ so that all three products $u_i v'_i$ are constant. In detail their linear parts lie in $\langle u_i,v'_i\rangle$ and obey the relation with coefficients $c_i$. The space of such tuples has dimension $6-3=3$, since the three planes together span $\mathcal Y_y$ by rationality and containment of the physical $y$. Translations affect the tuples by
$$
           a\longmapsto
     \left(u_i(a)v'_i+v'_i(a)u_i\right)_{i=1}^3
$$
up to sign. This has image in that space by (9) and is injective since each pair is independent and collectively the pairs span. Thus all the linear parts can be removed. We may also translate $x$ to remove the coefficient of $u$ in the second affine identity. We have obtained for the physical group, abbreviating $v'$ to $v_*$,
$$
                   u v_*=A,\qquad x u=B x+C+E v_*                      \tag{12}
$$
on the sites. The constants and translations may be complex. No differences have changed; evaluations of linear forms now stand for their translates, so references to subspaces of centered vectors are taken modulo constants. In particular the projection of $x v_*$ to $W$ is still nonzero.

The difference of the fourth powers for the two lifts is the following polynomial applied to pair differences:
$$
 F(x,u,v_*)=u v_*\left(2x^2+\frac{u^2+v_*^2}{2}\right).
$$
This is because the labels themselves are given by $x^2+y^2,x^2+z^2$ on differences. The equality of the full actions here came from equality of the **quotient classes** by §3. Hence those fourth-power differences belong to $\mathcal F_{\mathbb C}$ on the labels and the pair values are given by a quadratic form in $\mathcal A$. Every such form is block diagonal on the two three-spaces: it belongs to $\operatorname{Sym}^2\mathcal Y_x+\operatorname{Sym}^2\mathcal Y_y$ since the conjugate Gram forms do.

For site columns write $a\odot b=a b^\top+b a^\top$. Expanding $F$ on differences and using (12), discarding terms depending on just one site (equivalently centering in both arguments), gives the mixed terms
$$
 \begin{aligned}
        -8A\,xx^\top +4B\, x\odot(x v_*)\ &- f\odot v_* - g\odot u,\\
    f &=2u x^2+u^3/2+3Av_*/2-4E x v_*,\\
    g &=2v_* x^2+v_*^3/2+3Au/2 .
 \end{aligned}                                                        \tag{13}
$$
For example, from the term with $2x^2$ the two-by-two cross terms use $4(xu)\odot(xv_*)$ and $uv_*=A$; the three-by-one terms give the linear-in-$x$ contribution and the $x^2$ parts of the two brackets. In particular the terms from $(\Delta u)^3(\Delta v_*)/2$ give $-3A\,uu^\top-(u^3\odot v_*)/2$ modulo one-site terms, and similarly interchanging $u,v_*$. The discarded one-site contributions, one at each endpoint, are $4Ax^2+2A(u^2+v_*^2)+4Cxv_*$. Projecting one argument to $W$ gives zero. Since $x,u,v_*$ are independent modulo constants and $xv_*$ projects nontrivially, (13) implies
$$
                            B=0 .
$$
The two brackets are affine in the $\mathcal Y_y$ coordinates: first they have no $W$ component by the same projection, then their $\mathcal Y_x$ components vanish by block diagonality and independence of $u,v_*$.

If $A\ne0$, on the sites $v_*=A/u$ and $x=C/u+EA/u^2$. Here $E\ne0$ since $x$ is independent of $v_*$ modulo constants. Also $u$ separates all sites since it determines $x,y$. The five functions
$$
                          1,\quad u,\quad v_*,\quad f,\quad g
$$
are independent: as Laurent polynomials in $u$, only $f$ has a term of power three and only $g$ has a term of power minus five (coefficient $2E^2 A^3$). All exponents lie from $-5$ to $3$, so clearing denominators tests independence on more than eight distinct nonzero arguments. This contradicts dimension four for affine functions of the three $\mathcal Y_y$ coordinates.

Suppose finally $A=0$. There are sites with $u\ne0$ and sites with $v_*\ne0$, since the covectors are nonzero. These sectors are disjoint. The pairs with $\Delta_1$ nonzero on their difference are exactly the complete bipartite graph across the sectors. This is a union of entire labels since $\Delta_1\in\mathcal A$. Its largest physical length occurs at most $n$ times by the bichromatic maximum bound [2628], and therefore is the diameter. There must be a site with $u=v_*=0$ by absence of a separating partition. This gives $C=0$ in (12), and then a site with $v_*\ne0$ gives $E=0$. Thus all sites with $u\ne0$ have $x=0$.

A site with $v_*\ne0$ cannot be equidistant from two distinct sites with $u\ne0$. Indeed the latter have a common physical $x$ coordinate. The first site's physical $y$ coordinate would equal the midpoint of theirs. This rational affine relation holds on every conjugate of $y$, hence on $v_*$, translations canceling. It would give $v_*=0$ at the first site. Thus every diameter edge is in a star component or an isolated edge, contradicting the diameter-graph condition of [2866, §1][2866]. This excludes $h=3$ and completes the proof. $\square$

## Dependencies

The [hash list](antecedents.sha256) identifies the exact theorem files at the links below, indexed by batch. This note has no separate computational test.

[ep]: https://www.erdosproblems.com/132
[2806]: https://github.com/blakestone-x/math/blob/31387b6fe329c68a216360de3b2adb22952f8961/Erdos-132-convex-lattice/ten-rational-dimension-four-2806/theorem.md
[2496]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/rational-defect-convex-layers-2496/theorem.md
[2644]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/forced-splitting-number-fields-2644/theorem.md
[2851]: https://github.com/blakestone-x/math/blob/e75f36aac47343e7d26df86effa5300f9fe90ea3/Erdos-132-convex-lattice/ten-rational-dimension-five-2851/theorem.md
[2746]: https://github.com/blakestone-x/math/blob/43f3b314a1445d52ef153c5dcdaa79de3435879e/Planar-Distance-Sets/nine-distances-rank-five-quintic-2746/theorem.md
[2866]: https://github.com/blakestone-x/math/blob/abfdf7f48f37f70a015d32fae1281cace75813dc/Erdos-132-convex-lattice/ten-minimum-dyadic-layer-2866/theorem.md
[2628]: https://github.com/blakestone-x/math/blob/aa50762ab6282d7e755a55ffc46aed6c0e3403ca/Erdos-132-convex-lattice/strictly-convex-bichromatic-max-2628/theorem.md
