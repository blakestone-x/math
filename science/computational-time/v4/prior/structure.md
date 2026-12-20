# When reversible interaction forces quantum subsystems

**Mathematical research draft.** One reversible transformation of a fixed register, together with independent local controls, can suffice to reconstruct the quantum state space on every proper subset of its wires. No operation on a larger register is assumed. The input to the theorem is a collection of three-dimensional balls and joint probabilities. The conclusion gives a matrix representation and access to all unitary gates on a proper subset using a single pure spectator. A finite register can still depart from quantum theory at its full size. We give the sharp bound on how negative a represented state can be.

## 1. Operational assumptions and statements

There are $m\ge 2$ wires. A single wire has normalized states $(1,x)$ with $x$ in the Euclidean unit ball of $\mathbb R^3$. It admits the binary tests $(1\pm v\cdot x)/2$ for every unit vector $v$. The joint normalized state set is compact and convex and includes all independent products. Local tests have normalized nonnegative nonsignaling joint probabilities. Their statistics determine the state. The linear state and effect pairings are tensor products, as in ordinary locally tomographic probabilistic theories. Equivalently the joint vector space is the real tensor product of the scalar-plus-vector spaces, with the stated product preparations and product test functionals. This equivalence uses the usual linearity under mixtures and coarse graining of tests. No positivity of a joint density matrix is assumed.

Reversible transformations are affine state-space bijections forming a group. Their closure $G$ includes independent connected local controls transitive on the pure states of each wire. These controls include $\mathrm{SO}(3)$, since a proper connected closed Lie subgroup of $\mathrm{SO}(3)$ has at most one-dimensional orbits. Gates and reachability below refer to the closure. A statement about the closure gives arbitrarily accurate implementation by available gates, without a gate count guarantee.

Say a register **admits interaction across every cut** if for each nontrivial partition into two sets there is a reversible gate taking some fully product input to a state which does not factor across that partition. A single such output failing to factor across all cuts suffices. The definition does not require the offending gates to be in the identity component.

**Theorem A.** Under these assumptions, if the register admits interaction across every cut, there is one fixed choice of local orthogonal frames in which the following conclusions hold.

1. Each wire is represented by a qubit and every joint reversible transformation acts as a unitary or an antiunitary conjugation on Hermitian matrices.
2. For **every proper nonempty subset** of wires, its set of marginals is exactly the quantum density matrices. Every unitary on the subset can be implemented with one remaining wire prepared in a specified pure state and returned unchanged. Other wires can be left untouched.
3. The entire state set is quantum for odd $m$, for $m=2$, and whenever the connected controls include a nonzero even-weight Pauli coupling in these frames. In the remaining case, even $m\ge4$, any normalized state $W$ has at most one negative eigenvalue. With $d=2^m$,
$$
\inf_{\rho\ge0,\ \operatorname{tr}\rho=1}\tfrac12\|W-\rho\|_1
=\max(0,-\lambda_{\min}(W))\le\frac{1}{d-2}.
$$
This is sharp. It measures distance in the chosen matrix representation, not an assumed operational norm.

**Theorem B.** For an arbitrary register, in fixed local frames there is a partition into interaction components. On a component of size $k$ let $d_k=2^k$ and let
$$
J_k=(i\sigma_y)^{\otimes k}\mathcal K,
$$
with $\mathcal K$ ordinary complex conjugation in the computational basis. The group $G^\circ$ acts as a direct product of the following groups by conjugation, with phases ignored.

* A single wire has all single-qubit unitary conjugations.
* A component with an even-weight coupling has all $\mathrm{SU}(d_k)$ conjugations.
* A component with only odd-weight couplings, $k\ge3$, has the identity component of the unitaries commuting with $J_k$. In suitable coordinates this is compact $\mathrm{Sp}(d_k/2)$ for $k$ odd and $\mathrm{SO}(d_k)$ for $k$ even. Here $\mathrm{Sp}(s)$ acts on complex dimension $2s$.

