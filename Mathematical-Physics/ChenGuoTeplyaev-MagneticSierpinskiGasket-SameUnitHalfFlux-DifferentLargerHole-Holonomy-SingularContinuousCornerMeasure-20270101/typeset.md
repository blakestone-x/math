# Identical unit half-fluxes, different magnetic spectral types on the infinite Sierpiński gasket

Blake Stone — 1 January 2027

## Abstract

On the one-sided infinite Sierpiński lattice consider two real magnetic connections with holonomy $-1$ on every surviving upright unit triangle and $+1$ on every surviving downward unit triangle. The standard ambient triangular-lattice connection has the complete finite-support eigenbasis established in our companion work. We construct another connection with precisely the same surviving unit-triangle holonomies, but holonomy $+1$ on every larger downward hole as well. Its coarse connection is gauge-equivalent to itself at every scale rather than becoming zero-field after two decimations. For the second connection the spectral measure of the corner vertex is purely singular continuous, has full support on an explicit real quadratic Cantor set, and is the unique invariant probability of an explicitly contractive, place-dependent inverse-branch system. All its moments satisfy exact recursions. We also identify the full closed spectral set, exclude absolutely continuous spectrum of the whole operator, and show the coexistence of infinitely degenerate compact eigenvalues. Thus surviving unit-triangle flux data genuinely do not determine spectral type, let alone the full connection. We distinguish this alternative assignment from the intended ambient flux convention in Chen–Guo's decimation theorem and do not claim a classification of arbitrary hole holonomies.

## 1. The two connections and the source distinction

Use the one-sided infinite graph, degree-weighted Hilbert space and degree-normalized magnetic Laplacian $L^\omega$ of Chen–Guo [1, §§1.1–1.3], as in the companion [2]. Namely $G_0$ is the unit triangle on $0,e_1,e_2$, where $e_1,e_2$ are unit vectors at angle $60^\circ$, and

$$
 G_{N+1}=G_N\cup(G_N+2^N e_1)\cup(G_N+2^N e_2),\qquad
 G_\infty=\bigcup_{N\ge0}G_N.
 \tag{1}
$$

The degree is two at the origin $o=0$ and four elsewhere. On $\mathcal H=\ell^2(V,d)$ put

$$
 (L^\omega u)(x)=u(x)-\frac1{d(x)}
     \sum_{y\sim x}\omega_{xy}u(y),
 \quad \omega_{xy}=\overline{\omega_{yx}},\quad |\omega_{xy}|=1.
 \tag{2}
$$

This is bounded self-adjoint with $0\le L^\omega\le2$, by the weighted edge-square form and Cauchy–Schwarz for the averaging operator. The normalized corner basis vector is $e_o=\mathbf1_{\{o\}}/\sqrt2$. Its vector spectral measure is the probability $\nu^\omega(B)=\langle e_o,E_{L^\omega}(B)e_o\rangle$ for Borel sets $B$.

Let connection A be the restriction of an ambient triangular-lattice connection whose every elementary upright face has sign -1 and every elementary downward face has sign +1. For example in integer coordinates $(i,j)$ along $e_1,e_2$, take sign 1 in the horizontal $e_1$ direction, sign $(-1)^i$ in the $e_2$ direction from $(i,j)$ and sign $-(-1)^i$ on the edge from $(i+1,j)$ to $(i,j+1)$. All signs are real, so reversal does not change them. This is the half-flux pair $(\alpha,\beta)=(1/2,0)$ with the ambient flux convention leading to Chen–Guo's coarse update [1, Proposition 3.3]. Their Corollary 1.3 already states pure-point type and infinite eigenvalue multiplicity for this model; the companion [2] establishes the still-requested compact eigenbasis by an exceptional-sector proof. In particular its corner spectral measure is pure point.

Connection B is instead prescribed directly on the gasket by assigning the following holonomies to its bounded planar faces:

* every upright unit face has sign -1;
* every downward hole, of every side length $2^j$, $j\ge0$, has sign +1.

This is an exact real connection on the same discrete graph, not an enlargement of the graph. It agrees with A on every surviving unit triangle. Its larger-hole assignment is different: for example an ambient downward side-two triangle encloses three ambient elementary downward triangles and one ambient elementary upright triangle, so its holonomy in A is -1, while the corresponding hole boundary in B has holonomy +1.

