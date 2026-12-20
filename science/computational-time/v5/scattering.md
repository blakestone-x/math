# Recovering the signal space from a reversible gate on a set

**Candidate reconstruction.** A single two-port gate acting on a set of labels can generate its own addition, distance and Hilbert space. We give a fluctuation criterion forcing exactly two complex components and a four-dimensional Lorentz cone. The argument allows arbitrary initial cardinality, infinitely many detectors and infinite-dimensional completions. Uniform randomization over an unknown symmetry group is unnecessary. One centered second moment may drift slightly under any allowed output circuit.

The gate identities are exact. Real-valued readout, the availability of all one-port relabelings preserving specified comparisons, and the use of the operational completion are substantial assumptions. The argument does not derive physical time or its arrow from logic alone.

## 1. A gate and its measurements

Let $X$ be a set with a blank $0$. A reversible gate $H(x,y)=(s(x,y),d(x,y))$ obeys the following rules.

- $H^2$ is the identity. The first output is symmetric in its inputs. The second output vanishes on equal inputs. A blank in the second input gives equal outputs.
- On every two-by-two array, applying the gate to the rows and then the columns gives the same array as applying it to the columns and then the rows. In equations, for $f,g$ independently chosen from $s,d$,
$$
 f(g(a,b),g(c,e))=g(f(a,c),f(b,e)).
$$
- A nonnegative real budget $b$ vanishes exactly on the blank. There is an arbitrary family of scalar detectors $q$ with $0\le q\le b$, including $b$ itself and at least one detector not proportional to $b$. Each detector is conserved across the gate,
$$
 q(s(x,y))+q(d(x,y))=q(x)+q(y).
$$

At this stage there is no assumed algebra, topology or dimension on $X$. Define the comparison
$$
                \rho(x,y)=\sqrt{2b(d(x,y))}.
$$
Section 2 proves it is a metric. Use the completion for all subsequent preparations and tests. Equivalently one can assume that every sequence whose pairwise comparison tends to zero has a limit in the device. If one keeps an incomplete original label set, the theorem concerns its completion. It need not classify restricted operations available on the original set.

A one-port relabeling is a bijection preserving all detectors and all comparisons. A circuit on two ports may use the gate and any such relabeling independently on either port. A randomized setting produces the output of a random such circuit on the given input. Only measurability of the readings used below is required. Even the distribution of settings may depend on the preparation.

For a nonzero pair let $P$ be the budget share of the first output. Put $F(v,w)=\mathbb E(P-1/2)^2$. This is a second moment centered at a fixed reference. It equals the variance when the mean share is one half. Fix $0\le\eta<1/96$. Require that appending **any fixed circuit** to the randomized output changes this centered moment by at most $\eta$, uniformly in the input. This is a bound on an entire appended word, not an error per gate.

With infima taken over unit-budget inputs, put
$$
 A=\inf_v F(v,0),\qquad
 B=\inf_{v_1,v_2,v_3}\max_{i<j}F(v_i,v_j).
$$

**Theorem.** Under these assumptions the inequalities
$$
              1/16+\eta<A<1/8-\eta,\qquad B>0                 \tag{1}
$$
hold if and only if the completed labels are isometric to $\mathbb C^2$ with squared length as budget, the detectors span the real space of Hermitian quadratic forms there, and the gate is the usual balanced sum and difference up to a simultaneous global sign. In the selected model,
$$
           |A-1/12|\le\eta,\qquad |B-1/48|\le\eta .
$$
The allowed totals of detector records, with addition given by collecting ports, form a cone linearly equivalent to the four-dimensional Lorentz cone. There is an exact realization using just twelve equally likely settings.

## 2. Generating addition and real scalars

Write $h(x)=s(x,0)=d(x,0)$. Then $h(0)=0$ and $h$ has inverse $x\mapsto s(x,x)$ by the two applications of $H$ to a blank pair or an equal pair. Interchange with a blank row gives $h(f(a,b))=f(h(a),h(b))$ for $f=s,d$. Define
$$
                         x+y=h^{-1}s(x,y).