Every element of $G$ acts as a permutation of components of identical size and type followed by componentwise unitary or antiunitary conjugations. On odd-coupling components their representatives commute with $J_k$ up to a phase. A blockwise antiunitary is defined by its real-linear action on that block's Hermitian space and extension by tensor products. A partial transpose in this description need not preserve a particular state set. The result bounds which disconnected extensions are possible. Conversely every closed group between the stated connected group and this full set of operations is feasible for *some* admissible state set if the theory is allowed to specify its reversible controls. We need not assume every affine symmetry of a state set can be implemented.

**Prior results.** De la Torre, Masanes, Short and Müller [1] proved a two-wire extraction theorem up to a transpose convention and a quantum reconstruction under exchange and extension of the gates of identical wires. Bremner, Dodd, Nielsen and Bacon [2] classified the Lie algebras of interacting *quantum* Hamiltonians and gave the spectator construction. We use those established results where indicated. The points to audit here are simultaneous orientation on an arbitrary register, disconnected transformations, the proper marginal conclusion and the finite-size bound. These are candidate arguments without a claim of publication priority.

## 2. From local probabilities to a single set of frames

Use the tensor product of the local linear identifications
$$
(t,x)\longmapsto (tI+x\cdot\sigma)/2 ,
$$
where $\sigma$ are the Pauli matrices in a fixed order. This embeds the state vectors as Hermitian matrices of trace one. Every rank-one product projector is both a state and the matrix of a product outcome under the trace pairing. The independent product states span the full real space. Thus every affine gate extends uniquely to a linear trace-preserving map. Images of a basis chosen from product states are bounded by compactness. The same holds for inverses. Consequently the closure is a compact matrix group of state-space automorphisms. The Lie parameter of its exponentials is a group parameter, with no assumed elapsed time.

**Tangent constraint.** Write $A_v(t,x)=(0,v\times x)$ and $B_v(t,x)=(v\cdot x,tv)$. The Lie algebra $\mathfrak g$ of $G^\circ$ lies in the tensor product of local matrix spaces $\mathcal T=\operatorname{span}\{I,A_v,B_v\}$. Indeed for any generator $X$ use input $(1,x)$ and the opposite outcome $(1,-x)/2$ on a chosen wire with $\|x\|=1$, leaving product inputs and tests arbitrary on the rest. The probability along $\exp(sX)$ is nonnegative for either sign of $s$ and zero at zero. The first derivative and spanning give
$$
((1,-x)\otimes I)X((1,x)^{\mathsf T}\otimes I)=0 .
$$
Comparing $x$ and $-x$ equates the mixed blocks. Polarization fixes the symmetric part of the spatial block to the spatial identity times the scalar block. This gives $\mathcal T$ on that wire. Repeating in local matrix bases extending bases of $\mathcal T$ gives the tensor constraint. The first-order method is standard in [1].

**Projection.** On each wire, average conjugation by all local rotations to retain only the identity there. Averaging instead over rotations fixing a unit vector $v$ and subtracting the full average projects the two vector copies $A,B$ to that axis. These projections preserve $\mathfrak g$. The full average and the three axis projections for an orthonormal basis sum to the identity on $\mathcal T$. Thus $\mathfrak g$ is spanned by projected generators on nonempty supports $S$, omitting identity factors elsewhere,
$$
X=\sum_{T\subseteq S}c_T\bigotimes_{j\in S}D_{j,T},\qquad
D_{j,T}=\begin{cases}A_{v_j}&j\in T,\\ B_{v_j}&j\notin T.\end{cases}
$$
The all-identity projection is zero by trace preservation of the flow. Local rotations let us change the axes without altering any coefficients.

**Magnitudes.** On the scalar-plus-axis plane $B$ is an involution and $A$ is zero. On its orthogonal two-plane $A^2=-I$ and $B$ is zero. The terms act in disjoint tensor sectors indexed by the transverse subset $T$. Bounded exponentials force all coefficients with $|T|$ even to vanish.

