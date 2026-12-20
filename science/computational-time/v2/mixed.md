# Mixed wire dimensions. Where reversible correlations can occur

**Extension to the accompanying dimension theorem.** Keep its two operational assumptions, allowing arbitrary dimensions $d_i\ge2$ together. Write $N$ for wires with $d_i\ne3$ and $Q$ for those with $d_i=3$. Call the latter three-ball wires. No particular quantum composite is assumed.

**Claim.** Every reversible gate is a product of an action on the three-ball sector and a permutation of equal-dimensional wires in $N$ followed by individual orthogonals. This describes the linear action. It does not require that the factors can be separately implemented. In particular no wire in $N$ can participate in a reversible correlating gate, even with three-ball auxiliaries. We make no assertion about the classification of the gates inside $Q$.

Only the mixed case $N,Q\ne\varnothing$ needs proof. Use the spaces, tangent constraint (1), trace identity (2), pure marginal rule and compact group $G$ of the dimension theorem.

## 1. Connected gates

The local argument in §§1–3 of the dimension theorem excludes $B$ terms at every wire in $N$ regardless of all other dimensions. In particular the trace identity used for $G_2$ holds with three-ball factors as well. On each wire in $Q$ independent $\mathrm{SO}(3)$ is available in $G^\circ$, since this is the only connected sphere-transitive subgroup in dimension three. Write $A_v$ for the extension of $z\mapsto v\times z$ to the scalar and vector space on such a wire.

Fix $X\in\mathfrak g$. On each three-ball wire independently apply either full local conjugation averaging or averaging about a unit axis $v_j$ minus full averaging. The first retains $I$ only. The second projects the $A$ and $B$ coefficients to the chosen axis, since both transform as the standard vector. These projections preserve $\mathfrak g$. As each axis runs over an orthonormal basis, summing the three axis projections and the full average gives the identity on that wire's tangent space.

For any nonempty set $J\subseteq Q$ of axis projections, the resulting generator, omitting identity factors outside $J$, is
$$
 Y=\sum_{T\subseteq J} C_T\otimes\bigotimes_{j\in J}
 \begin{cases}
 A_{v_j},& j\in T,\\
 B_{v_j},& j\notin T .
 \end{cases}
$$
Each $C_T$ on $N$ uses only identity and spatial skew terms. Thus for the normalization row $f_N$, $f_N C_T$ is scalar times $f_N$. In particular $f_N C_\varnothing=0$ by normalization of $Y$, since each $A$ has zero scalar row and each $B_{v_j}$ has nonzero scalar row.

Fix $j\in J$ and freeze every other active wire $k$ at $p_k=(1,v_k)$. This defines an invariant subspace since $A_{v_k}p_k=0$ and $B_{v_k}p_k=p_k$. On it the generator is
$$
 C_\varnothing\otimes B_{v_j}+C_{\{j\}}\otimes A_{v_j}.
$$
The marginal on $j$ rotates autonomously by the second term. Start this wire at a unit $x\perp v_j$ and $N$ in any product state $b$. Throughout the evolution the marginal remains pure and perpendicular to $v_j$ in its vector part. By the pure marginal rule the whole output has zero projection on the spatial direction $v_j$ there. Its derivative in that direction is $C_\varnothing b$. Hence $C_\varnothing=0$.

Reassembling the projections, every term with nonempty three-ball support contains a three-ball skew and contributes zero to any one-wire marginal in $N$. The terms with empty support use only identities and skews on $N$. The all-identity coefficient vanishes by normalization. Each marginal in $N$ therefore evolves autonomously by a rotation. This holds for every generator and hence throughout $G^\circ$.

**Factorization principle.** If an invertible map sends each marginal in $N$ to an orthogonal transform of itself, remove these rotations algebraically. For any product $p$ of pure states in $N$ and product state $b$ on $Q$, the adjusted output on $p\otimes b$ has the form $p\otimes b'$ by purity. Since such $b$ span, every block of the map in a basis of the three-ball sector sends every $p$ to a multiple of itself. The multiplier is continuous in $p$ and belongs to the finite real spectrum of that block. These $p$ form a connected spanning set, so each block is scalar. This proves factorization. It applies equally after algebraically removing a permutation.

Consequently $G^\circ$ is contained in a product of independent rotation groups on $N$ and a linear group on $Q$. The factorization is unique by normalization and the action on each marginal. In particular the projections to these group factors are homomorphisms. The factor on $Q$ acts on the projected marginal state space there, and its induced representation contains all local $\mathrm{SO}(3)$ actions.

## 2. A disconnected gate cannot exchange a wire in N with a subsystem of Q

