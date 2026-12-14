# Rational defect, convex layers and a small-defect classification

Let $S=\{p_1,\dots,p_n\}$ be distinct Euclidean sites, $n\ge2$. Its distinct positive **squared** distances are $\lambda_1,\dots,\lambda_d$. Put
$$
 L=\operatorname{span}_{\mathbb Q}\{\lambda_i\},\qquad
 s=\dim_{\mathbb Q}L,\qquad r=d-s.
$$
Thus $r$ counts independent rational relations among the squared distances, with **no** condition on coefficient sums. Translate $p_1$ to the origin. Write
$$
 V=\operatorname{span}_{\mathbb Q}\{p_j\},\quad v=\dim_{\mathbb Q}V,\quad
 W=\{u\in\mathbb Q^n:\ \sum_j u_j=0,\ \sum_j u_jp_j=0\},\quad q=\dim_{\mathbb Q}W.
$$
In particular $v=n-1-q$. Throughout, *sites* and *pairs* refer to the original set, not a projected or conjugate configuration. A distance is rare if it occurs on at most $n$ unordered pairs.

**Planar theorem.**

1. At every order, $q=0$ if $r=0$, and
   $$q\le r(r+1)+1 \qquad (r\ge1). \tag{1}$$
2. Suppose $n\ge2d$ and $s>2(r^2-r+2)$. For **any** choice of $r+1$ distances, at least $n-2r^2-4$ sites are incident to at least one pair with a chosen distance. In particular the first $r+1$ convex layers contain at least this many sites. Each layer removes just the vertices of the current convex hull; include endpoints in a collinear remainder and remove a last singleton if necessary.
3. Fix $0<\epsilon<19/224$. For all sufficiently large $n$ depending on $\epsilon$, the planar sets with
   $$
      n\ge2d,\qquad r\le n^{19/224-\epsilon}                     \tag{2}
   $$
   are exactly:
   * the vertices of a regular polygon of odd prime order;
   * those vertices with one vertex deleted;
   * all those vertices together with their center.

   All their distances are rare, and $d=\lfloor n/2\rfloor$. There is no assertion at the endpoint exponent or of an explicit onset.