At one wire $j$, take the bracket of two copies of $X$ differing only by orthogonal axes $v,w$ there. On the other wires mixed products of distinct choices vanish. Since $[A_v,A_w]=A_{v\times w}$ and $[B_v,B_w]=-A_{v\times w}$, the bracket equals
$$
A_{v\times w}\otimes\sum_{D\subseteq S\setminus\{j\}}c_{T(D)}^2\Pi_D .
$$
Here $\Pi_D$ projects onto the other-wire sector with transverse set $D$, and $T(D)$ is the unique odd extension of $D$ on adding or omitting $j$. For odd $D$ the signs from the $B$ commutator and the squares of the other $A$ factors cancel. The second matrix is diagonal in aligned local coordinates. It belongs to the tensor product of the other tangent spaces by taking a coefficient of the bracket. Every local tangent matrix has constant diagonal in these coordinates. Hence so does the tensor product span. This forces identical absolute values of all odd coefficients.

For a nonzero projection rescale to magnitude one and write $\epsilon_j=c_{\{j\}}$. For fixed axes on a support there is only one line of coefficients. A second independent vector would allow cancellation of just one singleton, which forces the whole vector to vanish.

**Signs.** We claim
$$
c_T=(-1)^{(|T|-1)/2}\prod_{j\in T}\epsilon_j\qquad (|T|\ \text{odd}). \tag{1}
$$
A local orthogonal frame change $O$ sends $B_v$ to $B_{Ov}$ and $A_v$ to $(\det O)A_{Ov}$. It preserves product probabilities when applied to states, effects and gates together. For this one support make all singleton signs positive. Induct on the odd size $r=|T|$. Freeze the other active wires at their pure axial states $(1,v_j)$, on which $B_{v_j}$ is $+1$ and $A_{v_j}$ is zero. This leaves an invariant subspace and retains precisely the terms indexed by subsets of $T$.

Take the remaining axes to be $z$, inputs with unit Bloch vector $x\perp z$, and $y=z\times x$. At parameter $\pi/2$ the exponential acts by the identity in even transverse sectors and by the generator in odd sectors. The product probability for testing the directions $y\sin\theta_j+z\cos\theta_j$, multiplied by $2^r$, is
$$
1+\sum_{D\subseteq T,\ |D|\text{ odd}} c_D
\prod_{j\in D}\sin\theta_j\prod_{j\in T\setminus D}\cos\theta_j .
$$
Indeed on odd sectors the transverse $x$ becomes $y$ and the scalar coordinate becomes $z$. Every nonempty even sector retains an $x$ and vanishes in this test. The claimed signs give $1+\sin(\sum_j\theta_j)$. If only the top sign is wrong, the difference from this is $-2(-1)^{(r-1)/2}\prod_j\sin\theta_j$. For $r\ge3$ choose the sum $-\pi/2$ with product of sines of sign $(-1)^{(r-1)/2}$. For negative sign use all angles $-\pi/(2r)$. For positive sign take one $\pi/4$ and the rest $-3\pi/(4(r-1))$. A wrong sign would give a negative probability. This proves (1).

**Agreement between supports.** Join wires $i,j$ in a graph if they occur together in a nonzero support. Give the edge the sign $\epsilon_i\epsilon_j$ on that support. Two supports containing the pair must agree. Freeze all other wires on common axial states and align the axes there for both generators. On the retained pair the two restrictions have the form
$$
\epsilon_i A_{v_i}\otimes B_{v_j}+\epsilon_j B_{v_i}\otimes A_{v_j}.
$$
Opposite edge signs would give a linear combination with just one nonzero singleton, contradicting the magnitude result.

For rigor, the full gates preserving a specified frozen linear subspace form a closed subgroup of a compact group. Its restriction is compact, contains local rotations on retained wires, preserves normalization there and gives nonnegative retained product probabilities by summing over the frozen outcomes. The tangent and magnitude arguments therefore apply. Restrictions preserve brackets and linear combinations of generators leaving this subspace invariant.

