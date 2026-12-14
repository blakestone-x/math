# A nineteen-point failure would have squared-distance rank at most seven

**Theorem.** If $S$ consists of nineteen distinct planar sites and fewer than two positive distances occur on at most nineteen unordered pairs, then
$$
  \dim_{\mathbb Q}\operatorname{span}_{\mathbb Q}
     \{|x-y|^2:x,y\in S\}\le 7. \tag{1}
$$
Equivalently, rank at least eight suffices for two rare distances at this order.

**Corollary.** Every such failure has at least four independent rational affine dependencies among its sites. This follows from (1) and the unconditional rational-kernel bound of [2488, §1](https://github.com/blakestone-x/math/blob/ad1a0a4421033530ce3e755367daac66ef63b9cd/Erdos-132-convex-lattice/rational-affine-squared-distance-rigidity-2488/theorem.md): $18-2\cdot7=4$. The corollary does not bound their supports or heights.

This is a necessary-condition theorem for [Erdős–Pach #132](https://www.erdosproblems.com/132), not an exclusion of all nineteen-point failures. The only enumeration in the proof is finite exact linear algebra on small forests; no coordinate approximation is involved.

## 1. The one-relation setting

Assume a failure. The diameter graph is a forest by [2199](https://github.com/blakestone-x/math/blob/ad1a0a4421033530ce3e755367daac66ef63b9cd/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md). Thus the diameter is rare, and every other length occurs on at least twenty pairs. There are at most $1+\lfloor170/20\rfloor=9$ positive lengths. The sites are not collinear, since nineteen collinear points give at least eighteen lengths.

Let $L$ denote the rational span of the distinct positive **squared** lengths and let $s=\dim_{\mathbb Q}L$. By [2488](https://github.com/blakestone-x/math/blob/ad1a0a4421033530ce3e755367daac66ef63b9cd/Erdos-132-convex-lattice/rational-affine-squared-distance-rigidity-2488/theorem.md), there is a rational relation among them whose coefficient sum is nonzero. Thus $s\le8$. Suppose $s=8$; we must have nine labels $\lambda_1<\cdots<\lambda_9$ and a unique rational relation up to scaling. Normalize it as
$$
 \sum_i r_i\lambda_i=0,\qquad \sum_i r_i=1.
$$
In particular **two rational coefficient lists with the same sum and the same value against the labels must coincide**. The diameter graph has $1\le m\le171-8\cdot20=11$ edges.

Write the sites as $p_1,\ldots,p_{19}$, put $H=\mathbf1^\perp$ over $\mathbb Q$ and let $P=I-\mathbf1\mathbf1^\top/19$. Let $A_i$ be the symmetric adjacency matrix at squared distance $\lambda_i$. Set
$$
 T:H\to V,\qquad Tu=\sum_a u_a p_a,\qquad
 V=\operatorname{span}_{\mathbb Q}(S-S),\qquad
 W=\ker T,\qquad q=\dim_{\mathbb Q}W.
$$
By 2488, §1, $\dim_{\mathbb Q}V\le16$, so $q\ge2$. By polarization,
$$
 (Tu)\cdot(Tv)=-\tfrac12 u^\top\Big(\sum_i\lambda_i A_i\Big)v
 \qquad(u,v\in H).
$$
Consequently for $w\in W$, $\sum_i\lambda_i P A_iw=0$. But $\sum_i PA_iw=-w$. Comparing each rational coordinate with the normalized relation gives
$$
     P A_iw=-r_iw\qquad(w\in W). \tag{2}
$$
In geometric arguments below we may extend $W$ to its real span of the same dimension: every vector there still annihilates constants and linear coordinates and satisfies (2). The short-support argument in §2 is specifically over $\mathbb Q$.

## 2. No rational affine dependency on at most five sites

Suppose $0\ne w\in W$ has support $U$ of size $k\le5$. For any site $z$ outside $U$, form the nine rational coefficients
$$
 b_i(z)=\sum_{a\in U:\ |z-p_a|^2=\lambda_i}w_a.
$$
The sum is zero and $\sum_i b_i(z)\lambda_i=\sum_a w_a|p_a|^2$ is independent of $z$. By §1 the list $b(z)$ is fixed.

If the list is nonzero it has a positive and a negative entry. Let $k_+,k_-$ count positive and negative weights. Every such $z$ lies on a circle of one fixed radius centered at a positive-weight site and on a circle of a second fixed radius centered at a negative-weight site. There are at most $2k_+k_-\le12$ possibilities, yet $19-k\ge14$ external sites.

So the list vanishes. Each nonempty distance class into $U$ has at least two sites. If $k$ is odd, every external site is a circumcenter of some triple in $U$, giving at most $\binom k3\le10$ possibilities. Sizes one and two also cannot support a nonzero affine dependence of distinct sites. This leaves $k=4$.

Every external site is on the two perpendicular bisectors of some pairing of $U$; this includes the case when all four distances coincide. Each of the three pairings gives at most one site unless its two bisectors coincide. If at most one pairing has coincident bisectors, either there are at most three external sites or at least thirteen are collinear, both impossible with nine lengths. Therefore two distinct pairings give reflection axes, each reflection swapping both pairs. Their product acts on the four sites as a nonidentity permutation of order two. Its square fixes these points, hence is the identity as a direct motion. The product is therefore a half-turn and the two axes are perpendicular. No support point is fixed by either reflection, so its orbit consists of four rectangle corners. The third pairing joins opposite corners, whose bisectors meet at the center. All external sites thus lie on the two axes.

Put their intersection at the origin. Let $p,p'$ be opposite corners. Denote the squared side lengths by $a,b$ and the squared diagonal by $d_0=a+b$. For noncentral external sites $x,y$ on different axes,
$$
 |x-p|^2+|x-p'|^2+|y-p|^2+|y-p'|^2
           =2|x-y|^2+a+b.
$$
This uses $x\perp y$ and $p'=-p$. Both sides are sums of four labels, so their label multisets coincide. The two terms from $x$ are different, since both coordinates of $p$ along the axes are nonzero; likewise for $y$. Thus $|x-y|$ must be one of the two lengths from $x$ to $p,p'$. For fixed $x$ this gives at most four choices of $y$ on the other axis. Interchanging roles gives at most four noncentral sites on each axis when both are occupied off the origin, hence at most nine external sites including the center. If only one is occupied off the origin there would be fifteen collinear sites. This proves the support exclusion.

## 3. Radial moments force $q=2$ or $3$

Define $D_j=(|p_a-p_b|^{2j})_{a,b}$ for $j\ge1$ and $\alpha_j=\sum_i r_i\lambda_i^j$. By (2),
$$
 P D_jw=-\alpha_j w.
$$
Let $h$ be the first positive index with $\alpha_h\ne0$. We have $2\le h\le9$ by the relation and the invertibility of the Vandermonde matrix with powers $1,\ldots,9$ at distinct nonzero labels.

Identify the plane with $\mathbb C$, using coordinates $z_a$. All real $w$ in the real span of $W$ annihilate the evaluations of all polynomials of total degree $<h$. In fact if the moments below degree $j$ vanish, expansion of $(z_a-z_b)^j(\bar z_a-\bar z_b)^j$ leaves just bidegree $(j,j)$ in the two sites:
$$
 w^\top D_jw=(-1)^j\sum_{u=0}^j\binom ju^2
 \left|\sum_a w_a z_a^u\bar z_a^{j-u}\right|^2. \tag{3}
$$
The left side equals $-\alpha_j\|w\|^2$, proving the induction from the zero constant moment and injectivity of the degree-$h$ moment map on $W$.

If $h=2$, this already gives $q\le3$. More precisely every such $w$ is the evaluation of a polynomial of degree at most two: $D_2 w$ is a quadratic evaluated on $S$ because the constant and linear moments of $w$ vanish, and centering it gives $-\alpha_2 w$. Its homogeneous quadratic part before centering is
$$
  2\operatorname{tr}(B_w)|x|^2+4x^\top B_w x,\qquad
                B_w=\sum_a w_a p_a p_a^\top. \tag{4}
$$
This dependence on $B_w$ is injective by taking the trace of the coefficient matrix, and the map $w\mapsto B_w$ is injective by (3). If $q=3$, all homogeneous quadratic parts thus occur.

Suppose $h\ge3$. Write $b_j$ for the increase in dimension of the space of real polynomial evaluations on $S$ when passing from total degree $\le j-1$ to $\le j$, with $b_0=1$. Write $R_j$ for the dimension of the homogeneous degree-$j$ parts of polynomials of degree at most $j$ vanishing on $S$. Then $b_j=j+1-R_j$, by passing to the quotient by lower-degree evaluations. Equation (3) gives $b_h\ge q$: degree-$h$ evaluations separate $W$ by pairing, and the lower degrees pair to zero.

We also have
$$
 R_{h-2}\ge q-2. \tag{5}
$$
Indeed the polynomial $\sum_a w_a|z-z_a|^{2(h-1)}$ is constant on $S$ since $P D_{h-1}w=0$. It has degree at most $h-2$ by the vanishing moments. After subtracting that constant its degree-$(h-2)$ part is
$$
 (-1)^h\sum_{u=1}^{h-1}
 \binom{h-1}{u}\binom{h-1}{h-u}
 \left(\sum_a w_a z_a^u\bar z_a^{h-u}\right)
 z^{h-1-u}\bar z^{u-1}.
$$
The monomials are independent over $\mathbb C$ in the two real coordinates. Thus the kernel of this real-linear map loses all mixed moments of degree $h$; only two conjugate pure moments can remain, giving real kernel dimension at most two by (3).

Once $R_j>0$, one has $R_{j+1}\ge R_j+1$. Multiply the space of leading parts by each coordinate. In an echelon basis with distinct leading exponents of the first coordinate, the new leading exponents include both that set and its shift by one. Consequently $b_{j+1}\le b_j$ after the first nonzero $R_j$.

If $q\ge3$, (5) yields
$$
 q\le b_h\le b_{h-2}\le h-1-(q-2),
 \qquad h\ge2q-1.
$$
Moreover $b_j\ge\min(j+1,q)$ for $0\le j\le h$, since before the first relation the full increment occurs. If $q\ge4$ we get $h\ge7$ and at least $1+2+3+5\cdot4=26$ independent evaluations on nineteen sites. Thus $q\le3$ in all cases, and when $q=3$, either $h=2$ or $h\ge5$.

## 4. A bound on the full compressed eigenspace

Write $A=A_9$ for the diameter adjacency and $t=-r_9$. By (2) the rational space
$$
 E_t=\{x\in H: PAx=tx\}
$$
contains $W$. Since $q\ge2$, there is a nonzero vector of $W$ perpendicular to $A\mathbf1$; on that vector $A$ itself has eigenvalue $t$. Thus $t$ is a rational algebraic integer and hence integral. The forest is bipartite, so changing signs on one part pairs $t$ with $-t$, and $\operatorname{tr}(A^2)=2m$ gives $t^2\le m\le11$.

The numbers $a_i=\mathbf1_{i=9}+t$ satisfy $\sum r_i a_i=0$, so there is a nonzero rational functional $\phi:L\to\mathbb Q$ with $\phi(\lambda_i)=a_i$. Since $\sum_i A_i=\mathbf1\mathbf1^\top-I$, the centered matrix for these weights on $H$ is $PA|_H-tI$. By polarization in §1, $E_t$ is exactly the inverse image under $T$ of the radical
$$
 N=\{x\in V:\ \phi(x\cdot y)=0\text{ for every }y\in V\}.
$$
Thus $\dim_{\mathbb Q} E_t=q+\dim_{\mathbb Q}N$.

Here $\dim_{\mathbb Q}V=18-q$ and $L_0=\ker\phi$ has dimension seven. For $0\ne x\in V$, the kernel in $V$ of $y\mapsto x\cdot y$ has dimension at most eight: it lies on a real line, and dotting with any nonzero member injects that subspace into $L$ by polarization. If $x\in N$, its image lies in $L_0$. This is impossible for $q=2$ since $16>8+7$.

For $q=3$, any nonzero $x\in N$ has $x\cdot V=L_0$, and $U=V\cap x^\perp$ has dimension eight. Two elements of $N$ independent over $\mathbb R$ would inject $V$ into $L_0^2$, impossible since $15>14$. If instead $y=\beta x\in N$ is rationally independent of $x$, then $\beta\notin\mathbb Q$ and $\beta L_0=L_0$.

Choose $0\ne u\in U$. The injection $u\cdot U\subset L$ is onto, and
$$
 U=K u,\qquad K=L/|u|^2.
$$
Since $U$ lies on this line, dot products of its members show that $K$ is closed under multiplication. It contains $1$, and multiplication by each nonzero member is injective and hence surjective, so $K$ is a field of degree eight over $\mathbb Q$. Ratios of nonzero members of $L_0$ lie in $K$, whence $\beta\in K$. Its degree divides eight by the tower law and divides seven because $L_0$ is a vector space over $\mathbb Q[\beta]=\mathbb Q(\beta)$. This contradicts irrationality. Hence $\dim N\le1$ for $q=3$. We have proved exactly the alternatives
$$
 (q,\dim E_t)\in\{(2,2),(3,3),(3,4)\}. \tag{6}
$$
No simultaneous diagonalization of a weighted matrix family is used.

## 5. Exact forest check

Diameter endpoints are strictly exposed and vertex-disjoint diameters cross, as shown in [2482, §1](https://github.com/blakestone-x/math/blob/ad1a0a4421033530ce3e755367daac66ef63b9cd/Erdos-132-convex-lattice/minimum-edge-five-site-overlap-2482/theorem.md). Each nontrivial tree is a caterpillar. Indeed if the nonleaf subgraph has a vertex $p$ with three nonleaf neighbors $u_1,u_2,u_3$, order these four vertices cyclically as $p,u_1,u_2,u_3$. A further edge $u_2v$ with $v\ne p$ must cross both $pu_1$ and $pu_3$, since $v$ cannot be another of those neighbors in a tree. But a chord starting at $u_2$ cannot separate $p$ from both $u_1,u_3$ in that cyclic order. The connected nonleaf subgraph therefore has maximum degree at most two.

The included integer checker exhausts the following finite reduction. A tree with $m'$ edges is a single edge or star, coded $(m')$, or has $j\ge2$ spine vertices and leaf counts along the spine summing to $m'+1-j$, both ends positive. Subtract one at each end, enumerate the weak compositions and identify reversal. Forests are multisets of these codes with $1\le m\le11$ total edges and at most nineteen used vertices. The unused vertices are **restored as isolates** before compression. For each integer $t$ with $t^2\le m$ solve
$$
     A x-tx=c\mathbf1,\qquad \mathbf1^\top x=0.
$$
The auxiliary coordinate $c$ is unique given $x$. Ordinary integer row elimination uses nonzero pivot multiples and exact back substitution, rescaling partial vectors to avoid fractional entries. Basis vectors are checked against all original equations and distinguished by their free coordinates.

Retain just dimensions $e=\dim E_t$ in (6), with $q$ determined by $e$. Any $e-q+1$ independent members of $E_t$ span a space meeting $W$ nontrivially over $\mathbb Q$. Thus if their combined support has size at most five, §2 applies. Test all subsets of the returned basis of this size. Also, if $t=0$ and at least $e-q+2$ isolates are available, differences within that many isolates supply such a subspace.

The exact counts are as follows:

* $2,377$ forests and $16,087$ forest/eigenvalue tests.
* $562$, $250$ and $247$ tests at dimensions $2,3,4$ respectively (that is, $1,059$ tests in all).
* $1,013$ exclusions by small basis supports and one further exclusion by isolate differences.

The remaining $45$ tests are divided into the next two cases. The code checks the stated support and graph properties, not just these counts.

### 5.1. The 41 remaining tests with $q=3$

Here $e=4$. At least four sites have zero coordinate in **every** member of $E_t$. Also two independent basis members have joint support of size at most six, entirely among diameter endpoints.

If $h=2$, by (4) the three-dimensional space $W$ is realized by quadratics with all possible leading quadratic parts, vanishing at the four common zeros. No three of the zeros can be collinear: choose a leading quadratic part nonzero on the line direction and restrict to that line. But four points with no three collinear impose four independent conditions on the six-dimensional space of quadratics. Indeed a product of two lines can vanish at any three and miss the fourth. This leaves dimension two, a contradiction.

Otherwise $h\ge5$. The two basis members give a nonzero $w\in W$ supported on at most six strictly exposed sites. On these sites polynomials of degree at most three interpolate arbitrary values: for each target, pair the other sites arbitrarily and use the lines through the pairs, adding a line through the leftover singleton if needed, all missing the target. The product isolates that target. This contradicts §3, which makes $w$ annihilate every evaluation of degree less than $h$.

### 5.2. The four remaining tests with $q=2$

The nontrivial components are two copies of the double star with code $(2,2)$ and optionally one isolated edge. The tested eigenvalues are $t=-2,1$. We have $E_t=W$. In each double star label the adjacent centers $a,b$, their two respective leaves $x,x'$ and $y,y'$. In this order
$$
                 (t,-t,1,1,-1,-1)
$$
extended by zero is a sum-zero eigenvector of $A$ and so belongs to $W$.

For $t=-2$, project along $ab$, assigning coordinates zero to $a$ and one to $b$. The leaves of $a$ project to at least $1/2$ since they are at diameter distance from $a$ but no farther from $b$, and the leaves of $b$ to at most $1/2$. The displayed vector gives projected sum at least two, not zero.

For $t=1$, first consider $h=2$. The two independent vectors, one per star, vanish simultaneously at seven sites. Their two representing quadratics from (4) are independent. Neither can vanish identically on a line, since then it would factor into lines, yet each vanishes at the six strictly exposed vertices of the other star and no three of those are collinear. Thus no three common zeros are collinear. Any five such zeros impose five independent conditions on quadratics by products of lines through two pairs missing the fifth. Only a one-dimensional space remains, impossible.

For $t=1$ and $h\ge3$, the vector imposes equal centroids and equal centered second-moment matrices (sums, not averages) on the triangles $(a,x,x')$ and $(b,y,y')$. Let $D$ denote the diameter. Both triangles are isosceles with equal legs $D$ and base length $l<D$ since the leaves are not joined. If the altitude has length $H_0=\sqrt{D^2-l^2/4}$, the two eigenvalues of the centered moment matrix are $l^2/2$ along the base and $2H_0^2/3$ along the altitude. The latter is strictly larger. Thus the two triangles have the same altitude line through the common centroid and the same altitude length. Their distinct apexes lie opposite each other on it at distance $2H_0/3$ each from the centroid. This gives $|a-b|=4H_0/3>D$, impossible.

All tests permitted by (6) have now been excluded, proving (1).

## Reproduction and limits

Run **python3 verify.py** with Python 3.9 or newer, assertions enabled. The checker uses only unbounded integers and the standard library. The expected output is in **replay.txt**. Forests are overcounted geometrically: no realization of a graph is assumed, only that every possible diameter forest is included. Neither the one-relation argument nor the displayed spectral constraints are asserted for squared-distance rank at most seven.
