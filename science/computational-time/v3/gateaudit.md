# Why three state coordinates survive reversible interaction

**Research draft for independent verification.** The key calculation gives two evaluations of a single scalar. A nonzero coupling requires $d-1=2$. This argument avoids the classification of sphere-transitive groups, the exceptional Lie groups and case-by-case analysis in the earlier draft. It also covers some controls that cannot take every pure state to every other one.

## The claim and its assumptions

Write $V_i=\mathbb R e_i\oplus U_i$, where $U_i$ is Euclidean of dimension $d_i\ge2$. A local state is $e_i+x$ for $|x|\le1$. Direction tests act by $(t,x)\mapsto(t\pm a\cdot x)/2$ for every unit $a$. The joint normalized state set is compact, convex, contained in $V=\bigotimes_i V_i$ with all-scalar coordinate one, contains all independent preparations, and gives nonnegative probabilities under tensor products of the direction tests. There are finitely many wires. This formulation builds in nonsignaling and local tomography, including linear tensor-product pairing. It allows any intermediate composite satisfying those constraints.

Let reversible gates form a group of affine automorphisms of that set. On each wire independently its closure contains a compact connected group $H_i\le\mathrm{SO}(U_i)$ acting irreducibly over the reals. For now impose the condition
$$
\operatorname{Hom}_{H_i}(\operatorname{Sym}^2 U_i,U_i)=0. \tag{A}
$$
The companion [realtype.md](realtype.md) relaxes (A) for real-type representations and for groups with a nonsingular infinitesimal rotation.

**Theorem.** Put $Q=\{i:d_i=3\}$ and $N=\{i:d_i\ne3\}$. Every reversible gate factors as a transformation of the whole $Q$ sector, individual orthogonals on $N$ and a permutation of equal-dimensional wires in $N$. The factors need not be separately realizable. Thus on identical wires a reversible gate creating correlations from a product input requires $d=3$. With mixed dimensions only the $Q$ sector can participate in reversible correlation generation. Ordinary complex qubit circuits realize this possibility.

**Why transitivity suffices.** A sphere-transitive group is irreducible. If an equivariant quadratic $p$ is nonzero at unit $v$, the stabilizer of $v$ lies in that of $p(v)/|p(v)|$. The two stabilizers are conjugate. An inclusion of compact Lie groups of equal dimension and equal finite component count is equality, since their identity components coincide. But an element sending $v$ to $-v$ fixes $p(v)$ by evenness, a contradiction. Polarization gives (A). If the compact group is disconnected but transitive, the identity component is still transitive on this connected sphere, since its orbits form a finite partition into closed sets.

Condition (A) also holds whenever $-I$ belongs to $H$. An example beyond transitivity is the action of $\mathrm{SO}(2)\times\mathrm{SO}(3)$ on real two-by-three matrices by left and right rotations. It preserves matrix rank. To see irreducibility, identify the rows with the real and imaginary parts of a complex three-vector. An invariant real subspace must be complex by the first action, and the complex standard three-dimensional rotation representation is irreducible. Indeed an invariant complex line would carry a trivial character since the rotation Lie algebra equals its commutator algebra, yet no vector is fixed. A two-plane would have an invariant orthogonal line.

## 1. The local tangent space and a zero-trace functional

Product inputs and product tests both span. Affine gates extend linearly using normalization. Their closure $G$ is compact since images of a basis of normalized products and the corresponding inverse images are uniformly bounded. All limits and their inverses preserve the compact state set. The all-scalar state is fixed. Averaging a state over $G$ gives a fixed normalized state, and independent irreducibility leaves only the all-scalar one. Use $\mathfrak g$ for the Lie algebra of $G$.

A pure one-wire marginal forces factorization across that wire. Conditioning on any product of outcomes on the others gives a positive unnormalized local vector by the direction tests. At zero weight this vector vanishes. At positive weight the normalized conditional lies in the ball. The marginal is their convex average, so purity makes all positive-weight conditionals equal. The spanning property gives factorization, with no assumption that composite conditional states are freely preparable.

