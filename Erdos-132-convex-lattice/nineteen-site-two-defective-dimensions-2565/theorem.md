# Nineteen sites of squared-distance rank six: two defective dimensions

For a set $S$ of nineteen distinct points in the Euclidean plane write $V=\operatorname{span}_{\mathbb Q}(S-S)$ and let $\lambda$ list the distinct **squared** positive distances. Put $v=\dim_{\mathbb Q} V$.

**Theorem.** If there are exactly nine positive distances and the entries of $\lambda$ span a six-dimensional rational space, then
$$
                              v\notin\{10,11\}.
$$

There is no assumption on multiplicities. The proof studies six conjugate coordinate planes with one or two linear dependencies among them. It does not treat six independent planes, smaller affine dimensions or different squared-distance ranks. It does not resolve [Erdős–Pach #132](https://www.erdosproblems.com/132). The matched-pair calculation is supplied here, so no result about the independent-plane case is needed.

## 1. Ranks, label classes and the defect space

Assume $v=12-\delta$ with $\delta=1$ or $2$. The sites are not collinear, since that would require at least eighteen lengths. By [2496 §2][field] we may scale so that the squared lengths span a real number field $K$ of degree six: the strict hypothesis is $v>9$. Here “real” refers to the chosen embedding only. Translate a site to the origin. Use two independent site differences as a coordinate basis; by polarization all Gram entries lie in $K$, so solving in this basis gives site coordinates in $K^2$.

Write $H$ for the complex zero-sum space of site weights. A covector on $H$ is a column of site values modulo constants. Write $W$ for the complex span of the **rational** zero-sum weights annihilating the two coordinates. Thus
$$
            q=\dim W=18-v=6+\delta,\qquad X=H/W,\qquad Y=X^*\subset H^* .
$$
The ordinary dot product is nondegenerate on $W$, since $W$ has a real basis. All forms are bilinear. The six embeddings $\sigma_i$ of $K$ give six coordinate covector planes $U_i\subset Y$; number the physical plane first. Each has dimension two by the chosen coordinate basis. They span $Y$, since scalar extension splits $K^2$ into six coordinate blocks via the invertible embedding matrix on a power basis. More explicitly the rational weighted point sum has image $V$, and embedding its scalar extension into the six blocks gives exactly these coordinates. The Galois group of a normal closure acts semilinearly, permuting the planes transitively. We use complex scalar extension of the algebraic data; rank and containment identities in algebraic bases can be conjugated, not positivity.

For a label row $f$ write $C(f)$ for the restriction to $H$ of the zero-diagonal matrix assigning $f_j$ to an ordered pair of label $j$. This map is injective by testing $e_a-e_b$. Put
$$
 f_i=\sigma_i(\lambda),\qquad G_i=C(f_i),\qquad H_i=C(f_i^{\circ2}) .
$$
Each $G_i$ is nonsingular on its two coordinate variables, i.e. a symmetric tensor with row support exactly $U_i$: the second-power expansion gives minus twice the corresponding embedded metric. Here and below the **support** of a form means the image of its map into covectors. The rows $f_i$ are independent and span the complexification $\mathcal F$ of the rational space obtained by applying rational linear functionals to the labels. In $\mathbb C^9/\mathcal F$ of dimension three put $b_i=[f_i^{\circ2}]$. We use two inputs from [2519][circle]:
$$
              b_1\ne0,\qquad
              \operatorname{rank}(H_1-cG_1)>4\quad(c\in\mathbb R).       \tag{1}
$$
The first follows from its theorem since $v>9$. Its §2 proves the second from nineteen sites, the palette and the squared-distance rank alone; a common normalization factor is immaterial. In particular eighteen sites on one circle are also impossible by the count there. By transitivity all $b_i$ are nonzero.

For a class $b=[f]$ put $T(b)=C(f)|_{W\times H}:W\to H^*$ and $R(b)=C(f)|_{W\times W}$. These are well defined since $G_i$ kill $W$. The negative all-ones row gives the inclusion under the ordinary dot product and its nonsingular compression. Write $T_i=T(b_i)$ and $R_i=R(b_i)$, of common compression rank $r$. For deletion of a plane write
$$
 \widehat\Delta_i=\operatorname{ann}_H U_i,\qquad
 \Delta_i=\operatorname{ann}_X U_i,\qquad \Delta_{ij}=\Delta_i\cap\Delta_j .
$$
On the real physical deletion the fourth-power expansion is
$$
 H_1(w,w)=2(\operatorname{tr}M)^2+4\operatorname{tr}(M^2),
                 \qquad M=\sum_a w_a p_a p_a^{\mathsf T}
$$
in orthonormal coordinates $p_a$. Thus $R_1$ is positive semidefinite and the rank on the deletion is at most three. For real $w\in\ker R_1$, all second moments vanish, and the surviving output modulo constants is the linear evaluation of $-4p\cdot\sum_a w_a|p_a|^2p_a$. Extending and conjugating gives
$$
 r\le3,\qquad \operatorname{rank}(H_i|_{\widehat\Delta_i})\le3,
               \qquad T_i(\ker R_i)\subset U_i.                         \tag{2}
$$

### Defect and rank estimates

Let $E$ be the kernel of the sum map $\bigoplus_i U_i\to Y$ on the **formal** direct sum. Then $\dim E=\delta$. Its projections have the same positive rank. If this rank is $\delta$, every proper subset of the planes is in direct sum. Otherwise $\delta=2$ and the projections have rank one. Their kernels $N_i\subset E$ are lines, not all equal. Equal-line classes have a common size $1,2$ or $3$ by transitivity. A proper subset carries at most one independent relation; it carries one exactly when all omitted $N_i$ coincide. It follows in all cases that:

* every two planes are independent; any three span dimension at least five and some three are independent;
* any choice of one nonzero vector in each of the six planes spans dimension at least $6-\delta$.

In the rank-one projection case with $\delta=2$, denote the projected lines by $\langle x_i\rangle\subset U_i$. Each is nonisotropic for the inverse of the form on the two variables of $G_i$: the physical line is real-defined by conjugation and the physical metric is definite, then use transitivity. Choose the inverse-orthogonal lines $\langle y_i\rangle$, so
$$
           G_i=\alpha_i x_i^2+\beta_i y_i^2,\qquad \alpha_i\beta_i\ne0 .
$$
Both line systems are equivariant. The six $y_i$ are free and independent of the span of all $x_i$, since every relation uses only the latter.

For nonzero coefficients on $k$ indices outside $i,j$, consider the sum of their $G$ forms restricted to $\Delta_{ij}$. If the supporting planes together with $U_i,U_j$ are independent, its rank is $2k$. More generally it is at least $2k-2b$ if those planes carry $b$ relations: projecting onto the $k$ blocks after deletion costs only $b$ dimensions, because $U_i,U_j$ are independent, and a restriction of codimension $b$ loses at most $2b$ ranks. For $k=4$ this gives at least $8-2\delta$; for $k=3$ at least four. In the exceptional rank-one projection case there is also a lower bound $k$ from the free $y$ variables. Thus a nonempty sum never vanishes. For $k=2$, rank at most two is possible only in that exceptional case, with the two omitted $N$ lines equal. Then the rank is exactly two and the support consists precisely of the two free $y$ directions modulo $U_i+U_j$, since the remaining $x$ form must vanish.

We also use the following general restriction inequality. If a symmetric form has support $S_0$ of dimension $a$, its rank on the annihilator of a covector space $L$ is at least
$$
                          a-2\dim(S_0\cap L).                          \tag{3}
$$
Indeed restriction on $S_0$ has the indicated intersection as kernel and is applied on both tensor factors.

### Moment test used below

Put $D_l=C(\lambda^{\circ l})$ and $T^{[l]}=D_l|_{W\times H}$; in particular $T^{[2]}=T_1$ in the embedding notation. On a real-defined subspace $U\subset W$, let $U_l$ kill all physical moments of total degree below $l$, and call $l$ a pivot if $T^{[l]}|_U$ does not lie in the span of earlier full actions. We use only the identities and counting argument of [2520 §1][moments], **not** its high-$q$ theorem. On $U_l$ the compression of $D_l$ is definite up to sign modulo $U_{l+1}$, with rank equal to the moment jump. A nonzero complex monomial moment of bidegree $(a,b)$ with $a+b=l$ on $U_l$ forces every index
$$
                   l/2<j\le l,\qquad j\ge\max(a,b)
$$
to be a pivot on $U$: pair with the same real weight multiplied sitewise by $|z|^{2(l-j)}$, where $z$ is the complex physical coordinate. Its sum is zero, all earlier pairings vanish and the $j$th is up to sign a positive weighted sum of squared moduli including the stated moment. In particular:

* at most two pivots imply $\dim U\le7$ by the jump count of that section;
* if all **compressions** on $U$ are scalar multiples of the dot product, the first nonzero one gives a single jump of size $\dim U$, by induction on lower moments;
* if all **full actions** are scalar multiples of inclusion and $T^{[2]}|_U=0$, then $\dim U\le2$: the first nonzero action occurs at $l\ge3$, and every mixed moment at that degree vanishes by the pivot test at $l-1$.

Here powers $1,\ldots,9$ span the label rows by Vandermonde, so inclusion is available. Moment jumps exhaust the dimension since the physical complex site coordinates are distinct.

## 2. Distinct projective directions

Let $h=\dim\operatorname{span}\{b_i\}$. Suppose first that the six projective directions are distinct.

If $h=2$, all $(r+1)$-minors of the compression pencil vanish identically: their degrees are at most four but they vanish at six distinct points. The pencil admits a real basis by conjugation. The positive semidefinite member $R_1$ of maximal rank $r$ gives a common kernel of dimension $q-r$. Indeed if $r>0$, split off its positive block $P$ and perturb by $tB$ with any real member $B$. The Schur complement
$$
 tB_{22}-t^2B_{21}(P+tB_{11})^{-1}B_{12}
$$
vanishes for small real $t$, so $B_{22}=0$ and then $B_{12}=0$ by positivity of $P$. For $r=0$ this is immediate. On this real-defined common kernel the three full actions belonging to any independent triple of coordinate planes take values in those respective planes by (2). Their three label classes in a pencil have a dependence with every coefficient nonzero. Hence all three full actions vanish there. They span the pencil, leaving only scalar full actions from the one remaining quotient dimension. The moment test gives $q-r\le2$, impossible.

If $h=3$, the determinant of the compression is a nonzero homogeneous polynomial of degree $q$, since the nonsingular dot product occurs. On every line through two of the six directions the rank is at most six. Consequently the equation of each such line divides the determinant to at least the power $q-6$: in coordinates taking the line to $z=0$, multilinearity in the columns makes all terms with fewer than $q-6$ perturbed columns vanish.

No four directions are collinear. Otherwise the line with at least four is unique (two would require at least seven points), hence invariant, contradicting transitivity and spanning. If every direction lies on $t$ triple lines, $t\le2$ and there are $2t$ such lines. This yields $15-4t\ge7$ distinct secants. For $q=8$ their powers already exceed the degree. For $q=7$ equality would require $t=2$ and the determinant a scalar times seven distinct line equations. At each direction only three lines pass through it: two triple lines and one ordinary line. Thus the order of vanishing would be three, whereas the rank bound $r\le3$ forces order at least $q-r\ge4$ by the same column argument.

## 3. Repetitions and a common Schur correction

The projective equality classes have common size by transitivity, so in the remaining cases this size is two, three or six. In any class of repetitions the full actions coincide up to scale, hence kill their compression kernels by (2) and pairwise independence of the planes. Consider the class containing the physical embedding, and normalize its forms to $H'_i=\eta_iH_i$ where $\eta_i b_i=b_1$, with $\eta_1=1$. Their common compression is $R_1$, their common full action $T_1$. Write $U=\ker R_1$.

Choose a real complement $P$ to $U$ in $W$ and let $F$ be the Schur correction on $H$ obtained by eliminating the nonsingular $P$ block. In matrix notation it is the common cross-column matrix on $P$, times the inverse compression there, times the transpose of the same cross-column matrix. This is a real form of rank $r$ with support $T_1(W)$; the correction is zero at $r=0$. Then
$$
           M_i=H'_i-F\ \text{descends to }X,\qquad
              \operatorname{rank}(M_i|_{\Delta_i})\le p=3-r .        \tag{4}
$$
Indeed elimination kills the $P$ rows and the $U$ rows already vanish. It removes rank $r$ from each deletion in (2). Every difference $M_i-M_j$ is a unique linear combination of the six $G_k$ by equality of label classes and injectivity of $C$.

We use this fact, proved in the appendix:

**Matched-pair lemma.** Suppose a Galois-equivariant perfect matching of the six indices pairs $1$ with $j$. Then
$$
                         H_1-\eta H_j=cG_1+c'G_j                     \tag{5}
$$
is impossible for any nonzero real $\eta$ and real $c,c'$.

### Two or three projective classes

If $h=3$, the identity compression gives $3r\ge q$. If $h=2$, the simultaneous kernel of the two independent compression directions has dimension at least $q-2r$ and is real-defined. Every representative full action kills it because each class is repeated. As in §2 all actions there are scalar, so $q-2r\le2$. Thus for $h\ge2$ we have $r=3$, $p=0$.

For any two indices in the physical class, (4) makes their difference zero on $\Delta_{ij}$. The rank estimates of §1 forbid any nonzero coefficient outside $i,j$. For a class of size two this gives (5): the classes give the matching, complex conjugation fixes the physical pair pointwise, and uniqueness makes the coefficients real.

For a triple, each column $k$ in the representation $M_i=M_1+\sum_k a_{ik}G_k$ is constant among the class rows $i\ne k$. Absorb these constants into a common form $A$, giving $M_i=A+c_iG_i$. Then $A|_{\Delta_i}=0$ for all three indices. If $A$ has rank at least three, (3) gives rank at most four but forces its support to contain all three planes, spanning at least five dimensions. A nonzero form of rank at most two factors over the complex numbers as a product of two linear forms. Vanishing on each deletion requires at least one factor in its plane, impossible for three pairwise independent planes. Thus $A=0$. Since $H_1-c_1G_1=F$ is real, $c_1$ is real and this contradicts (1).

## 4. One projective class: a seven-dimensional radical

Assume all directions agree. Their common line is rational: it is invariant under the Galois group, so the ratios of its coordinates in a rational quotient basis are rational. Consequently $T_1,R_1$ are rational up to a common scalar, $U$ is rational, and $U$ consists exactly of the weights in $W$ killing the second moments. There are at most two pivots on $U$ since the nonzero label class $b_1$ acts there as zero. Thus
$$
                         m=\dim U=q-r\le7 .
$$

We first treat $m=7$, which means $(\delta,r)=(1,0)$ or $(2,1)$. We will show that the residual forms in (4) have a common small support after their own deletions.

### Forced jumps

Let $k\ge3$ be the first nonzero full power action on $U$. If its compression were zero, all compressions would be scalar, since the space of full actions has dimension at most two and includes inclusion. The single moment jump would have rank seven and degree $l\ge6$. Of the $l+1$ bidegrees, only four have smaller exponent zero or one. Thus some moment with both exponents at least two survives, forcing all three pivots $l-2,l-1,l$, impossible.

The compression at $k$ therefore has positive rank at most two: only the pure moments can survive since $k-1$ is not a pivot. On $U_{k+1}$, of dimension at least five, the compressions are now all scalar since that at $k$ vanishes. Its single jump, at $l>k$, cannot have $l\ge5$: a bidegree with both exponents at least two would again force three pivots on $U$, as $l-2>l/2$. Hence $k=3,l=4$ and the ranks are two and five. Put $W_4=U_4$. All five quartic moments on $W_4$ are independent.

The full action $T^{[3]}|_U$ is rational up to scale. Indeed it belongs to a rational space of full maps of dimension at most two and has compression rank two. If a conjugate were not proportional, these two would span inclusion, impossible as their compression ranks sum to only four instead of seven. Thus its compression radical $W_4$ is rational. Set
$$
             B=T_1(W)+T^{[3]}(W_4)\subset H^*,\qquad B_0=B\cap Y .
$$
This is a rational construction. Restriction of $B$ to $W$ has rank exactly $r$: all those covectors vanish on $U$ by the compression radical property, and $T_1(W)$ already supplies rank $r$. Hence $\dim B_0=\dim B-r$.

### The common quadratic space

For each plane let $P_{2,i}$ be the span of its linear and quadratic site evaluations modulo constants. Then
$$
                      P_{2,i}=B+U_i,\qquad \dim P_{2,i}=5 .          \tag{6}
$$
It suffices to prove this physically. If a quadratic relation above affine functions existed, multiplying it by any nonzero homogeneous quadratic would contradict independence of the five quartic moments on $W_4$. The linear evaluations themselves are independent. The fourth-power action on $W$ has degree at most two modulo constants by expansion. The sixth-power action on $W_4$ has degree at most two as well; modulo linears its quadratic coefficients are, in an appropriate order, $3,9,3$ times the moments of bidegrees $(1,3),(2,2),(3,1)$, from $(z_a-z_b)^3(\bar z_a-\bar z_b)^3$. Thus it gives all three quadratic directions. This proves (6) and rationality of $B$ transfers the equality.

Dimension five for $B$ would force it to contain every plane. Dimension four would make its intersections with the six planes lines in $B_0$ spanning at least $6-\delta>4-r$ dimensions. Therefore
$$
            \dim B=3,\qquad B\cap U_i=0,\qquad \dim B_0=3-r .
$$
By the fourth-power expansion $H'_i$ on $\widehat\Delta_i$ has support among the restricted quadratic evaluations; the Schur term is supported on $B$. Since $(B+U_i)\cap Y=B_0+U_i$, the descended form $M_i|_{\Delta_i}$ is supported on the image of $B_0$ modulo $U_i$.

### Agreement outside the two deleted columns

Write $M_i=M_1+\sum_k a_{ik}G_k$. The coefficients of $M_i-M_j$ on columns $k\ne i,j$ are called outside discrepancies when nonzero. On $\Delta_{ij}$ the difference is supported on the image of $B_0$, so has rank at most $3-r$. By §1 there is at most one outside discrepancy unless $\delta=2$ with rank-one projections and there are two. Indeed for $\delta=1$ any two give rank four and here $\delta=2$ gives $3-r=2$.

In that exception the projection of $B_0$ modulo $U_i+U_j$ must equal the span of the two free $y$ variables of the discrepancies, by the rank-two equality in §1. Therefore all vectors of $B_0$ have zero $y$ components at the two omitted indices. Rationality of $B_0$ and equivariance of these lines force zero $y$ components at every index, contradicting that projection. This excludes the exception.

Column profiles among the five rows $i\ne k$ have the same equality pattern up to permutation for every $k$: a Galois element sends all normalized $H'_i$ to the correspondingly permuted forms times a common scalar, so zero and nonzero coefficient differences are preserved. If any column were nonconstant, each would contribute at least four unordered row disagreements. But $6\cdot4>\binom62$ and each pair gives at most one. Thus
$$
                            M_i=A+c_iG_i
$$
with common $A$, by absorbing the common outside coefficients. The physical $c_1$ is real: conjugation fixes the physical row and column, the common normalization and $F$, and permutes the other rows.

### Gluing the support

Set $N=\operatorname{ann}_X B_0$ of dimension eight. In $N^*=Y/B_0$ the projected planes $\bar U_i$ each have dimension two and span eight. They share no common line since then they could span at most seven dimensions. The form $A|_N$ vanishes on each $N\cap\Delta_i$, by the support conclusion after (6). Rank three or more is impossible by (3), which would force rank at most four but support containing all six projected planes.

If $A|_N\ne0$, factor it as $\ell s$ in linear forms. Each plane $\bar U_i$ contains one factor. They cannot all contain one, so the factors are independent. Modulo their span the six planes each give at most a line, hence six independent lines since the quotient has dimension six. After interchanging factors choose two planes containing $\ell$; their sum cannot contain $s$ by independence of the projected lines. Choose $x\in N\cap\Delta_i\cap\Delta_j$ with $s(x)\ne0$. As $A|_{\Delta_i}$ and $A|_{\Delta_j}$ are supported on the corresponding images of $B_0$, we have $A(x,-)\in U_i\cap U_j=0$. But the polarized product $\ell s$ is nonzero on pairing $x$ with a suitable element of $N$, a contradiction.

Hence $A|_N=0$. For $x\in N\cap\Delta_i$, we have $A(x,-)\in B_0\cap U_i=0$. These subspaces span $N$, since the projected planes have no common line. Thus $A$ is supported on $B_0$. Adding back $F$ gives $\operatorname{rank}(H_1-c_1G_1)\le r+(3-r)=3$, contradicting (1).

## 5. One projective class: smaller radical

Now $m\le6$, so $p\le1$ or $(p,\delta)=(2,1)$. Keep the notation of (4) and the column profiles from §4. On each common deletion $\Delta_{ij}$ the rank of $M_i-M_j$ is at most $2p$, so there are at most two outside discrepancies: for $p\le1$ use the rank bounds of §1 at $k=3,4$, and for $p=2,\delta=1$ both give at least six.

There are at most $2\binom62=30$ outside discrepancies summed over all pairs. Among partitions of five rows, a nonconstant pattern other than $4+1$ gives at least six unequal pairs. Since the column patterns are transitive, either all columns are constant off the diagonal or all have pattern $4+1$.

**Common coefficients.** In the first case $M_i=A+c_iG_i$ with $\operatorname{rank}(A|_{\Delta_i})\le p$. In fact $\operatorname{rank} A\le p$. Otherwise its support meets each plane in at least a line by (3), hence has dimension at least $6-\delta$. This is at least four when $p\le1$, and at least five when $p=2$. Applying (3) again forces the support to include all six planes, impossible since its dimension is at most $p+4\le6$. Restoring $F$ contradicts (1) as before.

**Single minorities.** In the other case there is one exceptional row per column. By transitivity each row is exceptional in exactly one column, say $\pi(i)$ for row $i$. Thus $\pi$ is a Galois-equivariant permutation without fixed points. Absorbing the majority coefficients gives
$$
                    M_i=A+c_iG_i+d_iG_{\pi(i)},\qquad d_i\ne0 .
$$
Again $c_1$ is real by conjugation. All cycles of $\pi$ have the same length: two, three or six. For length two subtract matched rows: only their own columns remain and the matching gives (5) with real coefficients, impossible.

Call $i,j$ nonadjacent if $j\notin\{i,\pi(i),\pi^{-1}(i)\}$. At each such pair there are two outside discrepancies, at $\pi(i),\pi(j)$. If $p\le1$, §1 requires $\delta=2$, rank-one projections, and equality of the two $N$ lines omitted by the four indices. For two triangles the omitted pairs range over all pairs crossing the triangles. For a six-cycle take $j=\pi^2(i)$; then the omitted pairs range over all adjacent pairs. Either way all six $N$ lines agree, impossible.

It remains that $p=2,\delta=1$. At each nonadjacent pair the difference has rank four on $\Delta_{ij}$ by independence of any four planes. Hence both restrictions have rank two and their supports are contained in the sum of the two discrepancy planes modulo $U_i+U_j$: their sum of supports has dimension at most four and already contains that four-dimensional image. No rank was lost when further restricting $M_i|_{\Delta_i}$ to $\Delta_{ij}$. Thus its support modulo $U_i$ lies in the image of
$$
                           U_j+U_{\pi(i)}+U_{\pi(j)} .
$$
Project further modulo $U_{\pi(i)}$ and intersect over nonadjacent $j$. Any three of the four remaining planes are independent in this quotient, by independence of any five original planes. In the two-triangle case the three pair spans are all three edges of the opposite triangle, with zero intersection. In a six-cycle numbered $0,\ldots,5$ starting at $i=0$, the spans are $23,34,45$; the first two meet in plane $3$, disjoint from $45$. Thus $M_i|_{\Delta_i}$ is supported on $U_{\pi(i)}$ modulo $U_i$, and so is $A|_{\Delta_i}$.

For any nonadjacent pair, the two possible supports for $A|_{\Delta_{ij}}$ are disjoint, hence this restriction vanishes. Since projection of $U_{\pi(i)}$ to that deletion is injective, $A|_{\Delta_i}=0$. It follows that $A=0$ by the common-coefficient support argument with bound zero. Now $\operatorname{rank}(H_1-c_1G_1)\le r+2=3$, again impossible.

## Appendix. Proof of the matched-pair lemma

Suppose (5) holds, with the stated matching. The partner $j$ is fixed by complex conjugation since index $1$ is, and a Galois element sending $1$ to $j$ necessarily exchanges them. Start in the two real coordinate pairs, denoted temporarily by $A,B$. Their linear evaluations together with constants span a space $\mathcal L$ of dimension five by independence of the planes. Let $D=\operatorname{ann}_H(U_1+U_j)$. Modulo $\mathcal L$, the quadratic monomials of either pair have the same rank $t\le3$ by the exchange of algebraic bases. The row support of $H_1|_D$ is the full space of the first quadratic classes by the positive second-moment formula. By (5) it lies in the second quadratic space of the same dimension. Hence the two quadratic spaces agree. Moreover the two circular cubics of each pair (a coordinate times the metric norm form of that pair) lie in
$$
             \mathcal L+\langle AA\rangle=\mathcal L+\langle BB\rangle .
$$
Indeed a weight killing this space maps under the two fourth-power forms into their respective coordinate planes by direct expansion. Relation (5) makes the outputs proportional, hence both zero. Nonsingularity of the metrics then gives the claimed cubic relations.

### Degree reduction and real metrics

Use the algebra of functions on the sites generated by the four coordinates, filtered by total degree. In its associated graded algebra, a degree-$s$ equality is modulo functions of degree $\le s-1$, and can be multiplied by homogeneous monomials. If a whole degree vanishes, all higher degrees vanish, because the algebra is generated in degree one. Its total dimension must be nineteen by interpolation in the distinct physical complex coordinates.

In degree two the spans of $AA,BB$ coincide. Thus in degree three contributions of type $AAB$ reduce to $BBB$ and $ABB$ to $AAA$. The two circular cubics in each pair vanish in degree three, leaving at most two dimensions per pair. If $t<3$ choose a nonzero real quadratic relation for $A$ modulo $\mathcal L$. Unless the leading part is proportional to the physical norm form, it has nonzero coefficients of both $z^2,\bar z^2$ in orthonormal complex coordinates $z,\bar z$. Multiplying by $z,\bar z$ and using the vanishing of $z^2\bar z,z\bar z^2$ kills both pure cubes. The same rank statement then holds for $B$ by Galois exchange. This would kill the entire third degree, impossible since $1+4+10<19$. Thus $t=2$ or $3$; at $t=2$ the relation is the metric norm in each plane, by conjugating the algebraic metric relation.

The second real metric must be definite up to sign. In signature $(1,-1)$, writing $X_0,Y_0,Z_0$ for its three second moments in diagonal coordinates, the fourth-power quadratic form on $D$ would be
$$
              2(X_0-Z_0)^2+4(X_0^2-2Y_0^2+Z_0^2).
$$
This is indefinite on all three moments at $t=3$, and on $X_0=Z_0$ at $t=2$, contradicting (5). Therefore $\eta>0$ by restricting to $D$. After a sign adjustment and a scale in the other metric we have two Euclidean complex coordinates $z,w$, with
$$
                   H(z)-H(w)=uG(z)+v'G(w)                            \tag{7}
$$
for real $u,v'$. Here $G,H$ denote respectively squared- and fourth-power forms on zero-sum weights. The second squared distance is a fixed nonzero scalar times the embedded original squared distance, so it depends only on the physical label.

### Aligning the two norms

For $t=3$, suppose the two norm classes $[z\bar z],[w\bar w]$ are not proportional modulo $\mathcal L$. Expand $[z\bar z]$ in the other quadratic basis. Both pure coefficients are nonzero by reality. Multiplying in the graded algebra by $w^2$ or $\bar w^2$, the left side vanishes in degree four because the multiplier can be expressed in the first-plane quadratics and the first circular cubics vanish. Hence $w^4,\bar w^4$ vanish and symmetrically $z^4,\bar z^4$. Multiplying instead by $zw$ or $\bar z w$ kills $zw^3,\bar z w^3$, and interchanging and conjugating does the same for the others. Products of two variables per plane reduce to quartics in just one plane. This kills all quartics, impossible since dimensions through degree three sum to at most $1+4+(3+4)+4=16$.

On $D$, (7) is the formal symmetric tensor identity
$$
 [z^2][\bar z^2]+2[z\bar z]^2=[w^2][\bar w^2]+2[w\bar w]^2 .
$$
When $t=2$ both norm classes vanish. When $t=3$, put $[z\bar z]=s[w\bar w]$. The product $[z^2][\bar z^2]$ has rank at most two, whereas $[w^2][\bar w^2]+2(1-s^2)[w\bar w]^2$ has rank three unless $s^2=1$. Unique factorization of the two remaining products makes $[z^2]$ a unit complex multiple of $[w^2]$ or $[\bar w^2]$, using conjugation for the other factor. Rotate or reflect the second pair and then translate both pairs: the four real translation parameters absorb the four linear coefficients of the norm difference. We obtain
$$
               z^2-w^2\in\mathcal L,\qquad |z|^2-\epsilon |w|^2=k,
                          \qquad \epsilon=\pm1 ,
$$
taking the plus sign if $t=2$.

### The surviving fourth power

For the calculation set $Z=\bar z$, $W'=\epsilon\bar w$ and
$$
   x=z+w,\quad y=z-w,\quad X'=Z+W',\quad Y'=Z-W'.
$$
In this subsection write $X',Y'$ simply as $X,Y$. Conjugation exchanges $x,X$ and $y,Y$ in the plus case, or $x,Y$ and $y,X$ in the minus case. We have
$$
 \begin{aligned}
 xy&=a x+b X+c y+d Y+e,\\
 XY&=f X+g x+h Y+i y+j_0,\qquad
 xY+yX=2k.                                                       \tag{8}
 \end{aligned}
$$
Use $A=xX,\ B=yY,\ M=xY$ temporarily. Every cubic mixing the pairs $(x,X)$ and $(y,Y)$ vanishes in degree three: in degree two $xy=XY=0$, $M=-yX$, so choosing the representation according to the multiplier kills $M$ times any single variable.

Here are the other needed reductions, with $\equiv$ now meaning modulo $\mathcal L$ (a stronger statement than vanishing in degree three):
$$
 \begin{aligned}
 xA&\equiv h(x^2+y^2)+dX^2-aM-cB,\\
 XA&\equiv c(X^2+Y^2)+i x^2+fM-hB,\\
 yB&\equiv f(x^2+y^2)+bY^2-aA+cM,\\
 YB&\equiv a(X^2+Y^2)+g y^2-fA-hM.                                \tag{9}
 \end{aligned}
$$
For verification expand the fourth-power tensor modulo constant covectors, with parentheses denoting sitewise products and outer products symmetric:
$$
          H(z)=2(z^2)(Z^2)+4(zZ)^2-4(z^2 Z)(Z)-4(zZ^2)(z).
$$
The same expansion works for $w,W'$ because $W'$ enters twice. The $4(zZ)^2$ terms cancel in (7), since $zZ-wW'=k$. Substitute $z^2=w^2+xy$, $Z^2=(W')^2+XY$. In the block with one linear factor and one factor modulo $\mathcal L$, the coefficients of $Z,W'$ give
$$
       2 z^2 Z\equiv(f+h)w^2+(b+d)(W')^2,\qquad
       2 w^2 W'\equiv-(f-h)w^2-(b-d)(W')^2 .
