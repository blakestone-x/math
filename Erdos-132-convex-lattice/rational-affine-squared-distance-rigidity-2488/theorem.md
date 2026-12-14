# Rational affine rigidity of squared distances and two rare lengths

Let $S=\{p_1,\ldots,p_n\}$ be distinct Euclidean sites, with distinct **positive squared** distances $\lambda_1,\ldots,\lambda_d$. Write
$$
 L=\operatorname{span}_{\mathbb Q}\{\lambda_1,\ldots,\lambda_d\},
 \qquad s=\dim_{\mathbb Q} L.
$$
Consider the hypothesis
$$
 0\notin\operatorname{aff}_{\mathbb Q}\{\lambda_1,\ldots,\lambda_d\}. \tag{A}
$$
Equivalently, every rational relation $\sum_i a_i\lambda_i=0$ has $\sum_i a_i=0$, or there exists a $\mathbb Q$-linear functional $F:L\to\mathbb Q$ with $F(\lambda_i)=1$ for every $i$. Indeed any relation of nonzero coefficient sum can be normalized to sum one, and the relation criterion is exactly the well-definedness of $F$. Rational linear independence suffices but is not assumed. The condition is invariant under rescaling.

**Planar theorem.** For $n\ge5$ in the plane, (A) implies that at least two distinct positive lengths each occur on at most $n$ unordered pairs. Moreover, under (A), $n\le 2s+1\le 2d+1$, and equality $n=2d+1$ holds exactly for regular polygons of odd prime order.

Consequently any counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/132) must have a rational relation on its squared distances with **nonzero** coefficient sum. At $n=19$ it must also have at least two linearly independent rational affine dependencies among its sites, as detailed below. This is not the unrestricted conjecture. For example even the two squared lengths $1,2$ of a unit square fail (A).