A shortest cycle of negative sign could have no chord. No support furnishing one of its edges can contain another cycle vertex, since this would give a chord or would put the entire triangle in one support of positive cycle sign. Freeze all wires outside the cycle on common axes. Each edge now supplies the displayed two-wire generator, with identities on other cycle sites. Choose frames along a spanning path to make every path edge positive. The last edge remains negative. On a positive edge the generator, up to an overall sign, equals the action
$$
M\longmapsto-\tfrac i2[\sigma_{v_i}\otimes\sigma_{v_j},M],
\qquad \sigma_v=v\cdot\sigma .
$$
Varying the axes and adding the local rotations supplies every two-qubit traceless Pauli Hamiltonian. In particular the restricted connected group contains swaps along all path edges. These permutations transport a positive-edge generator to the closing pair. Combining it with the negative generator contradicts common magnitude.

Thus every cycle is positive. Choose one sign per vertex by multiplying edge signs on a path from its component root. The result is path independent, and reflecting exactly the negative vertices makes all edge signs positive. These are passive choices of local coordinates, equivalent up to rotations to local transposes. After a possible overall negation each projected generator has all singleton signs positive. Left and right multiplication by $\sigma_v$ on the complexified local coordinates are $B_v+iA_v$ and $B_v-iA_v$. Expanding their tensor products and subtracting, (1) is exactly the generator
$$
M\longmapsto-\tfrac i2\left[\bigotimes_{j\in S}\sigma_{v_j},M\right]
$$
with identities on omitted wires. This proves simultaneous quantum orientation.

## 3. The connected factors

The distinct components of the graph have disjoint supports. Each projected generator belongs separately to $\mathfrak g$, so the Lie algebra is the direct sum of its component algebras. On a component, the available Pauli strings include all singletons and each supported string with arbitrary local axes. Choose one Pauli string with nonzero coefficient per interacting support and add them as a Hamiltonian. Its coupling hypergraph is connected, and the generated algebra with local controls contains each summand by the same local projections. Thus [2, Theorems 2–5] apply. We also give a direct support argument.

A bracket of strings on $S,T$ generates the support $(S\triangle T)\cup D$ for any odd subset $D\subseteq S\cap T$. Choose different Pauli axes precisely on $D$ in the intersection and equal ones elsewhere. In particular a support generates all its odd subsets. A support of even size additionally yields each of its pairs by taking its bracket with the odd subset missing one chosen index and differing at one other index.

Every intersecting pair of distinct triples gives all triples on its union. For one common vertex the bracket produces the entire five-set. For two common vertices each of the two new triples follows by retaining one common vertex. A pair and a triple meeting at one vertex give a four-set and hence all its pairs. A pair inside a triple gives the two other pairs by retaining either endpoint. Two pairs meeting at one vertex generate their triple and hence every pair there. Consequently the pairs and triples close on a connected component to give all triples, and if any pair was present, all pairs. To make the induction explicit, take a maximal set with all triples, of size at least three. A crossing triple with one outside vertex and two inside vertices yields that outside vertex with any pair of old vertices by successively replacing one of the inside vertices. A crossing triple with two outside vertices first uses a triple through its inside vertex to give a five-set. Crossing pairs enlarge the set by the pair and triple rules. A connected family of pairs alone starts this induction at its first adjacent pair of edges. A component of size two already has its pair. Once all triples are available a single pair propagates to all vertices. Appending two new vertices by a triple overlapping a support at one index generates all larger odd supports from singletons and all even ones from pairs when present. Odd supports alone stay odd under nonzero brackets.

In the full case this gives $\mathfrak{su}(d_k)$. In the odd case $J_k^2=(-1)^k I$ and $J_k$ negates each single Pauli matrix. By antilinearity the skew-Hermitian generators commuting with $J_k$ are exactly $i$ times the odd strings and their real span. This gives the orthogonal and symplectic groups listed in Theorem B. The identity component on the full register is precisely the product of the corresponding conjugation groups, since connected matrix groups are generated by their exponentials.

## 4. Gates outside the identity component