$$
This is symmetric with identity zero. Interchange of $s$ with itself gives $(a+b)+(c+e)=(a+c)+(b+e)$. Setting $c=0$ gives associativity. Interchange with $s$ also makes each $f$ additive on pairs, meaning $f(a+c,b+e)=f(a,b)+f(c,e)$. In particular
$$
        h^{-1}d(x,y)=x+h^{-1}d(0,y).
$$
On the diagonal this equals zero, giving inverses. Thus the labels are an abelian group, $s(x,y)=h(x+y)$ and $d(x,y)=h(x-y)$. The blank identity gives $2h^2=I$, so doubling is invertible and dyadic rational scalar multiplication is intrinsic. For example, addition is physically realized as $s(s(x,y),s(x,y))$ as an identity of preparations. No copying operation on an unknown single specimen is being inferred.

Conservation gives $q(hx)=q(x)/2$ and the parallelogram identity
$$
             q(x+y)+q(x-y)=2q(x)+2q(y).
$$
This makes $q$ even. Polarizing by $C_q(x,y)=(q(x+y)-q(x-y))/4$ gives a symmetric biadditive form. Indeed the parallelogram identity gives $C_q(x+z,y)+C_q(x-z,y)=2C_q(x,y)$. Taking $z=x$ and then using halving yields additivity. Also $C_q(x,x)=q(x)$. Nonnegativity of $q(jx+ky)$ for all integers $j,k$ implies $|C_q(x,y)|^2\le q(x)q(y)$ by density of rational ratios. In particular $\rho(x,y)^2=b(x-y)$ defines the norm metric of the positive form $C_b$.

The completion $V$ carries a canonical real Hilbert structure. The bound $|C_q(x,y)|\le\sqrt{b(x)b(y)}$ extends all these forms continuously to Cauchy limits. Addition and dyadic multiplication extend, and $t x$ for real $t$ is the limit of $t_n x$ for dyadic $t_n\to t$ since $\|(t_n-t_m)x\|=|t_n-t_m|\|x\|$. All vector identities follow by continuity. This argument works without separability or a bound on dimension.

By the Hilbert space representation of bounded bilinear forms, $q(x)=\langle M_q x,x\rangle$ for a bounded real selfadjoint operator $0\le M_q\le I$. The map $R=\sqrt2 h$ is an orthogonal involution preserving every detector. Relabelings are exactly the orthogonal maps commuting with all $M_q$. Indeed they fix zero and preserve the inner product by polarization of distance, which implies real linearity by testing against their entire range. Thus $R$ is itself an available relabeling. Appending $R$ on both outputs of $H$ provides the standard gate
$$
              H_0(x,y)=((x+y)/\sqrt2,(x-y)/\sqrt2).
$$

## 3. Excluding independent sectors

Let $\mathcal A$ be the algebra of bounded real operators commuting with all $M_q$. This algebra contains the identity, is closed under adjoints and strong limits, and contains the spectral projections of its selfadjoint elements. Its orthogonal members give the one-port relabelings. Every circuit has two-by-two blocks in $\mathcal A$.

For a fixed unit-budget pair of total budget one write its randomized output as $(x,y)$. Then $\|x\|^2+\|y\|^2=1$. For any orthogonal $U\in\mathcal A$, applying $U$ to the first port and then $H_0$ gives first share $1/2+\langle Ux,y\rangle$. Consequently
$$
 F-\eta\le\mathbb E\langle Ux,y\rangle^2
 \le\mathbb E\|x\|^2\|y\|^2=1/4-F,\qquad
 F\le1/8+\eta/2.                                             \tag{2}
$$
The same argument holds on any nonzero pair by normalizing the outputs by the square root of the total budget. Whenever $U_1,\ldots,U_k$ are available and the $U_j x$ are mutually orthogonal for every $x$, summing and applying Bessel's inequality gives
$$
                    k(F-\eta)\le1/4-F.                        \tag{3}
$$
In particular three such relabelings would contradict (1).