Separate a wire as $(\mathbb R e\oplus U)\otimes W$ and let $u,f$ be the all-scalar vector and normalization row of $W$. For $a$ a spatial skew and $v\in U$ write
$$
A(a)=\begin{pmatrix}0&0\\0&a\end{pmatrix},\qquad
B_v=\begin{pmatrix}0&v^\mathsf T\\v&0\end{pmatrix}.
$$
Every infinitesimal generator lies in
$$
\mathfrak g\subseteq\bigotimes_i \mathcal T_i,\qquad
\mathcal T_i=\operatorname{span}\{I,A(a),B_v\}. \tag{1}
$$
Indeed the probability of the opposite outcome on a pure input is zero at parameter zero, and nonnegative for both signs of the parameter. Differentiating with arbitrary product inputs and tests on $W$ gives $((1,-x)\otimes I)X((1,x)^\mathsf T\otimes I)=0$ for $|x|=1$. Comparing signs identifies the two off-diagonal blocks. Polarization identifies the symmetric spatial block with the scalar entry times the spatial identity. Apply this at every site in local matrix bases extending bases of $\mathcal T_i$. These tangent constraints occur in [1,2].

For every block $M$ on $W$ of such a generator,
$$
\ell(M):=\operatorname{tr}M-(\dim W)fMu=0. \tag{2}
$$
On each factor normalized trace agrees with scalar entry in (1), and both functionals multiply on simple tensors. The identity need not hold for arbitrary products of blocks. We will apply it to blocks of a commutator, hence of another generator. In addition, every $B$ coefficient $S$ on $W$ obeys $fS=0$ and $Su=0$ by normalization and stationarity of the all-scalar state.

## 2. The dimension identity

Suppose some generator contains a $B$ term at this wire. Under conjugation by $H=H_i$ its projection onto those terms is an equivariant map to copies of the irreducible $U$. Complete reducibility gives a copy of $U$ inside $\mathfrak g$ with nonzero projection. There is no component $I\otimes K$ on this copy because $U$ has no invariant functional. Consequently it has the form
$$
X_v=\sum_\alpha A(a^\alpha_v)\otimes R_\alpha
       +\sum_\beta B_{J_\beta v}\otimes S_\beta,\quad v\in U. \tag{3}
$$
The maps $v\mapsto a^\alpha_v$ are linear equivariants into $\mathfrak{so}(U)$. Choose $J_\beta$ as a linearly independent basis of the commutant $\{J:Jh=hJ\text{ for every }h\in H\}$. This decomposition follows by expanding the $W$ coefficients in any fixed basis. The linear independence of these maps and the final observation of §1 give $fS_\beta=0$ and $S_\beta u=0$ for each $\beta$.

For every $J$ commuting with $H$, the vector $a^\alpha_v Jv$ is equivariant quadratic and therefore zero by (A). In particular each $\langle a^\alpha_v w,z\rangle$ is alternating in all three slots, by skewness and polarization of $a^\alpha_v v=0$.

If the commutant is larger than the real scalars, $E_v=\{Jv:Jh=hJ\text{ for every }h\in H\}$ has dimension at least two for $v\ne0$. Indeed any nonzero intertwiner is invertible by irreducibility, so evaluation on $v$ is injective. For fixed $v$, the skews annihilate $E_v$, and the mixed terms are supported there. Thus $(\mathbb Re\oplus E_v)\otimes W$ is invariant under $X_v$, and the local marginal there stays constant since $fS_\beta=0$. Start from $(e+x)\otimes b$ with unit $x\in E_v$ and a product $b$ on the remaining wires. Factorization by purity implies that the spatial derivative lies in $x\otimes W$. Directly it is $\sum_\beta J_\beta v\otimes S_\beta b$, independent of $x$. Two independent choices make it zero. Products span, contradicting a nonzero mixed part.

