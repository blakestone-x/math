# Mixed ball dimensions, including arbitrary three-dimensional subsystems

This proof extends the local argument in [heterogeneous.md](heterogeneous.md) to systems where three-dimensional balls and balls of other dimensions occur together. It makes no assumption about the joint quantum state space or about universal control on the three-dimensional subsystem.

## Claim and notation

Use precisely the assumptions in the companion proof. There are finitely many independently preparable ball wires of dimensions $d_i\ge2$, with all sharp local binary tests, nonnegative normalized nonsignaling product probabilities and local tomography. The joint normalized state space is compact and convex. The compact closure $G$ of the reversible gates contains independent compact connected groups transitive on the local unit spheres.

Call a wire with $d_i=3$ a Q wire as shorthand for its ball dimension only. Group all these wires into a single factor $W=\bigotimes_{j\in Q}(\mathbb R\oplus\mathbb R^3)$. Let $L$ be the other wires, with factors $V_i=\mathbb R e_i\oplus U_i$. Scalar vectors and rows on the joint Q factor are $u,f$ with $fu=1$. If there are no Q wires take $W=\mathbb R$. All actions refer to the linear extension of affine transformations on normalized states.

**Theorem.** Every $g\in G$ acts as a permutation of equal-dimensional wires in $L$, an orthogonal spatial map independently on each such wire, and a single reversible linear action on $W$ preserving its normalization and its joint marginal state space. In particular a reversible transformation cannot couple an $L$ wire to the Q subsystem, even if the latter has its own interactions. This does not require that the constituent maps in the factorization be separately available.

## 1. Local inputs to the proof

We use the following statements from §§1–3 of the companion proof. Their arguments at a distinguished wire impose no restriction on the dimensions of the remaining wires beyond the stated operational assumptions.

- A pure one-wire marginal forces factorization across that wire. Product states span the joint vector space, even when the wires in $L$ are restricted to pure states.
- For every generator $X\in\mathfrak g=\operatorname{Lie}(G)$, the local matrix factors are in $\mathcal T_i=\operatorname{span}\{I,A,B_v\}$ where $A=\operatorname{diag}(0,a)$ with $a$ skew and $B_v$ interchanges the scalar and the $v$ direction, with off-diagonal blocks $v^\mathsf T,v$. Explicitly $X\in\bigotimes_i\mathcal T_i$. The normalized trace of any linear combination $M$ of its blocks on other wires is the all-scalar entry of $M$.
- Every generator has **no $B$ terms at any wire in $L$**. The compact transitive sphere actions, pure input lemma and special unitary argument in §2 of the companion proof reduce this to the seven-dimensional exceptional action. In that case a putative equivariant family with mixed component has form $X_v=A_v\otimes R+B_v\otimes S$, $S\ne0$, with normalization giving $f_{\rm rest} S=0$. The local skew satisfies $a_v^2=vv^\mathsf T-\|v\|^2I$. For orthonormal $v,w$, the matrices $[a_v,a_w]$ and $vw^\mathsf T-wv^\mathsf T$ are independent. A unit vector $z$ perpendicular to $v,w,a_w^\mathsf T v$ is killed by the latter, while polarization gives $[a_v,a_w]z=2a_v a_w z$ of norm two. Their tensor coefficients in the spatial block of $[X_v,X_w]$ are respectively $R^2,S^2$. Thus $S^2$ is a linear combination of blocks of a generator, and its normalized trace is $f_{\rm rest}S^2u_{\rm rest}=0$. On $(e_i+v)\otimes V_{\rm rest}$ the generator acts as $S$. Boundedness of this one-parameter group implies $S$ is diagonalizable with imaginary spectrum, contradicting $\operatorname{tr}(S^2)=0$ unless $S=0$. This short trace argument works unchanged in the presence of Q wires.

The all-scalar vector on the joint space is fixed by $G$. Indeed average any normalized state over the compact group. The resulting invariant state must be the all-scalar vector because the independent transitive local groups have only that normalized invariant vector.

Every Q wire has the full local rotation group. Indeed a proper connected closed subgroup of $\mathrm{SO}(3)$ has Lie algebra of dimension at most one because the cross product of independent vectors is independent of both. Such a group cannot act transitively on the sphere.