For any orthogonal projection $P_0\in\mathcal A$, the circuit $H_0\,\operatorname{diag}(I,I-2P_0)\,H_0$ swaps the $P_0$ parts of the two ports and keeps their complements. Suppose now $P_0$ commutes with all of $\mathcal A$ and differs from $0,I$. Every circuit preserves its two sectors. Choose unit $e,f$ in the two orthogonal sectors, respectively, and use $v=(e+f)/\sqrt2$ with a blank. At each output write the two sector contributions to the centered share as $D_1/2,D_2/2$. Here $D_i$ is the first share minus one half computed within that sector's own total, which is exactly one half. Swapping just one sector changes the centered share from $(D_1+D_2)/2$ to $(-D_1+D_2)/2$.

Average the following appended circuits. First apply one common $H_0$ on both sectors with probability one half and otherwise do nothing. Then independently swap or keep each sector with equal probabilities. The swaps kill the cross term between the two sector deviations. For a sector output $(u,w)$ normalized to total budget one, before the common mixing the squared deviation is $(\|u\|^2-1/2)^2$. After it the squared deviation is $\langle u,w\rangle^2$. Their sum is at most $1/4$. The average over appended circuits of the total squared deviation is therefore at most $(1/8+1/8)/4=1/16$. Its distance from the original $F(v,0)$ is at most $\eta$. This contradicts (1). Thus $\mathcal A$ has no nontrivial central projection.

## 4. A dimension-free packing argument

Two projections in $\mathcal A$ will be called equivalent when an isometry between their ranges, extended by zero on the initial orthogonal complement, belongs to $\mathcal A$. We give the projection arguments explicitly to cover real Hilbert spaces of unrestricted dimension.

Any two nonzero projections $P,Q$ contain equivalent nonzero subprojections. Indeed the closed span of $\mathcal A P V$ reduces all of $\mathcal A$ by adjoint closure. It also reduces every $M_q$, since those commute with $P$ and all members of $\mathcal A$. The projection on this span is central, hence the span is $V$. Thus $Q T P$ is nonzero for some $T\in\mathcal A$. Its polar partial isometry belongs to $\mathcal A$, for instance by taking the strong limit of $Z(Z^*Z+\epsilon I)^{-1/2}$ for $Z=QTP$. The initial and final ranges give the assertion.

If there is no minimal nonzero projection, any nonzero projection can be split into three nonzero orthogonal pieces. Match subpieces of the first two, then match a subpiece of the first with the third, restricting the second piece accordingly. Thus there are three equivalent nonzero orthogonal subprojections. Take a maximal family of disjoint triples of this kind, using inclusion and unions of chains. The unused projection must vanish. Sum the first, second and third pieces respectively over this family. The implementing partial isometries add by strong limits of finite orthogonal sums. We have partitioned the identity into three equivalent parts.

If a minimal nonzero projection exists, take a maximal orthogonal family of copies of it. Its complement is zero by the matching assertion and minimality. An infinite family splits into three equally numerous families, giving the same partition into thirds. With finitely many copies, write their number as $r$.

**Why a partition into $r\ge3$ equivalent parts is impossible.** Identify their ranges isometrically with one real Hilbert space $W$ using the implementing operators. On each port every real orthogonal $r$-by-$r$ mixing of these copies is an available relabeling. The selective swaps of Section 3 exchange matched copies across ports. Within-port permutations and selective swaps permit arbitrary permutations of all $2r$ copies. Since $r\ge2$, we can bring any two copies to the same port, rotate them by any angle, and undo the permutation. Thus we can append every orthogonal transformation on the $2r$ copy indices by elementary plane rotations and sign changes.

For a fixed normalized output tuple in $W^{2r}$, its Gram matrix is positive with trace one. Under a uniform orthogonal change of the copy indices the first-port share is the trace pairing with a random rank-$r$ projection in real dimension $2r$. For a rank-one Gram matrix this is the squared mass of a uniform real unit vector on the first $r$ coordinates. Normalizing independent Gaussians gives beta $(r/2,r/2)$ distribution and centered moment $1/[4(r+1)]$. For every Gram matrix the centered moment is at most that value by spectral decomposition and convexity of squared deviations. Average over the appended transformations and over the original outputs. The uniform bound on moment drift implies
$$
                     F\le1/[4(r+1)]+\eta.
$$
For $r\ge3$ this contradicts (1). Uniform averaging here is a proof device on a known finite orthogonal subgroup. No invariant probability on the original control group was invoked. Equivalently approximate this average uniformly on the compact set of Gram matrices by finite convex combinations.

