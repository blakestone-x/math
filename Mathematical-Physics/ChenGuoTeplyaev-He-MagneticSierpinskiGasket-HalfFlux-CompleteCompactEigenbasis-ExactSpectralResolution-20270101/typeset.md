# Complete finite-support spectral resolution at all half-flux values of the infinite magnetic Sierpiński gasket

Blake Stone — 1 January 2027

## Abstract

Chen and Guo asked whether the degree-normalized magnetic Laplacian on the one-sided infinite Sierpiński gasket admits a complete system of finitely supported eigenfunctions, and predicted an affirmative answer at the four zero/half-flux choices. We prove this assertion for all four standard ambient-lattice half-flux connections, in the precise convention of their flux-decimation formulas. A finite-dimensional reducing-space decomposition handles both regular and exceptional energies without dividing by a spectral decimation denominator. The remaining exceptional sector is identified with signed divergence-free square-summable flows on the graph of triangular cells. Passing to a two-sheeted graph and using recurrence proves density of its finite-support flows. Two decimations suffice to reach the zero-field case, where we use Teplyaev's established lattice theorem. Chen and Guo had already stated the pure-point type and infinite multiplicities in their Corollary 1.3; the new finite-support basis proof gives an explicit finite reducing-matrix resolution, including the exceptional sectors, and uniform-in-time spatial tightness of every square-summable initial wave packet. The recently established negative result at transcendental opposite flux is credited. We distinguish the intended ambient flux convention from arbitrary unconstrained holonomies of larger removed holes; the latter are not determined by surviving unit triangles alone.

## 1. Source problem and the precise operator

Let $e_1,e_2$ be unit planar vectors at angle $60^\circ$. Use coordinates $ie_1+je_2$ with integers $i,j$. Start from the triangle $G_0$ with vertices $0,e_1,e_2$ and its three edges. Inductively form

$$
 G_{N+1}=G_N\cup(G_N+2^Ne_1)\cup(G_N+2^Ne_2),\qquad
 G_\infty=\bigcup_{N\ge0}G_N.
 \tag{1}
$$

This is exactly the one-sided infinite Sierpiński lattice of Chen–Guo [1, §1.1]. Each pair of the three copies at a construction step meets at only one corner. In the union graph the origin has degree two and all other vertices degree four. All edges have unit length. We use the degree-weighted Hilbert space $\mathcal H=\ell^2(V(G_\infty),d)$, $d(x)=\deg_{G_\infty}(x)$.

A magnetic connection $\omega_{xy}$ is a complex number of modulus one on each directed edge with $\omega_{yx}=\overline{\omega_{xy}}$. Define the bounded self-adjoint operator

$$
 (L^\omega u)(x)=u(x)-\frac1{d(x)}\sum_{y\sim x}\omega_{xy}u(y).
 \tag{2}
$$

The magnetic averaging operator has norm at most one by Cauchy–Schwarz in each row and summation with degree weight. The quadratic form of $L^\omega$ is nonnegative, since it equals the sum over unordered edges of $|u(x)-\omega_{xy}u(y)|^2$. Thus its spectrum lies in $[0,2]$. This is the exact degree normalization and corner equation of [1, (1.4)], not the operator with degree four imposed at the origin. Gauge transformations multiply each coordinate by a unit scalar and preserve finite supports and all spectral conclusions.

Chen–Guo's explicit question in [1, §6, journal p.239] asks whether the finite-support eigenfunctions of this magnetic operator are complete. They specifically expect this for the four pairs $\alpha,\beta\in\{0,1/2\}$ of upright and downward triangle fluxes. Their Corollary 3.2, Case 1, and Proposition 3.3 give a spectral decimation with a parameter-independent coarse connection and flux update

$$
 (\alpha,\beta)\mapsto(3\alpha+\beta,\alpha+3\beta)\pmod1.
 \tag{3}
$$

In this half-flux case one or two steps reach $(0,0)$, as their Figure 4 and Theorem 1 explicitly show. Their Corollary 1.3 (arXiv p.7) already states the infinite spectral sets, pure-point type and infinite multiplicity for the three nonzero half-flux models. We expressly credit these statements; their later §6 still asks the strictly stronger finite-support completeness assertion. Our contribution is the complete finite-support reducing resolution including the exceptional eigenspaces, not a first pure-point or infinite-multiplicity result.

We specify precisely the flux convention: on the full ambient triangular lattice, give every elementary upright triangle flux $\alpha$ and every elementary downward triangle flux $\beta$, then restrict that connection to the gasket. Equivalently its holonomies on larger lattice polygons are obtained by multiplying the elementary face fluxes enclosed there, whether or not those elementary faces survive as gasket edges. This is the convention yielding (3). We prove the result for every connection gauge-equivalent to this restriction, and more generally every finite real-flux decimation tower described below.