The commutant is therefore real scalar, and (3) has a single mixed term $B_v\otimes S$ with $S\ne0$. For unit $v$, $X_v$ on $(e+v)\otimes W$ acts by $S$ alone. Its exponentials are uniformly bounded for every real parameter by compactness. Thus $S$ is diagonalizable over $\mathbb C$ with imaginary spectrum. A nonzero real part or a nontrivial Jordan block would give unbounded growth. In particular
$$
s=\ell(S^2)=\operatorname{tr}(S^2)<0 .
$$

Put $F_{vw}=vw^\mathsf T-wv^\mathsf T$ and
$c_{\alpha\beta}=\ell((R_\alpha R_\beta+R_\beta R_\alpha)/2)$. Taking the spatial skew part of the spatial block of $[X_v,X_w]$ and applying (2) entrywise gives
$$
\sum_{\alpha,\beta} c_{\alpha\beta}[a^\alpha_v,a^\beta_w]
+s F_{vw}=0. \tag{4}
$$
Indeed the mixed-mixed terms give $F_{vw}\otimes S^2$. The spatial skew part of $a^\alpha_v a^\beta_w$ is half their commutator, since both factors are skew. The mixed-skew terms have no spatial-spatial block.

Diagonalize the real symmetric matrix $c$ by an orthogonal change of the family of equivariants. Relabel to write (4) as $\sum_\alpha c_\alpha[a^\alpha_v,a^\alpha_w]+sF_{vw}=0$ with possibly signed weights. Use the Frobenius inner product. Each pullback $\langle a^\alpha_v,a^\alpha_w\rangle$ is a symmetric invariant form and equals $\tau_\alpha\langle v,w\rangle$ by irreducibility. Put $\tau=\sum_\alpha c_\alpha\tau_\alpha$.

**First evaluation.** Pair with any $Z\in\operatorname{Lie}H$. Equivariance yields
$$
\langle Z,[a^\alpha_v,a^\alpha_w]\rangle
=\langle [Z,a^\alpha_v],a^\alpha_w\rangle
=\tau_\alpha\langle Zv,w\rangle,
\qquad
\langle Z,F_{vw}\rangle=-2\langle Zv,w\rangle .
$$
Some $Z$ is nonzero by connectedness and irreducibility in dimension at least two. Hence $\tau=2s$.

**Second evaluation.** For orthonormal basis vectors $v,w$ with $w\ne v$, alternation gives
$$
\langle w,[a^\alpha_v,a^\alpha_w]v\rangle=|a^\alpha_v w|^2,\qquad F_{vw}v=-w .
$$
Fix $v$ and sum over the other $d-1$ basis vectors. The sum of the squared lengths is $\|a^\alpha_v\|_F^2=\tau_\alpha$. Thus $\tau=(d-1)s$.

Since $s<0$, the two evaluations give **$d=3$**. In particular the argument does not need a separate assumption on the number of other wires or on their dimensions.

## 3. Connected gates on a mixed register

There are no $B$ terms on $N$. Every connected irreducible subgroup on a three-dimensional wire is $\mathrm{SO}(3)$, since its proper Lie subalgebras in the cross-product realization have dimension at most one and fix a direction.

On each wire in $Q$, average conjugation over all local rotations or use the difference between averaging over rotations about a chosen axis $v$ and averaging over all rotations. Both preserve $\mathfrak g$. The former keeps only the identity, and the difference projects both vector copies $A_v=A(z\mapsto v\times z)$ and $B_v$ onto the chosen axis. Taking three orthogonal axes and the full average recovers the identity on the tangent space. Projected generators therefore span. For a nonempty active set $J\subseteq Q$ each is a sum of terms with an $A_{v_j}$ or $B_{v_j}$ at each active position and a coefficient on $N$ using only identities and skews. Write $C$ for the coefficient with exclusively $B$ on $J$.