We justify the existence and gauge specification of B explicitly. For each finite $G_N$ the bounded-face boundaries form a basis of its finite cycle space over $\mathbb F_2$. Indeed a simple cycle is the symmetric difference of boundaries of the bounded faces enclosed in its interior, and the number of bounded faces equals $|E|-|V|+1$, the dimension of that cycle space. Arbitrary finite cycles decompose into simple cycles. The embedding is planar; for the gasket recursion the interiors of removed holes are never subsequently subdivided, and the bounded faces of $G_N$ remain bounded faces in the union. Thus assigning a sign to every bounded face defines consistently a character from the space of finite cycles in $G_\infty$ to $\{\pm1\}$, every finite cycle being contained in some $G_N$. Choose a spanning tree of the connected countable graph, put sign +1 on its edges, and for a non-tree edge put the value of the character on its fundamental cycle (the edge and the unique finite tree path between its endpoints). This realizes every prescribed cycle holonomy because those fundamental cycles span every finite cycle. It is also an explicit rule if the tree is chosen by breadth-first graph distance with a fixed lexicographic tie-break on the integer coordinates.

Any two sign connections with the same bounded-face prescription are gauge equivalent. Their ratio has holonomy one on every finite loop, so the product along any finite path from the origin defines a sign gauge independently of path. Normalize the gauge at the origin to one. Consequently B specifies an unambiguous unitary equivalence class and an unambiguous corner spectral measure.

This distinction is relevant to the source [1]: its Proposition 3.3 uses the ambient coarse flux update, so connection B is not the standard ambient $(1/2,0)$ model of that theorem. A literal assignment only of surviving unit-triangle holonomies, without a rule for the larger holes, does not specify which of A and B is meant. The present example is a spectral-type demonstration of that ambiguity, not a contradiction of their actual standard-model pure-point theorem.

**Theorem 1.** Let $L=L^B$. Set

$$
 R(\lambda)=-4\lambda^2+9\lambda-3,\qquad
 x=\tfrac92-4\lambda,\qquad
 f(x)=x^2-\tfrac{15}4 .
 \tag{3}
$$

These affine coordinates conjugate $R$ to $f$. Let

$$
 \mathcal K_x=\bigcap_{n\ge0}f^{-n}([-5/2,5/2]),\qquad
 \mathcal K_\lambda=\{\tfrac98-\tfrac14x:x\in\mathcal K_x\}.
 \tag{4}
$$

The normalized corner spectral measure of $L$ is purely singular continuous and has full support $\mathcal K_\lambda$. Its pushforward $\nu_x$ by $x=\frac92-4\lambda$ is the unique invariant probability of the two inverse maps and place-dependent weights

$$
 F_\pm(y)=\pm\sqrt{y+15/4},\qquad
 p_\pm(y)=\frac12\pm\frac1{4\sqrt{y+15/4}},
 \quad -5/2\le y\le5/2.
 \tag{5}
$$

In other words, for every continuous $g$ on $[-5/2,5/2]$,

$$
 \int g(x)\,\nu_x(dx)
   =\int[p_+(y)g(F_+(y))+p_-(y)g(F_-(y))]\,\nu_x(dy).
 \tag{6}
$$

The transition in (5) contracts Wasserstein distance for probabilities on this interval by at most $1/\sqrt5+1/5<1$. In particular iterating it from any initial probability gives this exact corner spectral law. Its support is a Cantor set of Lebesgue measure zero. The entire cyclic subspace generated by $e_o$ has purely singular continuous spectral type.

No square-summable eigenfunction of $L$ takes a nonzero value at the origin. Thus none of its finitely supported eigenfunctions can span that basis vector, in contrast to connection A with exactly the same surviving unit-triangle data.

**Theorem 2.** The full closed spectrum of connection B is

$$
 \sigma(L)=\mathcal K_\lambda\ \cup\
        \bigcup_{n\ge0}R^{-n}(\{5/4\}).
 \tag{7}
$$

All the displayed inverse branches in (7) are real, within $[0,2]$. The operator has no absolutely continuous spectral component. It has both a nonzero singular continuous subspace (already generated by $e_o$) and nonzero pure-point subspaces: each member of

$$
 \bigcup_{n\ge0}R^{-n}(\{1/2,5/4\})
 \tag{8}
$$

is an eigenvalue of infinite multiplicity with infinitely many independent compact eigenfunctions. We do not need to assert that (8) exhausts the point spectrum, nor assert that the cyclic subspace of the origin exhausts the singular continuous subspace. These stronger global spectral multiplicity questions are left outside the claim.

**Theorem 3 (exact moment law).** Write $m_j=\int x^j\,\nu_x(dx)$ and $c=15/4$. Then $m_0=1$ and for every integer $k\ge0$,

$$
 m_{2k}=\sum_{j=0}^k\binom kj c^{k-j}m_j,\qquad
 m_{2k+1}=\tfrac12 m_{2k}.
 \tag{9}
$$