This convention is worth stating because a literal assignment only of the holonomies of the surviving unit triangles does not uniquely determine a connection on the gasket: the boundaries of larger removed holes add independent cycles. The statement in Definition 1.2 of [1] that the listed triangles fix the connection must be read consistently with their actual flux recursion (3), not as an assertion that unspecified large-hole holonomies can be inferred solely from the surviving unit triangles. Section 6 below makes this distinction elementary and explicit. Our theorem covers all four standard flux models satisfying their decimation formulas; it does not claim completeness for all arbitrary assignments of larger-hole holonomy with the same surviving unit face data.

The general unrestricted-flux question has a negative answer in recent work by He [3]: for an explicitly specified opposite-flux directional connection with transcendental unit-triangle holonomy, every finitely supported eigenfunction is zero. His paper expressly leaves the highlighted zero and half-flux cases untreated and does not determine their spectral type. Our positive result is for those cases, with a distinct reducing-space and flow-density mechanism.

For zero flux, Teplyaev [2, Theorem 2, p.549, discrete lattice version] proves that the eigenfunctions with finite support are complete in the weighted lattice space, and every eigenvalue has infinite multiplicity. He uses the nonpositive Laplacian sign; in our normalization $L=-\Delta$ his eigenvalue set is

$$
 \Sigma_0=\{3/2\}\ \cup
 \bigcup_{m\ge0}R^{-m}(\{3/4\})\ \cup
 \bigcup_{m\ge0}R^{-m}(\{5/4\}),\qquad R(z)=z(5-4z).
 \tag{4}
$$

The theorem includes the one-sided lattice with degree-normalized corner (Neumann version). No compact-gasket approximation theorem or Dirichlet corner result is being substituted for the infinite discrete operator.

## 2. Main results

**Theorem 1 (all four ambient half-flux models).** For $\alpha,\beta\in\{0,1/2\}$ and the ambient flux convention of §1, $L^{(\alpha,\beta)}$ has an orthonormal basis of finitely supported eigenfunctions in $\mathcal H$. Every eigenvalue has infinite multiplicity. In particular its spectral measures are pure point, and for every $u\in\mathcal H$,

$$
 \lim_{N\to\infty}\ \sup_{t\in\mathbb R}
 \sum_{x\notin V(G_N)}d(x)\,|(e^{-itL^{(\alpha,\beta)}}u)(x)|^2=0.
 \tag{5}
$$

The latter is strong spatial tightness of the whole orbit, not a uniform spatial-moment or localization-length estimate over all initial packets.

There is an explicit recursion for the entire eigenvalue set, including all exceptional values. Let $s=e^{2\pi i\alpha}\in\{\pm1\}$, $t=e^{2\pi i\beta}\in\{\pm1\}$, and $\epsilon=st$. Write $\Sigma_{s,t}$ for the point spectrum in the ambient model. Given a coarse eigenvalue $\mu$ (at coarse signs $\epsilon,\epsilon$), put

$$
 \delta_0=1-t/2,\qquad \delta_1=1+t/4.
 \tag{6}
$$

If $\epsilon=+1$, define $k_0(\mu)=(3-2\mu)/6$, $k_1(\mu)=\mu/12$; if $\epsilon=-1$, define $k_0(\mu)=0$, $k_1(\mu)=(2-\mu)/4$. For an actual coarse eigenvalue all these coefficients are nonnegative, as follows directly from the positive operator identities in §3. Form the real symmetric matrix

$$
 H_\mu=\begin{pmatrix}
 1 & \sqrt{k_0(\mu)} & \sqrt{k_1(\mu)}\\
 \sqrt{k_0(\mu)} & \delta_0 & 0\\
 \sqrt{k_1(\mu)} & 0 & \delta_1
 \end{pmatrix}
 \tag{7}
$$

with the row and column of any $k_i(\mu)=0$ deleted (retain the first row and column in every case). Then for every nonzero-flux choice,

$$
 \Sigma_{s,t}
   =\bigcup_{\mu\in\Sigma_{\epsilon,\epsilon}}\sigma(H_\mu)
       \ \cup\ \{\delta_1\}
       \ \cup\ \begin{cases}\{\delta_0\},&\epsilon=-1,\\
                            \varnothing,&\epsilon=+1 .
             \end{cases}
 \tag{8}
$$

This is a recursion of depth at most two from (4). The full spectrum is the closure of (8), not necessarily equal to the set of eigenvalues itself. In particular no continuous spectral measure can live on closure points outside this countable eigenvalue set, even though the full closed spectrum may be uncountable. Formula (8) is obtained by an exact orthogonal direct sum decomposition with finite reducing pieces, not merely a proof of the regular spectral mapping rule.

The mechanism is more general than the ambient connection. At one decimation suppose all side-two cells have the same real flux signs $s$ on their three upright unit triangles and $t$ on their central inverted unit triangle. The coarse connection is the path product along each two-edge side. If that coarse operator has a complete finite-support eigenbasis, then the fine operator does too, regardless of assignments of larger holes. Every finite tower of this kind terminating in an operator with a complete finite-support eigenbasis inherits the property. To retain the infinite-multiplicity conclusion it suffices that the terminal operator has infinite multiplicity for every eigenvalue. This local propagation theorem is proved in §§3–5.

