# A single quantum orientation for a fixed register

**Exploratory companion theorem.** Consider a finite fixed register of $m$ three-dimensional ball wires under the operational assumptions of the dimension theorem. Explicitly each wire has the full normalized ball with sharp binary tests. Independent product preparations and tests have nonnegative, normalized, nonsignaling statistics which determine the joint state. The normalized state space is compact and convex, and the reversible gates are affine automorphisms. As in the dimension theorem, transitivity of the connected local group gives independent local $\mathrm{SO}(3)$ controls in the closure. A global state is represented as a Hermitian matrix by the tensor product of the real-linear maps
$$
 (t,x)\longmapsto \tfrac12(tI+x\cdot\sigma),
$$
where $\sigma$ denotes the three Pauli matrices. Only positivity on product tests is used. In particular a product outcome is the ordinary trace pairing with the corresponding tensor product of rank-one qubit projectors.

**Claim.** There is one fixed choice of which individual wires to transpose, represented by a real-linear involution $P$, such that every gate $g$ in the identity component of the closed group satisfies
$$
 P g P^{-1}(M)=U_g M U_g^\dagger
$$
for some unitary $U_g$ on $(\mathbb C^2)^{\otimes m}$. We do not assume the ability to interchange wires, apply gates to an enlarged register, or independently implement all the unitaries. The conclusion is about connected transformations. It does not assert that all states in this representation are positive semidefinite.

**Context.** De la Torre, Masanes, Short and Müller [1, Theorem 1] extract a two-wire entangling gate up to a transpose convention, using fixed auxiliary states. Their Theorem 2 uses additional exchange and extension assumptions for identical systems. Our aim here is a simultaneous choice of convention for every generator at fixed register size. The local projections below follow their approach. Dakić and Brukner [3] had already exhibited a three-bit consistency problem for the same mirrored pair convention on every pair. Höhn [4] describes how a change of handedness on an individual wire changes the conventions on overlapping pairs. We address arbitrary supports and an arbitrary sparse pattern of available interactions. No priority claim is made.

## 1. Projecting onto a specified set of wires

Use the tangent constraint from the dimension theorem. On wire $j$ write $A_v(t,x)=(0,v\times x)$ and $B_v(t,x)=(v\cdot x,tv)$ for a unit vector $v$. Conjugation by a local rotation rotates both coefficient vectors. Full rotation averaging keeps only the identity. Averaging over rotations fixing $v$ and subtracting the full average projects the two vector coefficients onto $v$. These are linear operations preserving the Lie algebra. Taking the three coordinate-axis projections and adding the full average gives the identity on the local tangent space. Hence the following projected generators span the Lie algebra.

For a nonempty support $J$, suppress identity factors outside $J$. Choose axes $v_j$ on its wires. Each projected generator is
$$
 X=\sum_{T\subseteq J} c_T \bigotimes_{j\in J} D_{j,T},
 \qquad
 D_{j,T}=
 \begin{cases}
 A_{v_j},& j\in T,\\
 B_{v_j},& j\notin T .
 \end{cases}
$$
An all-identity generator is excluded by normalization. The axes in a projected generator may be changed arbitrarily by independent local rotations without changing its coefficients.

The longitudinal plane $\operatorname{span}\{e,v_j\}$, where $e=(1,0)$, carries $B_{v_j}$ as an involution and is killed by $A_{v_j}$. Its spatial orthogonal complement carries $A_{v_j}$ as a complex structure and is killed by $B_{v_j}$. These give mutually disjoint tensor sectors indexed by the transverse subset $T$. On that sector $X^2=(-1)^{|T|}c_T^2 I$. Bounded exponentials force every even coefficient to vanish.

**Common magnitude.** Fix $j\in J$ and form the bracket of two copies of $X$ with all axes equal except for orthogonal choices $v,w$ at $j$. Distinct terms on the other wires multiply to zero unless they have the same transverse subset $D\subseteq J\setminus\{j\}$. At $j$ one has
$$
 [A_v,A_w]=A_{v\times w},\qquad [B_v,B_w]=-A_{v\times w}.