$$
The coefficients of $z,w$ give the exchanged formulas, with $(f,h,b,d)$ replaced by $(g,i,a,c)$. Adding and subtracting gives reductions of $x(A+B),y(A+B),X(A+B),Y(A+B)$. For example $4(z^2 Z+w^2 W')=x(A+B)+2ky$ and $4w^2\equiv x^2+y^2$, giving $x(A+B)\equiv h(x^2+y^2)+d(X^2+Y^2)$. Subtract $xB=(xy)Y\equiv aM+cB+dY^2$ to get the first line of (9); the other three follow by the same substitutions.

Only the four pure cubes and then only the four pure fourth powers can survive in the respective graded pieces. Some fourth power must survive since the three independent leading relations in (8) again give the dimension bound $1+4+7+4=16$ through degree three. We may take $x^4$ nonzero in degree four: exchanging the pairs or swapping the entries within both pairs preserves (8) and (9) with the coefficients renamed, by negating $w,W'$ or exchanging $z,Z$ and $w,W'$.

Reduce the following identities on both sides by (8)–(9) and then keep degree three:
$$
 \begin{array}{c|c}
 x(yB)=(xy)B & f x^3=0\\
 x(XA)=X(xA) & i x^3=dX^3\\
 x(XM)=X(xM) & g x^3=-bX^3 .
 \end{array}
$$
For the last line $XM\equiv fA+g x^2+hM$, $xM\equiv-aA-bX^2+cM$. Multiplication by $x$ gives $f=i=g=0$. Thus $XY=hY+j_0$, and by reality $xy$ is $\bar h y+e$ or $\bar h x+e$ for the plus or minus sign respectively. In particular $b=d=0$. Now the exact identities are
$$
            xM=2kx-aA+cM-2ck-eX,\qquad XM=hM+j_0 x .
$$
Compare $x(XM)=X(xM)$ again. Modulo $\mathcal L$ the only pure $x^2$ contribution is $j_0 x^2$: here $XA\equiv c(X^2+Y^2)-hB$. All other terms are combinations of $A,B,M,X^2,Y^2$, which are killed in degree four by multiplication by $x^2$. Hence $j_0=0$ and $e=0$.

In the plus case $y(x-c)=0$. Some $y$ vanishes, as otherwise $x$ is constant. Thus $k=0$ and $\operatorname{Re}(x\bar y)=0$. If $c\ne0$ every value of $y$ is perpendicular to $c$, impossible by linear independence. Hence $xy=0$. In the minus case $x(y-a)=0$ and $|x|^2+|y|^2=2k>0$. Some $x\ne0$, so $|a|^2<2k$ and the groups $x=0$ and $y=a$ are disjoint.

### Support under a defect and the two groups

The support of the site function $x$ has at least $6-\delta\ge4$ sites. Indeed its two independent real components modulo constants lie in $U_1+U_j$ and in the rationally defined space of covectors representable on those sites. Each of the three conjugate matched pairs has intersection of dimension at least two with that rational space: this is a rank assertion in the original algebraic coordinate bases, not a conjugation of arbitrary translations. The three intersections together span at least $6-\delta$ dimensions since only $\delta$ relations are available in the formal direct sum of all blocks. A space of covectors supported on a set has dimension at most the size of the set. The same proof applies to $y$ (plus sign) or $y-a$ (minus sign).

Within either group the two Euclidean squared distances agree. Evaluating (7) at a difference of two site weights therefore gives $v'=-u$ and for every pair, writing its two squared distances as $s,t$,
$$
                             s=t\quad\text{or}\quad s+t=u .           \tag{10}
$$
In the minus case take $x=0,y=b'$ in the first group and $x=a',y=a$ in the second. Their two squared distances are $|a'\pm(a-b')|^2/4$. Since the nonzero $a'$ span the real plane, for each $b'$ some $a'$ is not perpendicular to $a-b'\ne0$. As $|a'|^2=2k-|a|^2$, (10) forces $|a-b'|$ constant. There are at least four distinct $b'$ on $|b'|^2=2k$ (physical sites are distinct), so $a=0$. All physical sites are then cocircular, impossible.