## 3. One decimation: exact residue-free block identities

### 3.1. Geometry and weighted blocks

Partition all fine edges into side-two upright cells, each a copy of $G_1$. In (1) these cells are the smallest cells above unit scale. Distinct side-two cells meet only at old corners; their three midpoints are disjoint and exhaust the new vertices. One can see this inductively from the three-copy construction. The old corners and their coarse side edges, after rescaling by $1/2$ around the origin, form $G_\infty$ again. Each old vertex belongs to $m(a)$ side-two cells, where $m(a)=1$ at the origin and $m(a)=2$ elsewhere. Its degree is $2m(a)$ both in the fine graph and in the coarse graph. Each new vertex has degree four, with two old neighbors and two new neighbors in its own cell. There is no fine edge between two old corners.

Let $\mathcal H_o$ be the old-coordinate space with its degree weight $d(a)=2m(a)$ and $\mathcal H_n$ the new-coordinate space with weight four. In the orthogonal decomposition $\mathcal H_o\oplus\mathcal H_n$,

$$
 L=\begin{pmatrix}I&B\\B^*&D\end{pmatrix}.
 \tag{9}
$$

Here $B$ maps a new vector to the old rows of the fine operator and $B^*$ is the adjoint for these exact weighted measures. The coarse connection $\Omega$ on old corners multiplies the fine connections along their shared cell side, so $\Omega_{a_i,a_j}=\omega_{a_i,b_k}\omega_{b_k,a_j}$ when $b_k$ is the midpoint between them. Denote the coarse magnetic averaging operator by $A_o$ and its Laplacian by $L_o=I-A_o$. It is self-adjoint in the same weighted old space.

We now work with real sign connections. For standard ambient half fluxes, one can choose edge signs $\pm1$ globally, as in §5. Any connection having all cycle holonomies real signs is gauge-equivalent to such a sign connection: choose a spanning tree and gauge its edges to +1; the remaining edge values are cycle holonomies. This also preserves all weighted Hilbert norms. In a one-step lemma one may simply assume the fine connection is real; the same proof with local unit phases adjusted consistently applies to a gauge-equivalent connection.

In each side-two cell, label the corners $a_i$ and the opposite new midpoints $b_i$ for $i=0,1,2$ cyclically. Gauge only these three new vertices so that every edge between two of them has sign $t$. This is possible because the product around their triangle is $t$ and $t^3=t$. Such new-vertex gauges can be chosen independently for each cell, since the new triples are disjoint. The old gauges are untouched and $\Omega$ is unchanged.

The local new block is

$$
 D_{\rm cell}=I-\frac t4(J_3-I_3)
            =\delta_0 P_0+\delta_1P_1,
 \qquad P_0=J_3/3,\quad P_1=I_3-P_0,
 \tag{10}
$$

where $J_3$ is the all-ones matrix. The global $D$ is the direct sum of these blocks, and $P_i$ will also denote the corresponding global orthogonal projections on $\mathcal H_n$. They have finite propagation within each cell. Their two eigenvalues are distinct for $t=\pm1$.

### 3.2. Corner couplings

The two edges from an old corner $a_i$ to its adjacent midpoints $b_{i+1},b_{i-1}$ have signs whose product times the midpoint-midpoint edge sign $t$ equals the upright triangle flux sign $s$. Therefore their product is $\epsilon=st$. There is a local sign $r_{c,i}\in\{\pm1\}$ such that the two signs are $r_{c,i}$ and $\epsilon r_{c,i}$ in this cyclic order. Let $R_c=\operatorname{diag}(r_{c,0},r_{c,1},r_{c,2})$. The local unweighted corner-contribution matrix from midpoints to corners is $R_c M_\epsilon$, where

$$
 (M_+v)_i=v_{i+1}+v_{i-1},\qquad
 (M_-v)_i=v_{i+1}-v_{i-1}.
 \tag{11}
$$

Thus $M_+=J_3-I_3$, and $M_-$ is a real skew cyclic difference matrix. The old contribution to $Bv$ is minus the sum of the corresponding local corner contributions divided by $d(a)$. The reverse old-to-new contribution in $B^*$ has factor $-1/4$, because every new degree is four. This follows either directly from (2) or from weighted adjointness: the old factor multiplied by old measure is -1, as is the new factor multiplied by new measure.

Crucially, for two different corners $a_i,a_j$ of the same cell with common midpoint $b_k$, the coarse edge sign is

$$
 \Omega_{a_i,a_j}=\epsilon r_{c,i}r_{c,j}.
 \tag{12}
$$

Indeed the two selected entries of $M_+$ have product +1, whereas the two selected entries of $M_-$ have product -1, checked in any pair of cyclic rows. The cell gauges on midpoints cancel in the two-edge path product. Formula (12) determines the signs needed in the following operator identities and does not require any global reflection symmetry.

Direct $3\times3$ multiplication gives

