# Resolving classical sectors with reversible probe responses

**Candidate classification.** In the two-copy setting of four.md, family separation forces $K$ to be a finite direct sum of complex positive semidefinite matrix cones. The budget is the sum of the traces. At least one summand must have matrix size at least two. Conversely each such system admits a model satisfying all those conditions. Indecomposability and the single-generator condition are both unnecessary for this direct-sum conclusion.

The distinction matters. An invariant classical label can control a continuous rotation of another sector even though it cannot itself be continuously changed. One cannot assume injectivity of both conditional-response projections on the full system. We use the mixed-edge calculation in complete.md only after restricting to sector pairs.

## 1. Restricting the dynamics

Split $K$ repeatedly as a direct sum until the factors $K_i\subset V_i$ are indecomposable. The procedure terminates by finite dimension. Write $u_i=u|_{V_i}$, $U_i=\ker u_i$. Each pure normalized state lies in just one sector. A continuous path of cone automorphisms from the identity preserves each $V_i$, since the normalized extreme rays stay in the disjoint compact normalized sectors and span. This applies to $H$. It also applies to the exponentials of the conditioned blocks $(I\otimes b)X(\,\cdot\,\otimes y)$ of any joint generator $X$, as shown in Section 2 of four.md, and to the analogous blocks on the other side. Since $b,y$ span, every $X$ preserves $V_i\otimes V_j$ for every pair. Consequently the connected joint group preserves every such block.

Let $H_i$ be the compact connected image of $H$ on $V_i$ and $\mathfrak h_i$ its Lie algebra. The image of the connected joint group on each block is compact and contains independent local actions $H_i\times H_j$. The joint set intersected with that block contains all normalized sector products and has the required positivity, since sector tests extend by zero. Its conditional marginal generators are restrictions of the original ones with preparations in sectors $i,j$. Thus marginal control holds for each block. No independent control of two different sectors on a single copy is assumed.

On each block subtract the local generators as in Section 3 of four.md. Call the remaining invariant space $\mathfrak m_{ij}$, with response maps
$$
M_{ij}:\mathfrak m_{ij}\to U_i^*\otimes\mathfrak h_j,\qquad
N_{ij}:\mathfrak m_{ij}\to \mathfrak h_i\otimes U_j^*.
$$
Both are injective by the pure-ray eigenspace argument of Section 1 of complete.md, applied to the corresponding indecomposable source. For any fixed $i$, the response functionals in $M_{ij}$ pooled over all $j$ span $U_i^*$. Indeed a vector $v\in U_i$ invisible to all these responses would be invisible on every possible probe sector to the original generators. Local subtraction changes no response to $v$. This contradicts separation unless $v=0$.

By injection into the target of $N_{ij}$, every detected first-site irreducible type belongs to the adjoint of $\mathfrak h_i$. Pooling gives this conclusion on all $U_i$. Its faithfulness forces the Lie algebra center to vanish. Thus $U_i$ consists of copies of the simple adjoints, each occurring at least once, and has no trivial summands. A sector with $\mathfrak h_i=0$ is consequently a ray.

## 2. What one mixed edge permits

Fix an individual sector pair. Sections 1–3 of complete.md apply to the simple ideals that actually participate in mixed summands. In particular two edges cannot share an ideal, by the same Jacobi argument. A perfect matching is not needed. Unmatched local ideals commute with every mixed edge. Each edge gives a compact simple ideal
$$
\mathfrak l=\mathfrak a\oplus\mathfrak b\oplus(\mathfrak a\otimes\mathfrak b),
\qquad \mathfrak a=\mathfrak{su}(p),\quad \mathfrak b=\mathfrak{su}(q)
$$
with $p,q\ge2$ and mixed multiplicity one. The joint Cartan centralizer is abelian here even for rank-one factors. The local bracket projections vanish on commuting pairs and the mixed projection on Cartans would require two symmetric products and an alternating map on the one-dimensional multiplicity space. Hence its rank is $pq-1$. Its dimension is $(pq)^2-1$, so equality in the compact simple dimension bound gives $\mathfrak l=\mathfrak{su}(pq)$ up to the standard low-rank identifications.

Let $F$ be its complex defining representation. Write $A,B$ for the complexified adjoints of the two local ideals, using products for exterior tensor products of modules of distinct factors. On restriction,
$$
\operatorname{End}(F)=1+A+B+AB .
$$
The scalar commutant shows $F$ is irreducible for the pair, hence a tensor product $F_a\otimes F_b$. Taking $\mathfrak b$-invariants gives $\operatorname{End}(F_a)=1+A$ and likewise $\operatorname{End}(F_b)=1+B$. The factors have dimensions $p,q$, and each simple algebra maps onto all traceless skew-Hermitian matrices of its factor by dimension and faithfulness. This proves the usual tensor embedding up to choices of local identifications.