## 2. Decoupling one remaining wire in the connected component

For $i\in L$ project to the joint marginal on $V_i\otimes W$ by extracting the scalar entry on every other $L$ wire. Since there are no $B$ terms on $L$, the discarded scalar sectors never mix with spatial sectors. Consequently the evolution of this marginal is autonomous. Its generator is
$$
Y=I\otimes K+\sum_\alpha A_\alpha\otimes R_\alpha,\qquad
fK=0,\qquad K,R_\alpha\in\bigotimes_{j\in Q}\mathcal T_j ,
$$
where $A_\alpha$ range over a basis of spatial skews on $i$. Discarding $i$ as well gives the autonomous generator $K$ on $W$. The projection of $\mathfrak g$ to the $Y$ matrices is an invariant real vector space under conjugation by all independent Q rotations. Every $Y$ in that space is realized by an actual lifted generator, so its exponential on these marginals obeys positivity and the pure marginal rule.

We will show that the marginal on $i$ alone rotates autonomously. The obstacle is that a row $f R_\alpha$ might depend on the state of the Q wires.

**Resolving the Q rotation types.** On a Q wire identify its skew $a_v$ with $x\mapsto v\times x$. Under conjugation by rotations its local matrix space decomposes as a trivial scalar copy $I$ and two vector copies $A_v,B_v$. On $W$ this gives a direct sum indexed by subsets $S\subseteq Q$ and by choices of $A$ or $B$ on each wire in $S$, using $I$ elsewhere. For a given $S$ these are copies of the same irreducible module $\bigotimes_{j\in S}\mathbb R^3$, with distinct $S$ inequivalent. For justification, a map commuting with ordinary rotations on $\mathbb R^3$ is scalar. On the indicated tensor product, treating its other factors as multiplicity spaces successively proves scalar commutant as well. Since the rotation representation is orthogonal, a proper invariant subspace would give a nonscalar orthogonal projection. Distinct subsets differ at a wire with trivial action in one and no fixed vectors in the other.

Compactness allows the projected space of generators to be decomposed into irreducibles. Projecting any one summand to one nonzero word coefficient identifies it with a subset module as above. All other projections onto copies with that same subset are scalar multiples of this identification. Thus it is enough to check, for each such summand, values on simple tensors of unit vectors $z_j$, $j\in S$, which span the module. At such a value the matrices $K$ and $R_\alpha$ are linear combinations of the words
$$
D_J=\bigotimes_{j\in Q}D_{j,J},\qquad
D_{j,J}=
\begin{cases}
 I & j\notin S,\\
 A_{z_j} & j\in J,\\
 B_{z_j} & j\in S\setminus J,
\end{cases}
\qquad J\subseteq S .
$$
For $S=\varnothing$ the result is immediate since $K$ is then zero and the $R_\alpha$ are scalar. Fix $S\ne\varnothing$. Write the spatial block of $Y$ as $I_{U_i}\otimes K+\sum_{h,l} E_{hl}\otimes M_{hl}$ in spatial matrix units. Thus $M_{hl}$ are entries of $\sum_\alpha a_\alpha\otimes R_\alpha$. They too are linear combinations of the words $D_J$.

**A one-wire variation.** The coefficient of $D_\varnothing$ in $K$ vanishes. Indeed, this is the only word with nonzero row after multiplication by $f$, and $fK=0$. Choose one $j_0\in S$. Form a pure product $b$ of the Q wires, fixing every wire in $S\setminus\{j_0\}$ to $(1,z_j)$, every wire outside $S$ to any fixed pure state, and letting $j_0$ vary over its entire pure sphere. Then $A_{z_j}(1,z_j)=0$ and $B_{z_j}(1,z_j)=(1,z_j)$. In $Kb$ only the word $J=\{j_0\}$ can survive. On this entire family the evolution $e^{tK}$ is just the rotation generated by a fixed multiple of $a_{z_{j_0}}$ on the varying wire. This follows also by restricting $K$ to the subspace allowing an arbitrary vector on $j_0$ with the other factors fixed. In particular $b_t=e^{tK}b$ remains a pure product.