## 5. Two copies fail and one complex structure survives

We now have one or two equivalent minimal pieces. On a single minimal piece $W$ the corner algebra has only scalar selfadjoint elements, by spectral projections. Each skew part $J$ has $J^2$ scalar, hence a nonzero skew part can be normalized to an orthogonal complex structure. Independent skew parts can be orthogonalized using the scalar form $-(JK+KJ)/2$. If two remain, their normalized forms anticommute and $I,J,K$ obey (3) with $k=3$. For one copy this is impossible.

With two copies, identify the algebra with two-by-two matrices over the corner by the partial isometries. If the corner has even one normalized skew part $J$, then the identity and
$$
                 \begin{pmatrix}J&0\\0&-J\end{pmatrix},
                 \qquad\begin{pmatrix}0&I\\-I&0\end{pmatrix}
$$
again obey (3) with $k=3$. Otherwise the corner contains only real scalars. The entire circuit therefore acts by a real orthogonal four-by-four matrix on the four copies across two ports. If $\dim_{\mathbb R} W=1$ all detectors are scalar, contrary to the assumption. Choose orthogonal unit vectors in $W$ and put one in each copy of the first port, scaled by $1/\sqrt2$, with the second port blank. The resulting Gram eigenvalues are $1/2,1/2,0,0$ and cannot change under a circuit. Averaging an appended orthogonal four-by-four matrix as above now yields the centered moment of the average of two diagonal entries of a random rank-two projection. Each has variance $1/12$. Their covariance is $-1/36$ by exchangeability and fixed sum two. The average has variance $1/36$. Thus $F(v,0)\le1/36+\eta$, a contradiction.

For a single minimal piece, a purely real scalar commutant would keep both outputs of a blank experiment on the same real line. Then the right inequality in (2) comparing the inner product to the product of squared lengths is an equality, giving $F(v,0)\ge1/8-\eta/2$, excluded. Exactly one skew direction remains. Its normalized generator gives $V$ a complex Hilbert space structure and the algebra is precisely the complex scalars. In particular the involution $R$ of Section 2 is $I$ or $-I$.

## 6. Recovering dimension and the order

The one-port symmetries are now phases. Together with $H_0$ they generate all two-by-two unitary matrices on the port index. Indeed conjugating opposite diagonal phases by $H_0$ gives a matrix with diagonal $\cos t$ and off-diagonal $i\sin t$. Phase changes turn it into a real plane rotation. Phases and rotations perform ordinary column elimination.

For any unit pair with complex overlap of magnitude $c$, the Gram eigenvalues are $1\pm c$. Averaging an appended unitary gives a first share distributed as $(1-c)/2+cU$ for uniform $U$ on $[0,1]$, using the squared modulus of the first entry of a uniform complex unit row. Hence
$$
           |F(v,w)-c^2/12|\le\eta,\qquad
           |F(v,0)-1/12|\le\eta .                             \tag{4}
$$
Three complex orthogonal unit vectors would give $B=0$ exactly, because each pair's scalar Gram matrix stays fixed for every circuit. Complex dimension one makes all detectors proportional. Thus the dimension is two. In this dimension any triple has Gram trace three and rank at most two, so its squared Frobenius norm $\operatorname{tr}(G^2)$ is at least $9/2$. At least one squared overlap is at least $1/4$, and three real planar unit vectors at $120$ degrees attain equality. This gives the claimed bounds on $A,B$ and verifies the converse inequalities since $\eta<1/96$.

Every $M_q$ is now complex Hermitian. If their real span were proper, it would contain the identity and at most two traceless basis matrices. Diagonalizing the first and choosing the relative phase to make the other real makes all forms real. Orthogonal projection onto the real coordinate plane would be a nontrivial projection in the commutant, impossible. Conversely the full Hermitian span has just the complex scalar commutant, as is seen from the diagonal projections and the real and imaginary off-diagonal basis matrices.

It follows that the output list $(q(z))_q$ equals the injective linear image of $zz^\dagger$ by $Y\mapsto(\operatorname{tr}(M_qY))_q$. Every positive semidefinite Hermitian two-by-two matrix is a sum of at most two such terms by spectral decomposition. In the coordinates
$$
                 Y=\begin{pmatrix}t+z&x-iy\\x+iy&t-z\end{pmatrix}