$$
If $D$ is even, the factor at $j$ is $A$ and the other factors square with positive sign. If $D$ is odd it is $B$ and the other signs multiply to $-1$. Thus the bracket is $A_{v\times w}$ on $j$ tensored with
$$
 \sum_D c_{T(D)}^2\,\Pi_D,\qquad
 T(D)=\begin{cases}D\cup\{j\},&|D|\text{ even},\\ D,&|D|\text{ odd},\end{cases}
$$
where $\Pi_D$ projects onto the sector with transverse subset $D$ on the other wires. This sum is diagonal in local bases aligned to the axes. As a block of a generator it belongs to the tensor product of the remaining tangent spaces. Every local tangent matrix has constant diagonal, and tensoring preserves that property. All sector coefficients are therefore equal. This proves the same absolute value for every odd $c_T$.

For each nonzero $X$ rescale to make this magnitude one. For the same support and same axes there can be only one line of coefficients. Otherwise a nonzero linear combination could have a zero singleton coefficient, contradicting common magnitude. Write $\epsilon_j=c_{\{j\}}$ on this support, up to a common overall sign.

## 2. Fixing the higher signs by positivity

We prove
$$
 c_T=(-1)^{(|T|-1)/2}\prod_{j\in T}\epsilon_j
 \qquad (|T|\text{ odd}). \tag{1}
$$
Reflecting a local frame conjugates $B_v$ to $B_{Ov}$ and $A_v$ to $(\det O)A_{Ov}$. It preserves product preparation and test positivity as a change of coordinates. For this one support we may therefore make all singleton signs positive. Induct on the odd size $r$ of $T$. The base case is automatic. Restrict all wires outside $T$ in the support to $(1,v_j)$, a $+1$ eigenvector of $B_{v_j}$ killed by $A_{v_j}$. This is an invariant restriction. The remaining generator retains all coefficients indexed by subsets of $T$ and gives valid product probabilities.

On these $r$ wires take axes $z$, input pure vectors $x$ perpendicular to $z$, and $y=z\times x$. At parameter $\pi/2$ the exponential is identity on even transverse sectors and equal to $X$ on odd sectors. For product outcomes testing the unit vectors $y\sin\theta_j+z\cos\theta_j$, the joint probability multiplied by $2^r$ equals
$$
 1+\sum_{\substack{D\subseteq T\\ |D|\ {\rm odd}}}
 c_D\prod_{j\in D}\sin\theta_j\prod_{j\in T\setminus D}\cos\theta_j .
$$
Indeed all surviving even sectors except the scalar term have an $x$ factor and vanish in this test. On odd sectors the generator sends $x$ to $y$ and the scalar basis vector to $z$.

With the signs in (1) and singleton signs positive, the sum after the initial one is $\sin(\sum_j\theta_j)$. If only the top sign is wrong, it differs by
$$
 -2(-1)^{(r-1)/2}\prod_j\sin\theta_j .
$$
For $r\ge3$ take angles with sum $-\pi/2$ and product of sines having sign $(-1)^{(r-1)/2}$. For negative sign take all angles $-\pi/(2r)$. For positive sign take one angle $\pi/4$ and the rest $-3\pi/(4(r-1))$. A wrong sign makes the probability strictly negative. This proves (1) by induction, and undoing the reflections restores the general formula.

## 3. Consistency between supports

Draw an edge between any two wires $i,j$ that occur together in a nonzero support. Give it the sign $\epsilon_i\epsilon_j$ from that support. This is independent of the overall generator sign. It is also independent of the choice of support. To see this, choose fixed axes on every other wire and freeze each at the corresponding pure axial state. The projected generators for any two supports containing the pair restrict to
$$
 \epsilon_i A_{v_i}\otimes B_{v_j}
       +\epsilon_j B_{v_i}\otimes A_{v_j}.
$$
The same two axes can be used on the retained pair and the same frozen states on all other wires by independent conjugations of each original generator. Opposite edge signs would allow a linear combination giving just one term, contradicting common magnitude on the pair.