Let $g\in G$, and take the weight-$0,\pm1$ circle on any $i\in N$ used in §4 of the dimension theorem. Its conjugate acts on a single factor of the above product, where the whole of $Q$ counts as one factor. Indeed each nontrivial factor contributes at least one to the largest weight. The same factor works for all conjugates of the original circle by the connected local $H_i$. Their closed generated group has fixed space $F_i$, the subspace with wire $i$ scalar. Suppose the target factor is $Q$, with $m=|Q|$. The conjugated fixed space has dimension fraction $1/(1+d_i)$ but is a full tensor product of all $N$ with a subspace of a $4^m$-dimensional space. Thus $1+d_i$ divides $4^m$ and $d_i$ is odd, at least seven.

The projection of $G^\circ$ to rotations on $i$ is connected compact and sphere-transitive. Its Lie algebra is simple, by the list in [2] of the dimension theorem. The possibilities are $\mathfrak{so}(d_i)$ or, in dimension seven, $\mathfrak g_2$. The Lie ideal generated in $\mathfrak g$ by the original circle is supported solely on $i$ because of connected factorization. Its projection is a nonzero ideal of that simple algebra, so it is the entire local algebra on $i$. Its fixed space is again $F_i$. By conjugation we obtain a Lie ideal $\mathfrak h$ supported wholly on $Q$, with fixed-space dimension fraction $1/(1+d_i)$.

Write $\mathfrak k_j=\mathfrak{so}(3)_j$ for each three-ball wire. Let $J$ consist of the $j$ with $[\mathfrak h,\mathfrak k_j]\ne0$. We claim
$$
 \mathfrak k_j\subseteq\mathfrak h\quad(j\in J).
$$
Indeed if $\mathfrak h$ were orthogonal to $\mathfrak k_j$ for the invariant inner product $-\operatorname{tr}(XY)$, the bracket would lie in $\mathfrak h$ and be orthogonal to it by invariance and the ideal property. Hence for $j\in J$ the orthogonal projection of $\mathfrak k_j$ to $\mathfrak h$ is nonzero. It intertwines the local $\mathrm{SO}(3)^m$ action. In generators supported only on $Q$ there is precisely one copy of this irreducible representation. To see this, average the other three-ball wires. Their tangent invariants are only identities. On wire $j$ the two possible vector copies are $A$ and $B$, and normalization excludes a lone $B$. Thus the nonzero image is precisely $\mathfrak k_j$. This proves the claim.

For $j\notin J$ the entire ideal commutes with local rotations there, so it uses only the identity at that position, again by (1). It follows that its fixed space has dimension fraction exactly $4^{-k}$ where $k=|J|$. It contains all tensors with scalar positions on the active wires by normalization of the infinitesimal action on the all-scalar vector, and the local subalgebras force the reverse inclusion. For clarity, the all-scalar state is fixed throughout $G$: averaging a normalized state over the compact group gives an invariant state and local transitivity leaves only the all-scalar normalized vector.

Thus $d_i+1=4^k$, forcing $k\ge2$ and $d_i\ge15$. The original simple algebra must then be $\mathfrak{so}(d_i)$. On the other hand each active three-ball tangent space has dimension $1+3+3=7$. Consequently
$$
 \dim\mathfrak h=\frac{(4^k-1)(4^k-2)}{2}>7^k\ \ge\dim\mathfrak h,
$$
an impossibility. The strict inequality holds at $k=2$, and increasing $k$ multiplies its left side by more than sixteen. This rules out $Q$ as the target.

## 3. Conclusion

Every wire in $N$ therefore has a target in $N$. The inverse-inclusion argument of §4 of the dimension theorem gives $gF_i=F_j$ for a permutation preserving dimensions. The same averaging argument intertwines the one-wire depolarization projections. The intersection of these fixed sectors, with all wires in $N$ scalar and $Q$ unrestricted, is preserved by $g$. A nontrivial local rotation circle on a three-ball wire acts nontrivially on this intersection, so its conjugate still does. Its maximum weight is one. It therefore acts only on $Q$. These circles generate the local three-ball rotations, whose conjugate group thus acts only on $Q$ and still has a one-dimensional fixed space there by the restriction to the intersection. Its averaging projection replaces all of $Q$ by the normalized scalar state, since it preserves normalization and fixes that state.

Combining this averaging projection with the projections on all but one of the wires in $N$ shows that $g$ intertwines the individual marginal projections on $N$ up to the permutation. Each induced marginal map is an affine bijection of balls and hence orthogonal on their vector parts. The factorization principle of §1 now proves the claim.