**Step 1. Identify the action on simple ideals.** Conjugation by any $g\in G$ acts as an automorphism of $\mathfrak g$. The ideals above are compact simple Lie algebras. A single wire gives type $A_1$. A full block of size $k\ge2$ has type $A_{2^k-1}$. The odd-only blocks have types $C_{2^{k-1}}$ for odd $k\ge3$ and $D_{2^{k-1}}$ for even $k\ge4$. These ranges exclude accidental isomorphisms across types and exclude $D_4$ triality. Thus the induced permutation $\Pi$ of ideals exchanges only blocks of identical size and type. Use the natural wire identification of such blocks as a representative of $\Pi$.

The automorphism theorem for compact simple Lie algebras [3] says that modulo inner automorphisms the possibilities are the symmetries of the Dynkin diagram. Inner factors can be removed by multiplication on the left by an actual $h\in G^\circ$. More precisely choose $h$ so that $h^{-1}g$ induces on the ideals the same automorphism as $P=\Pi R$, where $R$ is a product of the following outer representatives.

* On a full block use ordinary matrix transpose when required. It induces complex conjugation on the unitary group, the nontrivial diagram symmetry for the indicated $A$ types.
* On a symplectic block or a singleton no outer representative is needed.
* On an orthogonal block of even size $k\ge4$, exchange the two basis vectors $|0\ldots0\rangle$ and $|1\ldots1\rangle$, fixing all others. This unitary commutes with $J_k$ since $k$ is even. Its determinant on the $J_k$-real space is $-1$, so conjugation induces the nontrivial diagram automorphism.

The virtue of these particular representatives is that $P$ and its inverse permute computational basis projectors. We do **not** infer that $P$ preserves the physical state set.

**Step 2. Eliminate invisible intertwiners.** The real-linear map $T=P^{-1}h^{-1}g$ commutes with $\mathfrak g$ and with all independent local rotations. The Hermitian space decomposes under the local rotations into the real spans of Pauli strings with each exact support. Each sector is an external tensor product of trivial or standard representations of the individual $\mathrm{SO}(3)$ factors. They are pairwise inequivalent and absolutely irreducible, as is seen by complexification. Hence $T$ acts by a real scalar $\lambda_S$ on support $S$. In particular $T$ and $T^{-1}$ preserve the diagonal matrix subspace. Normalization gives $\lambda_\varnothing=1$.

On this diagonal subspace **both maps preserve the probability simplex**. Indeed for any computational basis projector, $h^{-1}g$ sends it to a state, whose diagonal probabilities are nonnegative. Applying $P^{-1}$ only permutes those probabilities. The inverse map $g^{-1}hP$ first sends a computational projector to another one and then acts by a gate. As the outputs of $T$ and $T^{-1}$ on such inputs are diagonal and normalized, the assertion follows by convexity. It is important to apply the inner correction before removing the outer representative.

An automorphism of the simplex permutes its vertices. At the all-zero projector the diagonal Pauli expansion has coefficient $+1$ on every $Z$ string, with common normalization $2^{-m}$. A computational vertex has the product of its singleton signs on every such string. Therefore
$$
\lambda_S=\prod_{j\in S}s_j,\qquad s_j\in\{1,-1\}.
$$
Commuting with a Pauli generator of nonempty support $S$ and evaluating on a noncommuting singleton at $j\in S$ gives $\lambda_S=s_j$. All signs on a component must agree, and an even support forces them all positive. A component with negative signs acts by $W\mapsto J_k W J_k^{-1}$. This proves the assertion about every gate in Theorem B.

**Converse.** The stated full set of operations normalizes the connected product and differs from it by only finitely many cosets. Any subgroup containing the connected product and lying in that set can be realized on the convex hull of product density matrices across the components, allowing every ordinary quantum density within each component. Unitary and antiunitary conjugations on whole components preserve this set, as do the indicated component permutations. Product preparation, testing, nonsignaling and tomography hold. This is an existence statement with a designated gate group.

## 5. Quantum theory on each proper subset