For $k=0$ the first equation is the normalization; for every $k\ge1$ it refers only to previously determined lower moments. Thus every moment is exactly rational and uniquely specified. In particular $m_1=1/2$, $m_2=17/4$, $m_3=17/8$, $m_4=353/16$. In the original energy coordinate the mean is 1 and the variance $1/4$, consistent with the degree-two corner equation. This is an exact probability measure theorem, not an empirical spectral-density approximation.

The rest of the paper proves the results through a pole-free operator decomposition and self-similar weighted inverse branch law.

## 2. Self-similar coarse gauge and a pole-free block representation

### 2.1. Coarse holonomy of connection B

Partition the fine graph into side-two upright cells, each a copy of $G_1$, exactly as in the companion [2, §3]. Each cell has three old corner vertices and three new midpoint vertices. The old corners and coarse side edges, rescaled by $1/2$ about the origin, form the same one-sided gasket (1). Each old corner belongs to $m(a)=1$ cells at the origin and $m(a)=2$ elsewhere, with both fine and coarse degree $2m(a)$. New vertices have degree four and are disjoint across cells.

The coarse edge sign is the product of the two fine-edge signs along its cell side. An elementary coarse upright triangle is the outer boundary of a side-two cell and encloses three upright unit faces, each sign -1, and one downward unit hole sign +1. Its coarse holonomy is therefore -1. Any coarse downward hole, of any side length, is the boundary of the corresponding fine downward hole of twice the side length: the walk along the coarse edges is the same fine boundary walk through their midpoints. Its holonomy is therefore +1. Hence after rescaling the coarse connection has precisely the bounded-face character of B. By §1 it is gauge equivalent to B with gauge normalized at the origin. Write $L_o$ for this actual coarse degree-normalized operator in the Hilbert space of the old vertices, before or after the harmless rescaling identification. In particular $L_o$ is unitarily equivalent to $L$, with normalized corner basis mapped to normalized corner basis.

This is the decisive difference from the standard ambient extension. Under B the local signs $s=-1,t=+1$ remain unchanged after every decimation; under A the coarse downward elementary holonomy changes and the finite tower ends at zero flux.

### 2.2. The finite cell calculation

On the old/new decomposition $\mathcal H_o\oplus\mathcal H_n$,

$$
 L=\begin{pmatrix}I&B_0\\B_0^*&D\end{pmatrix}.
 \tag{10}
$$

We write $B_0$ for the off-diagonal block, to avoid confusion with the connection name. Gauge the three new vertices of each cell so that all midpoint-midpoint edges have sign +1, possible since their product is +1. These Gauges are independent across cells. Then each new block has constant eigenvalue $\delta_0=1/2$ and sum-zero-plane eigenvalue $\delta_1=5/4$. Write $P_0$ and $P_1$ for the global projections onto these cellwise constant and plane parts, respectively. Thus $D=\delta_0P_0+\delta_1P_1$.

With cyclic corner and opposite-midpoint labels, the signs of the two incident corner-to-midpoint edges have product -1 since the associated small upright triangle has holonomy -1. Consequently the local unweighted corner map is $R_cM_-$, where $R_c=\operatorname{diag}(r_0,r_1,r_2)$ consists of signs and

$$
 (M_-v)_i=v_{i+1}-v_{i-1}.
$$

In particular the constant sector is killed. On the plane $M_-M_-^T=3I-J$, where $J$ is the all-ones matrix. The products of the selected two corner signs through their common midpoint give coarse signs $-r_i r_j$. The assembled old row factor in $B_0$ is $-1/d(a)$ and its adjoint new row factor is $-1/4$. The diagonal of the local $3I-J$ is two, and its off-diagonal is -1. At any old vertex there are $m(a)$ contributing cells, and $m(a)/(4d(a))=1/8$. It follows exactly that

$$
 B_0P_0=0,\qquad
 B_0P_1B_0^*=\tfrac14 I+\tfrac14(I-L_o)=\frac{2I-L_o}4=:Q.
 \tag{11}
$$

These are the $\epsilon=-1,t=+1$ cases of the previously reconstructed weighted block identities [2, (14)]. The local calculation above also supplies an independent direct verification of the special case used here. The origin's degree is correctly retained; there is no division by a decimation polynomial or exceptional denominator.

We need one elementary spectral fact: $2$ is not an eigenvalue of $L_o$. This is true for any sign or unitary connection on the infinite connected graph here. If $L_o u=2u$ then its averaging operator has eigenvalue -1. Equivalently the positive edge-square form for $2I-L_o$ vanishes:

$$
 \langle u,(2I-L_o)u\rangle=\sum_{\{x,y\}}|u(x)+\Omega_{xy}u(y)|^2.
 \tag{12}
$$

Indeed the degrees multiply $|u|^2$ once per incident edge. Vanishing forces $|u(x)|=|u(y)|$ at every adjacent pair. The graph is connected and infinite, with degree weights bounded below, so $u\in\mathcal H_o$ can have this constant modulus only if $u=0$. Hence $\ker Q=\{0\}$.

