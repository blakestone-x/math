# Two rare distances at exactly nine lengths, from twenty-one sites onward

**2764.** Write $L=\operatorname{span}_{\mathbb Q}\{\lambda_1,\ldots,\lambda_9\}$ for the rational span of the nine distinct positive **squared** distances of a Euclidean plane set, and $s=\dim_{\mathbb Q} L$. A realized label is **rare** if at most $n$ unordered pairs of the original $n$ sites realize it.

**Rank-four theorem (computer-assisted).** For $n\ge21$ distinct sites with exactly nine distances and $s=4$, at least two different distances are rare.

**All-rank corollary.** For $n\ge21$ distinct sites with exactly nine distances, at least two different distances are rare. Indeed [2697, Corollary][2697] gives $s\le5$ in this precise range, [2746][2746] covers rank five by the quintic field theorem and [2644][2644], and [2753][2753] covers $s\le3$.

The proof uses the public antecedents below with their stated computational and classification inputs. No novelty claim is made. The corollary is a result at **exactly nine** distances, not unrestricted [Erdős–Pach #132](https://www.erdosproblems.com/132); in particular it is not a proof for ten distances at order 21.

## 1. Geometric preliminaries

Suppose the rank-four theorem false. A label is an actual squared distance, always positive unless a zero is explicitly introduced. We use [2753, §1][2753] for the following purely geometric implications under failure, all preceding its rank-specific steps: the diameter alone is rare, its graph is a forest not consisting just of stars and isolates, there is no separating partition, and a set of sites missing three labels has size at most eight by [2533][2533]. Here a separating partition has at least two parts, some nonsingleton, and disjoint within-part and between-part palettes. Each non-diameter label has at least $n+1$ pairs.

**Line bound.** Every line contains at most six sites.

Suppose there are seven on a line, with abscissae $A$ after translating one to zero. First suppose their differences span at least two rational dimensions. Identify the rational span with $\mathbb Q^r$ in a basis and use a generic rational-linear map into the real plane. Require every nonzero vector among the differences and differences of differences to stay nonzero, and each rationally independent pair of such vectors to have nonparallel images. These are finitely many nonvanishing polynomial conditions on the matrix entries, each possible separately and hence simultaneously. In particular, projection preserves the difference-set size and the image is noncollinear.

Choose rows parallel to a supporting edge of this projected set, numbered in increasing height from that edge. Let $k$ be the number of rows, $m_i$ their sizes and $m=\max m_i$, so $k,m,m_1\ge2$, $km\ge7$. The zero-height difference fiber has size at least $2m-1$, and each difference of row $j>1$ with row one gives at least $m_j+m_1-1$ entries at its own height, by following one monotone addition path along the row lists. Hence
$$
 19\ge |A-A|\ge 2m-1+2\sum_{j>1}(m_j+m_1-1)
     =13+2(m-m_1+(k-1)(m_1-1))\ge13+2(m+k-3)\ge19.
$$
The first inequality uses the nine lengths. Equality implies that every positive difference of heights occurs from row one. Translating the heights to start at zero, subtraction of the smallest positive height from any larger one stays in the list; thus they form an arithmetic progression. Choose one representative $b_j$ in each row, even when a row is a singleton. Every within-row difference and every $(b_{j+1}-b_j)-(b_2-b_1)$ is horizontal, so by the genericity condition lifts to a rational multiple of a fixed nonzero row-one difference. Hence, up to translation, all lifted sites lie in the span of that difference and the lift of $b_2-b_1$. Thus the original differences span at most two rational dimensions. All nine lengths occur on the line by equality, so their squares span at most three dimensions (the three quadratic monomials), impossible.

In rational rank one on the line, at least six squared labels are rational multiples of one after common scaling. At most six can be, since $s=4$. Thus the seven sites have just six distances, forcing an arithmetic progression by the same subtraction argument. Use unit step, so the six squares are $1,4,\ldots,36$, and the three others are independent modulo $\mathbb Q$ by rank four. The squares to an off-line site $(x,y)$ from $(j,0)$, $0\le j\le6$, lie in the span of $1,x,x^2+y^2$. At most two of the three other labels occur. Each occurs at most twice, leaving at least three rational squares. Already two give $x$ and $x^2+y^2$ rational, so every distance from that site to the progression is integral. Successive distances differ by strictly less than one by noncollinearity. All must be equal, impossible. An off-line site exists since $n$ collinear sites give at least $n-1$ distances. This proves the line bound.

## 2. A quartic alternative

Translate one site to zero. Put $V=\operatorname{span}_{\mathbb Q}(S-S)$ and $v=\dim_{\mathbb Q}V$, where $S$ is the site set. Dot products in $V$ belong to $L$ by polarization. We show:

> If $v\ge6$, then after a similarity $L$ is a real quartic field.

For $v\ge7$ use [2496, §2][2496], since $v>3s/2$. Let $v=6$. Choose perpendicular axes along two nonzero elements of $V$, possible because the dot product against one element maps $V$ into the four-dimensional $L$. In these orthonormal coordinates let $X,Y$ be the projection spaces, $X_0,Y_0$ the pure axis sections, all rational spaces. Thus $X_0X,Y_0Y\subset L$, products here denoting pointwise products. By multiplication by a nonzero axis coordinate the projection dimensions are at most four, with sum at least six. Rescale to put $1\in X_0$; as usual $V,L$ denote the rescaled spaces.

**One projection has dimension four.** Name it $X$ before the rescaling. Then $X=L$ and $\dim X_0=6-\dim Y\ge2$. The stabilizer
$$
                  K=\{t\in\mathbb R:tL\subseteq L\}
$$
is a field (nonzero multipliers act bijectively), contains $X_0$, and has degree dividing four. If quartic, $L=K$ since $1\in L$. Otherwise $K$ is quadratic, and $L$ is two-dimensional over $K$. Take nonzero $b\in Y_0$, $t=b^2\in L$; then $bY\subset L$.

If $t\in K$, write $L=K+Kz$ and choose $(z,(u+wz)/b)\in V$ for $u,w\in K$. Its squared norm puts $(1+w^2/t)z^2$ in $L$. The coefficient is positive, so $z^2\in L$ and $L$ is a field. If $t\notin K$, write $L=K+Kt$ and similarly choose $(t,(u+wt)/b)\in V$. Its squared norm puts $t^2+u^2/t$ in $L$. This gives
$$
                  t^3-a t^2-a' t+u^2=0,\qquad a,a'\in K .
$$
If $u=0$ or $t$ has degree two over $K$, again $L$ is a field. Otherwise the displayed cubic is irreducible over $K$ and has a negative real root by its value at zero. The corresponding real embedding of $K(t)$ makes the form
$$
                   (x,z')\longmapsto x^2+(z')^2/t
$$
indefinite. All sites are represented over this field using coordinates $(x,z')=(x,by)$, and all nine labels remain distinct and nonzero. Every pair label now factors as the product of differences of the two real lists $x\pm z'/\sqrt{-t}$ in that embedding. The signed-product argument of [2644, §1][2644] forces two rare labels for this very coloring, a contradiction. This uses no order preservation by the embedding.

**Both projections have dimension three.** Then $V=X\times Y$, $X X,Y Y\subset L$. As in [2496, §2][2496] maximize $\dim B$ over rational spaces $0\ne A\subseteq X,\ B\supseteq X,\ AB\subset L,\ \dim A+\dim B=6$, starting with $X,X$. For $a\ne0$ in $A$ and $b\in B$, set $z=b/a$ and replace the spaces by $A\cap z^{-1}B,B+zA$ (use only $b\ne0$). The dimension sum is unchanged and the added products are still in $L$, since $z(A\cap z^{-1}B)\subset B$. Since $a$ lies in the new first space it is nonzero. Thus $zA\subset B$ by maximality, and the stabilizer field of $B$ contains $A/a$. It has degree dividing $\dim B$ and at least $\dim A$.

If $\dim B=4$, then $L=aB$ has this same stabilizer, of degree two or four. Again $1\in L$, so degree four suffices. In degree two choose $z\in X$ outside that field; $z^2\in L$ and $L$ is generated as a vector space over it by $1,z$, giving a field. If $\dim B=3$, then $X=B$ is a cubic field contained in $L$. For any nonzero $b,b'\in Y$ some nonzero $w\in Y$ has $wb,wb'\in X$, two conditions of codimension at most one since $Y Y\subset L$. Thus $b'/b\in X$, and using $w/b\in X$ also gives $b^2\in X$. All squared distances would belong to $X$, a contradiction. This proves the alternative.

## 3. Dyadic diagrams and the two large-field tests

Normalize one actual squared label to one. As in [2753, §1][2753] use coordinates $(x_i,\sqrt\delta\,y_i)$, with $x_i,y_i,\delta$ in the squared-ratio field, $\delta>0$. The field admits an embedding into a finite extension of $\mathbb Q_2$; this includes transcendental ratios, by the finite transcendence basis construction there.

If $v\ge6$, use the quartic field from §2 containing these ratios. If any prime over two has residue degree at most two, use [2748, Theorem A][2748] on that completion. Otherwise the degree sum of [Stacks, Remark 15.113.6][dvr] $\sum e_{\mathfrak p}f_{\mathfrak p}=4$ forces just one prime of residue degree four. Work over that completion with residue $\mathbb F_{16}$. If $-\delta$ is nonsquare there, translate and scale the list $x_i+\sqrt{-\delta}\,y_i$ in the quadratic extension to be integral with minimum difference valuation zero. Each squared length is a norm before scaling, so the valuation of a difference is determined by its label, as in [2748, §2][2748]. Equal reductions thus give a separating partition unless **all reductions are distinct**. A ramified extension has only sixteen residues and is impossible. In the unramified case the residues are in $\mathbb F_{256}$, and the conjugation induces the nontrivial automorphism over $\mathbb F_{16}$: otherwise the norm of an integral lift of a residue outside the base field would reduce to its square, not in the base field. The reduced norms of differences use at most nine nonzero values (the common scaling of all norms is harmless). This case is excluded by the norm test below.

In all remaining cases work with a split product. For $v\le5$ we may adjoin a square root of $-\delta$ to the chosen finite extension without any bound on the residue degree; for $v\ge6$ we are in the split case over the quartic completion itself. Normalize the two lists $x_i\pm\sqrt{-\delta}\,y_i$ separately to minimum difference valuation zero after translating a site to the origin. Write $B$ for the occupied cells of reduced pairs of coordinates, and $Q(x,y)=xy$ in the residue field $k$. For a pair of cells $b,b'$ the product $Q(b+b')$ equals $\overline{\Lambda\lambda}$ for the actual label $\lambda$ and a common nonzero scalar $\Lambda$ (multiply before reducing). Thus each color collects whole labels. Color zero is deep (a common row or column), the others are root colors. Root pairs exist because both projections are nonconstant. Put
$$
        H=\langle B\rangle_{\mathbb F_2},\quad d=\dim H,\qquad
        W=\langle Q(b+b'): b,b'\in B\rangle_{\mathbb F_2},\quad w=\dim W .
$$
By the integral rational-dependence argument and polarization of [2753, §1][2753],
$$
            d\le v,\qquad w\le4,\qquad Q(H)\subseteq W.
$$
These arguments do not require its special bounds $v\le4$ or $s=3$.

For $v\ge6$, if every cell is a singleton, the split test below excludes the case. Indeed over $\mathbb F_{16}$ there are deep pairs by $n>16$, so there are at most eight nonzero product colors. This leaves the case of repeated cells for §5. For $v\le5$ with all cells singleton we must have $d=5$ by $n>16$, handled in §4.

### The two clique tests

On the 256 vertices of $\mathbb F_{16}^2$ use the split product, or identify the plane with $\mathbb F_{256}$ and use its norm. For each exact set $C$ of realized nonzero colors (one to eight split, one to nine norm) join distinct vertices when their difference has color in $C$, also allowing zero in the split case. In both tests the required $n$ vertices would give a clique with at least 21 members. The [finite-field checker](fields.py) uses $t^4+t+1$ to present $\mathbb F_{16}$. The norm form is $x^2+xy+t^3y^2$, the norm in the extension by a root of $Z^2+Z+t^3$; the checker verifies the base multiplication permutations and absence of a nonzero zero of the form.

It suffices to try color sets up to multiplication by a common nonzero scalar and simultaneous squaring: scaling both coordinates and field Frobenius on the field or pair of fields realize these operations, and all scalars are squares. In particular some representative contains one. After picking **any** color in $C$ fix a pair realizing it and translate its first endpoint to zero. The second can be fixed to any one vector of that color: in the norm case take a quotient of two such vectors and multiply by this norm-one element; for the split form multiply the two coordinates by reciprocal units. The program chooses the color giving fewest common neighbors. These normalizations use the whole set, not a claim that an arbitrary 21-subset retains all colors.

Search for nineteen mutually adjacent vertices in this common neighborhood. At a node greedily remove independent classes until the candidate pool is exhausted. In reverse order take or omit each vertex, restricting the take branch to its remaining neighbors. A prefix ending in class $j$ is $j$-colorable, hence cannot contain a clique of more than $j$ vertices. This justifies each pruning, including when the pool is empty. There are no successes in 1,112 split and 2,316 norm search nodes, counting roots; see the replay for the breakdown.

## 4. Five binary dimensions with all sites distinct modulo the place

We give some details about five-spaces that apply also to the repeated case. Write
$$
      P(a,b)=Q(a+b)+Q(a)+Q(b)=a_1 b_2+a_2 b_1.
$$
This polar form takes $H\times H$ into $W$. For $d=5$ the space $H$ cannot lie on one $k$-line through zero, since on such a line $Q$ is either identically zero or injective, and $1\le w\le4$. Choose independent $e,f$ in $H$ over $k$, and divide $Q,P,W$ by $P(e,f)$. In the basis $e,f$ both coordinates lie in the new $W$, by pairing against $f,e$. Thus $w\ge3$.

If $w=3$, the intersections of $H$ with $k$-lines through zero (call the nontrivial intersections rays) have binary dimensions two or three. Indeed the ray of $a\ne0$ is the kernel of $P(a,\cdot)$ on $H$, of dimension at least $5-3=2$, and a nonzero coordinate projection on it is injective into a three-space. There is exactly one three-ray: two would intersect nontrivially, and the 31 nonzero vectors cannot be partitioned just into triples. Choose $e$ on that ray, $f$ independent and normalize again as above. The horizontal section is all $W$, so $H=W\times Y$ with $\dim Y=2$, and $1\in Y\subset W$. Then $WY\subseteq W$ by the polar identity. The stabilizer field of $W$ contains $Y$ and has degree dividing three over $\mathbb F_2$. It is $\mathbb F_8$, and $W=\mathbb F_8$ since $1\in W$. In particular before normalization the three-space of colors is a scalar multiple of $\mathbb F_8$.

Now assume $d=5$ and the occupied cells are all singletons. Since $|B|=n>16$, every $u\in H$ belongs to $B+B$ by intersecting $B$ and $B+u$. In particular all nonzero vectors are realized directions.

### Four-dimensional color space

Suppose $w=4$. Write $m_c=|Q^{-1}(c)\cap H|$. The zero fiber has odd size: if there are no deep pairs it consists of zero alone; otherwise there are both horizontal and vertical nonzero differences. Indeed the nontransitivity of "equal or deep" follows from absence of a separating partition, yielding the two kinds of differences at a right angle. In that case the two kernel subspaces have even sizes and intersect in zero alone.

For $c\ne0$, four distinct vectors of that color cannot sum to zero. Otherwise there are two disjoint pairs with common sum $u=(p,q)\ne0$. A possible vector $(x,c/x)$ and its translate by $u$ both on this level require
$$
                  q x^2 + p q x + p c=0,
$$
a nonzero polynomial with at most two roots. In fact $m_c\le7$: translating eight vectors by one of them gives zero and seven others having no nonzero binary dependence of weight below five (for a triple include the zero as fourth). There would be at least two independent dependencies in dimension five. Their two weights and the weight of their sum would total at least fifteen, but at most fourteen by counting at each coordinate.

For $\ell$ in the binary dual $W^*$ set
$$
             F_\ell=\sum_{x\in H}(-1)^{\ell(Q(x))}.
$$
Each $F_\ell$ is divisible by eight. Indeed, squaring and grouping by the difference $h$ gives
$$
             F_\ell^2=32\sum_{h\in\operatorname{rad}(\ell P)}
                                      (-1)^{\ell(Q(h))}.
$$
The exponent on the radical is linear, and the alternating polar rank is $0,2$ or $4$; thus the absolute value is zero or $32,16,8$. By summing the characters on $W$,
$$
             m_0-m_c=\sum_{\ell(c)=1} F_\ell/8.
$$
Modulo two this is a linear functional $J(c)$. It is nonzero since at least one color is missing. Hence the odd fibers occupy the eight-element kernel of $J$. Off this hyperplane at most two fibers are nonempty, since at most nine nonzero values occur and seven are already odd. They have even size at most six. The support $A$ of the nonzero Boolean quadratic $JQ$ therefore has size at most twelve, hence eight or twelve by the values of $F_J$.

* For size eight the polar rank is two and $JQ$ vanishes on the radical. Its support is one coset of that three-dimensional radical. Each of the two fibers in this coset has size at most four, since unordered pairs in one fiber must have different nonzero sums, of which only seven are available. Thus both have size four. The sum $t$ of the four points in one fiber is nonzero and lies in the difference space of the coset. It is not the sum of two of the four, so translation by $t$ exchanges the fibers. Consequently $P(x,t)$ is constant throughout $A$. The difference space of $A$ lies on the $k$-line $kt$. On this translated line $Q(a+zt)=Q(a)+zP(a,t)+z^2 Q(t)$ for $a\in A$. This polynomial is nonconstant, since both fiber values occur. Two values cannot account for eight inputs.
* For size twelve the polar rank is four, with a nonzero radical vector $t$ and $JQ(t)=0$. Translation by $t$ preserves $A$. The affine span of $A$ is all of $H$: otherwise $JQ$ would vanish on an affine hyperplane and after an affine coordinate change its multilinear polynomial would be a coordinate times an affine function, of polar rank at most two. On $A$, $P(x,t)$ has at most two values since $Q(x),Q(x+t)$ use the same two-element list. The binary rank of $P(\cdot,t)$ is thus at most one. Its kernel has dimension at least four on the line $kt$. If $Q(t)\ne0$, injectivity there would give at least sixteen values, impossible. If $Q(t)=0$, the kernel is a four-dimensional axis section (not all $H$, which is not collinear over $k$). Translating this axis section by a transverse vector gives sixteen distinct values because $Q$ there is affine with injective linear part $P$ against that transverse vector. This again is impossible since every direction is realized.

### Three-dimensional color space

If there is a deep pair, use a right-angle normalization: translate its elbow to the origin and scale each coordinate by a unit to make $(1,0),(0,1)$ occupied. As in [2753, §1][2753], this is available by nontransitivity, preserves the dimensions, and gives $1\in W,\ H\subseteq W^2$. The three-ray result above implies $W=\mathbb F_8$ since the scalar multiple contains one.

On **any** split diagram with both coordinates in $\mathbb F_8$, deep pairs require at least two actual labels here. Otherwise a row or column contains at most three sites, and three must be equilateral. Three in a row all lie in the same cell: in the varying split coordinate the ratio of consecutive oriented sides is a primitive third root of unity, whose reduction has order three, impossible for a ratio of two units with reductions in $\mathbb F_8^\times$. If one side difference is a nonunit they all are, giving one cell. This uses the complex-coordinate embedding as in [2753, §2][2753]. The same holds for columns. Thus a triple cell is a component of the deep graph, a double cell cannot share a row or column with another cell (three would all be together), and all remaining vertices have degree at most two. The deep label is rare and would be the diameter, so triangles are excluded. Eight rows of size at most two cannot suffice.

In the present singleton case every direction is realized, and each of the seven nonzero colors occurs: in three-ray coordinates $H=\mathbb F_8\times Y$, $Q(x,y)=A x^2+xy+B_0y^2$. If $A\ne0$, the horizontal axis already gives them all, and if $A=0$ fix any nonzero $y$. With at least two deep labels, all seven root colors are therefore one-label colors. But every nonzero fiber has odd size: the same character calculation as above with $|W|=8$ gives $m_0-m_c=\sum_{\ell(c)=1} F_\ell/4$, even. Here $m_0$ is odd as before. We have $m_0\ge7$ since each of the two axis sections in the original split diagram has dimension at least two. If one nonzero fiber has size one, the one-direction cost in [2753, §3][2753] is violated. Otherwise each has size at least three, and at least two have size exactly three since $32-7=25$. The rhombus argument below excludes these as well.

**Rhombus argument.** If a root fiber with just one actual label has three directions and the label is not rare, there is a full four-cycle using two of the directions. Indeed for each pair of directions, in each four-point coset of their span, absence of a full square gives at most two-thirds as many edges of those directions as occupied sites (check occupancies zero through three in a four-cycle). Summing over three direction pairs counts each edge twice, giving rarity if there is no such square. A full square gives an actual Euclidean rhombus: distinct common neighbors of the opposite pair are the two circle intersections, symmetric about its midpoint. The two diagonal directions are equal in the binary diagram. Their common color is nonzero: two distinct vectors of equal nonzero product cannot agree in either coordinate. The diagonal labels are distinct, for equality would make each twice the side square by the parallelogram law, hence deep. Thus a rhombus needs two distinct labels of a common root color. This is impossible if all root colors are one-label colors, completing the deep case since at most one of the two size-three fibers could be rare.

Suppose instead **no** deep pair occurs. Then $Q$ has no nontrivial zero on $H$. In three-ray coordinates use $x'=Ax$, $Q'=AQ$ (here $A\ne0$), giving $x'^2+x'y+AB_0 y^2$. The equation $z^2+z=AB_0$ has no solution over $\mathbb F_8$, by taking $y\ne0$. The image of $z^2+z$ is a binary hyperplane and excludes one (there is no element of order three). Thus translating $x'$ by a suitable multiple of $y$ changes the last coefficient to one. By common scaling of both coordinates, with the corresponding color scaling, arrange $Y=\langle1,t\rangle$ for $t^3=t+1$: the seven nonzero scalars act transitively on the seven binary two-spaces since a nonidentity stabilizer would force invariance under the entire group of prime order.

For $x^2+xy+y^2$ on this $H$, [fields.py](fields.py) lists the exact direction fibers. Three have size three, three have size five and one size seven. Each size-five fiber contains three directions $a,b,a+b$. A one-label color on such a fiber also forces a rhombus. Choose a fourth direction $d'$ in the fiber and pair the four-point cosets of $\langle a,b\rangle$ by translation by $d'$. There are four pairs of cosets. Some pair contains at least six sites since $n\ge21$. Each coset contains at most three sites (four equidistant sites are impossible). The two triples therefore have at least two common positions under translation, giving a full four-cycle using $d'$ and a triangle direction.

There are nine labels in seven root colors. If two colors have two labels each, at least four of the six size-three or size-five fibers have just one label. At least three of those are not rare, forcing three rhombi. Their unordered pairs of diagonal labels must be different because their sums are four times the respective side squares. But there are only two available pairs. If one color has three labels, at least five of the six fibers have just one label, giving at least four required pairs against three available. This finishes the singleton case.


## 5. A repeated cell

Assume now that some cell contains at least two sites. Translate and rescale as in the right-angle normalization above, so $0,e=(1,0),f=(0,1)$ are occupied and $1\in W$, $H\subseteq W^2$. In this section let $\mathcal C$ denote the set of all realized colors, including zero, and $k_0=|\mathcal C|-1$ the number of active root colors. Let $t_c$ be the number of actual labels of color $c$, so $\sum_{c\in\mathcal C}t_c=9$.

Fix two sites in the repeated cell as anchors. From each other site the two squared anchor distances have the same color. At most six sites can have equal radii, by the line bound on the perpendicular bisector. Each ordered choice of two distinct radii gives at most two sites by circle intersections. Thus
$$
    19\le n-2\le 6+2\sum_{c\in\mathcal C} t_c(t_c-1),
       \qquad\sum_{c\in\mathcal C} t_c(t_c-1)\ge7 .
$$
In particular $k_0\le5$, since if $|\mathcal C|\ge7$ there are at most two extra labels beyond one per color, giving sum at most six. If $k_0=5$, some color has at least three labels, since otherwise the three extra labels give sum six.

If $w\le3,\ d\le4$, we have exactly the hypotheses (1) and the right angle of [2753, §1][2753]. Its **proof** in §§2–4 excludes such a diagram: it uses only those binary bounds, the split identity on the lifts and the geometric facts at the start of its §1, not a further rank or field restriction. In particular its §2 explains why its four-element subfield test applies even inside larger residue fields.

If $w\le3,\ d\ge5$, then $w=3$ and $d\le6$ since $H\subseteq W^2$. For $d=6$, equality would give $H=W^2$, so $W$ contains one and is multiplicatively closed by $Q(H)\subseteq W$. This is $\mathbb F_8$, impossible because $v\ge d=6$ puts us in the split case over $\mathbb F_{16}$, which has no such subfield. For $d=5$ the three-ray argument gives $W=\mathbb F_8$ as in §4. We test this case and all $w=4$ by the following finite search.

### 5a. Generating the supports

A support is the set of occupied cells, without its populations. Use binary addition, written $\oplus$ on encoded vectors. In the checker [supports.py](supports.py), all enumerations start with the three occupied cells $0,e,f$.

* **W3-H5:** Use the field $\mathbb F_8$ as in §4, encoding a cell $(x,y)$ by $x+8y$ in the polynomial basis $1,t,t^2$. The span must be a hyperplane of this six-space. Try all hyperplanes given by a nonzero binary dot product functional that vanishes at both $1,8$. Use every color set $\mathcal C$ containing $0,1$ with $3\le k_0\le5$ spanning the field over $\mathbb F_2$. Extend the base by any subset of remaining cells of the hyperplane in increasing order, requiring all pairs to have color in $\mathcal C$. Record every such support spanning the entire hyperplane and attaining exactly $\mathcal C$. There must be at least six cells for this span.
* **W4:** Choose a basis $1,A,B_0,C_0$ of $W$ from realized root colors. Encode these by the bits $1,2,4,8$, respectively. Encode a cell by $x+16y$, with $x,y$ the corresponding four-bit coordinates. Thus $\mathcal C=\{0,1,2,4,8,c\}$ where $c=0$ for four active root colors; for five, permuting the last three basis vectors reduces the additional color to $3,6,7,14$ or $15$ (choose the number of its last three bits and whether the first is present). These are all possibilities.

For W4, use ten formal product slots in this order:
$$
           1,A,B_0,C_0,A^2,AB_0,AC_0,B_0^2,B_0 C_0,C_0^2 .
$$
Write $D(u)$ for the formal product of the two coordinates of a cell $u$. Each low vector is also identified with its formal product by one. The true kernel of evaluation in the residue field avoids all 120 distinct formal products of two nonzero low vectors, denoted collectively by $\mathcal P$; in particular it contains no nonzero low vector. We need **only a partial kernel** $T$, generated by the product relations requested so far. Begin with zero only. To impose the relation $v\in T$, keep $T$ if it already contains $v$; otherwise take its union with $T+v$, discarding the branch if this meets $\mathcal P$. Along any actual branch the partial kernels are contained in the true kernel and the relations required by the diagram can be imposed without rejection. The test can also admit spurious branches. No assumption that all formal evaluations arise from one residue field is required.

To adjoin a cell $u=(x,y)$ try each color $z\in\mathcal C$ to zero, requiring $z\oplus x,z\oplus y\in\mathcal C$ by the two other base cells. Impose $D(u)\oplus z\in T$. For each prior nonbase cell $b$ we must then have
$$
                  D(u\oplus b)\oplus z'\in T
                    \quad\text{for some } z'\in\mathcal C .
$$
Try each possible relation by the same extension rule. If a relation for this difference is already in $T$, no other color is possible, since the difference of two distinct choices would be nonzero and low. The same uniqueness applies to reading all pair colors at each node.

Use strictly increasing choices $(u,D(u)\oplus z)$, not repeating a cell. At each node record the support and its color list whenever all of $\mathcal C$ occurs, not just at maximal supports. Choices with a forbidden equation, with no possible equation for a required difference, or with no successful attachment at an ancestor may be omitted: any successful extension would also supply consistent choices for the smaller set of prior constraints. In particular for each actual diagram the sequence sorted in this order is explored, with every intermediate $T$ contained in the true kernel. This completes the enumeration justification independently of the residue degree.

### 5b. Exclusions

Use the following tests, in order, on each generated support with its pair colors. The graphs here have occupied cells as vertices and all pairs of the specified colors as edges; each edge stands for **all** actual pairs of its two cells. The geometric bounds for the first four tests are those of [2753, §3][2753]:

1. For each active root color $c$ take the set of directions $b\oplus b'$ realizing $c$. Use lower cost two for $t_c$ if there are at most two directions or if there are three summing to zero; use one otherwise. Indeed, a sole label in the stated low-direction cases would be rare and incompatible with the diameter forest (components only stars, triangles, four-cycles or isolates). The sum of root costs is at most eight because deep pairs exist.
2. Discard a bipartite union of two root colors with total lower cost at least three, or of any three root colors. Its larger lifted side would have at least eleven sites omitting at least three labels. Discard also a single root color whose graph ignoring isolates is one complete bipartite block. The cut bounds it to at most two actual labels, one would again violate the diameter conditions, and two would require at least $n+1$ pairs for one of them. But by [2753, §1][2753] there are at most twenty cross pairs if both sides have size at least two, and at most $n-1$ otherwise.
3. Every cell has at most eight sites since there are at least three active root colors. For each root color mark its cells of degree at least two. **If** it has just one label, all its marked cells are singletons by the ordered-radii argument of [2753, §3][2753] (the reduction of the anchor quadratic is separable). Write $h$ for the number marked, $E$ for the total number of cell edges of this color and $a$ for those with both ends marked. Count the color in a list $R$ if
   $$
                        a\le h\quad\text{or}\quad a+8(E-a)\le21.
   $$
   Each listed color would be rare if it had only one label. In the first bound charge marked edges to the total marked population, edges with one marked end to the other population, and isolated edges to their own two populations (an isolated block for one label is a star or $K_{2,2}$). The second bound counts at most eight pairs per remaining edge by the same facts. Thus at most one color in $R$ can have only one label, requiring $k_0+|R|-1\le8$.
4. At this point the checker finds only $k_0=4,5$. For $k_0=4$ it finds $|R|=4$. Any subset using at most two root colors therefore omits at least three actual labels, and represents at most eight sites. As in [2753, §4][2753], enumerate all such subsets, retaining inclusion-maximal ones; any smaller subset could be enlarged without losing coverage. From empty masks for cells covered once or more, twice or more, respectively, try every update
   $$
                (I,J)\longmapsto (I\cup M,J\cup (I\cap M))
   $$
   for such a subset $M$, allowing repetitions and merging equal mask pairs at each depth. Both masks become full in at most five steps in all remaining four-color cases. Hence $2n\le40$, impossible.
5. For $k_0=5$, we have $t_0\ge2$. For W3-H5 this follows from the eight-element argument in §4. For all W4 cases reaching this test the checker finds at most eight cells. If $t_0=1$, each row and column has at most three sites by equidistance. The row and column through zero together cover at least three cells but at most five sites. At most five more cells of size at most three give $n\le20$.

   With $t_0\ge2$ and some color having at least three labels by the repeated-cell bound, at least four of the five root colors have a single label. Thus $|R|\ge3$ is impossible (at least two rare labels). Otherwise the checker tries each root color as the one possible exception. For every choice the marked cells of the other four together include the entire support. All cells would be singletons, contrary to the repeated cell.

Here are the numbers of generated supports with color lists, not geometric realizations or orbit counts. "Cover" and "five" count cases reaching the corresponding final tests after the earlier discards.

| Search | Generated | Cover in 4 | Cover in 5 | Five, at least three listed | Five, other |
|---|---:|---:|---:|---:|---:|
| W4-0 | 1166 | 30 | 6 | 0 | 0 |
| W4-3 | 20288 | 0 | 0 | 0 | 0 |
| W4-6 | 19305 | 0 | 0 | 12 | 0 |
| W4-7 | 13368 | 0 | 0 | 0 | 0 |
| W4-14 | 21834 | 0 | 0 | 0 | 0 |
| W4-15 | 27128 | 0 | 0 | 0 | 0 |
| W3-H5 | 86595 | 186 | 186 | 5637 | 126 |

This eliminates all repeated-cell cases. Together with §§2–4 this proves the rank-four theorem and hence the all-rank corollary. $\square$

### Reproduction and sources

Run `python3 -IB fields.py` and `python3 -IB supports.py` with Python 3.10 or later and assertions enabled. Compare [fields.txt](fields.txt) and [supports.txt](supports.txt), respectively. Both scripts are deterministic and use only the standard library and no input files. They check the indicated finite reductions, not the earlier classification theorems. The [pinned antecedent hashes](antecedents.sha256) are for the files linked below, checked 14 December 2026.

[dvr]: https://stacks.math.columbia.edu/tag/0EXQ
[2496]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/rational-defect-convex-layers-2496/theorem.md
[2533]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/nine-site-six-distance-core-closure-2533/theorem.md
[2644]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/forced-splitting-number-fields-2644/theorem.md
[2697]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Planar-Distance-Sets/rational-defect-three-2697/theorem.md
[2746]: https://github.com/blakestone-x/math/blob/43f3b314a1445d52ef153c5dcdaa79de3435879e/Planar-Distance-Sets/nine-distances-rank-five-quintic-2746/theorem.md
[2748]: https://github.com/blakestone-x/math/blob/c3ab819a63702ef6fc0c8c5c30361f76a5287fab/Erdos-132-convex-lattice/nine-dyadic-rank-two-2748/theorem.md
[2753]: https://github.com/blakestone-x/math/blob/97358c3d2eb39fdeed00192be9d1104764219d0f/Erdos-132-convex-lattice/nine-dyadic-rank-three-2753/theorem.md
