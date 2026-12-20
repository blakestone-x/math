# Which wires can interact when the dimensions differ?

## Statement and inputs

Use the finite ball-wire model in [heterogeneous.md](heterogeneous.md). Each wire has a normalized Euclidean ball of dimension $d_i\ge2$, every sharp binary direction test, and independently available compact connected controls transitive on the sphere. The joint compact convex state space contains all product preparations. Product probabilities are positive or zero, normalized, nonsignaling and determine the state. Reversible affine gates form a group. Denote its compact closure by $G$. Write $Q=\{i:d_i=3\}$, $N=\{i:d_i\ne3\}$. Call $Q$ the qubit wires, referring only to their individual balls. No quantum joint state space is postulated.

**Claim.** Every $g\in G$ acts as a permutation of equal-dimensional wires of $N$, an orthogonal transformation on each of them, and a single reversible linear action on the joint marginal of $Q$. The action on the full tensor space is the corresponding tensor product followed by the permutation. The qubit part need not be classified, and none of the individual factors is asserted to be separately available. Consequently a reversible gate producing correlations from a product must involve at least two three-dimensional wires, and can create those correlations only within that collection.

The case $Q=\varnothing$ is the preceding theorem and $N=\varnothing$ is immediate. Suppose both sets are nonempty. Put $V_i=\mathbb R e_i\oplus U_i$ with $U_i=\mathbb R^{d_i}$, $V=\bigotimes_i V_i$ and $W=\bigotimes_{j\in Q}V_j$. All scalar vectors are normalized. Denote the all-scalar vector of $V$ by $e$. Every element of $G$ fixes $e$, since averaging a normalized state over $G$ produces an invariant vector and independent transitive controls leave only the scalar line fixed.

We use three local results from Sections 1–3 of the preceding proof.

1. A pure marginal on one wire forces product factorization across that wire.
2. The Lie algebra $\mathfrak g$ is contained in $\bigotimes_i\mathcal T_i$, where $\mathcal T_i$ is spanned by the identity, the spatial skews $\operatorname{diag}(0,a)$ and the symmetric scalar–spatial mixed blocks $B_v$ defined there.
3. A mixed block at wire $i$ is impossible when $i\in N$. The proof of this statement uses the sphere-action classification on the distinguished wire only. The trace identity on the other wires and all probability arguments remain valid for $d_j=3$.

Each control group on $j\in Q$ is $\mathrm{SO}(3)$. A proper Lie subalgebra of $\mathfrak{so}(3)$ has dimension at most one by the cross product description, insufficient for transitivity.

## 1. The connected component cannot couple a nonqubit to the qubit block

By input 3, the connected group preserves each sector specified by precisely which wires of $N$ have spatial factors. Their sector projections commute with the group. Fix $i\in N$ and restrict to the invariant sum of the sectors with none or just $i$ spatial in $N$. Suppressing fixed scalar factors identifies this space with $V_i\otimes W$. Let $\mathfrak l$ denote the image of $\mathfrak g$ on it. Each generator has the form
$$
Y=I\otimes K+\sum_\alpha A_\alpha\otimes R_\alpha,\qquad
A_\alpha=\operatorname{diag}(0,a_\alpha),\qquad
-\operatorname{tr}(a_\alpha a_\beta)=\delta_{\alpha\beta}.
$$
Here the $a_\alpha$ are a basis of spatial skews. Restriction to $e_i\otimes W$ gives the representation $Y\mapsto K$, the same qubit action for each choice of $i$.

Average an inner product on $U_i\otimes W$ over $G^\circ$. Its matrix has the form $I_{U_i}\otimes D'$ with $D'$ positive definite. To see this, independent qubit rotations split $W$ into sectors $T_S$ for $S\subseteq Q$, with spatial factors exactly on $S$. Each sector is absolutely irreducible and distinct, being an external tensor product of the trivial and standard real $\mathrm{SO}(3)$ modules. Equivalently the commutant on a single qubit wire is scalar on each of its two summands, with no off-diagonal blocks, and taking this commutant one wire at a time leaves only sector scalars on $W$. Thus the metric has one symmetric matrix on $U_i$ per sector. Each is scalar by transitivity of the controls on $i$. Invariance under $Y$ on the spatial sector now gives
$$
D'K+K^\mathsf T D'=0,\qquad
D'R_\alpha=R_\alpha^\mathsf T D'
$$
by linear independence of the identity and the $a_\alpha$.