Take an arbitrary normalized input $(1,x)$ on $i$ together with $b$, appending arbitrary independent inputs on discarded wires. Each Q marginal stays pure. The pure marginal rule therefore gives projected output $(1,x_t)\otimes b_t$. At zero its derivative, after subtracting $(1,x)\otimes Kb$, has spatial part $\dot x_0\otimes b$. Choosing $x$ to be the $l$th spatial basis vector shows that $M_{hl}b$ is proportional to $b$ for every $h,l$. This eigenvalue is continuous in the varying pure input, since it equals $fM_{hl}b$, and lies in the finite real spectrum of $M_{hl}$. The sphere is connected. At $j_0$ inputs $(1,z_{j_0})$ and $(1,-z_{j_0})$, all words containing an $A$ annihilate $b$. The all-$B$ word has eigenvalues $+1$ and $-1$ respectively. Constancy forces its coefficient in each $M_{hl}$ to vanish.

It follows that $fM_{hl}=0$ for every nonempty support. The empty support contributes only a local skew. By linearity, discarding the Q wires yields an autonomous spatial skew generator on $i$ for every $X\in\mathfrak g$.

**Conclusion for the identity component.** Exponentials generate $G^\circ$. Every $g_0\in G^\circ$ consequently rotates all $L$ marginals independently and induces a single linear transformation $C$ on the Q marginal. The latter preserves $f$ and is an automorphism of the Q marginal state space. For independent inputs with pure $L$ factors all output $L$ marginals remain pure, so factorization and spanning give
$$
g_0=\left(\bigotimes_{i\in L}\operatorname{diag}(1,O_i)\right)\otimes C,\qquad O_i\in\mathrm{SO}(d_i).
$$
The projections to these factors are genuine group homomorphisms, recoverable from the autonomous marginal actions. No independence among the choices of $O_i$ and $C$ is required.

## 3. No disconnected transfer of a wire into a cluster of Q wires

For $i\in L$ take a local circle with weights in $\{0,\pm1\}$ and largest weight one, as in §4 of the companion proof. Let $N_i$ be the closed subgroup generated by its conjugates under $G^\circ$. It is connected and normal in $G^\circ$ and remains supported on $i$ by the factorization just proved. Its fixed space $F_i$ is the tensor subspace where wire $i$ is scalar and every other factor is unrestricted. Indeed its spatial fixed vectors form a proper invariant subspace under $H_i$, hence vanish.

Fix an arbitrary $g\in G$. Its conjugate circle lies in $G^\circ$. The projections onto the individual $L$ factors and the collective Q factor are real circle representations. Their complex weights are integers, a nontrivial real factor has largest weight at least one, and the largest weight of a tensor product is the sum of the largest weights. The unchanged largest weight one forces the conjugate circle to be supported on exactly one factor. Its full connected normal closure $N'=gN_i g^{-1}$ stays on that same factor.

If this factor is $j\in L$, the same normality and transitivity argument gives $gF_i=F_j$. It remains to exclude the collective Q factor.

**An ideal supported on the Q wires.** Suppose $N'$ acts only on $W$ and put $\mathfrak n=\operatorname{Lie}(N')$. It is a nonzero ideal of $\mathfrak g$. Call a Q wire $j$ active if $[\mathfrak n,\mathfrak{so}(3)_j]\ne0$. On any inactive wire the invariant part of the tangent space $\mathcal T_j$ is just $\mathbb R I$. Thus $\mathfrak n$ acts as identity factors there, and there is at least one active wire by normalization.

For every active $j$ the full local algebra $\mathfrak{so}(3)_j$ belongs to $\mathfrak n$. To see this, take the orthogonal projection $P$ from $\mathfrak g$ onto $\mathfrak n$ for an adjoint-invariant positive definite inner product, obtained by compact averaging. Its kernel is an ideal commuting with $\mathfrak n$, and $P$ commutes with all local Q conjugations. Thus $P$ cannot vanish on the local algebra of an active wire. Its image there transforms as the vector representation at $j$ and trivially at the other Q wires. In the Q-only generators there is exactly one such copy. Indeed the other wires contribute identities and the two candidates on $j$ are the local skew and the mixed $B$, the latter forbidden by normalization. Hence the image is the local algebra itself.