$$
 \begin{array}{c|cc}
 &M_\epsilon P_0M_\epsilon^T & M_\epsilon P_1M_\epsilon^T\\ \hline
 \epsilon=+1 &4P_0 &P_1\\
 \epsilon=-1 &0&3P_1
 \end{array}
 \tag{13}
$$

The first row uses eigenvalues 2 and -1 of $J_3-I_3$; the second uses $M_-P_0=0$ and $M_-M_-^T=3I_3-J_3$.

Assemble $BP_iB^*$ across cells. Each old vertex belongs to $m(a)$ cells, giving a factor $m(a)/(4d(a))=1/8$ on the constant local diagonal. Each coarse edge belongs to exactly one cell and the corresponding off-diagonal factor is $1/(4d(a))$ times the entry calculated from (13) conjugated by $R_c$. With (12), this yields the global identities

$$
 \begin{array}{c|cc}
 &BP_0B^*&BP_1B^*\\ \hline
 \epsilon=+1&
 \tfrac16 I+\tfrac13 A_o&
 \tfrac1{12}I-\tfrac1{12}A_o\\[2pt]
 \epsilon=-1&
 0&
 \tfrac14 I+\tfrac14 A_o .
 \end{array}
 \tag{14}
$$

For example, at $\epsilon=+1$ the constant block $4P_0$ has diagonal/off-diagonal $4/3$. Its assembled diagonal is $1/6$, and its off-diagonal is $(1/3)\Omega_{ab}/d(a)$. At $\epsilon=-1$ the plane block $3P_1$ has diagonal 2 and off-diagonal -1. Since (12) has $\epsilon=-1$, the off-diagonal sign is precisely $\Omega_{ab}$ and its assembled coefficient is $1/4$. The remaining entry in (14) is computed identically. This checks the boundary normalization at the origin without a limiting argument; its $m=1,d=2$ gives the same diagonal factor as $m=2,d=4$ in the bulk.

Identities (14) are the key additional structure for spectral type. They are equivalent to the rational residues of the scalar Schur identity in Chen–Guo [1, Proposition 3.1 and Corollary 3.2, Case 1], but here they have been obtained directly at the operator level, with no inverse at a spectral pole. In particular no assumption about an eigenfunction vanishing at a decimation-exceptional energy was made.

### 3.3. Finite reducing subspaces

Suppose the coarse $L_o$ has a complete orthonormal eigenbasis of finite-support vectors $f_j$ with real eigenvalues $\mu_j$. If finite-support eigenfunctions are merely known to span densely, such a basis follows by taking a countable spanning sequence and Gram–Schmidt within each mutually orthogonal eigenspace. For one such vector $f$ of norm one, define

$$
 W_f=\operatorname{span}\{(f,0),(0,P_0B^*f),(0,P_1B^*f)\}.
 \tag{15}
$$

All nonzero displayed generators have finite support: $B^*$ reaches only adjacent cells and $P_i$ acts within each new triple. By (14) the identities $BP_iB^* f=k_i(\mu) f$ hold, with $k_i$ as specified before (7). In particular $\|P_iB^*f\|^2=k_i(\mu)\ge0$. Formula (9) maps $(f,0)$ to $(f,B^*f)$ and maps $(0,P_iB^*f)$ to $(k_i(\mu)f,\delta_iP_iB^*f)$. Thus $W_f$ is invariant under $L$, and since $L$ is self-adjoint it is reducing. In its normalized displayed basis after deleting zero vectors, the matrix is exactly (7).

Different orthonormal $f,g$ produce orthogonal spaces. The old vectors are orthogonal, different planes $P_i$ are orthogonal, and in the same plane

$$
 \langle P_iB^*f,P_iB^*g\rangle
      =\langle f,BP_iB^*g\rangle=k_i(\mu_g)\langle f,g\rangle=0 .
$$

This remains true within a degenerate coarse eigenspace. Each finite $W_f$ has an orthonormal eigenbasis of finite-support vectors of the fine operator, including any eigenvalues coinciding with the poles $\delta_i$ or with zero of a decimation scalar. No exceptional energy has been discarded.

The orthogonal complement of the direct sum of the $W_f$ is precisely

$$
 \{0\}\oplus(K_0\oplus K_1),\qquad
 K_i=\{v\in P_i\mathcal H_n:Bv=0\}.
 \tag{16}
$$

To see both directions, orthogonality to all $(f,0)$ makes the old part zero; orthogonality to all $P_iB^*f$ says $BP_iv=0$, using completeness of the coarse basis. Conversely those conditions imply every orthogonality. Every vector in $K_i$ is an eigenfunction of $L$ at $\delta_i$. The remaining problem is exactly the density of compact vectors in (16), not spectral mapping of the regular component.

## 4. Exceptional sector and signed divergence-free cell flows

### 4.1. Rank-one sector

A vector in $P_0\mathcal H_n$ is constant on each new triple, say with value $h_c$. Its squared norm is $12\sum_c|h_c|^2$. If $\epsilon=-1$, (11) kills every constant vector within its cell and hence $K_0=P_0\mathcal H_n$; individual cells supply a complete finite-support basis at $\delta_0$.