In the plus case take the groups of nonzero $x$ and nonzero $y$, omitting at most one common origin. Each group spans the plane and nonperpendicular cross pairs satisfy $|x|^2+|y|^2=2u$ by (10). At least one group has at least nine sites. If the **other** group contains different norms it contains an independent pair of different norms: take an independent pair and, if needed, replace one by a vector of different norm. Each vector in the larger group must be perpendicular to exactly one of these two, with its norm then fixed by the other. This gives at most four vectors, impossible. Thus the other group has constant norm; every vector of the larger group has some nonperpendicular partner, making its norm constant as well.

### Angular count

The two physical groups occupy concentric circles. Let their angular sets be $A,B$ of sizes $a\ge b$, so $a+b\ge18$. Let $m_0$ count physical labels giving equal squared lengths in the two coordinate pairs. Every within-group label qualifies, so $m_0\ge\lceil(a-1)/2\rceil$ by counting from one site. Across groups equality requires perpendicularity, which gives at most one label. Each cross length permits at most two oriented differences, whence
$$
                         a\le|A-B|\le 2(10-m_0).
$$
Thus $9\le a\le10$ and $b\ge8$.

For $a=10$, $m_0=5$ and all translates $A-b'$ for $b'\in B$ coincide. The period group of $A$ has order at least eight and divides ten, hence has order ten. Both sets lie in cosets of that group and occupy more than half the coset. They realize all five positive chords at their respective radii, so $m_0=5$ forces equal radii.