On $\mathfrak l$ consider the symmetric form defined by polarizing
$$
 b(Y,Y)=-\frac{\operatorname{tr}(Y^2)}{d_i+1}
              +\operatorname{tr}(K^2)
         =\frac{\sum_\alpha\operatorname{tr}(R_\alpha^2)}{d_i+1}.
$$
The first expression is invariant under the adjoint action because both traces are taken in representations. The second follows by expansion and skew orthonormality. It is nonnegative because the $R_\alpha$ are self-adjoint in the positive metric $D'$. Its radical is precisely the set where all $R_\alpha=0$. This is an ideal by invariance, and contains the independent qubit rotations.

The orthogonal complement of this ideal with respect to the invariant positive definite form $-\operatorname{tr}(YZ)$ on the compact matrix Lie algebra $\mathfrak l$ is another ideal. The two ideals commute, since their bracket belongs to their zero intersection. In particular the complementary ideal commutes with every independent qubit rotation. By input 2, on each qubit its coefficients belong to $\mathcal T_j$. Only the identity there commutes with every rotation, since neither a nonzero spatial skew nor a nonzero vector is invariant. Hence the complementary ideal acts only on $i$, apart from a possible global scalar which vanishes by normalization. This proves the decomposition into an action on $W$ and a local rotation generator on $i$.

Exponentiation and generation of the connected group by exponentials show that the marginal of each $i\in N$ transforms orthogonally, and that the marginal on $Q$ evolves by a common invertible map $T$ independent of the input on $N$. Indeed evaluation of either marginal discards every sector outside the restricted sum just analyzed. On a pure product input every nonqubit marginal stays pure. Input 1 therefore gives exactly the tensor product of the transformed nonqubit states and the transformed qubit marginal. Pure products span $V$. Thus
$$
G^\circ\ \subseteq\
\left(\prod_{i\in N}\mathrm{SO}(d_i)\right)\times \mathrm{GL}(W)
$$
in the tensor representation, where the factor on $W$ preserves its normalized marginal state space, fixes its scalar vector and respects normalization. The displayed projections are genuine representations, recovered by restricting to the single-wire sectors and the all-nonqubits-scalar sector. This assertion does not assume independent implementation of the factors.

## 2. A disconnected gate cannot move a nonqubit into the qubit block

Regard the target as separate blocks, one for each wire of $N$ and one for all of $Q$. For each source wire $r$, take a circle of its connected controls with weights in $\{0,1,-1\}$ and largest weight one, as in Section 4 of [heterogeneous.md](heterogeneous.md). Let $L_r$ be the closed subgroup generated by conjugating this circle by the local controls $H_r$. Its fixed space on $V_r$ is exactly the scalar line. Indeed the fixed spatial subspace is invariant under $H_r$, and it cannot be all of $U_r$.

Fix any $g\in G$. Conjugation takes the circle into $G^\circ$ and hence into the block product from Section 1. Each projection is a real circle representation with integer weights. Its largest weight is at least one if it is nontrivial. Tensor products add largest weights, so only one block can be active. The same block must serve all circle conjugates by $H_r$, since their nonzero infinitesimal generators vary continuously in the disjoint punctured single-block Lie subspaces and $H_r$ is connected. Thus $gL_rg^{-1}$ acts entirely in a single block.

Write $W_i$ for the singleton spatial sector $U_i$ with all other factors scalar. The common fixed space of every $L_r$ is $\mathbb R e$, and omitting $L_i$ enlarges it to $\mathbb R e\oplus W_i$. The same statements after conjugation hold with $gW_i$. Since the conjugated groups each act on just one block, their common fixed space is the tensor product of the common fixed spaces within each block. Therefore each block has only its scalar line fixed by all its assigned groups. Omitting $gL_ig^{-1}$ can enlarge the fixed space only on its assigned block. In particular $gW_i$ is entirely within that block with all other factors scalar and has zero normalization.