We prove the rank and equality steps in arbitrary real affine dimension $p\ge2$. The equality proof builds a number field rather than assuming one; there is no algebraicity assumption on the original lengths. For related but different arithmetic settings see Nozaki on [Larman–Rogers–Seidel type restrictions](https://arxiv.org/pdf/0912.2387) and on [squared distances modulo a prime ideal](https://arxiv.org/pdf/2203.04492). Neither is an input. No priority claim is made.

## 1. A rational-kernel bound without (A)

Translate $p_1$ to zero, identify the real affine span with $\mathbb R^p$, and let
$$
 V=\operatorname{span}_{\mathbb Q}\{p_a-p_b:1\le a,b\le n\}.
$$
For arbitrary $x,y\in V$ the ordinary Euclidean product $x\cdot y$ belongs to $L$. This follows by bilinearity and
$$
 2p_a\cdot p_b=|p_a|^2+|p_b|^2-|p_a-p_b|^2.
$$
Choose a real basis $b_1,\ldots,b_p$ among the site differences. Then
$$
 \Psi:V\longrightarrow L^p,\qquad x\longmapsto (b_j\cdot x)_{j=1}^p
$$
is a rational-linear injection. Thus
$$
 \dim_{\mathbb Q} V\le ps,\qquad
 \dim_{\mathbb Q}\{u\in\mathbb Q^n:\ \textstyle\sum u_a=0,\ \sum u_a p_a=0\}
 \ \ge\ n-1-ps. \tag{1}
$$
The second assertion follows by taking the kernel of the surjection $T:u\mapsto\sum_a u_a p_a$ from $H=\{\mathbf 1^\top u=0\}\subset\mathbb Q^n$ to $V$. Neither bound requires (A).

## 2. The simplex pairing

For each $i$ let $A_i$ be the symmetric zero-diagonal adjacency matrix of pairs at squared length $\lambda_i$, and $\mu_i$ the number of such unordered pairs. On $H$ one has
$$
 (Tu)\cdot(Tv)=-\tfrac12\,u^\top\Big(\sum_i\lambda_i A_i\Big)v, \tag{2}
$$
by expansion of the squared distances. Under (A), use $\sum_i A_i=\mathbf1\mathbf1^\top-I$ to get
$$
 F\big((Tu)\cdot(Tv)\big)=\tfrac12 u^\top v. \tag{3}
$$
In particular $T$ is injective, so $n-1=\dim_{\mathbb Q}V\le ps\le pd$. In the planar application a collinear set trivially satisfies the bound $n-1\le s$ under (A) by taking $p=1$ in §§1–2; equality $n=2d+1$ then cannot occur.

## 3. Equality forces equal multiplicities

Suppose $p\ge2$, (A) holds and $n-1=pd$. Necessarily $s=d$, so the labels are a rational basis of $L$, and $\Psi$ is onto $L^p$. Write $G=(b_j\cdot b_k)_{j,k}$ and $c=(G^{-1})_{11}>0$. For $z=\Psi x$ and $w=\Psi y$,
$$
 x\cdot y=z^\top G^{-1}w.
$$
Taking just the first coordinate nonzero shows $cLL\subset L$, meaning $cuv\in L$ for every $u,v\in L$. Thus $K=cL$ is a nonzero finite-dimensional rational subspace of $\mathbb R$ closed under multiplication. For any $0\ne k\in K$, multiplication by $k$ on $K$ is injective and hence surjective. In particular $ku=k$ for some $u\in K$, so $1\in K$, and $kv=1$ for some $v\in K$. Therefore $K$ is a field of degree $d$.

For $t\in K$, define $B_t:V\to V$ by $\Psi B_t x=t\Psi x$. This makes sense since $tL\subset L$. The Gram formula gives
$$
 (B_t x)\cdot y=t(x\cdot y).
$$
The map $t\mapsto [z\mapsto F(tz)]$ from $K$ to the rational dual of $L$ is injective, as $tL=L$ for $t\ne0$ and $F\ne0$. Dimensions agree. For each label choose $t_i\in K$ representing its dual coefficient functional:
$$
 F(t_i\lambda_j)=\mathbf 1_{i=j}.
$$
Put $P=I-\mathbf1\mathbf1^\top/n$. For $u,v\in H$ equations (2)–(3) give
$$
 \tfrac12 (T^{-1}B_{t_i}Tu)^\top v
 =F\big(t_i((Tu)\cdot(Tv))\big)
 =-\tfrac12 u^\top A_i v.
$$
Consequently
$$
 -P A_i P\big|_H=T^{-1}B_{t_i}T. \tag{4}
$$
After the identification $x\mapsto c\Psi x$ of $V$ with $K^p$, $B_{t_i}$ acts by $p$ copies of multiplication by $t_i$ on $K$.

Here is why the compression in (4) still yields integrality. Let $M_i$ be a rational matrix of multiplication by $t_i$ on $K$. The real symmetric restriction $-P A_iP$ on $\mathbf1^\perp$ has characteristic polynomial equal to that of $M_i$ raised to the $p$th power. Every eigenvalue therefore has a real eigenspace of dimension at least $p\ge2$. In that space choose a nonzero $x$ also perpendicular to $A_i\mathbf1$. Then $P x=x$ and $P A_i x=A_i x$, so the same eigenvalue is an eigenvalue of the **integral** matrix $-A_i$. Thus every eigenvalue of $M_i$ is an algebraic integer. Its rational trace is an algebraic integer and hence an integer.

Since $P$ kills $\mathbf1$,
$$
 p\,\operatorname{tr} M_i=\operatorname{tr}(-P A_iP)=\frac{2\mu_i}{n}>0.
$$
These positive integer traces sum to $(n-1)/p=d$ over $d$ labels. Each equals one. We have proved, in every $p\ge2$ under the equality hypotheses,
$$
                         \mu_i=\frac{np}{2}\qquad(1\le i\le d). \tag{5}
$$

## 4. Planar equality and its converse

For $n=2d+1$ under (A), (5) gives $n$ diameter pairs. The diameter graph has at most one cycle and every diameter endpoint is strictly exposed; see [2482, §1](https://github.com/blakestone-x/math/blob/208ed7ccb112da72526f9d5b637e533e16e01d29/Erdos-132-convex-lattice/minimum-edge-five-site-overlap-2482/theorem.md). These graph arguments there have no size restriction. In particular no vertex can be isolated when the graph has $n$ edges, so the points are in strictly convex position. By Altman's odd-order equality theorem the set is a regular $n$-gon; see [Fishburn, Theorem 1](https://doi.org/10.1016/0925-7721(94)00020-V) and [Clemen–Dumitrescu–Liu, §2.1](https://arxiv.org/pdf/2505.04283v5#page=4).

For a regular $n$-gon of circumradius $R$, the squared distances from one vertex to the others sum to $2nR^2$, by the vanishing sum of the vertex vectors relative to the center. If $1<q<n$ divides $n$, a regular $q$-gon subconfiguration with the same center through this vertex gives the analogous sum $2qR^2$. Subtract $n$ times the latter list from $q$ times the former. This is a rational zero relation among the squared lengths with coefficient sum $q(n-1)-n(q-1)=n-q\ne0$. Thus $n$ must be prime.

Conversely let $n$ be an odd prime and $\zeta$ a primitive $n$th root of unity. The $(n-1)/2$ squared chord lengths divided by $R^2$ are $2-\zeta^j-\zeta^{n-j}$ for $1\le j\le(n-1)/2$. A rational linear relation would give a polynomial of degree at most $n-1$ vanishing at $\zeta$ and at $1$. The minimal polynomial $1+t+\cdots+t^{n-1}$ (Eisenstein after $t\mapsto t+1$) does not vanish at $1$, so the polynomial is zero. Its nonconstant coefficients show that all relation coefficients vanish. This gives (A) and proves the equality classification.

## 5. Two rare lengths under (A)

Suppose to the contrary that only the diameter is rare. This is the only type of failure since every planar diameter occurs at most $n$ times by the graph bound in §4. Every other length has at least $n+1$ unordered pairs, whence
$$
 \binom n2\ge 1+(d-1)(n+1),\qquad d\le n/2.
$$
Together with $n-1\le 2s\le2d$, an odd $n$ gives $n=2d+1$. But (5) makes all $d\ge2$ lengths rare.

For even $n=2d\ge6$, the exact identity
$$
 \binom n2-(d-1)(n+1)=1
$$
forces a **single** diameter edge, say $ab$. Deleting $a$ or $b$ leaves $n-1$ sites with at most $d-1$ lengths. Each deletion inherits (A) by restriction of $F$. The rank bound forces exactly $d-1$ lengths, attaining odd equality, so both deletions give regular $(n-1)$-gons. They share $n-2\ge4$ vertices. Three of them determine the same circumcircle, and on that circle one shared vertex determines the whole regular $(n-1)$-gon. The deletions would be equal as sets, impossible since $a\ne b$.

Finally, a nineteen-point counterexample would have $d\le9$ by the same pair budget. Failure of (A) implies $s\le d-1\le8$, so (1) gives at least $18-16=2$ independent rational affine dependencies. This does not assert a particular small support or a bound on the coefficients.

The auxiliary exact checks exercise (4) on a regular pentagon in $\mathbb Q(\sqrt5)$, and check finite instances of the parity and arithmetic steps. They are not the proof.