Take the polar decomposition $B_0^*=UQ^{1/2}$. As $\ker Q=0$, $U$ is an isometry from the entire old space onto $\mathcal R=\overline{\operatorname{ran}B_0^*}\subset P_1\mathcal H_n$. In particular $B_0U=Q^{1/2}$. The orthogonal complement of $\mathcal R$ inside the plane is $K_1=P_1\mathcal H_n\cap\ker B_0$; set $K_0=P_0\mathcal H_n$, entirely killed by $B_0$. Both reduce $L$ and are exactly at eigenvalues $\delta_0,\delta_1$. On the remaining reducing space $\mathcal H_o\oplus\mathcal R$, identify $\mathcal R$ with $\mathcal H_o$ by $U$. The operator becomes

$$
 H(L_o)=
 \begin{pmatrix}
 I&\sqrt{(2I-L_o)/4}\\
 \sqrt{(2I-L_o)/4}&\tfrac54 I
 \end{pmatrix}.
 \tag{13}
$$

Thus the full operator is unitarily equivalent to the orthogonal direct sum of (13), $\frac12 I_{K_0}$, and $\frac54 I_{K_1}$. The corner vector belongs to the first copy of $\mathcal H_o$ in (13), with zero second component and zero exception components. This representation is valid also if $2$ belongs to the continuous spectrum of $L_o$: $Q^{1/2}$ need not have a bounded inverse, but the polar isometry onto the closure of the range is well defined. In particular no spectral singularity at $5/4$ or elsewhere obstructs the operator identity.

For a scalar $\mu\in[0,2]$, the eigenvalues $\lambda$ of the $2\times2$ matrix $H(\mu)$ solve

$$
 (1-\lambda)(\tfrac54-\lambda)-\frac{2-\mu}{4}=0,
 \quad\text{equivalently}\quad \mu=R(\lambda).
 \tag{14}
$$

The two eigenvalues are distinct for all $\mu\in[0,2]$, even at $\mu=2$ since the diagonal entries differ. Their discriminant is $\Delta(\mu)=\sqrt{1/16+2-\mu}$, and they are $(9/4\pm\Delta(\mu))/2$. This quadratic coincides with the local mixed-half formula in Chen–Guo (their $R(1/2,0,\lambda)$). The substantive difference is that in B it persists at every scale because the actual coarse hole holonomies have been specified differently.

## 3. Corner spectral law: exact inverse branch transition

For any continuous scalar function $h$ on $[0,2]$, the spectral theorem for $L_o$ and functional calculus of the $2\times2$ matrix of functions in (13) give

$$
 \langle e_o,h(L)e_o\rangle
    =\int [h(H(\mu))]_{11}\,\nu_o(d\mu),
 \tag{15}
$$

where $\nu_o$ is the normalized corner spectral measure of the coarse operator and the index 11 denotes its first coordinate. This identity follows by applying polynomial matrix functional calculus to (13) and uniformly approximating continuous functions on a compact interval containing its spectrum. By §2.1 $\nu_o=\nu^B=:\nu$.

The orthogonal spectral projector of a symmetric two-dimensional matrix onto its lower eigenvalue gives first-coordinate weight

$$
 w_-(\mu)=\tfrac12+\frac{1}{8\Delta(\mu)},
 \qquad w_+(\mu)=\tfrac12-\frac{1}{8\Delta(\mu)}
 \tag{16}
$$

for the upper eigenvalue. To verify it, write the centered matrix as one half of a traceless matrix with first diagonal $-1/4$ and eigenvalues $\pm\Delta(\mu)$; its lower projection is $\frac12(I-\text{centered traceless matrix}/\Delta)$. Equivalently solve the first-coordinate diagonal entries of the two spectral projections using their interpolation formula. At $\mu=2$ one weight can be zero, as is natural for the diagonal block; this does not affect (15).

Apply the affine coordinate change $x=\frac92-4\lambda$, $y=\frac92-4\mu$. Then direct expansion gives $y=x^2-\frac{15}4$ at (14). Also $\Delta(\mu)=\sqrt{y+15/4}/2$. The lower energy eigenvalue corresponds to $x=+\sqrt{y+15/4}$, so its weight is precisely $p_+(y)$ in (5), with the opposite branch $p_-(y)$. Thus equations (15),(16) prove (6) at first on the initial coordinate interval $[-7/2,9/2]$ coming from the full energy range $[0,2]$. This is an invariant-measure equation for the actual corner state, not just an equation for possible spectral support.