For $i\in N$, $W_i$ and its marginal projection $P_i$ onto $\mathbb R e\oplus W_i$ are invariant and equivariant, respectively, under $G^\circ$ by Section 1. Thus $gW_i$ and $P=gP_i g^{-1}$ have the same properties. If the assigned block is a wire $j\in N$, irreducibility under its independent controls forces $gW_i=W_j$. We show that the alternative assignment to $Q$ is impossible.

Suppose $gW_i$ lies in $W$. By independent qubit rotations it is a sum of distinct nonempty sectors $T_S$, with $S\ne\varnothing$. Indeed the commuting projections onto spatial or scalar factors on each qubit are obtained from single-wire rotation averages and their complements, and each resulting sector is irreducible. The restriction of $P$ to $W$ therefore selects the scalar and exactly these sectors, since it commutes with all independent qubit rotations and is a projection onto that image.

The physical states in $\mathbb R e\oplus gW_i$ form a centered ellipsoid in the normalization plane. They are exactly the image under $g$ of the single-wire ball with the other wires maximally mixed. By invariance under independent qubit rotations, its inequality for the selected spatial components $z_S$ has the form
$$
\sum_{S} c_S\|z_S\|_2^2\le1,\qquad c_S>0
$$
using the Euclidean tensor norm. In fact every $c_S=1$. For a selected $S$ and unit vectors $x_j$, the single correlation $\bigotimes_{j\in S}x_j$ with all other nonscalar sectors zero is attainable. Average the product states with spatial vectors $\pm x_j$ on $S$ uniformly over sign choices of positive total parity and use scalar states elsewhere. No larger multiple is possible, since the expectation of the product of the binary outcomes in those directions has absolute value at most one.

The projection $P$ sends physical states to physical states because $P_i$ does so by product preparation. Take a pure product on the qubits and all other factors scalar. Every selected correlation in its projection by $P$ has norm one. The ellipsoid inequality implies exactly one selected support $S$.

For $|S|\ge2$ the connected group cannot be transitive on the unit sphere of $T_S$. Compress each generator to this invariant sector. By input 2 it is a sum of products of identities and spatial skews on $S$. All terms with a mixed factor there vanish in the compression. The group action preserves the Euclidean unit ball on this sector, so each compressed generator is skew. Antisymmetrizing its expansion leaves only products with an odd number of spatial skews. At a unit simple tensor $\bigotimes_{j\in S} x_j$, replace precisely two factors by perpendicular unit vectors to obtain a nonzero tangent vector. This vector is orthogonal to the image of the original tensor under every such generator, because a nonzero pairing would require skews on precisely the two replaced sites. Hence the Lie orbit tangent space is proper. This contradicts transitivity of $gH_i g^{-1}\subseteq G^\circ$ on the same sphere, inherited from the original $i$-ball. If $|S|=1$, then $d_i=3$, also a contradiction.

## 3. Factorization of all gates

The distinct $W_i$ for $i\in N$ therefore permute among themselves under $g$, preserving dimensions. The conjugate of $L_i$ acts only on its assigned target wire $j$ and has no spatial fixed vector there because $gW_i=W_j$. Haar averaging intertwines the projections that replace wire $i$ and wire $j$ by their scalar coordinates. Their product over $N$ discards all nonqubits and commutes with $g$.

Each nonqubit marginal depends only on its corresponding input marginal. Indeed $gP_i g^{-1}$ commutes with independent local controls on every wire, takes values in $\mathbb R e\oplus W_j$ and is the identity there. Averaging over the other independent controls on its input leaves the output unchanged and reduces its input to that very subspace. Thus $gP_i g^{-1}=P_j$. The corresponding ball map is orthogonal on its spatial coordinates. The action on the qubit marginal is invertible, with inverse obtained from $g^{-1}$. Pure product inputs now retain every nonqubit marginal pure. Factorization and spanning as in Section 1 prove the claim.

This is a restriction on reversible interactions, conditional on the stated operational assumptions and the local argument in the companion proof. It does not identify information coordinates with spacetime coordinates, classify the allowed qubit dynamics, or require the global group to be connected. The argument is a research draft without a priority claim.
