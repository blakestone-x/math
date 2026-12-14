# Planar few-distance sets of rational defect at most two

**2691 · an exact classification for $d\ge9,\ n\ge2d+1$.**

For a set of $n$ distinct points in the Euclidean plane with $d$ distinct positive distances, let $\lambda_1,\ldots,\lambda_d$ be their **squares**. Write
$$
 L=\operatorname{span}_{\mathbb Q}\{\lambda_1,\ldots,\lambda_d\},
 \qquad s=\dim_{\mathbb Q}L,\qquad r=d-s .
$$
Thus the defect $r$ counts independent rational linear relations on the squared distances, with no restriction on the sum of coefficients.

**Theorem.** Suppose $d\ge9$ and $n\ge2d+1$. Then $r\le2$ if and only if the points are the vertices of a regular $(2d+1)$-gon and $2d+1$ is either prime or 25. The defect is zero in the prime case and two at order 25. In particular defect one is impossible.

There is no integrality, convexity, multiplicity or prior algebraicity assumption. The order 25 alternative cannot be dropped.

**Corollary for [Erdős–Pach #132][EP].** Under these bounds on $n,d$, any set with fewer than two distances occurring on at most $n$ unordered pairs has $s\le d-3$. Indeed each of the regular odd polygons has exactly $n$ pairs of every chord length. At $n=21$, this gives $s\le6$ for $d=9$ and $s\le7$ for $d=10$. This is a necessary condition, not the unrestricted 21-site theorem.

### Inputs and comparison

The [affine-relation criterion 2488][aff] includes the independence case. We use the finite radial moment bound and field reconstruction in [2496, part 1 and §2][field], **not** its sufficiently-large-order classification. The fourth-power method below is developed from the seven-block arguments in [2499][full] and [2502][def], which include the $19,9,7$ obstruction in the notation $(n,d,s)$. In particular the mixed-moment argument and radial-cubic test have direct antecedents there. We retain a rank-four alternative, use a transitive dimension count in place of prime-degree coordinate arguments, and allow the normalizing parameter to have several conjugates. Its degree-four case with only two embeddings per fiber needs a separate argument.

For a different arithmetic hypothesis, compare [Nozaki’s bounds](https://arxiv.org/abs/2203.04492) using reduction of squared distances modulo a prime ideal. No such reduction is used here. Literature check: December 14, 2026. No historical priority claim.

[EP]: https://www.erdosproblems.com/132
[aff]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/rational-affine-squared-distance-rigidity-2488/theorem.md
[field]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/rational-defect-convex-layers-2496/theorem.md
[full]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/seven-field-block-obstruction-2499/theorem.md
[def]: https://github.com/blakestone-x/math/blob/68d307d31c0f8a2e2431eaa07c0f9f6067158c95/Erdos-132-convex-lattice/nineteen-site-seven-block-defect-exclusion-2502/theorem.md

## 1. Rank and conjugate planes

Assume $r\le2$, so $s\ge7$. The sites $p_a$ are not collinear since collinearity gives at least $n-1$ lengths. Set
$$
 H=\mathbf1^\perp\subset\mathbb Q^n,\quad T:H\longrightarrow\mathbb R^2,\quad
 Tw=\sum_a w_a p_a,\quad V=T(H),\quad W=\ker T ,
$$
and let $v=\dim_{\mathbb Q}V,\ q=\dim_{\mathbb Q}W$. Dot products on $V$ lie in $L$ by polarization; pairing with two independent site differences gives $v\le2s$. Write $e=2s-v$. Thus
$$
              q=n-1-2s+e\ \ge\ 2r+e .
$$
The radial moment bound of [2496][field] gives $q=0$ if $r=0$, $q\le3$ if $r=1$, and $q\le7$ if $r=2$. Hence $e\le3$, and $v\ge2s-3>3s/2$. By the field lemma of that paper we may scale the plane so that $L=K$ is a subfield of $\mathbb R$ of degree $s$. This scaling does not change any of the dimensions. We require no total reality.

Let $F\subset\mathbb C$ be a normal closure of $K$, and let $i=1,\ldots,s$ index its embeddings $\sigma_i:K\hookrightarrow F$, with $\sigma_1$ the given embedding. For any row $b$ of $d$ label weights write
$$
 C(b)(u,w)=-\tfrac12 u^\top\Big(\sum_{l=1}^d b_l A_l\Big)w ,
$$
on $H$ extended to the coefficient field; $A_l$ is the adjacency matrix of pairs at squared distance $\lambda_l$. These are **bilinear** forms, not Hermitian. In particular $C(\mathbf1)=J$ is half the dot product on $H$. With coordinatewise powers put
$$
 f_i=\sigma_i(\lambda),\quad h_i=\sigma_i(\lambda^{\circ2}),
 \qquad G_i=C(f_i),\quad H_i=C(h_i).
$$
The $f_i$ span an $s$-dimensional space $\mathcal F$ defined over $\mathbb Q$: write the labels in a rational power basis of $K$ and use the invertible evaluation matrix on its embeddings. In particular $\mathcal F$ has codimension $r$.

Choose a real basis of two site differences, and map each vector of $V$ to the pair of its dot products with them. This injects $V$ into $K^2$ with its dot product represented by the inverse Gram matrix of the basis. Under the $s$ embeddings, $K^2\otimes_{\mathbb Q}F$ identifies with the direct sum of planes $U_i=F^2$, again by the evaluation matrix. Thus $H_F/W_F$ identifies with a subspace $Z$ of this direct sum, of codimension $e$. We lift it to $H_F$ by the $J$-orthogonal complement of $W_F$, valid because $J|_W$ is positive definite over $\mathbb R$. In this splitting
$$
           H_F=W_F\oplus Z,\qquad Z\subseteq\bigoplus_i U_i,
$$
$G_i$ is the pullback by projection to $U_i$ of the nonsingular embedded inverse Gram form. This follows from $G_1(u,w)=Tu\cdot Tw$ on rational inputs. Each plane projection is onto since the two chosen differences have invertible Gram matrix. Write
$$
           \Delta_i=\ker G_i=W_F\oplus\{z\in Z:z_i=0\}.
$$
Galois automorphisms act semilinearly, permuting the planes transitively and preserving $Z$, since the embedding tuples of rational inputs are fixed and span it.

We will obtain
$$
            \operatorname{rank}(H_1-aG_1)\le4
                    \quad\text{for some }a\in\mathbb R .            \tag{1}
$$
The restriction of $H_i$ to $\Delta_i$ has rank at most three. Indeed in real physical coordinates, for $w\in\ker G_1$ over $\mathbb R$, expansion gives
$$
        -2H_1(w,w)=2(\operatorname{tr} M_w)^2+
                     4\operatorname{tr}(M_w^2),\qquad
        M_w=\sum_a w_a p_a p_a^\top .                               \tag{2}
$$
Thus its rank is at most the dimension of the real symmetric two-by-two matrices; on any real subspace of this kernel the radical is precisely $M_w=0$. The rank bound transfers by conjugating vanishing minors in a basis of the kernel over $F$.

## 2. The zero class of fourth powers

Suppose $h_1\in\mathcal F$. This includes $r=0$. Write $H_1$ as a linear combination of the $G_j$, with $k$ nonzero coefficients away from the first plane. We show $k\le2$.

For a set of indices $I$, let $\delta(I)$ be the dimension of the subspace of the annihilator $E=Z^\perp$ (in the dual direct sum) supported on $I$. Equivalently this is the codimension of the projection of $Z$ to those planes. We have
$$
                     \delta(I)\le\lfloor e|I|/s\rfloor .
$$
In fact choose $e$ scalar coordinate functions independent on $E$. Projection of $E$ onto the complement of $I$ has rank at least the number of chosen coordinates there. Average that count over all Galois translates of the complement, whose projection ranks are the same by semilinear invariance. Transitivity gives average $e(s-|I|)/s$. The kernel has dimension $\delta(I)$, proving the bound.

For the $k$ planes used away from plane one, the projection with $z_1=0$ has codimension at most $\delta(I)$ where $I$ consists of those $k$ indices and 1: intersect the projected space on $I$ with the zero-first-plane subspace. A nonsingular form restricted in codimension $b$ loses at most $2b$ in rank, by deleting rows and columns. Therefore
$$
 \operatorname{rank}(H_1|_{\Delta_1})
       \ \ge\ 2k-2\lfloor 3(k+1)/s\rfloor .
$$
For $s\ge7,\ k\ge3$ this is at least four since $3(k+1)<7(k-1)$. This contradicts (2). Subtracting the coefficient at $G_1$ now gives (1); that coefficient is real by complex conjugation and uniqueness in the label basis.

## 3. The nonzero class and its radical

Suppose $h_1\notin\mathcal F$, so $r=1$ or 2 and $q\ge2r$. The row $\mathbf1$ is outside $\mathcal F$, since $J|_W$ is nonsingular while every $G_i$ kills $W$.

If $r=1$, write $h_1=\beta\mathbf1+\sum_j b_j f_j$ with $0\ne\beta\in K$, as the quotient coordinate is rational-linear in $h_1$. Put $B_i=J,\ \tau=0$. If $r=2$, choose a rational row $v_0$ completing $\mathbf1,\mathcal F$ to a basis and write
$$
              h_1=\alpha\mathbf1+\beta v_0+\sum_j b_j f_j .
$$
The quotient coordinates belong to $K$, as the quotient by $\mathcal F$ and its chosen basis are rational. Here $\beta\ne0$: otherwise $H_1|_W=\alpha J|_W$ would have rank $q\ge4$, impossible. Put $\tau=\alpha/\beta$, $\tau_i=\sigma_i(\tau)$, $B_i=C(v_0)+\tau_i J$.

In both cases conjugating the expansion gives
$$
  M_i'=H_i/\sigma_i(\beta)=B_i+\sum_j c_{ij}G_j .                  \tag{3}
$$
The coefficients transform by the simultaneous Galois permutations of the two indices. Put $b=\operatorname{rank}(B_1|_W)\le3$ and let $W_0$ be the radical of this restriction over $\mathbb Q(\tau)$. Write $h=[\mathbb Q(\tau):\mathbb Q]$. If $r=1$ then $b=q,\ h=1$. For $r=2$ the polynomial
$$
         \det\big((C(v_0)+XJ)|_W\big)
$$
in a rational basis of $W$ has degree $q$ and a root of multiplicity at least $q-b$ at $\tau$, by expanding in a basis beginning with the radical. Its conjugates give
$$
        h(q-b)\le q,\qquad h\le4,\qquad h\mid s .                  \tag{4}
$$
For $q=4,5,6,7$ the respective bounds on $h$ are $4,2,2,1$. In particular $h<v-s=s-e$: if $q=4$ then $e=0$; otherwise $e\le3,\ s\ge7$.

**Radical extension.** Every $w\in W_0$ satisfies $B_1(w,-)=0$ on all of $H$ after scalar extension. Indeed $w$ is real in the physical embedding and $M_w=0$ by (2). In the expansion of $\sum_a w_a|p-p_a|^4$ the constant and linear terms in $p$ are the only ones that can remain. Thus the centered covector of $H_1(w,-)$ is in the real span of the two centered coordinate vectors. By (3), after division by $\beta$, this covector represents $B_1(w,-)$ and has entries in $\mathbb Q(\tau)$ (use the ordinary dot product on $H$). If nonzero it gives a nonzero real projection of $V$ with image of rational dimension at most $h$, since differences of the projected site values lie in that field. But the kernel of such a projection has rational dimension at most $s$: on the kernel line dotting with any nonzero member is injective into $L$. This contradicts $v-s>h$. The extension is automatic if $W_0=0$.

**Scalar moment bound.** We have $q-b\le2$. To see this, pass to the real span of $W_0$. Every centered label matrix acts by a scalar on it, as a map into $H_{\mathbb R}$: if $W_0\ne0$ we have $r=2$, and in the label-form basis $B_1,J,G_1,\ldots,G_s$ only $J$ acts nontrivially there. For $j\ge1$ let $D_j=(|p_a-p_l|^{2j})_{a,l}$, and $P$ be projection off constants. If the space is nonzero take the first $k$ for which $PD_k$ acts on it by a nonzero scalar. Such a $k$ exists by Vandermonde on the distinct nonzero labels, and $k\ge3$ by (3) and the radical extension.

Write $z_a\in\mathbb C$ for the physical point. For real $w$ in the space put $T_{u,v}(w)=\sum_a w_a z_a^u\bar z_a^v$. If moments below degree $j$ vanish, expansion gives
$$
 w^\top D_j w=(-1)^j\sum_{u=0}^j\binom ju^2|T_{u,j-u}(w)|^2 .
$$
Starting with $\sum_a w_a=0$ proves by induction that all moments below degree $k$ vanish, and that the degree-$k$ list is injective. Since $D_{k-1}w$ is constant and $2<k$, expansion with the extra radial weight gives
$$
 0=\sum_a w_a|z_a|^2(D_{k-1}w)_a
 =(-1)^k\sum_{u=1}^{k-1}\binom{k-1}u\binom{k-1}{k-u}
                  |T_{u,k-u}(w)|^2 .
$$
Only degree $k$ at both sites survives. The two remaining pure moments are conjugate, giving at most two real dimensions as claimed.

Consequently $2\le b\le3$. For $r=1$ we have $2\le q=b\le3$; for $r=2$, $4\le q\le5$. In either case $e\le q-2r\le1$.

## 4. Deleting blocks within a fiber

Let $I=\{i:\sigma_i(\tau)=\tau\}$, with $g=|I|=s/h$, so $1\in I$ and all $B_i$ for $i\in I$ are the same form $B=B_1$. The subgroup of the Galois group of $F/\mathbb Q$ fixing $\tau$ is transitive on $I$ by extension of embeddings. We record the resulting sizes:

* For $r=1$ or rational $\tau$, $g=s\ge7$.
* For $r=2,\ q=5$, (4) gives $h\le2,\ g\ge4$.
* For $r=2,\ q=4$, we have $e=0$. If $b=2$, then $h\le2,\ g\ge4$. If $b=3$, then $h\le4$, hence $g\ge3$ except when $(s,h)=(8,4)$.

We defer this last exception to §5. In particular $g\ge4$ whenever $b=2$ or $e=1$, and $e=0$ when $b=2$.

**Agreement away from deleted blocks.** Fix a complement $Y$ to the extended radical $W_0$ in $W_F$, of dimension $b$. For distinct $i,k\in I$, restrict $M_i'$ and $M_k'$ to
$$
        Y\oplus Z_{ik},\qquad Z_{ik}=\{z\in Z:z_i=z_k=0\}.
$$
Each restriction has rank at most three by (2) and its conjugates. Their common $Y$-block is nonsingular, and their cross blocks with $Y$ agree because all $G_j$ kill $W_F$. Eliminating $Y$ by a Schur complement subtracts the same matrix in both cases and leaves rank at most $3-b$ for each. Thus
$$
    \operatorname{rank}\left(\left.
          \sum_{j\ne i,k}(c_{ij}-c_{kj})G_j
                    \right|_{Z_{ik}}\right)\le 2(3-b).              \tag{5}
$$

If $b=3$, every coefficient here must vanish. This is immediate if $e=0$. For $e=1$, write the hyperplane $Z$ as $\sum_j \phi_j(z_j)=0$; each linear functional $\phi_j$ is nonzero by transitivity. If just one coefficient survives, projection from $Z_{ik}$ to its plane is onto by compensating in a fourth plane. For $l\ge2$ nonzero coefficients one retains rank at least $2l-2>0$ after imposing the single hyperplane.

If $b=2$, the planes are a direct sum and (5) allows each pair of rows to differ in at most one column outside those two row indices. Count disagreements in each column $j$ among the entries $c_{ij}$ with $i\in I,\ i\ne j$. If one column inside $I$ is nonconstant then all $g$ inside columns are nonconstant by transitivity. Each contributes at least $g-2$ unequal unordered pairs among its $g-1$ entries, giving $g(g-2)>\binom g2$, impossible. For columns outside $I$ there is only the case $h=2$. The subgroup fixing $\tau$ is also transitive on the other fiber, since fixing one root of a quadratic fixes the other. Nonconstancy there gives at least $g(g-1)>\binom g2$ disagreements. Here we used that any nonconstant list of length $m$ has at least $m-1$ unequal pairs, by separating the occurrences of one value from the rest.

Consequently there is a common value $c_j$ in every column among the indicated entries. Define
$$
                         B'=B+\sum_j c_jG_j .
$$
For every $i\in I$ it agrees with $M_i'$ on $\Delta_i$, so its restriction there has rank at most three. The extended $W_0$ is in its full radical by §3. Eliminate $Y$ globally. The Schur complement $S$ on $Z$ has rank at most $3-b$ after imposing any one $z_i=0,\ i\in I$: restriction in $Z$ commutes with this elimination.

**Completion.** That same rank bound holds on all of $Z$.

* If $b=3,\ e=0$, any two vectors each supported on one plane miss some index in $I$, so their pairing vanishes. They span the required test space.
* If $b=3,\ e=1$, fix a plane $p$ and $u_p\in U_p$ with $\phi_p(u_p)=1$. The vectors in $\ker\phi_p$ supported there, together with $x_j-\phi_j(x_j)u_p$ for $j\ne p,\ x_j\in U_j$, span $Z$. Any pair uses at most three planes, so again some index in $I$ is missed and $S=0$.
* If $b=2$, we have $e=0$. In coordinates respecting the planes, any three scalar coordinates use at most three planes, so each such principal restriction has rank at most one. If all diagonal entries vanish, the two-coordinate tests give $S=0$. Otherwise choose $S_{pp}\ne0$; the three-coordinate tests give $S_{pp}S_{jk}=S_{pj}S_{pk}$ for all $j,k$, proving the rank bound.

This proves $\operatorname{rank}B'\le3$. Since
$$
               H_1-\beta(c_{11}-c_1)G_1=\beta B',
$$
we have (1), even with three in place of four. The coefficient is real: complex conjugation fixes embedding 1 and $\tau$, so respects $I$ and the common off-diagonal value in column 1.

## 5. Four distinct normalizations with two embeddings apiece

It remains to treat $r=2,\ s=8,\ h=4,\ q=4,\ b=3,\ e=0$. In a rational basis of $W$ the operator
$$
                     -(J|_W)^{-1} C(v_0)|_W
$$
has four distinct eigenvalues, the four conjugates of $\tau$, by (4) and its defining determinant. Over $F$ its eigenlines span $W_F$. For an eigenline of value $\tau_i$ the conjugated radical extension gives $B_i(w,-)=0$ on the entire space for every member $w$ of that line. Since $J(W_F,Z)=0$, we deduce $C(v_0)(W_F,Z)=0$. Thus all the forms in (3) have zero cross block between $W_F$ and $Z$.

Each $M_i'$ has rank three on $W_F$ and at most three on $\Delta_i$. Since $Z$ is now a direct sum, it follows that $M_i'$ vanishes as a bilinear form on $\bigoplus_{j\ne i} U_j$. For any two plane indices $j,k$, possibly equal, choose $i,i'$ avoiding both with $\tau_i\ne\tau_{i'}$; each value occurs only twice. For $j\ne k$, subtracting the two zero-block identities shows that $J$ and $C(v_0)$ both vanish on $U_j\times U_k$, because every $G_l$ vanishes there. For $j=k$, both $C(v_0)+\tau_iJ$ and $C(v_0)+\tau_{i'}J$ restrict to multiples of $G_j$, so $C(v_0)$ and $J$ separately do as well.

Hence $H_1$ has no cross blocks, is zero away from $W_F$ and $U_1$, and is a scalar multiple of $G_1$ on $U_1$. The scalar is real by complex conjugation, which preserves $U_1$ in the chosen $J$-orthogonal lift and fixes both forms. Removing this term leaves rank three. This completes (1).

## 6. Rank four forces a circle through at least $n-1$ sites

We give the real-geometric argument, including the rank-four boundary. For polynomials in the physical coordinates $x,y$, write $\mathcal P_l$ for the space of vectors of site evaluations of degree at most $l$. Put
$$
  R=x^2+y^2,\quad t=\dim\mathcal P_2-3,\quad
  u=\dim\big(\mathcal P_2+\operatorname{span}\{xR,yR\}\big)
                        -\dim\mathcal P_2 .
$$
Then $t\ge2$. If no three sites are collinear, five admit independent quadratic interpolation by products of two lines pairing the other four. Otherwise use three sites on a line and two outside it: a line contains at most $d+1$ sites by counting from an extreme point. After interpolation on the line, multiples of its equation by affine linear polynomials adjust both other values independently.

For the real form $H_1-aG_1$ of (1),
$$
                   4\ge\operatorname{rank}(H_1-aG_1)\ge t+2u.
$$
Indeed its restriction to $\mathcal P_1^\perp$ has rank $t$ with radical $\mathcal P_2^\perp$ by (2). Pairing a vector $w\in\mathcal P_2^\perp$ against the rest of $H_{\mathbb R}$ uses only the linear term
$$
                    -4p\cdot\sum_a w_a p_a |p_a|^2
$$
of the fourth-power expansion, up to the common factor $-1/2$; the squared-distance form kills such a vector. The two centered coordinate vectors are independent, so this pairing has rank $u$. After eliminating a nonsingular $t$-dimensional block inside $\mathcal P_1^\perp$, the pairing is unchanged. A zero block paired by an invertible $u$-by-$u$ block with a complementary subspace contributes rank at least $2u$.

We will use the following elementary intersection test. If two relatively prime real polynomials of degrees $a,b\le3$ vanish on all the sites, then $n\le ab$. In the polynomial space through degree $N=n-1$, the multiples of the two polynomials intersect in the multiples of their product. Thus their sum has codimension
$$
 \binom{N+2}2-\binom{N-a+2}2-\binom{N-b+2}2+
                    \binom{N-a-b+2}2=ab .
$$
But degree $N$ evaluates onto $\mathbb R^n$ by products of $n-1$ lines, one through each other site avoiding the desired site. This proves the test.

If $u=0$, both $xR-Q_1$ and $yR-Q_2$ vanish at the sites for some $Q_i$ of degree at most two. Since $n\ge19$, they have a nonconstant common real factor. Its leading form divides $R$, irreducible over $\mathbb R$. Thus after normalization the factor is a circle equation. The two residual linear factors have independent leading forms and meet in at most one point, so the circle contains at least $n-1$ sites and is nondegenerate.

If $u=1$, then $t=2$. Consequently a nonzero quadratic $Q$ vanishes on the sites, and so does $A R-Q_0$ for some nonzero homogeneous linear $A$ and $\deg Q_0\le2$. If $Q$ is irreducible over $\mathbb R$, it divides the cubic by the intersection test. Otherwise its two real lines are distinct by noncollinearity; each contains at least $n-(d+1)\ge d>3$ sites since the other has at most $d+1$. Each line then divides the cubic, so again $Q$ divides it. The only homogeneous real quadratic divisor of $A R$ up to scaling is $R$. Hence $Q$ is a circle equation through all sites. These are all possibilities.

## 7. The circle, the missing vertex and the rank converse

Let $A$ now denote the set of angular parameters of **all** sites on the circle, modulo $2\pi$. Its size $m$ satisfies
$$
                    2d\le n-1\le m\le |A-A|\le2d+1,
$$
since each positive chord gives at most two oriented differences. For $x\in A-A$, intersecting $A-a$ and $A-b$ inside $A-A$ for $x=a-b$ gives
$$
                     |A\cap(A+x)|\ge 2m-|A-A|\ge m-1 .
$$
Thus $A\cap(A+x)\cap(A+y)\ne\varnothing$ for all $x,y\in A-A$. Hence $x-y\in A-A$, making $A-A$ a finite subgroup of order $N=2d$ or $2d+1$. The sites on the circle belong to a rotated regular $N$-gon and realize all $d=\lfloor N/2\rfloor$ of its chord distances. No further labels are available.

The squared-chord rank is exactly $\varphi(N)/2$, with $\varphi$ Euler's totient. Indeed after normalizing the radius to one, the squares are $2-\zeta^j-\zeta^{-j}$ for $\zeta=e^{2\pi i/N}$ and $1\le j\le d$. Their rational span contains 1 by summing the same expressions over $0\le j<N$ to obtain $2N$. Thus it contains all $\zeta^j+\zeta^{-j}$, which span the real cyclotomic subfield: average any rational combination of powers with its conjugate. By the cyclotomic polynomial theorem the degree of $\mathbb Q(\zeta)$ is $\varphi(N)$, and the real subfield has index two since $\zeta$ is nonreal and satisfies a quadratic over it.

For $N=2d$, the rank is at most $d/2<d-2$ by counting only odd possible units, a contradiction. Thus $N=2d+1$.

No off-circle site can be its center, since the radius is not an odd-order chord (it would require an angle of $\pi/3$ up to sign). If $m=N$, any other off-circle site would see at least $d+1$ distances to the polygon, since each of its concentric circles meets the given circle at most twice. If $m=N-1$, then $n\ge N$ requires one off-circle site. Each of its distances to the $2d$ circle sites must occur exactly twice, so reflection across its line through the center preserves those sites. This reflection preserves the whole regular $N$-gon, since on a fixed circle two regular $N$-gons with a common vertex coincide. The missing vertex is therefore fixed.

Rotate to put the missing vertex at 1 on the unit circle and write $\rho$ for the signed real coordinate of the off-circle site. For $s_j=\zeta^j+\zeta^{-j}$, the sets
$$
     \{1+\rho^2-\rho s_j:1\le j\le d\}
          \quad\text{and}\quad
     \{2-s_j:1\le j\le d\}
$$
must coincide. Comparing their positive range widths gives $|\rho|=1$, impossible. We conclude $m=n=N$.

Finally $s\ge d-2$ means $\varphi(N)\ge N-5$. If $N$ is composite with smallest prime factor $p\le\sqrt N$, the $N/p$ multiples of $p$ modulo $N$ are nonunits. Hence $\sqrt N\le N/p\le5$. The only odd composites between 19 and 25 inclusive are 21 and 25; their totients are 12 and 20 respectively, so only 25 survives. Conversely every regular odd prime polygon in range has $s=(N-1)/2=d$, and the regular 25-gon has $d=12,\ s=10$, as calculated above. This proves both directions. $\square$

The proof is analytic. No numerical search, asymptotic threshold or unverified classification of few-distance sets is used.