For $a=b=9$ and $m_0=4$, each of $A-A,B-B$ has size at most nine including zero, so both angular sets are regular nonagons by the same translation argument. Their four chords force equal radii. Otherwise $m_0=5$ and $|A-B|\le10$. For each $s\in B-B$, two translates of $A$ inside $A-B$ show $|A\cap(A+s)|\ge8$. Summing over $s$ gives $|B-B|\le\lfloor81/8\rfloor=10$, and symmetrically $|A-A|\le10$. Thus for $x\in A-A$ the two-translate argument in $A-A$ gives $|A\cap(A+x)|\ge8$. For any $x,y\in A-A$ the three sets $A,A+x,A+y$ then intersect, so $x-y\in A-A$. Both difference sets are subgroups of order nine or ten. They must have the same order since groups of orders nine and ten intersect trivially and would give 81 distinct cross differences. At order ten all five chords occur at each radius. At order nine the two sets of four positive chords overlap in at least three lengths. Unequal radii would force the three shortest at the larger radius to equal the three longest at the smaller, a geometric progression. But $\sin(l\pi/9)$, $1\le l\le4$, is strictly log-concave by the sine addition formulas. So the radii again agree.

Thus at least eighteen sites are cocircular, the final contradiction. This proves the matched-pair lemma and the theorem.

## Reproduction and scope

Run **python3 -IB verify.py** using Python 3.10 or newer with assertions enabled and compare [replay.txt](replay.txt). The checks cover the secant, defect, profile, permutation, moment, polynomial and angular calculations. They are diagnostics for an analytic proof, not a finite search for point configurations, a formalization, or external peer review. No priority claim is made.

[field]: https://github.com/blakestone-x/math/blob/f17812d58a8cba53e9fe08ea1256c15f4e4de18b/Erdos-132-convex-lattice/rational-defect-convex-layers-2496/theorem.md
[circle]: https://github.com/blakestone-x/math/blob/5971206cbe5e6aa94214337d70be9f846e9b18ac/Erdos-132-convex-lattice/rank-six-closed-fourth-power-2519/theorem.md
[moments]: https://github.com/blakestone-x/math/blob/24be5c4e9f614ed67d3e89bf6b05734e98ada2d5/Erdos-132-convex-lattice/nineteen-site-six-label-rank-nonfield-gate-2520/theorem.md
