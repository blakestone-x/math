# A higher-dimensional site and arbitrary reversible interaction

**Companion proof using [qudits.md](qudits.md) and [structure.md](structure.md).** This combines their local tangent and orientation arguments. The interaction gates may act on arbitrarily many sites. No pair-supported interaction is assumed.

## 1. Claim

Take a finite register with local complex quantum systems of dimensions $d_i\ge2$. As in §1 of qudits.md, states are a compact convex set of trace-one Hermitian matrices containing all product states and giving nonnegative probabilities on rank-one product tests. Tensor-product pairing and local tomography are assumed. Independent local unitary conjugations belong to the closure $G$ of the reversible affine gate group. Assume some $d_i\ge3$.

Suppose for every nontrivial bipartition there exists a reversible gate taking some fully product input to an output that does not factor across this cut. Different cuts can use different gates. The gates need not lie in the identity component.

**Claim.** After a fixed choice of which local matrix spaces to transpose, the normalized states are precisely the ordinary density matrices and the identity component $G^\circ$ consists of all global unitary conjugations. The effect conclusion of qudits.md follows. Claims about instruments or ancillary consistency require the separate assumptions in its §6. This is a research draft for independent review.

## 2. One common two-level restriction

First make no assumption about the cuts. The compactness and linear extension arguments of qudits.md apply to any number of sites. In its notation the local tangent constraint holds with the other sites grouped together by linear spanning. Thus each local generator block belongs to the span of the identity superoperator and
$$
D_p(M)=-\tfrac i2[p,M],\qquad C_p(M)=\tfrac12(pM+Mp)
$$
for traceless Hermitian $p$. The Lie algebra is contained in the tensor product of these spans.

Local conjugation averages and their complements project onto each exact support $S$. For each active site the two traceless copies are equivalent and absolutely irreducible. Their external tensor product over $S$ remains absolutely irreducible. As in §4 of qudits.md, the generators are therefore spanned by families
$$
X(p)=\sum_{T\subseteq S}c_T\bigotimes_{i\in S}
\begin{cases}
D_{p_i},&i\in T,\\
C_{p_i},&i\notin T ,
\end{cases}
$$
with identities elsewhere. Each such family belongs to the Lie algebra for all choices of the $p_i$, with coefficients fixed. The empty support is excluded by trace preservation. Join two sites if some nonzero family has both in its support. This defines the interaction components of the connected group.

Fix the first two basis levels at **every** site simultaneously. In every displayed family take each $p_i$ to be an arbitrary Pauli axis on those levels, zero elsewhere. These generators preserve the real linear space of Hermitian matrices supported on the joint two-level subspace. So do their exponentials. The closed subgroup of $G$ preserving this linear space restricts to a compact group of automorphisms of the state set intersected with the space. This intersection contains all two-level product states. Its product tests remain nonnegative and complete there, and independent two-level rotations are available. This uses no physical projection or postselection gate.

On restriction $D,C$ act exactly as $A,B$ of §2 of structure.md. Each nonzero coefficient vector stays nonzero because the two local maps for a fixed axis are linearly independent. The simultaneous orientation argument of that section applies to the restricted group, including even a disconnected interaction graph. It fixes one choice of local reflections making every displayed family on the two-level space proportional to a product-Hamiltonian commutator. Up to rotations we may take these reflections to be transposes. In particular the odd coefficients, up to an overall factor, become $(-1)^{(|T|-1)/2}$, and the even ones vanish.

Apply the same transposes on the full local spaces. They negate $D_p$ and preserve $C_p$ after relabeling $p$ by $p^{\mathsf T}$. The coefficient conclusion therefore holds for **all** traceless $p_i$, since the families had fixed coefficients before restriction. Left and right multiplication by $p$ are $C_p+iD_p$ and $C_p-iD_p$. Expanding their products proves that the full family, up to scale, acts by
$$
M\longmapsto-\tfrac i2[\bigotimes_{i\in S}p_i,M].
$$
Thus every connected generator is quantum in these coordinates. This step precedes any use of universality theorems for quantum Hamiltonians.

## 3. Connected components