Take the complexification of the subspace of $V_i\otimes V_j$ fixed by all other local ideals. It is an $\mathfrak l$-module since those ideals commute with $\mathfrak l$. Its restriction is
$$
(1+sA)(1+tB)
$$
where $s,t\ge1$ are the multiplicities of the two active adjoints in $U_i,U_j$. We now show $s=t=1$.

## 3. A short branching argument

Set $n=pq$. Use the standard highest-weight description of $\mathfrak{sl}_n$ [1]. Each irreducible constituent has highest weight $\sum_{k=1}^{n-1} c_k\omega_k$ with nonnegative integral coefficients. For a decreasing traceless diagonal the fundamental weight $\omega_k$ sums the first $k$ entries. Evaluate on the diagonal $(1,0,\ldots,0,-1)$ of the first factor tensored with $I_q$, sorted by a permutation. Its largest eigenvalue in the constituent is at most two because the only local types are adjoint and trivial. The weight bound and the analogous bound for the other factor therefore give
$$
\sum_k c_k\min(k,n-k,\max(p,q))\le2 .
$$
Indeed the sorted list has $q$ ones, $q$ minus ones and the remaining zeros, or the corresponding multiplicities $p$ for the other factor.

For $\max(p,q)\ge3$, this leaves only the trivial and adjoint modules, the defining module, its second symmetric and exterior powers, and their duals. The simply connected local groups have centers acting trivially on every allowed local type. A central scalar of order at least three on the larger local defining factor rules out the defining module and both second powers, including their duals. Thus only trivial and adjoint remain. Their restrictions force $s=t=st$, hence $s=t=1$.

When $p=q=2$ the inequality gives the same list since $n=4$. The defining representation is excluded by the center. The exterior square restricts to $A+B$, and the symmetric square and its dual each restrict to $1+AB$ by the elementary tensor-square identities. The local scalar multiplicity is one, so the multiplicity $st$ of $AB$ is at most two, allowing one adjoint and at most one symmetric square or dual. Also $s=t$ since the adjoint and exterior square each contribute equally to the two single adjoints. Hence again $s=t=1$.

## 4. Returning to the state cones

Every local simple ideal occurs in a mixed edge for at least one partner sector by pooled separation. Consequently $U_i$ is precisely the adjoint module of $\mathfrak h_i$ for every non-ray sector. The conditioned blocks used to prove the spanning property at the dual unit in Section 2 of four.md are available on $V_i$ by pooling the partner sectors. Sections 5 and 6 there apply separately to each such cone, since they require only that spanning property and the adjoint identity. In the Lorentz case, the kernel argument of Section 4 there uses one mixed edge with any partner. The proof uses the ball property only for the source and needs a nonzero partner rotation. This gives the complex two-by-two cone. We obtain the claimed direct sum. If every sector were a ray the connected local Lie algebra would vanish and separation would be impossible.

Conversely equip the direct sum with ordinary quantum states in each sector and ordinary quantum joint states in each ordered pair of sectors, with independent block unitary conjugations and total trace normalization. Given a nonzero difference $v$, some sector component $v_i$ has $\operatorname{tr}(D v_i)\ne0$ for a Hermitian $D$. Choose a probe sector of dimension at least two, a nonscalar Hermitian $B$ on it and joint Hamiltonian $D\otimes B$ only on this pair of sectors. The response on a probe $\sigma$ there equals $-i\operatorname{tr}(D v_i)[B,\sigma]$, nonzero for some $\sigma$. This proves family separation and the other operational assumptions follow from the block structure.

A unique invariant normalized state under connected local controls excludes multiple sectors, since averaging a state from each sector would give distinct invariant states. The single-sector conclusion also applies to a family of interactions with zero first-order probe change for equal inputs, $M_X(x)x=0$, if the compact closure of the local controls generated by their probe responses has a unique common invariant state. Polarizing this quadratic identity gives $M_X(x)v=-M_X(v)x$ on $V$, by homogeneity and the open positive cone. A vector $v\in\ker u$ invisible to all such probes is therefore fixed by all those controls. Perturbing an averaged interior invariant state by small multiples of $v$ contradicts uniqueness unless $v=0$. This proves separation in that setting. The argument is related to the collision-model state-generator correspondence of Giannelli and Chiribella [2], under different dynamical assumptions.

[1] P. Etingof, [Lie Groups and Lie Algebras I and II](https://ocw.mit.edu/courses/18-755-lie-groups-and-lie-algebras-ii-spring-2024/mit18_755_s24_lec_full.pdf#page=146), on highest weights and fundamental representations of type A.

[2] L. Giannelli and G. Chiribella, [Information-theoretic derivation of energy, speed bounds, and quantum theory](https://arxiv.org/pdf/2403.13223), main-text Theorem 2 and supplementary Theorem 7. Their dynamics from informational nonequilibrium assumption uses a stationary universal collision model. The last paragraph here uses a family and only the marginal derivative on equal inputs.

The sector proof is a research draft. Its representation argument uses established highest-weight and compact Lie classification results. No claim of priority or independent peer review is made.