For the connection to [Erdős–Pach #132](https://www.erdosproblems.com/132), a planar counterexample has $n\ge2d$: the diameter is rare by the planar diameter bound, and $\binom n2\ge 1+(d-1)(n+1)$. See [2488, §5](https://github.com/blakestone-x/math/blob/d64dc550accc56a786ecc1e6a2bc13325a275728/Erdos-132-convex-lattice/rational-affine-squared-distance-rigidity-2488/theorem.md). The new finite information here is structural, not a proof of the unrestricted conjecture. In particular (1) gives $4\le q\le7$ at $(n,d,s)=(19,9,7)$ using also $v\le2s$ below; the sharper dimension test in §2 will reconstruct a field in this case even though the uniform sufficient condition in part 2 does not apply.

**Context.** We use the rational-kernel viewpoint of [2488, §§1–3](https://github.com/blakestone-x/math/blob/d64dc550accc56a786ecc1e6a2bc13325a275728/Erdos-132-convex-lattice/rational-affine-squared-distance-rigidity-2488/theorem.md), but neither rational affine separation of the squared lengths nor equality in its rank estimate. Part 1 extends the idea of a first surviving radial moment to multiple relations via a weighted pairing. The field step is an elementary variant of the linear Kemperman method; compare [Eliahou–Lecouvey, §5](https://arxiv.org/pdf/0802.3523#page=7). For a different arithmetic hypothesis on squared distances compare [Nozaki's prime-ideal bounds](https://arxiv.org/abs/2203.04492). The classification uses the [2491 inverse theorem](https://github.com/blakestone-x/math/blob/d64dc550accc56a786ecc1e6a2bc13325a275728/Erdos-132-convex-lattice/angular-alignment-convex-inverse-threshold-2491/theorem.md); only part 3 needs that asymptotic input. References checked December 14, 2026. No historical priority claim.

## 1. A radial pivot bound in the plane

Let $A_i$ be the zero-diagonal adjacency matrix of pairs at squared distance $\lambda_i$. Write $H$ for the rational zero-sum subspace of $\mathbb Q^n$, and $P$ for orthogonal projection off the constants. A subscript $\mathbb R$ denotes real span. For $j\ge1$ put
$$
 D_j=\sum_i\lambda_i^jA_i,\qquad B_j=P D_j|_{W_{\mathbb R}}:W_{\mathbb R}\to H_{\mathbb R}.
$$
The real span of the $B_j$ has dimension at most $r$. Indeed, for $u\in W$ and $w\in H$, expansion gives $w^\top D_1u=-2(\sum w_ap_a)\cdot(\sum u_bp_b)=0$. Hence $(w^\top A_i u)_i$ is a rational relation. Using rational bases on **both** sides, the matrix whose columns list these pairings for each $i$ has row rank at most $r$ over $\mathbb Q$, hence also over $\mathbb R$. Its column rank bounds the span of all the $B_j$. In particular $B_1=0$. Call $j$ a pivot if $B_j$ is not in the span of its predecessors.

Identify the plane with $\mathbb C$, use coordinates $z_1,\ldots,z_n$ and let
$$
 M_{a,b}(u)=\sum_i u_i z_i^a\overline{z_i}^{\,b},\qquad
 W_l=\{u\in W_{\mathbb R}: M_{a,b}(u)=0\ \text{for }a+b<l\}.
$$
Here $a,b\ge0$ are integers, $W_2=W_{\mathbb R}$, and $W_n=0$ by the Vandermonde matrix on the distinct $z_i$. For $l\ge2$ and $l/2<k\le l$, take $u\in W_l$ and
$$
 w_i=u_i |z_i|^{2(l-k)}.
$$
Then $w\in H_{\mathbb R}$ since $2(l-k)<l$. For $1\le j<k$ we have $w^\top D_j u=0$: in the expansion of
$|z_i|^{2(l-k)}(z_i-z_t)^j(\overline{z_i}-\overline{z_t})^j$
the total degree is less than $2l$, so one site's degree is less than $l$. At $j=k$ only bidegrees $(l,l)$ in the two sites survive, giving
$$
 (-1)^l w^\top D_k u =
 \sum_{\substack{a+b=l\\0\le a,b\le k}}
      \binom{k}{a}\binom{k}{b}|M_{a,b}(u)|^2 .                  \tag{3}
$$
Indeed the factor at $t$ has exponents $(a,b)$ and that at $i$ has exponents $(l-a,l-b)=(b,a)$; $u$ is real. If even one indicated moment is nonzero then $k$ is a pivot.

Thus a nonzero jump $q_l=\dim_{\mathbb R} W_l-\dim_{\mathbb R} W_{l+1}$ forces $l$ to be a pivot. Say it is the $j$th pivot in increasing order. The jump equals the real rank of the degree-$l$ moment list, with conjugate entries paired, so is at most $l+1$.
* If $l<2j$ this is at most $2j$.
* If $l>2j$, every entry with $\min(a,b)\ge j$ vanishes on $W_l$, since otherwise **all** $k=l-j,\dots,l$ would be pivots by (3), giving at least $j+1$ through $l$. Only $j$ conjugate pairs remain, giving at most $2j$ dimensions.
* If $l=2j$, a jump above $2j$ requires $M_{j,j}\ne0$ somewhere on $W_l$. Then $j+1,\dots,2j$ are all pivots, and these exhaust the first $j$ pivots. In particular the first pivot is $j+1$. Such a bonus of one can occur for at most one $j$.

Summing gives (1), and no jumps at all if $r=0$. The jump spaces need not be defined over $\mathbb Q$; rationality was used to bound the dimension of the matrix span before taking these spaces.

## 2. Field reconstruction and compression, in any real dimension $p\ge2$

Now suppose the real affine dimension of $S$ is $p$. The spaces $L,V,H$ still refer to rational spans or rational vectors. For every $x,y\in V$ one has $x\cdot y\in L$, by polarization on the original site differences and rational bilinearity. Pairing against a real basis in $V$ thus embeds $V$ rational-linearly into $L^p$, so $v\le ps$. This argument also holds when $p=1$.

**Lemma.** If
$$
                          v>(p-\tfrac12)s,                     \tag{4}
$$
then, after a similarity, $L$ is a real number field $K$ of degree $s$. In suitable perpendicular coordinates $V$ is contained in
$$
          b_1 K\times\cdots\times b_p K,\qquad
          b_i\ne0,\quad b_i^2\in K,\quad b_1=1.
$$
Even in the original scaling, for every nonzero rational-linear functional $F:L\to\mathbb Q$,
$$
 \operatorname{rank}_{\mathbb Q}
 \left(P\sum_i F(\lambda_i)A_i\big|_H\right)\ \ge\ 2v-ps .        \tag{5}
$$

**Proof.** Choose $p$ mutually perpendicular nonzero axis vectors from $V$. Once $j<p$ are chosen the common perpendicular subspace in $V$ has rational dimension at least $v-js>0$ by the dot-product pairing. Use orthonormal coordinates along these axes. Write $X_i$ for the set of $i$th coordinates of all of $V$, and $U_i\subset X_i$ for the coordinates realized on that axis alone. Each $x_i=\dim_{\mathbb Q}X_i$ is at most $s$ by pairing with its axis vector. Also
$$
 u_i=\dim_{\mathbb Q}U_i\ \ge\ v-\sum_{j\ne i}x_j>s/2.
$$
Order axes with $x=x_1$ largest, so $x\ge v/p>3s/4$. Scale the sites to have $1\in U=U_1$, writing $X=X_1$ and keeping the same notation for the scaled spaces; $L$ scales by the square of that factor. Then $UX\subset L$ (products pointwise) and
$$
 \dim U+\dim X\ge v-(p-2)x>3s/2 .
$$

Choose rational subspaces $0\ne A\subset U$ and $B\supset X$ of $\mathbb R$ with $AB\subset L$, preserving $\dim A+\dim B=\dim U+\dim X$, and maximizing $\dim B$. There is an initial choice $(U,X)$, and $\dim B\le s$ by multiplication by any fixed nonzero element of $A$. For nonzero $a\in A$, $b\in B$ let $z=b/a$. The replacement
$$
                   A'=A\cap z^{-1}B,\qquad B'=B+zA
$$
has the same dimension sum by the dimension formula for $B+zA$. Also $a\in A'$ and $A'B'\subset L$: for the added part use $(zA')A\subset BA$. Maximality forces $zA\subset B$. Holding $a$ fixed and varying $b$, we get
$$
         A/a\ \subset K=\{t\in\mathbb R:\ tB\subset B\}.
$$
This stabilizer is a field, because it contains $\mathbb Q$, is closed under addition, subtraction and multiplication, and multiplication by a nonzero member acts bijectively on the finite-dimensional $B$. Since $1\in B$ we have $K\subset B$ and $[K:\mathbb Q]\ge\dim A>s/2$. As a $K$-vector space, $B$ therefore has dimension one; $B=K$ and $A\subset U\subset X\subset K$. From $aB\subset L$ we obtain $K\subset L$, not yet equality.

Set $k=[K:\mathbb Q]\ge x>3s/4$. For any remaining axis $i$ write $Y=X_i$ and $Y'=U_i$. We have $Y'Y\subset L$. For any nonzero $b,b'\in Y$, choose nonzero $z\in Y'$ with $zb,zb'\in K$. Indeed these two conditions together have codimension at most $2(s-k)<s/2<\dim Y'$ in $Y'$. Hence $b'/b\in K$, so $Y\subset bK$ for any fixed such $b$. Also $b^2\in K$ since $bz\in K$ and $0\ne z\in bK$. This proves the coordinate inclusion. All squared distances now belong to $K$, giving $L=K$. Here a real number field means a finite extension of $\mathbb Q$ embedded in $\mathbb R$, not a claim of total reality.

Transport $F$ by the scaling, so its values at corresponding squared distances are unchanged. On the rational $ps$-dimensional space $K^p$, the form
$$
                      (x,y)\longmapsto F\left(\sum_i b_i^2 x_i y_i\right)
$$
is nondegenerate: if $x\ne0$, varying just one coordinate of $y$ makes the argument range over $K$. Its restriction to the $v$-dimensional copy of $V$ has radical of dimension at most $ps-v$ by the ambient orthogonal complement. Pull back along the surjection $u\mapsto \sum u_j p_j$ from $H$ to $V$. This preserves the rank of the restriction. By expansion, the resulting form on $H$ evaluates on $u,w$ as
$$
 -\tfrac12\,w^\top \left(\sum_i F(\lambda_i) A_i\right)u .
$$
The standard dot product on $H$ is nondegenerate, so this proves (5).

**Sharpness at the field gate.** The strict inequality in (4) cannot be replaced in general by equality. Let $t\in(0,1)$ solve $t^3-4t+1=0$; it exists by signs and has degree three by the rational root test. Use the four planar sites
$$
             0,\quad (1,0),\quad (0,\sqrt t),\quad (t,1/\sqrt t).
$$
The three nonzero vectors are rationally independent by the first coordinate and irrationality of $t$. Their Gram entries lie in $\mathbb Q+\mathbb Qt$ because $t^2+1/t=4$. Thus $L=\mathbb Q+\mathbb Qt$ and $v=3=3s/2$. A scalar multiple of a field containing $1$ as an element of that multiple is the field itself; here no quadratic field contains $t$. This is sharpness for the field implication, not for the planar classification.

## 3. Incident sites, layers and the finite bounds

Choose any $r+1$ labels. The other $s-1$ labels cannot span $L$, so a nonzero $F$ vanishes there. The adjacency combination in (5), before projection, has zero rows off the sites incident to the chosen labels. Thus under (4) any such choice covers at least $2v-ps$ sites.

Choose the $r+1$ **longest** labels. A covered site $a$ is in the first $r+1$ convex layers. Indeed, suppose it survives all these layers, and fix an opposite endpoint $b$ of its chosen pair. At each of the first $r+1$ stages take a farthest site from $b$ in the then remaining set. Every maximizer is a hull vertex by strict convexity of squared distance to $b$. The maxima strictly decrease after each removal since all maximizers were removed, and at each stage the maximum strictly exceeds $|a-b|$. This supplies $r+1$ distinct larger labels, impossible. The fixed pin $b$ need not remain in the successive sets.

For $n\ge2d$ the sites are noncollinear unless $n=2$, since a collinear set has at least $n-1$ labels. In the plane (1), with the harmless upper bound $q\le1$ for $r=0$, gives
$$
 v\ge n-r^2-r-2,\qquad
 2s-v\le r^2-r+2-(n-2d).                                       \tag{6}
$$
Thus $s>2(r^2-r+2)$ implies (4) for $p=2$, and $2v-2s\ge n-2r^2-4+(n-2d)$. This proves part 2. As a separate finite example, at $(19,9,7)$ one has $v\ge11>3s/2$ directly. Thus after scaling, $L$ is a field of degree seven, and **any three** labels cover at least eight sites. This does not classify that case.

## 4. The three families under (2)

For fixed $\epsilon$ as in part 3, (6) and $v\le2s$ give $s\ge(n-r^2-r-2)/2$, so part 2 applies eventually. Some layer then has
$$
 \frac{n-2r^2-4}{r+1}\ \ge\ n^{205/224+\epsilon/2}
$$
sites or more, since $r+1\le 2n^{19/224-\epsilon}$ and the numerator is $n-o(n)$. It is a strictly convex subset. Apply [2491](https://github.com/blakestone-x/math/blob/d64dc550accc56a786ecc1e6a2bc13325a275728/Erdos-132-convex-lattice/angular-alignment-convex-inverse-threshold-2491/theorem.md) with $C=1$ and exponent addition $\epsilon/2$. Apart from a possible common center, **all** sites lie on concentric circles. If there were at least two occupied positive radii, the number of rare distances alone would be at least $3(n-1)/4-O(n^{2/3})>n/2$ eventually. This contradicts $d\le n/2$.

Let $A\subset\mathbb R/\mathbb Z$ be the angles in turns of the $m\in\{n-1,n\}$ sites on the one circle. Each positive chord length specifies at most two directed differences, including the possible half-turn case. Thus for $T=A-A$,
$$
                       m\le k=|T|\le 2d+1\le m+2<3m/2 .
$$
For $z=a-b\in T$, the sets $A-a,A-b$ lie in $T$, so they have more than $m/2$ common elements. Equivalently more than half of $x\in A$ satisfy $x-z\in A$. Given $z,w\in T$, some $x$ works for both, so $z-w\in T$. Thus $T$ is a subgroup; by its order it is the $k$th roots in angular notation. Consequently $A$ lies in a translate of that subgroup, and **all** $\lfloor k/2\rfloor$ positive polygon chords occur.

Writing $R$ for the radius and $\zeta$ for a primitive $k$th root of unity, all squared distances divided by $R^2$ are in $\mathbb Q(\zeta+\zeta^{-1})$: the chords give $2-\zeta^j-\zeta^{-j}$, and an optional center gives $1$. By cyclotomic irreducibility the field has degree $\varphi(k)/2$ for $k>2$ (complex conjugation and the quadratic equation for $\zeta$). If $k$ is composite, its least prime divisor $p\le\sqrt k$ gives $\varphi(k)\le k-k/p\le k-\sqrt k$. Then
$$
               r\ge\lfloor k/2\rfloor-\varphi(k)/2
                    \ge(\sqrt k-1)/2 ,
$$
contrary to (2) eventually since $k\ge n-1$. Thus $k$ is an odd prime greater than three.

Without the center, $d=(k-1)/2$ and $k-1\le n=m\le k$. With the center, its radius is a new length since a chord of that length requires a difference of $\pm1/6$, absent for such a prime. Hence $d=(k+1)/2$ and $k+1\le n=m+1\le k+1$. This proves necessity.

Conversely, all the stated prime polygon chords occur also after deleting just one vertex: each chord length occurs $k$ times before deletion and $k-2$ times afterwards, by the two neighbors at each vertex. Adding the center to a full polygon contributes exactly $k$ pairs at the additional radius. All lengths are therefore rare and the displayed $d$ values give $d=\lfloor n/2\rfloor$ in every case. For prime $k$ the positive squared chord lengths are rationally independent: a relation gives a polynomial $\sum_j c_j(2-X^j-X^{k-j})$ of degree at most $k-1$ vanishing at $\zeta$ and $1$. Only the zero polynomial can do this by the prime cyclotomic polynomial, hence all $c_j=0$. It follows that $r=0$ without the center and $r=1$ with it, the latter by the same cyclotomic degree bound. Thus (2) holds for all three families.

## Checks

Run `python3 -IB verify.py` and compare with [replay.txt](replay.txt). The checks exercise the weighted moments, the pivot count including the one possible bonus, the field boundary example, rank compression and the small angular subgroup and prime-family counts. These are exact diagnostics, not a computational premise.