Families on different components act independently, so $G^\circ$ is a product of its connected component groups on the corresponding tensor factors. On a component containing a site $q$ of dimension at least three the full unitary conjugation group is obtained. This part is established Hamiltonian control theory [1, §V]. For completeness, take any support $S$ containing $q$ and $r\ne q$. Bracket two product Hamiltonians differing only at $r$. Up to a nonzero real factor the new Hamiltonian is
$$
-i[p_r,p'_r]\otimes p_q^2\otimes\bigotimes_{j\in S\setminus\{q,r\}}p_j^2.
$$
Choose a nonzero commutator, all other factors nonzero, and $p_q=\operatorname{diag}(1,-1,0,\ldots,0)$. Average the remaining sites and retain the traceless component at $q$. Since $p_q^2$ is nonscalar this gives a nonzero pair term. Local conjugations span all such terms. If a support omitting $q$ meets a site $r$ already coupled to $q$, bracketing with a suitable $q,r$ term adds $q$ to that support. Connectivity propagates pair control to every site. The spanning-tree induction of §5 of qudits.md gives the full unitary conjugation algebra. The isolated-site case follows from local controls alone.

A qubit-only component has the connected groups in §3 of structure.md [2]. On Hilbert dimension $D$ these are full unitary conjugations or, for odd-support-only interactions, conjugations by compact $\mathrm{Sp}(D/2)$ for odd site count at least three or $\mathrm{SO}(D)$ for even site count at least four. A single qubit is full. Each component algebra is compact simple in these ranges. Thus if the connected graph already has one component, the claim about $G^\circ$ is proved.

## 4. Why disconnected gates cannot join a full component to the rest

For any $g\in G$, conjugation permutes the simple ideals of the Lie algebra and hence their associated connected subgroups. A subgroup on a component of Hilbert dimension $D$ has fixed-space dimension fraction $1/D^2$ on the real total Hermitian space. Indeed its independent local unitaries force invariant matrices to be scalar on that component and its connected action fixes that scalar. Consequently permuted components have equal Hilbert dimension, even if their constituent sites differ. A full component maps to a full one, because $D^2-1$ exceeds $D(D+1)/2$ and $D(D-1)/2$ in the stated exceptional ranges.

For any full component $R$, averaging all the other component groups replaces the complement by its normalized identity and retains the marginal on $R$. Conjugation by $g$ intertwines this projection with that for the target component. The normalized marginal state set on a full component is exactly quantum. Indeed global unitaries on that component take product projectors to every rank-one projector there, and the same orbit used for tests forces positivity. Convexity and unit trace give the assertion. The induced maps between these marginal sets are affine bijections by the intertwining and its inverse.

Take a full target component $R$. For a pure product input its preimage component has a pure marginal. Hence the output on $R$ has a pure marginal as well. This forces factorization across $R$ versus the rest. To see it, condition on a rank-one product test outcome on the rest. The conditional unnormalized operator on $R$ is positive by product testing after arbitrary unitaries on $R$. These operators sum to a pure projector over the outcomes of a product basis, and hence are scalar multiples of it. Spanning gives factorization. For mixed product inputs the marginal on $R$ depends only on the input on its preimage component, and the same holds for other full components. To justify factorization also when the rest includes non-full components, use the following linear argument.

Let $L$ be the preimage component of $R$ and $A$ the induced invertible linear marginal map. On any $P\otimes b$ with $P$ a pure projector on $L$ and $b$ a product state on the rest, the input is preparable by full control on $L$. Its output equals $A(P)\otimes b'$ by the preceding purity argument. Apply $A^{-1}$ on the output algebraically. In arbitrary bases of the input and output complement spaces every block of the resulting map on the first factor sends each $P$ to a multiple of $P$, since product $b$ span. The multiplier is continuous in $P$ and takes values in the finite real spectrum of that block. The pure projectors form a connected spanning set. Thus each block is scalar, and $g$ factors across $L|L^c$ to $R|R^c$. In particular every fully product input has output factoring across the target cut.

There exists at least one full component because some local dimension is at least three. If there were any other component, the cut isolating this full component could never acquire correlations from a fully product input, contradicting the hypothesis. Thus $G^\circ$ supplies all global unitary conjugations. The same preparation and test orbit argument now gives the full density matrix state space. The conclusion does not require physical transposes and makes no claim that an arbitrary disconnected gate is itself a unitary conjugation.

## Literature and scope

[1] M. J. Bremner, D. Bacon and M. A. Nielsen (2005), [Simulating Hamiltonian dynamics using many-qudit Hamiltonians and local unitary control](https://arxiv.org/abs/quant-ph/0405115), §V, Theorems 5–6.

[2] M. J. Bremner, J. L. Dodd, M. A. Nielsen and D. Bacon (2004), [Fungible dynamics](https://arxiv.org/abs/quant-ph/0307148).

[3] G. de la Torre, L. Masanes, A. J. Short and M. P. Müller (2012), [Deriving quantum theory from its local structure and reversibility](https://arxiv.org/pdf/1110.5482).

The conditional contribution is the passage from positive product-test statistics to common Hamiltonian coordinates on arbitrary supports, followed by the every-cut implication for possibly disconnected gates. The connected Hamiltonian control theorems themselves are prior work. This argument relies on the tangent and sign proofs in the two companion notes. It does not derive the local quantum-system assumption or imply any particular spacetime dynamics.