If $\epsilon=+1$, its contribution at old corner $a_i$ in cell $c$ is $2r_{c,i}h_c$. At the origin the constraint $Bv=0$ forces the single incident cell value to zero. At any other old vertex shared by cells $c,c'$, the condition is $r_{c,i}h_c+r_{c',j}h_{c'}=0$, so vanishing propagates across an adjacent cell pair. The cell adjacency graph is connected: inductively the three scaled gasket copies share old corners giving their cell-adjacency links, and the union is connected. Thus the entire vector is zero. One could alternatively use equality of the moduli across an infinite connected graph and square summability. We conclude

$$
 K_0=\begin{cases}0,&\epsilon=+1,\\
                    P_0\mathcal H_n,&\epsilon=-1 .
       \end{cases}
 \tag{17}
$$

### 4.2. Rank-two sector as a signed incidence kernel

For $v$ on the plane $P_1$ in each cell, set its three local corner contributions $g_{c,i}=r_{c,i}(M_\epsilon v_c)_i$. By (13), $M_+$ is minus identity on the sum-zero plane and $M_-$ is invertible on that plane with both singular values $\sqrt3$. Thus this change of coordinates is an invertible cellwise linear transformation with uniform norm and inverse norm (for fixed signs), and it preserves finite support. Its image is exactly

$$
 \sum_i r_{c,i}g_{c,i}=0 \quad\hbox{for every cell }c.
 \tag{18}
$$

The condition $Bv=0$ says additionally that the origin contribution vanishes and that at each shared corner the two cell contributions sum to zero:

$$
 g_{c,i}+g_{c',j}=0.
 \tag{19}
$$

This is because $B$ divides their sum by the same old degree, independent of which cell supplied it.

Let $\mathcal G$ be the cell adjacency graph: one vertex per side-two cell, and one undirected edge for every old corner shared by exactly two cells. A corner not shared by a second cell is only the origin; its contribution is zero. Degrees of $\mathcal G$ are at most three, and it is connected and infinite. Orient every edge once, arbitrarily. For an edge $e:c\to c'$ corresponding to a shared corner, write $r_{c,e},r_{c',e}$ for the local corner signs, and put $y_e=r_{c,e}g_{c,e}$ and $\tau_e=r_{c,e}r_{c',e}$. Then (18),(19) become

$$
 (\operatorname{div}_\tau y)(c)
    =\sum_{e:\,c\to b} y_e
      -\sum_{e:\,b\to c}\tau_e y_e=0 .
 \tag{20}
$$

The transformation is a bounded linear isomorphism between $K_1$ and the signed divergence-free subspace of $\ell^2$ of the unoriented cell edges, using the chosen orientation. Indeed each shared corner has two opposite contributions, so the squared sum of their moduli is $2|y_e|^2$; the remaining corner is zero. The inverse first reconstructs the two corner values by (19) and then uses the invertible plane transformation (11). Thus the question is density of finitely supported solutions of (20).

### 4.3. Recurrence of the cell graph and its sign cover

We give the required energy cutoff construction rather than assuming a random-walk criterion for a modified graph.

For $N\ge1$, let $F_N$ be the finite set of side-two cells contained in the bottom copy $G_N$ in (1). These sets increase, exhaust $\mathcal G$, and can be verified directly from the recursion. The only shared corners through which a cell of $F_N$ can meet an outside cell are the two nonorigin outer corners $2^Ne_1,2^Ne_2$ of $G_N$: the three-copy construction glues at these points only. Each such corner has at most one outside adjacent cell. Hence at most two cell edges leave $F_N$. The boundary edge sets for different $N$ are disjoint, since each boundary edge corresponds to one shared corner and these outer corners are all different for different $N$. Let

$$
 \chi_M(c)=\frac1M\sum_{N=1}^M\mathbf1_{F_N}(c).
 \tag{21}
$$

Each $\chi_M$ lies in $[0,1]$, has finite support, tends pointwise to one, and its energy $\sum_{\{c,c'\}\in E(\mathcal G)}|\chi_M(c)-\chi_M(c')|^2$ is at most $2/M$, because any edge crosses at most one $F_N$ boundary. This is the usual effective recurrence cutoff.

Construct the two-sheeted undirected graph $\widehat{\mathcal G}$ with vertices $(c,\sigma)$, $\sigma\in\{\pm1\}$, and for each oriented base edge $e:c\to c'$ two oriented lifts

$$
 (c,\sigma)\longrightarrow(c',\tau_e\sigma).
 \tag{22}
$$

This graph is locally finite and may have one or two connected components. Pull back (21) to both sheets. It still has finite support, tends pointwise to one, and the energy is twice the base energy, at most $4/M$. Thus each component satisfies the same cutoff property. A signed flow $y$ lifts to the ordinary edge flow $\widehat y$ whose value on (22) is $\sigma y_e$. Its ordinary divergence at $(c,\sigma)$ is exactly $\sigma(\operatorname{div}_\tau y)(c)$ by the incoming-edge sheet sign. This is a bounded norm-equivalent correspondence between the kernel of (20) and the subspace of ordinary divergence-free flows on the cover that are antisymmetric under sheet exchange. It and its inverse both preserve finite support.

### 4.4. Density of finite cycles for a graph with the cutoff property

We record the elementary Hilbert-space fact used here.

**Lemma 2.** Let $\Gamma$ be any locally finite graph of bounded degree that admits finitely supported cutoffs $\chi_M$ with $0\le\chi_M\le1$, $\chi_M\to1$ pointwise, and $\sum_{xy\in E}|\chi_M(x)-\chi_M(y)|^2\to0$. Choose one orientation of each edge and use counting $\ell^2(E)$ with ordinary incidence divergence. Then finitely supported divergence-free flows are dense in its square-summable divergence-free flows. In fact the finite cycle flows span a dense subspace of the latter.

**Proof.** The divergence operator into $\ell^2(V)$ is bounded by bounded degree, so the kernel is closed. Every finite oriented cycle supplies a finite-support divergence-free flow. Suppose $h$ in the kernel is orthogonal to every finite cycle. On each connected component define a potential $p$ by integrating the oriented values of $h$ from a reference vertex along finite paths; all closed path sums are zero because a finite closed walk decomposes into finite cycles with possible immediate reversals. Hence the path integral is independent of path and $h_{xy}=p(y)-p(x)$ in the chosen orientation. We have $\sum_{xy}|p(y)-p(x)|^2<\infty$, and zero divergence gives the harmonic equation at every vertex. Work separately with real and imaginary parts.

For a real $p$, put $T_K(p)=\max(-K,\min(K,p))$. Test the harmonic equation against the finitely supported function $\chi_M T_K(p)$. Summation by parts is a finite sum of incident edges and gives zero for the sum of the products $\nabla p\,\nabla(\chi_M T_K(p))$. Use on each unoriented edge the exact product identity

$$
 \nabla(\chi T)
 =\frac{\chi(x)+\chi(y)}2\nabla T
   +\frac{T(x)+T(y)}2\nabla\chi .
$$

The absolute value of the sum of the second terms multiplied by $\nabla p$ is bounded by $K\|\nabla p\|_2\|\nabla\chi_M\|_2\to0$. The first terms are nonnegative edgewise because $T_K$ is monotone and the cutoffs are nonnegative. Fatou's lemma and pointwise convergence $\chi_M\to1$ give $\sum_{xy}\nabla p\,\nabla T_K(p)=0$. For any fixed edge, choose $K>\max(|p(x)|,|p(y)|)$; its summand is $|\nabla p|^2$, hence zero. Thus $h=0$. The same holds for the imaginary part. Every divergence-free flow orthogonal to the finite-cycle span is zero, proving the lemma. $\square$

Apply this lemma to $\widehat{\mathcal G}$ using (21),(22). The sheet exchange induces a unitary involution $J$ on oriented edge flows, preserving divergence-free flows and finite support (orientations in (22) are chosen compatibly). The projection $(I-J)/2$ onto its antisymmetric subspace maps finite-support divergence-free approximants to finite-support divergence-free approximants. It is contractive, so density holds in the antisymmetric kernel. Inverting the lift and the cellwise transformation in §4.2 establishes

$$
 \overline{K_1\cap\{\text{finite support}\}}=K_1.
 \tag{23}
$$

This proof handles every possible sign configuration of the cell incidence graph, including a nontrivial signed holonomy around its cycles. It does not assume the sign field on the cell graph can be gauged away. That is why the cover argument is needed, rather than simply identifying the exceptional vectors with ordinary cycle currents on the base graph.

### 4.5. Nonzero exceptional multiplicities

For $\epsilon=-1$, (17) gives infinitely many compact vectors at $\delta_0$, one per cell. For both choices of $\epsilon$, $K_1$ has infinite dimension. To see this directly without assuming anything about the signs of finite cycles, take a side-$2^N$ gasket block with $N\ge3$, containing $v=3^{N-1}\ge9$ side-two cells. Exactly three old corners are incident to only one cell in this finite block; every other old corner is shared internally by two cells. Therefore its internal cell adjacency graph has $E=(3v-3)/2>v$ edges, by counting corners with multiplicity. The signed incidence matrix on these internal edges has at most rank $v$, so its kernel is nonzero. Extending such a vector by zero on every edge leaving the block gives a compact solution of (20) on the full cell graph. There are infinitely many pairwise disjoint copies of this finite block in $G_\infty$: for example the copies $G_N+2^ke_1$ for $k\ge N+2$ occur by the recursion (1), with disjoint vertex sets. Their distinct supported kernel vectors are linearly independent and can be normalized orthogonally in $K_1$. Hence $\delta_1$ is always an eigenvalue of infinite multiplicity. This argument only uses a dimension count for finite signed incidence matrices; no claim that each individual geometric cycle is balanced is required.

Now (15),(16),(17),(23) prove the one-step completeness theorem of §2. Every eigenvalue contributed by a nonzero coarse eigenvalue eigenspace of infinite multiplicity has infinite multiplicity, since every orthonormal vector in that space yields an orthogonal copy of the same reduced matrix $H_\mu$. The exception sector contributes exactly the nonzero cases (17) and §4.5. This proves the spectral recursion for one step and shows that all eigenvalues have infinite multiplicity if all coarse eigenvalues do.

## 5. Returning to the standard four fluxes

We show the exact ambient connection and the finite termination without needing any global magnetic spectral assumption.

Let $s,t\in\{\pm1\}$ and $\epsilon=st$. On the entire triangular lattice choose the following real edge signs. For the edge from $(i,j)$ to $(i+1,j)$ in direction $e_1$ choose 1. For the edge from $(i,j)$ to $(i,j+1)$ in direction $e_2$ choose $\epsilon^i$. For the edge from $(i+1,j)$ to $(i,j+1)$ in direction $e_2-e_1$ choose $s\epsilon^i$. Reverse signs are the same because these are real signs. An upright elementary triangle has product $1\cdot s\epsilon^i\cdot\epsilon^i=s$. A downward elementary triangle has product $s\epsilon^i\cdot1\cdot\epsilon^{i+1}=s\epsilon=t$. Thus this prescribes the intended ambient half fluxes. Any other connection on the full triangular lattice with the same elementary face holonomies is gauge-equivalent: its ratio has holonomy one around each triangular face and hence every finite loop, by filling the loop with finitely many elementary triangles (or decomposing into simple cycles). Define a gauge at a vertex by the product of the ratio along a path from a fixed reference; loop triviality guarantees well-definedness. Restricting to the gasket preserves gauge equivalence.

For the restriction of these signs to (1), old corners of side-two cells have even ambient integer coordinates. The coarse signs are path products along two fine edges. Two horizontal edges give 1; two vertical edges from $(2i,2j)$ give $\epsilon^{2i}\epsilon^{2i}=1$. For the diagonal coarse edge from $(2i+2,2j)$ to $(2i,2j+2)$ the two fine diagonal signs are $s\epsilon^{2i+1}$ and $s\epsilon^{2i}$, whose product is $\epsilon$. Thus after scaling by $1/2$ the coarse connection has horizontal and vertical sign 1 and diagonal sign $\epsilon$, with both elementary triangular holonomies $\epsilon$. This is also (3) in the half-flux case. It is gauge-equivalent to the same ambient construction at $(s',t')=(\epsilon,\epsilon)$ (indeed that construction has horizontal and vertical signs 1 and diagonal sign $\epsilon$). A second coarse step multiplies every pair of same-direction signs, producing 1 in all directions. If $\epsilon=+1$ the first step is already zero flux.

Teplyaev's zero-field Theorem 2 [2] supplies the complete finite-support eigenbasis at the terminal step, with spectrum (4) and all eigenvalues of infinite multiplicity. Apply the one-step result of §§3–4 once to the both-half model and once more when necessary to either mixed-half model. This proves the complete finite-support basis assertion of Theorem 1, the exact recursion (8), and its stated multiplicities. The zero-zero model itself is the established prior theorem, not a new case.

For the dynamical consequence, given $u\in\mathcal H$ and $\eta>0$, choose a finite linear combination $u_0$ of the complete finitely supported eigenfunctions with $\|u-u_0\|_{\mathcal H}<\eta$. There is a single finite vertex set containing all supports of these finitely many eigenfunctions, and hence containing the support of $e^{-itL}u_0$ for every $t$. For every $N$ containing that finite set,

$$
 \sup_t\|\mathbf1_{V(G_\infty)\setminus V(G_N)}e^{-itL}u\|_{\mathcal H}
 \le \sup_t\|e^{-itL}(u-u_0)\|_{\mathcal H}<\eta ,
$$

by unitarity. Squaring and exhausting gives (5). This uses no quantitative decay or rate of approximation of an arbitrary packet by the local eigenbasis.

## 6. Larger-hole flux data and the scope of the result

The recursion (1) creates downward holes of increasing side length. A simple closed face boundary in an embedded connected planar finite graph represents one independent cycle, except for the unbounded face; the bounded-face cycles form a basis of the cycle space. This can be proved by taking symmetric differences of the boundaries of all faces inside a simple cycle, and then using the Euler formula for the number of bounded faces (or independence by examining a face in the boundary of any nonempty finite union). For the finite gasket $G_N$, the number of independent cycles is $|E|-|V|+1=(3^{N+1}-1)/2$. Of these, $3^N$ are upright unit triangles, and only $3^{N-1}$ are downward unit triangles, for $N\ge1$. The missing count is $(3^{N-1}-1)/2$, precisely the downward holes of larger sizes. For $N\ge2$ this is positive.

In the full one-sided infinite gasket, every finite cycle is in a finite $G_N$. The increasing construction adds bounded faces but does not subdivide the interiors of earlier removed holes. Consequently arbitrary real holonomy signs can be assigned to the bounded-face cycles consistently across all levels by extending their cycle-space character. More concretely choose a spanning tree of the infinite locally finite connected graph, fix all tree-edge signs to +1 and choose non-tree edge signs to realize the desired character on their fundamental cycles (finite paths in the tree close every such cycle). The prescribed bounded-face signs determine that character because every finite cycle is a finite sum of face cycles. This gives a global connection with those signs.

For instance choose all bounded-face signs +1 except one particular downward hole of side length two with sign -1. This graph connection has exactly the same surviving upright and downward unit-triangle holonomies as the zero-field connection, while its larger-hole cycle sign differs. They are not gauge-equivalent, since a gauge leaves every cycle holonomy invariant. Thus a prescription solely of the surviving unit triangles cannot define a unique gauge class even at zero or half flux. Adding the ambient extension convention or the actual coarse holonomies resolves the ambiguity.

Our proof applies to the ambient uniform elementary triangle flux interpretation of Chen–Guo's two-parameter family, and to any real connection having a finite tower of uniform local half-flux cell signs and a terminal coarse compact eigenbasis, as specified before §3. It does not prove or disprove completeness when one independently varies arbitrarily large-hole signs while holding the surviving unit triangles fixed. That more general family no longer has the fixed two-parameter flux recursion (3), and its spectral-type classification is a separate question. The negative opposite-flux example of He [3] in the ambient setting also precludes extrapolating our compact basis theorem to all complex flux parameters.

## References and source scope

[1] J. P. Chen and R. Guo, Spectral decimation of the magnetic Laplacian on the Sierpiński gasket: Solving the Hofstadter–Sierpiński butterfly, Communications in Mathematical Physics 380 (2020), 187–243, arXiv:1909.05662, https://arxiv.org/abs/1909.05662. The source finite-graph spectral decimation, half-flux rational mappings, eigenvalue multiplicities and spectral-set results are prior. Their Corollary 1.3 explicitly also states pure-point type and infinite multiplicities in the half-flux models; those claims are prior. Definition 1.2 and Proposition 3.3 are interpreted together with the explicit ambient convention in §5. The precise first question of §6 is the finite-support completeness problem; this is the problem addressed here in the four highlighted standard flux models. We do not claim the unrestricted magnetic spectral decimation or unrestricted Hofstadter–Sierpiński spectral set problem as new.

[2] A. Teplyaev, Spectral Analysis on Infinite Sierpiński Gaskets, Journal of Functional Analysis 159 (1998), 537–567, DOI:10.1006/jfan.1998.3297. Theorem 2, p.549 is the discrete lattice pure-point and complete finite-support eigenfunction theorem used once at zero field. Direct publisher paper https://www.sciencedirect.com/science/article/pii/S0022123698932979, Theorem 2 indexed at PDF p.13; the subsequent proof explicitly distinguishes the one-sided-boundary case. The zero-field case, point spectrum (4), and infinite multiplicity are credited to this theorem. The nonzero field propagation proof here does not rely on unproved compact-continuum analogues.

[3] Z. He, Finite-support obstructions and exceptional Julia points for magnetic gasket decimation, World Research State WRS-P003957, version 1, https://worldresearchstate.com/research/papers/WRS-P003957/v/1/paper.pdf. Theorem 1 proves absence of every finite-support eigenfunction for an opposite-flux directional connection having transcendental unit-triangle holonomy; Section 4 explicitly says it leaves completeness at zero and half fluxes open. Theorem 2 treats a different question about an exceptional Julia point. The present proof concerns the positive half-flux spectral-type theorem and is not the first result about the general source questions.

[4] The combinatorial spectral-decimation and classical finite-energy harmonic/recurrence principles used here are standard; our explicit weighted identities (14), finite reducing pieces (15), and signed cell-flow representation with the cutoff proof supply the actual argument at the previously exceptional sectors. The full claim concerns the bounded discrete magnetic Laplacian, not the continuum Laplacian on the compact gasket or a limit of renormalized magnetic forms.


## Reproducibility and independent audit

The complete proof, including the weighted origin case, finite reducing subspaces, exceptional signed incidence cover, recurrence cutoff, multiplicity count and flux-convention restriction, was independently reconstructed in a separate mathematical review. The illustrative exact-arithmetic script `GasketHalfFluxDiagnostic-20270101.py` verifies (14) at all four sign pairs and three finite levels using exact rational matrices, finds nonzero exceptional-plane kernels in the third level and extends a compact eigenfunction by zero to the fourth level. All assertions pass; the corresponding output is `GasketHalfFluxDiagnostic-20270101.txt`. The diagnostic is not used in the infinite-volume proof. Source arithmetic is SHA-256 `1da19563f1fad042512fb28b0e8bc212ed6b84ccbffe8c398cda9f581f8b6048`; output SHA-256 `79357bc15b67dd63452da418209590ed055a5087aed98fb31a5b5d911a1df690`.