We next locate the support rigorously. Let $S$ be the compact nonempty support of $\nu_x$. The right side of (6), understood as a pushforward mixture, is supported on $F_+(S)\cup F_-(S)$. In this initial interval the square root is well-defined and the weights are nonnegative; when a weight vanishes the support may be smaller, but the inclusion still holds. Hence every $x\in S$ satisfies $f(x)\in S$. Iteration shows all its forward iterates lie in the same bounded interval. With $f(x)=x^2-15/4$, the positive fixed point is $5/2$. If $x>5/2$ then $f(x)>x$ and its positive iterates diverge (they cannot converge to a larger finite fixed point); if $x<-5/2$ then $f(x)>5/2$. Thus every bounded real orbit lies in $I=[-5/2,5/2]$ and in $\mathcal K_x$ of (4). In particular $S\subset I$, so from now on the exact transition has the invariant compact domain stated in the theorem.

On $I$ we have

$$
 q(y):=\sqrt{y+15/4}\in[\sqrt5/2,5/2],
 \qquad \frac12-\frac{1}{2\sqrt5}\le p_\pm(y)
                                      \le\frac12+\frac{1}{2\sqrt5}<1.
 \tag{17}
$$

Both branch weights are continuous and uniformly strictly positive. Their branch images are disjoint closed intervals in $I$, separated by the gap $(-\sqrt5/2,\sqrt5/2)$. Both maps are injective and Lipschitz with constant at most $1/\sqrt5$. Therefore the support of the right side of (6) is now exactly $F_+(S)\cup F_-(S)$: every image point of each support point has neighborhoods with positive mass by continuity and the uniform weight lower bound. We conclude

$$
 S=F_+(S)\cup F_-(S).
 \tag{18}
$$

The map on nonempty compact subsets of $I$ given by this union contracts Hausdorff distance by at most $1/\sqrt5$. Its unique fixed compact set is the intersection of the nested level cylinder unions $K_n=\bigcup_{w\in\{+,-\}^n}F_w(I)$; indeed starting from $I$ the unions are decreasing, and their intersection is the set of points whose every forward $f$ iterate stays in $I$. This is precisely $\mathcal K_x$. One can also prove uniqueness of (18) directly by iterating it and comparing with the corresponding unions of $I$: the Hausdorff distance is at most $|I|(1/\sqrt5)^n$. Thus $S=\mathcal K_x$.

Every level $n$ interval has length at most $5(1/\sqrt5)^n$, so the total length is at most $5(2/\sqrt5)^n\to0$. The limiting set is Lebesgue null. It is a Cantor set: cylinders split into two disjoint nonempty children, all words occur, and their diameters tend uniformly to zero. Disjoint cylinders separate different infinite words, and every infinite word determines a unique point by nested compactness. Thus it is perfect and totally disconnected (equivalently homeomorphic to the two-symbol sequence space).

There are no atoms. Indeed for each cylinder $C_w=F_w(\mathcal K_x)$, the other first branch gives no mass there, and by (6), injectivity and (17),