$$
the cone of allowed totals is $t\ge\sqrt{x^2+y^2+z^2}$. Whether one record can be produced from another with an additional residual record therefore defines the Lorentz order. More precisely one can mix two labels realizing the larger total and two blanks to obtain the two desired labels and two residual labels just when the difference is positive semidefinite. Necessity is conservation. Sufficiency holds since two matrices of labels with equal row Gram matrices are related by a unitary on their columns, by extending the isometry on the row spans. Two-port unitaries generate this four-port unitary by plane elimination.

### A deterministic alternative

Keep the gate, budget, detector, completion and one-port definitions of Section 1. Drop the entire randomization and moment test. Replace it with two structural conditions.

1. The one-port relabelings commute, number more than two and have exactly one nonidentity involution.
2. Among every three unit labels there is a pair for which the first budget share can be varied by changing the two-port circuit.

These conditions are also necessary and sufficient for the same two-component complex record model. Indeed each projection $P$ in $\mathcal A$ gives an involutive relabeling $I-2P$ unless $P=0$. Since $-I$ is already present, only $0,I$ can be projections. Every selfadjoint in the algebra is therefore scalar. More than two relabelings give a nonzero skew part. Were the skew space at least two-dimensional, the orthogonalization in Section 5 would give anticommuting orthogonal relabelings, contrary to commutativity. Thus the commutant is the complex scalars. As above the gate and phases generate all two-port unitaries, so constant share for a unit pair is equivalent to vanishing complex overlap. The triple condition excludes complex dimension at least three, and the nonproportional detector excludes dimension one. Section 6 identifies the record and proves the converse, since the phase circle has only one nonidentity involution. This version requires a structural statement about all relabelings in place of any statistical calibration.

## 7. Twelve discrete settings suffice for the tests

In the selected system the normalized two-port Gram matrix has trace one. Write its diagonal entries as $(1\pm z)/2$ and its upper off-diagonal entry as $(x-iy)/2$. Conjugation by a two-port unitary rotates the real three-vector $(x,y,z)$. This follows directly from diagonal phases generating rotations about the third axis and real two-port rotations generating rotations about the second axis through twice the angle. Both kinds are available. Pick one implementing unitary for each of the twelve rotations obtained by cycling the three coordinates and flipping an even number of signs. Choose uniformly. The mean vector is zero and the second moment matrix is $\|(x,y,z)\|^2 I/3$. Every appended unitary preserves both. The centered share moment is a quarter of the third component's second moment. This realizes exact stability, including for unequal inputs. A detector family realizing the model is the budget together with squared overlap against all unit test vectors.

These twelve settings certify moment compatibility in the ideal system. They do not replace the hypothesis about all possible appended circuits of an unknown system. Sampling a continuous uniform event law also takes additional randomness. The uniform interval and depth constructions in the preceding mixer paper apply if the required preparations, measurements and inter-site channels are supplied. An absolute arrow of time does not follow.

## 8. A finite gate alphabet and one budget detector

Here is a separate route to the same cone. One can dispense with the other detectors, all unknown relabelings and all statistical fluctuation assumptions by giving the device a single phase operation. This makes explicit which new resource is being used.

**Assumptions.** Keep the set, blank and two-port identities of Section 1, with conservation of the budget alone. Assume one bijection $J$ preserving comparisons and fixing zero, whose square sends $x$ to the reversal $h^{-1}d(0,x)$. This is a genuine phase postulate. Work with preparations in the operational completion as before. Call two unit inputs $v,w$ a flat pair when the four numbers
$$
        b(s(v,J^k w)),\qquad k=0,1,2,3,
$$
are equal. Require that a flat pair exists and no triple is pairwise flat.

**Theorem.** These tests force a complex plane of labels. A pair of differential budget readings gives all the rank-one detectors. Totals of these readings form the four-dimensional Lorentz cone. With access to five ports, finite circuits on this gate alphabet can approximate the transformations needed for reachability and uniform interval sampling to arbitrary accuracy. Every completed block of the synthesizing circuit preserves all the recovered total records.