If there were two or more components, the form of every disconnected gate would preserve factorization of a fully product input across the partition into components. It could never produce correlations across a cut separating whole components. The operational hypothesis of Theorem A therefore forces a single component.

On a single component every odd Pauli string is available. Given a proper nonempty subset $S$, choose one spectator $a$ outside it in $|0\rangle$. For an odd-weight Pauli on $S$ use it directly. For an even-weight nonidentity Pauli $L$ use $L\otimes Z_a$ [2, Theorem 4]. The subspace with spectator $|0\rangle$ is invariant and the restricted action is exactly that of $L$. All other wires are untouched. Taking linear combinations and exponentials gives any unitary on $S$ up to phase. This also proves the converse to the cut criterion. Any two wires in a component of size at least three can be correlated by a two-qubit gate using a third, while a component of size two already has every two-qubit unitary.

For every unit vector $\psi$ on $S$ and pure product $\phi$ on the complement, the projector onto $\psi\otimes\phi$ is in the connected orbit of a product projector. Choose the spectator's axis to match its factor in $\phi$. Such a projector is both an allowed state and a nonnegative test on every allowed state, since the group acts by unitary conjugations and the inverse is available in the closure. Summing tests over a product basis on the complement shows every marginal on $S$ is positive semidefinite. The orbit of preparations supplies every pure marginal, and convexity supplies every density matrix. This is a statement about the marginal set. Applying the simulated gate to an arbitrary independently supplied state further requires that the state can be combined with the prescribed spectator.

## 6. Exact bound on the whole register

The full unitary case and the symplectic case have transitive action on unit vectors. For the latter, extend $\psi,J_m\psi$ to an orthonormal basis of such pairs, and similarly for the target. The basis change commutes with $J_m$ and the compact symplectic group is connected. The orbit argument therefore gives every pure state projector and test on the entire register. The whole state set is exactly quantum.

Consider now a single even orthogonal block. Write $d=2^m$ and choose an orthonormal basis in which $J_m$ is ordinary conjugation. Call a vector $z$ null when $z^{\mathsf T}z=0$. This refers to the spin-flip bilinear form and has no spacetime meaning. Every product vector is null because the local spin-flip matrix $i\sigma_y$ is skew. Unit null vectors have the form $(u+i v)/\sqrt2$ with $u,v$ real orthonormal. The real group $\mathrm{SO}(d)$ is transitive on such frames. Consequently every allowed $W$ satisfies
$$
\operatorname{tr} W=1,\qquad z^\dagger W z\ge0\ \ \text{whenever } z^{\mathsf T}z=0.
$$
A negative eigenspace of dimension two would contain a nonzero null vector, since a homogeneous complex quadratic in two variables has a nontrivial zero. Suppose the sole negative eigenvalue is $-a$ with unit eigenvector $\psi$. By changing phase write $\psi=c u+i s v$ for real orthonormal $u,v$, $c^2+s^2=1$, $c>s\ge0$. This follows by making $\psi^{\mathsf T}\psi$ real positive. Put $q=c^2-s^2>0$.

For any real unit $w\perp u,v$ the two vectors $\psi\pm i\sqrt q\,w$ are null. Averaging their quadratic forms gives $w^\dagger Ww\ge a/q\ge a$. The unit vector $\eta=s u-i c v$ is orthogonal to $\psi$. In the null vector $u+i v=(c+s)\psi+(s-c)\eta$ the cross term of $W$ vanishes by the eigenvector equation. Hence $\eta^\dagger W\eta\ge a(c+s)^2/(c-s)^2\ge a$. Summing over the orthonormal basis $\psi,\eta,w_1,\ldots,w_{d-2}$ gives $1\ge(d-2)a$. The nearest-density distance is exactly $a$. The negative-eigenvector projector gives the lower bound by trace-norm duality for trace-zero differences, and normalizing the positive part realizes it.