$$
 \nu_x(C_w)
   \le \left(\frac12+\frac1{2\sqrt5}\right)\nu_x(C_{w'}),
 \tag{19}
$$

where $w'$ deletes the first symbol of the word. This holds for Borel sets, by extending (6) from continuous test functions to measures on the compact interval, and using the disjoint branches. Iterate (19). Every point lies in a cylinder at every level and hence has mass at most $(\frac12+\frac1{2\sqrt5})^n$ for all $n$, which is zero. Since the measure is supported on a Lebesgue-null set and atomless, it is purely singular continuous. The affine coordinate change preserves both properties. The spectral representation of the cyclic subspace generated by a vector is multiplication by energy in the $L^2$ space of its spectral measure, so the cyclic subspace of $e_o$ has purely singular continuous type. This proves the principal spectral contrast of Theorem 1.

Finally we prove the asserted explicit transition contraction. Let $Pg(y)=p_+(y)g(q(y))+p_-(y)g(-q(y))$ be the Markov operator on $I$. For a continuously differentiable $g$ with Lipschitz constant $M$, the derivative of the part arising from movement of the two arguments is bounded by $M|q'(y)|\le M/\sqrt5$. The remaining derivative is $p_+'(y)(g(q(y))-g(-q(y)))$. Since $|p_+'|=1/(8q^3)$ and $|g(q)-g(-q)|\le2qM$, its absolute value is at most $M/(4q^2)\le M/5$. Therefore

$$
 \operatorname{Lip}(Pg)\le(1/\sqrt5+1/5)\operatorname{Lip}(g).
 \tag{20}
$$

The same holds for every Lipschitz $g$ by extending it to the line with the same Lipschitz constant, smoothing uniformly on the compact domain and taking limits. The Kantorovich–Rubinstein dual characterization of Wasserstein-1 distance on a compact interval gives contraction of the dual probability transition by this constant. Existence of an invariant probability is already established via the actual spectral measure. Uniqueness and convergence from any starting probability follow by iteration and contraction. This proves all statements about the explicit corner measure in Theorem 1, not just singularity.

## 4. An independent nonzero-origin eigenfunction obstruction

The preceding atomless measure theorem already implies that every square-summable eigenfunction vanishes at $o$: if $Lu=\lambda u$ and $\langle e_o,u\rangle\ne0$, then the projection of $e_o$ onto that eigenvalue is nonzero and the normalized corner measure has a positive atom at $\lambda$. We record an independent direct check of this conclusion, including the exceptional energies.

Suppose a square-summable eigenfunction $u$ has nonzero origin value and split it into old/new parts $(u_o,v)$. By (10), projecting the new equation onto $P_1$ gives

$$
 B_0^*u_o+(\delta_1-\lambda)P_1v=0 .
 \tag{21}
$$

If $\lambda=\delta_1$, then $B_0^*u_o=0$ and hence $Qu_o=0$; by (12) this forces $u_o=0$, contradicting the nonzero origin. Thus $\lambda\ne\delta_1$. The old equation involves only the plane part of $v$, since $B_0P_0=0$, and (21) eliminates that plane. It follows directly that

$$
 L_o u_o=R(\lambda)u_o .
 \tag{22}
$$

This remains true at $\lambda=\delta_0=1/2$, regardless of the free constant part of $v$. No regularity assumption at the other pole is needed.

Repeat at every scale, using the actual coarse selfsimilar connection with its normalized gauge. The origin remains nonzero, and the successive eigenvalues $\lambda_k=R^k(\lambda)$ lie in $[0,2]$. The normalized row of the $k$-times coarse operator at the origin has exactly two neighbors; in the original fine lattice they are $2^ke_1$ and $2^ke_2$. The successive coarse functions are restrictions of the original $u$ multiplied by unit signs (gauge at origin fixed to one). As $k\to\infty$ their two neighbor magnitudes tend to zero, because $u$ is square summable on a graph with positive lower-bounded degree weights. The origin row therefore gives

$$
 |1-\lambda_k|\,|u(o)|
    \le\tfrac12(|u(2^ke_1)|+|u(2^ke_2)|)\ \longrightarrow\ 0.
$$

So $\lambda_k\to1$. But then $\lambda_{k+1}=R(\lambda_k)\to R(1)=2$, a contradiction. This excludes every square-summable eigenfunction nonzero at the origin. In particular the closed span of the finite-support eigenfunctions cannot contain $e_o$. The same surviving unit-triangle data in A do yield such a span by [2]. The difference is solely the larger-hole holonomies.

## 5. The full closed spectrum and coexistence of spectral components

We now prove Theorem 2, which goes beyond the origin measure while not asserting a complete global multiplicity classification.

First note from the cell calculation that $K_0$ is infinite dimensional, since it consists of arbitrary constants on the disjoint new triples, each yielding a compact eigenfunction at $\delta_0=1/2$. The plane sector $K_1$ is also infinite dimensional by the exact signed-incidence argument of [2, §4.5], which is independent of larger-hole signs. For a direct verification of nontriviality and compact multiplicity in this model, select any finite side-$2^N$ gasket block with $N\ge3$. It contains $v=3^{N-1}\ge9$ side-two cells; their cell adjacency graph has $(3v-3)/2>v$ internal edges by counting corners, with three outer corners unshared inside the block. On the sum-zero-plane, the local $M_-$ matrix is invertible onto the sum-zero corner-contribution plane after multiplication by local signs, because $M_-M_-^T=3I-J$. Across a shared corner, require opposite contributions. This identifies compact solutions of $B_0v=0$ supported within the block with the kernel of a signed incidence system, one variable per internal cell edge and one equation per cell, setting all external corner contributions to zero. Since the number of variables exceeds the number of equations, there is a nonzero solution. Extend it by zero outside the block; the outer corner conditions ensure $B_0v=0$ everywhere and $Dv=\delta_1 v$. Translation copies of a fixed such block by $2^ke_1$, $k\ge N+2$, occur in (1) with disjoint supports, irrespective of the signs of their edge connections. Thus $K_1$ has infinitely many independent compact eigenfunctions at $5/4$. This proves the nontriviality required for both residual spectral values in (13).

For the matrix functional calculus in (13), the spectrum of $H(L_o)$ is the union of the two scalar continuous eigenvalue images of $\sigma(L_o)$. Indeed the matrix entries belong to the commutative C*-algebra generated by $L_o$; its continuous-field representation identifies the spectrum with the union of the spectra of the matrix fibers over the compact spectrum of $L_o$. Alternatively, for numbers outside the union the continuous pointwise inverses give a bounded inverse; for numbers in the union use approximate spectral vectors for $L_o$ in a neighborhood of a chosen scalar fiber and the corresponding fixed two-coordinate eigenvector, shrinking the neighborhood to obtain approximate eigenvectors. The fibers are uniformly continuous and the compact image is closed. Equation (14) therefore identifies this union with $R^{-1}(\sigma(L_o))$ of real roots. For all $\mu\in[0,2]$ both real roots are indeed in $[0,2]$, since their midpoint is $9/8$ and their half-gap is $\Delta(\mu)/2\in[1/8,\sqrt{33}/8]$, so the interval is within $[0,2]$.

By selfsimilar gauge $\sigma(L_o)=\sigma(L)$, and the residual subspaces are both nonzero. The exact direct sum (13) gives

$$
 \sigma(L)=R^{-1}(\sigma(L))\cup\{1/2,5/4\}.
 \tag{23}
$$

Starting at any $\lambda\in\sigma(L)$, either an iterated value hits one of these two residual values, or (23) implies that every forward iterate remains in $\sigma(L)\subset[0,2]$. In the latter case the conjugacy in (3) and the bounded-orbit argument of §3 put $\lambda$ in $\mathcal K_\lambda$. The residual value $1/2$ is fixed by $R$ and belongs to $\mathcal K_\lambda$, so all of its real backward iterates also belong there: their forward orbits are bounded. The only remaining possibility is a finite preimage of $5/4$. This proves the inclusion from left to right in (7).

Conversely $\mathcal K_\lambda$ is the support of the corner spectral measure and hence is contained in $\sigma(L)$. We already proved $5/4$ an eigenvalue and so it belongs to $\sigma(L)$. Repeatedly applying the inverse-branch inclusion in (23) gives all its real backward iterates in $\sigma(L)$. This proves equality (7). The set on the right is automatically closed by this equality, or because any accumulating sequence of ever-higher preimages has all finite forward iterates within $[0,2]$ and hence limit in $\mathcal K_\lambda$.

The set of real backward iterates of a single point under a nonconstant quadratic map is countable. Therefore (7) is a Lebesgue-null set, and no vector spectral measure of $L$ has a nonzero absolutely continuous component. The corner spectral measure is purely singular continuous and nonzero, and the residual spaces already provide nontrivial pure point components. The model genuinely has both types and no absolutely continuous component.

Moreover, every residual eigenvalue has infinite compact multiplicity, and this propagates through every inverse branch. For if $\mu$ is a coarse eigenvalue with a normalized compact eigenvector $g$, then $Q g=(2-\mu)g/4$ with $\mu\ne2$ by (12). Hence the pair of vectors $(g,0),(0,B_0^*g/\sqrt{(2-\mu)/4})$ spans a finite-support reducing two-dimensional space on which the matrix is exactly $H(\mu)$ as in (13). Its two eigenvalues are the two inverse branches, and orthogonal coarse vectors give orthogonal copies. The selfsimilar gauge transports compact eigenfunctions between fine and coarse labeling. Inducting from the residual eigenvalues proves (8) with infinite compact multiplicity. This does not rely on an orthonormal eigenbasis of the entire coarse operator, which in the present model would be false. We make no claim that the point spectrum has no additional embedded eigenvalues in $\mathcal K_\lambda$, nor about the global singular continuous multiplicity.

## 6. Exact moments

In the notation (5), with $q(y)^2=y+c$, the even moment of the two branches conditional on $y$ is $q(y)^{2k}=(y+c)^k$. The odd moment is

$$
 (p_+(y)-p_-(y))q(y)^{2k+1}
   =\frac{1}{2q(y)}q(y)^{2k+1}
   =\tfrac12(y+c)^k .
$$

Integration using (6) and expansion of $(y+c)^k$ prove (9). Since the support lies in a compact interval, the moment sequence would also characterize the probability by polynomial uniform approximation; the contraction proof already gave uniqueness without this argument. Some direct values are

$$
 m_1=1/2,\quad
 m_2=15/4+1/2=17/4,\quad
 m_3=17/8,\quad
 m_4=(15/4)^2+2(15/4)(1/2)+17/4=353/16.
$$

As $\lambda=9/8-x/4$, its mean is $9/8-1/8=1$, and variance is $(17/4-1/4)/16=1/4$. This agrees with applying (2) to the normalized corner basis vector: the old corner diagonal is one, and in $L e_o-e_o$ the only nonzero coordinates are its two degree-four neighbors, each of magnitude $1/(4\sqrt2)$, giving weighted squared norm $2\cdot4/(16\cdot2)=1/4$.

## 7. Interpretation and limitations

This is a mathematical spectral-type distinction between two genuine gauge-equivalence classes of connections on the exact same infinite discrete graph, with identical elementary surviving face measurements. The alternative assignment is invariant under coarse restriction and retains a dispersive singular continuous spectral sector at the origin, while the standard ambient assignment is pure point with finite-support eigenbasis. No change of edge conductance or vertex degree has been made. It demonstrates that the larger-hole gauge data are material to the answer of the finite-support completeness problem.

We do not claim that the physical uniform magnetic field on an ambient triangular lattice has this altered large-hole assignment. It does not, and that is the point of the comparison. Nor do we conclude diffusion, a transport exponent, or delocalization in a uniform dynamical norm from singular continuity alone. The explicit local measure determines spectral type, not a quantitative transport law. The results concern the bounded discrete lattice operator; no continuum compact-gasket or multi-component physical magnetic field model is asserted.

## References

[1] J. P. Chen and R. Guo, Spectral decimation of the magnetic Laplacian on the Sierpiński gasket: Solving the Hofstadter–Sierpiński butterfly, Communications in Mathematical Physics 380 (2020), 187–243, arXiv:1909.05662, https://arxiv.org/abs/1909.05662. Their local mixed-half quadratic and coarse flux calculus, finite spectra and standard ambient half-flux closed spectrum and pure-point results (Corollary 1.3) are prior. Their §6 compact-support completeness question motivates the comparison. The present fixed-hole assignment is not their ambient two-parameter model.

[2] B. Stone, Complete finite-support spectral resolution at all half-flux values of the infinite magnetic Sierpiński gasket, 1 January 2027, companion manuscript, https://github.com/blakestone-x/math/blob/9640b3d886b65713beb015491f0e715ff57c9cc0/Mathematical-Physics/ChenGuoTeplyaev-He-MagneticSierpinskiGasket-HalfFlux-CompleteCompactEigenbasis-ExactSpectralResolution-20270101/paper.md. Its complete standard ambient compact eigenbasis theorem uses the prior zero-field theorem of Teplyaev, JFA 159 (1998), Theorem 2. Its explicit weighted cell identities (14) and exceptional signed-flow incidence construction (§4) are prior work within this research project; the present special-case identities and residual multiplicity check are also given independently above.

[3] Z. He, Finite-support obstructions and exceptional Julia points for magnetic gasket decimation, WRS-P003957 version 1, https://worldresearchstate.com/research/papers/WRS-P003957/v/1/paper.pdf. This work gives a different fixed directional ambient connection with transcendental opposite unit holonomy for which every finite-support eigenfunction vanishes, and resolves an exceptional-Julia-point question. It expressly does not establish spectral type or the half-flux completeness cases. The fixed-hole sign assignment and exact corner singular-continuous law above are distinct.

[4] J. P. Chen and A. Teplyaev, Singularly continuous spectrum of a self-similar Laplacian on the half-line, arXiv:1509.08875, https://arxiv.org/abs/1509.08875. The use of spectral decimation and bounded-orbit Cantor sets to obtain singular continuity for self-similar operators is established, particularly for their $pq$ half-line model. The present operator is a different signed magnetic two-dimensional gasket graph with a nonzero compact pure-point sector and an exact weighted quadratic inverse-branch corner measure. We do not claim the first singular-continuous spectral-decimation construction in general.

The source checks concern the exact fixed downward-hole sign assignment, the same-small-face comparison, and the spectral measure (5); related finite magnetic spectral decimation and general singular-continuous fractal operators are explicitly credited.


## Reproducibility and independent audits

The full argument, including the face-character gauge, selfsimilar polar decomposition, normalized first-coordinate weights, invariant Cantor support, no-atom proof, contraction, full spectral-set identity and compact residual sectors, was independently reconstructed in two separate mathematical reviews. The direct current scope check found the original standard-model work and the credited related nonmagnetic selfsimilar examples, but no exact fixed downward-hole corner-law result. The exact-arithmetic script `GasketFixedHoleDiagnostic-20270101.py` constructs all bounded faces of $G_4$, solves their prescribed signs over $mathbb F_2$, verifies that all unit holonomies agree with the ambient model while nine larger holes differ, and checks the origin moments through order 13 with rational arithmetic against (9). The support of each local walk of these orders is within the graph before reaching its outer corners at distance 16. Its output is `GasketFixedHoleDiagnostic-20270101.txt`. Checks are illustrative and not used in the infinite-volume proof. Source SHA-256 `232ddba157a50f84cc5a6b3ada600377e59aa68243de89f52329ae0bab867179`, output SHA-256 `48ad7805ee5630c3ccedc25663cf633b6f821682da45d4ea6673c8f12b4db289`.