**Proof of the detector statement.** Section 2 with $b$ alone constructs a real Hilbert space, the reversal $x\mapsto -x$ and $H$ equal to the ordinary balanced gate followed by a common orthogonal involution $R$ on both outputs. The isometry $J$ is real linear and satisfies $J^2=-I$. Thus $J$ gives a complex Hilbert space structure, with multiplication by $i$ equal to $J$. For $v$ unit and $w$ arbitrary write $b_k=b(s(v,J^k w))$. Since $R$ preserves the norm, polarization gives
$$
       q_v(w)=\frac{(b_0-b_2)^2+(b_1-b_3)^2}{4}
       =\langle v,w\rangle_{\mathbb R}^2+\langle v,Jw\rangle_{\mathbb R}^2
       =|\langle v,w\rangle_{\mathbb C}|^2.
$$
In particular flatness for unit pairs is exactly orthogonality in the recovered complex structure. The two flatness conditions therefore force complex dimension two. The new $q_v$ are measurements on repeated preparations. They need not be simultaneously measurable on one copy. Their values on a list of signals, added over the list, separate the Hermitian total $Y=\sum_j w_j w_j^\dagger$ because $v^\dagger Yv$ for all $v$ determines $Y$. Four references suffice, namely an orthonormal pair and their normalized sums with relative phase $1$ and $i$. This gives precisely the cone of Section 6.

**Proof of gate synthesis.** The involution $R$ might fail to commute with the recovered $J$. A single use of $H$ then need not conserve every $q_v$. Arrange four ports as a square and apply $H$ first to its rows and then to its columns. Each propagation term acquires $R^2=I$. Thus the entire block is precisely the real orthogonal Walsh transform $H_0\otimes H_0$ on the four port indices. It preserves every recovered total, as do $J$ on an individual port and $J^2$ as a sign flip. Only these complete blocks and phases are used in what follows. This avoids assuming the availability of any continuously adjustable control.

Conjugating a sign flip by the Walsh transform implements a reflection perpendicular to a unit vector with four entries $1/2$. Use the four ports $1,2,3,4$ and then $1,2,3,5$. The two normals have inner product $3/4$, so the product of their reflections rotates their plane through twice $\arccos(3/4)$. This angle is an irrational multiple of $\pi$, since otherwise the rational number $2\cos(\arccos(3/4))=3/2$ would be an algebraic integer by the root-of-unity identity. The integer powers are dense in the rotations of this plane.

For detail, let $A$ be its nonzero skew generator, so $\exp(tA)$ belongs to the closure for all real $t$. Conjugate $A$ by every diagonal sign matrix $D_\epsilon$. Averaging $D_\epsilon A D_\epsilon$ with the signed weights $\epsilon_i\epsilon_j/2^5$ retains only the $ij,ji$ entries. Exponentials of real linear combinations remain in the closure by the matrix product formula $\exp(X+Y)=\lim_n(\exp(X/n)\exp(Y/n))^n$. Thus we obtain all rotations of a coordinate pair for which $A_{ij}\ne0$. The five slots can be addressed in arbitrary order, so we obtain every real coordinate rotation. Conjugating a rotation by $J$ on one of the two ports supplies the imaginary off-diagonal generators $i(E_{ij}+E_{ji})$ in addition to $E_{ij}-E_{ji}$. Conjugation by a real $45$-degree rotation converts the former into $i(E_{ii}-E_{jj})$ up to sign. These generate all trace-zero skew-Hermitian matrices by real linear combination. Every special unitary is the exponential of one by diagonalization and adjustment of a single eigenangle by multiples of $2\pi$. The closure thus contains $\mathrm{SU}(5)$.

Every four-port unitary can be extended to determinant one by choosing a compensating phase on a blank fifth slot. Consequently the tests of Section 6 work in the closure. For the converse, a limit of reachable preparations must conserve the total since all the complete blocks do so exactly. Therefore the same residual-matrix test is necessary and sufficient. The fifth slot here is a sufficient workspace. No minimality claim is made.