**Sharpness.** For a real unit vector $v$ in this basis put $W_v=(I-2vv^{\mathsf T})/(d-2)$. Any unit null vector has squared overlap at most $1/2$ with $v$, so every product outcome is nonnegative on $W_v$. Take the convex hull of all null pure projectors and all these $W_v$. The set is compact, contains every independent product state, and is invariant under the orthogonal group, which includes the independent local rotations. The trace pairing gives normalized nonsignaling probabilities determined by product tests. This is a valid model, and $W_v$ attains the bound. The smallest possible invariant model, the convex hull of null pure projectors alone, excludes a real rank-one projector since its overlap with every included state is at most $1/2$. The negative-eigenvalue estimate is therefore one-sided.

## 7. Consistency across larger systems

Suppose the wire labels belong to a family in which each finite set $S$ sits properly in some finite register $R$ admitting interaction across every cut. Suppose the state space assigned to $S$ is exactly its set of marginals from $R$, with the same identification on overlaps. Then **one global assignment of local frames makes every finite state space the ordinary quantum density matrices**.

Indeed two choices on an overlap differ by local rotations and possibly transposes. The relative transposes must involve either every wire of the overlap or none. A partial transpose across a nontrivial split would give a negative eigenvalue on a Bell projector across that split tensored with pure spectator states. Fix one reference wire and its sign. For every other wire use the sign relative to the reference read from their joint density set. Applying the overlap argument to a finite set together with the reference proves simultaneous consistency.

If arbitrary finite independent ancillary preparations, local readout and discarding are available, choose a larger interacting register containing the target, enough auxiliaries and an additional spectator. The proper-subset construction realizes arbitrary quantum instruments on the target in the closure. Explicitly, for Kraus operators $K_{a,j}$ with $\sum K_{a,j}^\dagger K_{a,j}=I$, the map $\psi\mapsto\sum_{a,j}K_{a,j}\psi\otimes|a,j\rangle$ is an isometry. Complete it to a unitary with a clean auxiliary, measure the label and discard the unused registers. Pad auxiliary dimensions to powers of two as needed. Conversely, any affine probabilistic operation guaranteed to act on arbitrary correlated finite extensions with the identity on a reference is completely positive, by that guarantee on the recovered density sets. These last implementation and extension rules are additional assumptions.

For a qubit filter with two outcomes a single clean auxiliary wire and one spectator suffice for its unitary dilation in a three-wire interacting register. Using the surviving output in a later operation still needs the ability to keep a conditional branch. Haar sampling of the dilation is a separate ensemble choice. Neither a direction of physical time nor an intrinsic gate cost follows from this classification.

## Sources and status

[1] G. de la Torre, L. Masanes, A. J. Short and M. P. Müller (2012). [Deriving quantum theory from its local structure and reversibility](https://arxiv.org/pdf/1110.5482), especially Theorems 1 and 2 and equations (16)–(25). The assumption preceding Theorem 2 allows relabeling and extending gates on identical wires. The present fixed-register argument uses a different interaction hypothesis and makes a separate consistency assumption for a family of registers.

[2] M. J. Bremner, J. L. Dodd, M. A. Nielsen and D. Bacon (2004). [Fungible dynamics. There are only two types of entangling multiple-qubit interactions](https://arxiv.org/pdf/quant-ph/0307148), Theorems 2–5. The odd coupling classification and the use of a pure spectator to recover control on one fewer qubit are established results.

[3] W. Ziller. [Lie Groups, Representation Theory and Symmetric Spaces](https://www2.math.upenn.edu/~wziller/math650/LieGroupsReps.pdf#page=85), §4.5 and Example 4.45 on automorphisms and Dynkin diagrams. We use the compact simple Lie algebra classification and its standard automorphism theorem.

[4] B. Dakić and Č. Brukner. [Quantum Theory and Beyond](https://arxiv.org/pdf/0911.0695), equations (61)–(67) on the mirrored-pair consistency obstruction. P. A. Höhn. [Toolbox for reconstructing quantum theory from rules on information acquisition](https://arxiv.org/pdf/1412.8323), pp. 49–51 on local handedness.

The finite checks in structure_check.py illustrate algebraic steps and their limitations. They do not prove the general classification. This draft has not received independent peer review.