Freeze every active wire except $j$ at $e_k+v_k$, an eigenvector of $B_{v_k}$ of eigenvalue one killed by $A_{v_k}$. The invariant restriction is $C\otimes B_{v_j}+D\otimes A_{v_j}$ on $N$ and wire $j$. For the normalization row $f_N$ one has $f_N C=0$ by normalization and $f_ND$ proportional to $f_N$ by absence of mixed terms in $N$. Thus the marginal on $j$ rotates autonomously about $v_j$. A pure input perpendicular to $v_j$ stays pure and perpendicular. By factorization the full vector has zero spatial projection along $v_j$ there. Its derivative in that direction is $Cb$ for any product input $b$ on $N$. Hence $C=0$.

All terms with nonempty $Q$ support now vanish on discarding $Q$. Terms with empty support use only identities and skews on $N$, with the all-identity coefficient zero by normalization. Thus every marginal in $N$ evolves by an autonomous rotation, and this holds for the whole connected group $G^\circ$.

**Factorization lemma.** Whenever a gate acts by rotations or orthogonals and a permutation on these marginals, remove them algebraically on the output. For any pure product $p$ on $N$ and arbitrary product $b$ on $Q$, the adjusted output is $p\otimes b'$ by purity. Such $b$ span. Every block viewed as an operator on the $N$ space sends each $p$ to a multiple of itself. The multiplier is continuous on a connected set and belongs to the finite real spectrum of that block, so is constant. The $p$ span, hence each block is scalar. The gate factors. This argument covers $Q$ empty as well.

Therefore $G^\circ$ lies in the tensor representation of local rotations on $N$ and a single normalized group on $Q$. Each factor fixes its all-scalar vector and row. Each projection is a homomorphism, since the individual marginals and the normalized $Q$ factor recover all factors uniquely.

## 4. Disconnected gates without a list of sphere actions

Take $g\in G$, $i\in N$. The conjugated group $gH_i g^{-1}$ lies in $G^\circ$. As a representation of $H_i$, the total space has only trivial summands and copies of $U_i$. Each factor in the preceding product is a subrepresentation obtained by inserting all-scalar vectors at other positions. If two factors were nontrivial, their tensor product would contain $U_i\otimes U_i$. For a nonzero infinitesimal generator in $H_i$, the largest imaginary frequency on that product is twice the largest on $U_i$, impossible on the total space. Thus the conjugated group acts on precisely one factor.

Suppose the target is the entire $Q$ sector. Let $\mathfrak h$ be the ideal generated by the conjugate of $\operatorname{Lie}H_i$ inside $\mathfrak g$. Before conjugation the ideal was supported only on $i$, by connected factorization. Its fixed subspace therefore has dimension fraction $1/(1+d_i)$. Its conjugate is supported only on $Q$ by the same factorization.

Let $J$ consist of the wires $j\in Q$ whose local rotation algebra $\mathfrak k_j$ does not commute with $\mathfrak h$. Then $\mathfrak k_j\subseteq\mathfrak h$ for each $j\in J$. Indeed the orthogonal projection onto the ideal for the invariant positive inner product $-\operatorname{tr}(XY)$ is equivariant. It is nonzero on $\mathfrak k_j$, since orthogonal ideals commute and the orthogonal complement of an ideal is an ideal. Among generators supported on $Q$ the only copy of the representation transforming as the local vector at $j$ and trivially elsewhere is $\mathfrak k_j$. Averaging the other rotations leaves just identities there by (1), and a lone $B$ at $j$ is excluded by normalization. Thus the projection has image $\mathfrak k_j$ on this summand. At all remaining positions the ideal uses only identities since it commutes with their rotations.