**Finite sampling version.** The passage to a continuum of target settings can also be controlled in a finite random experiment. Fix a full total $E>0$ on two occupied ports, and append three blanks. Taking a Haar four-port unitary with the compensating phase gives the uniform interval sample of the preceding mixer paper. Briefly, for a standard complex Gaussian two-by-four matrix with two square blocks, the two block squares have independent densities proportional to exponential of minus trace on the positive cone. This follows by Gaussian integration and the determinant Jacobian of congruence. Their split conditional on the sum is uniform, and row normalization gives the invariant law on orthonormal rows. This proves uniformity at the identity, hence for every $E>0$ by congruence.

For each network size $n$ one can generate each site with $O(\log n)$ fair bits and a precomputed finite menu of words so that eventually the entire sampled precedence graph agrees almost surely with the ideal one under a coupling. Indeed, partition the four-by-four unitaries, inside a fixed box of 32 real coordinates, into $O(n^{160})$ Borel cells of diameter $O(n^{-5})$ by a regular mesh. In each occupied cell choose a representative and approximate its compensated five-port transformation within $n^{-5}$ by a finite word as above. The ideal cell probabilities can be rounded to a common dyadic denominator at least $n^5$ times the number of cells, changing the law by at most $n^{-5}$ in total variation. Use the next power of two as denominator. A coupling with independent ideal sites thus misses some cell with probability $O(n^{-4})$. Otherwise all matrix sites differ by $O_E(n^{-5})$, since the record is quadratic on a bounded set.

In the recovered coordinates the comparison margin between two sites is the time coordinate of their difference minus the Euclidean length of its three other coordinates. A change of order requires an ideal margin of absolute value $O_E(n^{-5})$ in at least one orientation. Conditional on one ideal site, the other is uniform on a bounded region. At each spatial coordinate this bad set has time-coordinate length $O_E(n^{-5})$, hence probability $O_E(n^{-5})$. The union over all pairs is $O_E(n^{-3})$, summable. Coupling each experiment to the corresponding prefix of a single infinite ideal sequence and applying Borel–Cantelli proves the assertion. The same argument works for membership in any fixed finite list of intervals, and by countable intersection for every fixed rational endpoint pair eventually, with a pair-dependent starting index. For uniform limits with continuous target and monotone interval inclusion one may then bracket by finite rational endpoint nets. The assertion also survives any common independent thinning of allowed edges.

This finite construction is an existence bound on setting randomness. The menu may change with $n$. It does not bound the cost of preparing its probabilities, the number of primitive gates in a word, the measurement precision or the time to reprepare sites. Structural comparison tests alone do not implement the communication channels of a clock.

## 9. Antecedents and scope

The interchange argument is related to the Toyoda–Murdoch–Bruck theorem for medial quasigroups [1]. The gate supplies its own group law here. The quadratic polarization is related to Jordan and von Neumann [2]. The matching and packing proof adapts standard comparison of projections [3]. The finite ensemble is the familiar qubit design construction [4]. The four-slot Walsh generator also occurs in dyadic orthogonal circuit synthesis [5]. The finite-dimensional antecedent within this project is the preceding paper on passive mixers. The proposed extension here is the combination of a set-based gate, arbitrary Hilbert completion, a uniform moment-drift test and the exclusion of infinite multiplicity or diffuse sectors. Independent review and a priority search remain necessary.

[1] D. Stanovský, [Self-distributive quasigroups and quandles](https://www.karlin.mff.cuni.cz/~stanovsk/math/slides_loops15_1.pdf), historical theorem on medial quasigroups.

[2] P. Jordan and J. von Neumann, [On Inner Products in Linear, Metric Spaces](https://doi.org/10.2307/1968653), Annals of Mathematics 36 (1935).

[3] V. F. R. Jones, [Von Neumann Algebras](https://cdn.vanderbilt.edu/t2-my/my-prd/wp-content/uploads/sites/3392/2020/10/vonNeumann2015.pdf), Chapter 6. The real-operator steps needed here were proved directly.

[4] A. J. Scott, [Optimizing quantum process tomography with unitary 2-designs](https://doi.org/10.1088/1751-8113/41/5/055308), Journal of Physics A 41 (2008), especially Table 1.

[5] S. M. Li, N. J. Ross and P. Selinger, [Generators and Relations for the Group of Orthogonal Dyadic Matrices](https://arxiv.org/abs/2106.01175).