Here and below, restricting several generators that preserve the same frozen product subspace is legitimate. Their exponentials, products and inverses preserve the subspace, leave the frozen states intact and give nonnegative product probabilities on the retained wires. More explicitly, the set of full gates preserving the frozen linear subspace is a closed subgroup of a compact group. On the subspace, normalization and positivity on retained product tests follow by summing over all outcomes on the frozen wires. Restricting those gates gives a compact group there. Lie brackets and real linear combinations of generators preserving that subspace restrict to the corresponding brackets and combinations. Independent controls on retained wires preserve it too. The tangent and bracket argument above therefore applies to these restrictions.

Suppose a shortest cycle with negative product exists. It has no chord, since a chord splits it into two shorter cycles whose signs multiply to the cycle sign. No support furnishing one of its edges can contain another cycle vertex. For length at least four that would introduce a chord. For a triangle a single support containing all three vertices forces a positive product by pair consistency.

Freeze every wire outside the cycle with common axial choices. For every cycle edge the restricted Lie algebra now contains the displayed two-wire generators, with identity on all other cycle wires. Reflect frames successively along a spanning path of the cycle to make each path edge positive. The closing edge is then negative. On a positive edge the generator with both singleton coefficients $+1$ acts as
$$
 M\longmapsto -\tfrac{i}{2}[\sigma_{v_i}\otimes\sigma_{v_j},M],
 \qquad \sigma_v=v\cdot\sigma .
$$
This follows directly by multiplying Pauli matrices. These generators for all axes, together with local rotations, span the full two-qubit unitary conjugation algebra because the fifteen nonidentity Pauli strings span all traceless Hermitians. In particular their connected group contains the conjugation implementing a swap on this edge. Swaps along the path transport a positive-edge generator to the closing pair. This conjugation is available on the restriction with the same frozen wires. A suitable linear combination with the negative closing edge would again give a two-wire generator with exactly one nonzero singleton coefficient, contradicting common magnitude. No swap was postulated.

Every cycle therefore has positive product. Choose a sign $s_j$ for each vertex by multiplying edge signs along any path from a fixed root in its component. The result is path independent and each edge sign is $s_i s_j$.

## 4. Simultaneous realization

Transpose precisely the wires with $s_j=-1$. On Bloch coordinates this reflects the $y$ component. For each support the singleton signs are then equal after relabeling axes. Since each generator may be negated, all its singleton signs can be made positive. Formula (1) makes the generator, up to an overall real multiple, the commutator action
$$
 M\longmapsto -\tfrac{i}{2}\left[\bigotimes_{j\in J}\sigma_{v_j},M\right]
$$
with identities on the omitted factors. In detail, left and right multiplication by $\sigma_v$ act on the complexified coefficient space as $B_v+iA_v$ and $B_v-iA_v$. Expanding their tensor products and subtracting gives precisely (1).

The coordinate reflections are passive changes of representation. The resulting partial transpose need not be a physical gate. All generators are linear combinations of the projected ones. Exponentials of commutator actions are unitary conjugations and products of exponentials generate the identity component. This proves the claim.

## Prior results

[1] G. de la Torre, L. Masanes, A. J. Short and M. P. Müller (2012). [Deriving quantum theory from its local structure and reversibility](https://arxiv.org/pdf/1110.5482), especially Theorems 1–2 and equations (16)–(25). The local projection and Pauli multiplication methods are established there.

[2] M. Krumm and M. P. Müller (2019). [Quantum computation is the unique reversible circuit model for which bits are balls](https://arxiv.org/pdf/1804.05736), for the contrasting other-dimensional result.

[3] B. Dakić and Č. Brukner, [Quantum Theory and Beyond](https://arxiv.org/pdf/0911.0695), especially equations (61)–(67) on mirror quantum mechanics.

[4] P. A. Höhn, [Toolbox for reconstructing quantum theory from rules on information acquisition](https://arxiv.org/pdf/1412.8323), pp. 49–51 on local handedness and consistent correlation signs.