It follows that the ideal acts only on $J$ and fixes precisely the tensors scalar there, using stationarity of the all-scalar vector and the presence of the local rotations. Thus $1+d_i=4^{|J|}$. Now conjugate the product of all original local groups except $H_i$. It centralizes $\mathfrak h$, because before conjugation the ideal was supported only on $i$. Its generators act as identities in the tensor factors at $J$ by (1) and commuting with their local rotations. The conjugated group fixes the whole subspace with arbitrary $J$ and scalar complement. Its fixed-space dimension is $1+d_i$, so this exhausts its fixed space.

Consequently $g$ maps the single-wire slice with all other positions scalar onto the full $J$ slice with scalar complement. As a state set the first is a Euclidean ball. The second cannot be a ball when $|J|\ge2$. The face where a direction test on one wire is certain is proper and contains distinct product states obtained by varying another wire. A ball has no such face. But $|J|=1$ would require $d_i=3$. This contradiction excludes $Q$ as target.

For $i\in N$ write $F_i$ for the full linear subspace with wire $i$ scalar. If the target is $j\in N$, then $F_j\subseteq gF_i$. Apply the same reasoning to $g^{-1}$ at $j$ to get $gF_k\subseteq F_j$ for some $k\in N$. Hence $F_k\subseteq F_i$, forcing $k=i$. Both inclusions are equalities, giving a permutation preserving dimensions. Averaging each original and conjugate local group intertwines the projections replacing one wire by its scalar coordinate. These are the stated projections because the image group rotates that wire with no nonzero spatial fixed vector.

The intersection of all $F_i$ for $i\in N$ is preserved, and permits arbitrary $Q$. The conjugate of any local rotation group on a three-ball acts nontrivially on this intersection. The previous frequency argument applied to this three-ball shows its target can therefore only be $Q$. The conjugated product of these groups acts just on $Q$ and has one-dimensional fixed space there by restriction to the intersection. Averaging gives the projection replacing the entire $Q$ factor by its normalized scalar vector. Combined with averaging all but one $N$ position, this intertwines single marginal projections up to permutation. The induced marginal maps are affine bijections of balls, hence orthogonal about the center. The factorization lemma completes the proof.

## Referee notes and source boundaries

The earlier proof's use of normalized trace is legitimate only on blocks of a generator. Its seven-dimensional commutator extraction respects that restriction. The mixed proof's dimension argument uses $k\ge2$ and $d_i=4^k-1$ before appealing to a symmetry classification. The present proof replaces both that appeal and the earlier circle choices. No counterexample was found under the explicit tensor-product assumptions. Without a tensor-product pairing or the equivalent local operational constraints, bare nonsignaling statements would not by themselves justify identifying the joint vector space with this tensor product.

The result concerns correlations generated by reversible gates. It does not prohibit correlated preparations, classify the three-ball composite, or identify a physical space with a state ball. The compact-group parameter is used to differentiate reversible transformations. It has no specified relation to elapsed time.

1. Krumm and Müller (2019), [Quantum computation is the unique reversible circuit model for which bits are balls](https://arxiv.org/pdf/1804.05736), Theorem 1, §II.B and Appendix B on p. 14. The conjectured weakening concerns sphere transitivity. The connected theorem there assumes full rotations.
2. Masanes, Müller, Pérez-García and Augusiak (2014), [Entanglement and the three-dimensionality of the Bloch ball](https://arxiv.org/pdf/1111.4060), especially §§III–IV. Their transitive analysis concerns two carriers.
3. Müller (2021), [Probabilistic theories and reconstructions of quantum theory](https://arxiv.org/pdf/2011.01286#page=33), immediately before §4.3. The text identified the seven-dimensional multipartite case as open at the time.
4. [Open Quantum Problems F12](https://openquantumproblems.com/p/F12) concerns much broader convex local systems. Counterexamples built out of non-ball local components there do not settle this restricted question. A targeted literature search did not identify an equivalent statement with proof. This is not evidence of publication priority.