Let $k\ge1$ be the number of active wires. The group $N'$ is connected and its Lie algebra has identity factors on inactive wires. It contains all rotations on every active wire. Its fixed space therefore has scalar factors precisely on the active set, with the remaining tensor factors free. Comparing with $F_i$ gives
$$
\frac{\dim V}{d_i+1}=\dim F_i=\dim\operatorname{Fix}(N')=\frac{\dim V}{4^k}.
$$
Since $d_i\ne3$, one has $k\ge2$ and $d_i=4^k-1$ is odd and at least fifteen. By the sphere-action classification $H_i=\mathrm{SO}(d_i)$. A nontrivial connected normal subgroup generated by a circle in this simple Lie algebra is the whole connected rotation group. Thus $\dim N_i=d_i(d_i-1)/2$.

**Contradiction with probability.** Restrict $N'$ to the active $k$-wire space of dimension $4^k$. It preserves the normalization row there and fixes the all-scalar vector $u_k$. Its induced action on the kernel of that row is faithful, since it acts trivially on the complementary scalar line and with identity factors elsewhere. Average an inner product there to make it orthogonal. This real space has dimension $4^k-1=d_i$. The connected image has the full dimension of $\mathrm{SO}(d_i)$ and hence is that group in this metric. It can send any specified nonzero vector to its negative. In particular for a pure product $b$ on the active wires it can negate $b-u_k$. That sends $b$ to $2u_k-b$. The product outcome matching $b$ has probability $2\cdot2^{-k}-1<0$ on the proposed image, impossible. Thus the Q factor cannot be the target.

## 4. Factorization for the full group

The subspaces $F_i$ therefore permute among equal-dimensional $L$ wires. The Haar average over $N_i$ is the projection replacing $i$ by its scalar component, and the average over its conjugate is the corresponding projection at the target. These projections intertwine under $g$. Their product over all $L$ wires extracts the Q marginal with the discarded factors replaced by scalar vectors. Thus the Q marginal evolves autonomously under $g$ as well.

For an individual $L$ marginal, one must also discard the Q factor. Take any elementary rotation circle on a Q wire. Its image by conjugation is supported on one factor, by the same weight argument. If that factor were $j\in L$, the image of its closed connected normal closure in $G^\circ$ would have fixed space $F_j$ by transitivity. Its original normal closure would then fix $g^{-1}F_j=F_i$ for some $i\in L$. This is impossible, since $F_i$ allows arbitrary Q vectors including those moved by the original rotation. Consequently all these circles, and hence the independent Q rotation group, map into transformations supported only on $W$.

The Haar average over the independent Q rotations replaces $W$ by $u f$. Its conjugate subgroup acts only on $W$, preserves $f$ and fixes $u$. Conjugation preserves the dimension of the fixed space, so the conjugate subgroup has only the scalar line as fixed space on $W$. Its average is therefore also $u f$, since it preserves $f$ and $fu=1$. Thus $g$ commutes with this projection. If there are no Q wires take this projection to be the identity.

Composing it with all the $L$ projections except the one at $i$ shows that the marginal at its image wire depends only on the marginal at $i$. The same holds for $g^{-1}$, so the resulting map is an affine bijection of balls, necessarily orthogonal on their spatial parts by central symmetry and preservation of the unit ball. Apply the pure marginal rule to independent inputs with pure $L$ factors. The Q marginal is already autonomous, so the entire output is the claimed tensor product on a spanning set. This proves the result.

## Scope

The claim concerns ball state spaces under the independent control, sharp testing, positivity and tomography assumptions. It says nothing about the actual geometry of physical event increments without additional hypotheses. It does not classify the possible transformations inside the Q subsystem or assume that every composite of Q wires is complex quantum theory. The literature inputs are those of [heterogeneous.md](heterogeneous.md), in particular the classification summarized in [Masanes et al., Table I](https://arxiv.org/pdf/1111.4060) and the question about general local transitivity in [Krumm and Müller, p. 14](https://arxiv.org/pdf/1804.05736). [Müller’s 2021 lecture notes](https://arxiv.org/pdf/2011.01286), just before §4.3, single out the seven-dimensional exceptional action on three or more bits as an open question at that time. This extension is a candidate proof for scrutiny and carries no claim of priority.
