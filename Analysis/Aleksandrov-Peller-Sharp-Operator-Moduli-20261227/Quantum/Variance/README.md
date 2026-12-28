# Sharp scalar compressions of three Hermitian matrices

**28 December 2026 · Proposed resolution of the four-dimensional case of Weaver's lower quantum Turán conjecture**

[Manuscript](paper.pdf) · [Editable source](paper.tex) · [Closest prior results](reviews/three-prior.md) · [Independent check of the proof](reviews/nine-audit.md) · [Handoff](HANDOFF.md) · [Algorithm and channel paper](../README.md)

## Main result

Given any three complex Hermitian $n\times n$ matrices, there is an isometry $X$ with $k$ columns such that
$$
X^* A_j X=\lambda_j I_k\qquad (1\le j\le3)
$$
whenever $n\ge4k-3$. This is sharp. In dimension $4k-4$ split the input into four orthogonal blocks of size $k-1$. Test the first three projections. If all compressions are scalar then so is the fourth. None can have rank $k$, forcing all four to vanish, whereas they sum to the identity.

**What this means.** Think of three measurements on a quantum system. There is always a subspace of at least a quarter of the original dimension, rounded up, on which every state gives exactly the same three mean readings. The conclusion includes all superpositions within that subspace. This concerns the means, and need not imply equality of the entire distributions of three arbitrary observables. For a single measurement with four possible outcomes the conclusion does cover the whole distribution, since the probabilities of three outcomes determine the fourth.

* [Weaver's conjecture](https://arxiv.org/abs/1802.07394v1) predicts $\tau(D,k)=D(k-1)+1$ for every complex operator-system dimension $D$, including the identity. The proposed result gives $\tau(4,k)=4k-3$ for every $k$, or $T^\downarrow(n,j)=5$ on $4j<n\le5j$. It answers [Sadhu's Problem 7.2](https://doi.org/10.5281/zenodo.25602759) affirmatively. **The general conjecture remains open here.**
* [Abylkairov](https://doi.org/10.5281/zenodo.25188339) reached $4k-2$. The remaining endpoint $4k-3$ for each $k\ge3$ decides sharpness. In particular, nine levels always suffice at rank three. Rank two was already known by Soga and Liu. [Source comparison](reviews/three-prior.md)
* Every trace-preserving quantum channel with at most two Kraus operators admits a perfectly correctable subspace of dimension $\lceil n/4\rceil$, and this guarantee is exact even for channels with equal input and output dimensions. Two unrestricted error operators can require a fifth constraint when the identity is adjoined. The normalized assertion alone does not settle that question.

## How the proof gets past the obstruction

The loss measures the failure of all three compressed matrices to be scalar. At rank three in dimension nine it can have a strict positive local minimum even with a perfect code elsewhere. This phenomenon is prior work. [An explicit example with a sum-of-squares proof](strict.tex) and [exact check](nine_check.py) are included. Searching for a decreasing direction at each nonzero stationary point cannot work in this dimension.

1. At rank three, study **all** two-dimensional codes at once. If no third line can be added, a [separation argument](ellipsoid.tex) excludes even a probability mixture of candidate lines with the right mean readings. This step uses the connectedness of a determinant hypersurface and a rank calculation at an exceptional maximum.
2. Separation produces a continuous direction on the two-code space. [An index bound](family.tex) forces every map to the two-sphere to kill its degree-two cohomology class. Yet over the sphere of top eigenlines that class must survive. The [family theorem](family.tex) extends Soga's fixed-system argument using a finite antipodal quotient. It avoids any assumption that one can make continuous choices of codes. [The contradiction](nine.tex) completes the proof.
3. For $k\ge4$ the [fourth-order argument](fourth.tex) rules out positive local minima. [Examples](flat.tex) have nonnegative second variation, so this extra step can matter. [A different proof by generic transversality](generic.tex) also gives existence for all inputs by taking limits.

[Checks of the family theorem](reviews/lift-audit.md) · [Second check and another proof of the lifting step](reviews/va-rankthree.md) · [Fourth-order audit](reviews/fourth-audit.md) · [Second fourth-order audit](reviews/va-fourth-audit.md) · [Joint proof audit](reviews/nine-audit.md) · [Computation transcript](checks.txt)

All reviews here are internal. The geometric proofs have not been verified in Lean. No worldwide priority determination or external endorsement is implied.

## Rank three for any number of tests

**Four observables on eleven levels · 28 December 2026.** This remains the first unresolved rank-three case here. The [crossing argument](tubes.tex) treats a difficulty absent for triples. As the direction varies, the top eigenline can run into another eigenline. The closure of its graph then has a sphere of boundary values at each crossing. The new argument connects these spheres in pairs by carrying along every line in the top two-dimensional space. It gives a [conditional theorem](paper.pdf) with two explicit alternatives for a generic counterexample.

* Some connected component of the graph defined in Section 17 has odd size. Each joining path across a failed edge has to permit a left-hand change followed by a right-hand change in degree six, in the sense defined there.
* A two-code whose space of possible extension vectors has dimension two can have the same readings as a mixture on that space. The set where this happens must have a nonseparating component in the locus of such two-codes. A loop must meet the mixture condition an odd number of times. Its dual class must lie in the kernel of a specified Gysin map.

Neither alternative has been ruled out. [Review of the gluing and transport argument](reviews/tubes-audit.md) · [First calculation on the defect locus](reviews/eleven-topology.md) · [Next operations](HANDOFF.md)

The loop condition has additional consequences. Write $a$ for the first Chern class of the tautological two-plane on the defect-one locus. The class dual to the mixed locus is killed by $a^3$ modulo two. It has an integral lift with an odd period, killed by $a^6$ over the rationals. Thus either of two explicit cup product injections would rule out the second alternative. [Exact elimination and coefficient checks](tube_cups.py) · [Transcript](checks.txt). Both tests now hold on the compact smooth incidence obtained by recording a line in the kernel. In the [compact calculation](reviews/compact-audit.md) the possible correction in degree seven vanishes because a loop carrying a three-dimensional cokernel has zero period. This uses the geometry of the boundary of a convex set of density matrices. Neither cup product injection has been proved.

**A sharper test for joining crossings · 28 December 2026.** [Section 17.6](paper.pdf#page=44) replaces the degree-seven relative group on a tube by finite linear equations once the monodromy is given. A generic family of ordered pairs has a [curve of singular values](nodes.tex) in a three-dimensional parameter space. It suffices for [loops near infinity](ends.tex) to generate the fundamental group of its complement if no strand closes. More generally, [two independent vanishing cycles](vanishing.tex) give one binary variable per based meridian and a [symplectic space of dimension 154](paired.tex). The possible discrepancy between the two ends factors through the fixed vectors modulo transfers in a specified space of crossed homomorphisms. A [four-component link](monodromy.tex) attains the dimension bound with nonzero quotient in an abstract integral representation. Realization in the Hermitian family has not been shown. [Exact checks](meridians.py) · [Review of the first test](reviews/pr-ends.md) · [Second review, including the link](reviews/pr-cycles.md)

**An exact test for joining crossings · 28 December 2026.** [Theorems 33 and 34](paper.pdf#page=48) compute the remaining discrepancy. It is one coordinate of transfer on a [four-dimensional quotient](tate.tex). For a given path, agreement of all endpoint evaluations is equivalent to solvability of a [linear system over the two-element field](dual.tex), or to lifting a specified crossed homomorphism modulo four. The other coordinate always passes. For six linked circles both previous sufficient conditions can fail while the exact test passes. For eight, it can fail even with integral monodromy and an invariant quadratic refinement. These examples concern abstract representations. We have neither realized an obstruction by Hermitian matrices nor proved transport for every path. [Solver](transport.py) · [Certificates](checks.txt) · [Independent review](reviews/pr-tate.md) · [Open geometry and usage](HANDOFF.md#exact-transport-test)

**When linking numbers suffice · 28 December 2026.** [Theorem 36](paper.pdf#page=55) reduces the exact test to one equation per compact component whenever the action on the 154-dimensional space is abelian. Arbitrary knotting is allowed. With no compact components, the endpoint evaluations then agree automatically. The equations use mod-two linking numbers and one ordered vanishing vector per component. A [six-component example](link.tex) with a single common label on the smaller space fails the test even with commuting mod-two transformations on the entire middle group and compatible quadratic refinements. We know no corresponding matrix example. [Independent derivation](reviews/pr-link.md) · [Comparison with the full equations](link_check.py)

**28 December 2026 · Second checkpoint.** For a complex operator system of dimension $D\ge2$, including the identity, the [cyclic argument](cyclic.tex) and [persistence lemma](cayley.tex) give
$$
              2D+1\le\tau(D,3)\le\lfloor5D/2\rfloor .
$$
This reduces the leading coefficient in the general upper bound from $17/6$ to $5/2$. It improves the previously identified bounds for every $D\ge5$. It gives $17\le QR(3,3)\le20$ using [Sadhu's Theorem 1.3](https://doi.org/10.5281/zenodo.25602759), and $T^\downarrow(12,2)=6$. For two arbitrary error operators on twelve levels the worst-case code dimension is exactly three, **including unnormalized pairs**. Dimension eleven remains undecided here.

The idea is to separate two tasks. First make the compressed matrices diagonal in the same three coordinates. A cyclic permutation of those coordinates gives a topological obstruction to keeping their three readings different somewhere in the list, for every choice of coordinates. The conclusion is a single choice making every diagonal constant. At odd $D$ the endpoint needs one extra degree of cohomology. Project onto the third line and turn the remaining equations into the complement of one hypersurface. A compact cycle in the highest possible homology degree persists under small changes of that line, including across singular equations. At a spectral line there is extra room, so the cycle must vanish there. Connectedness forces vanishing everywhere.

* [Original cyclic proof review](reviews/cyclic-audit.md) covers $2n\ge5D$. [Persistence review and literature](reviews/cayley-audit.md) includes $2n=5D-1$. [Alternative proof details](reviews/alternative-persistence.tex)
* [Limitation of the curvature method](cyclic-limit.tex). The proved lower bound on the number of negative directions is within two of optimal at all $D\ge4,\ n\ge 2D+1$. Even the optimum cannot by itself reach the conjectural dimension for $D\ge5$. [Integer check](cyclic_check.py) · [Independent verification and correction record](reviews/cyclic-barrier-review.md) · [Second verifier](reviews/va-cyclic-check.py)
* [Formal scope](formal/README.md). Lean verifies the two abstract linear index arguments and the integer cases for the larger-system theorem. The existence proofs rely on further mathematics outside these formalizations.

## From spectral inequalities to scalar compressions

**28 December 2026** · [Sharp matrix targets and ambient dimension](Ranges/paper.pdf). For $m\ge3$ complex Hermitian tests and $d\ge2$, the proposed exact rank guaranteeing a scalar star center for arbitrary $d$-column matrix targets is $\min(md,(m+1)d-\lceil(m+1)/2\rceil)$. The least size guaranteeing a nonempty star-shaped scalar range in every larger or equal size is asymptotic to $(m^2-1)d$ uniformly in $m$. [Robust diagonal lower examples](Ranges/size.tex) · [Matrix proof](Ranges/matrix-sharp.tex) · [Sign correction and reviews](Ranges/reviews/README.md) · [Remaining two-test gap](Ranges/HANDOFF.md)

**28 December 2026** · For [two complex tests](Ranges/two.tex) the scalar rank needed as a center for matrix endpoints is now either $2d-1$ or $2d$. The lower example excludes the entire open segment and has a [Lean proof in quadratic-form coordinates](Ranges/formal/README.md). The lower value suffices for commuting pairs supported on two lines through the center. [Determinant criterion at the remaining rank](Ranges/determinant.tex) · [Independent review](Ranges/reviews/an-det.md)

**28 December extension.** At $n=D(k-1)+1$ every tuple compressing on a hyperplane to $B_i\otimes I_{k-1}$ for $D$ by $D$ Hermitian $B_i$ has a $k$-code containing $z\otimes\mathbb C^{k-1}$ for some line $z$. The last row and column of each test are arbitrary. The [incidence and transfer proof](tensor.tex) covers noncommuting $B_i$ and also yields existence with some copies conjugated. [Independent check and source comparison](reviews/tensor-audit.md)

[Coupled Gram equations](graph.tex) give another family at the conjectured size, including arbitrarily many cyclic rank-one couplings. The [distinguished-line argument](depth-lemma.tex) gives a sufficient criterion via closed families of readings in the complementary spaces. The [companion paper](Ranges/README.md) exhibits a persistent obstacle to that strategy and determines sharp universal ranks for star centers of joint scalar ranges.

**28 December 2026 · Third checkpoint.** Suppose $r$ Hermitian forms on $n$ dimensions sum to zero. If their numbers of strictly positive eigenvalues are $d_1\le\cdots\le d_r$ with sum $N$, the optimal guaranteed dimension on which all compressions vanish is
$$
\max\{0,n-N+d_1,N-(r-2)n-d_r\}.
$$
Every feasible list has a diagonal worst case. This also works for real symmetric forms. The [proof](inertia.tex) uses a fixed point for matrix square roots. One consequence is that a projective measurement and an arbitrary second measurement with the same labels have identical statistics on some subspace of dimension at least the smallest rank of an outcome of the projective one.

For the general scalar problem, intersect the inequalities $p(A)\le\lambda_k(A)$ over all Hermitian elements of the system with $p(I)=1$. This is a convex outer bound on the possible readings. If it lies in an affine space of dimension at most three, then $n>D(k-1)$ suffices for a code, **regardless of the number of tests**. The proof repeatedly removes a set of constraints by a common zero compression. A singleton is necessarily attained. In contrast, with four tests and arbitrarily large $n$, the region can have interior with every interior point unattainable.

* [Unequal eigenvalue indices](allocation.tex) give a stronger necessary condition on any smallest counterexample. The eleven-dimensional example there has full-dimensional outer region but still admits a reduction.
* [Independent argument and prior work](reviews/balanced-audit.md). The complex two-form case follows from Li and Sze. The full classification of positive-index lists grew out of this review. These proofs have no Lean verification.

## Threshold for negative curvature in larger systems

[Earlier literature report](reviews/variance-prior.md) · [Updated overlap assessment](reviews/three-prior.md) · [Proof audit](reviews/variance-audit.md) · [Coexistence check](reviews/coexistence-review.md) · [Lean verification of the unbounded integer case split](formal/README.md)

Write $I,A_1,\ldots,A_{D-1}$ for a Hermitian basis of a complex operator system on $\mathbb C^n$. On the Grassmannian of $k$-planes take the sum of squared Frobenius norms of the traceless parts of the compressions of the $A_j$. A zero makes every observable scalar on the plane. When the system is spanned by Kraus products, those planes are exactly the codes correcting the channel.

For $D\ge9,\ k\ge3$ put $h=\lfloor\sqrt D\rfloor$ and define $b$ by this table.

| Case | $b$ |
| --- | --- |
| $k\le h$ | $\lceil(D+k^2)/(2k)\rceil$ |
| $k=h+1$ and $D\le k^2-2$ | $\min(k,\lceil D/h\rceil)$ |
| All others | $\lceil D/h\rceil$ |

* **Above $Dk-b$** every positive stationary point has a direction of negative curvature. A code exists. The negative index is at least $q=\lceil(n-Dk+b)/k\rceil$. Relative to the code space the Grassmannian can be built up to homotopy with cells of dimension at least $q$. This gives path connectivity for $q\ge2$ and simple connectivity for $q\ge3$.
* **Throughout $D(k-1)<n\le Dk-b$** some systems have both a positive local minimum and a regular zero. For $D\ge k^2$ and in the incomplete-test case of the paper the minimum can have a positive definite Hessian. In those cases both features persist under small perturbations. The paper realizes the loss, up to scale, as the sum over all ordered Kraus products of a normalized channel.
* **At or below $D(k-1)$** the familiar block obstruction can preclude codes altogether, subject to $k\le n,\ D\le n^2$.

**Attribution update.** [Yu-Xuan Zhang, Theorem 2](https://doi.org/10.5281/zenodo.25294971) and [Sadhu, Theorem 1.4](https://doi.org/10.5281/zenodo.25602759) already give the real-coefficient bound and its leading asymptotics. The sufficient dimension here agrees or improves by one. The main further claim is an exact threshold with matching examples throughout the excluded interval. The sharpness is for this second-order criterion. **Weaver's general conjecture** that $n>D(k-1)$ suffices for a code **remains open** in this work.

## Why the proof is different

Once all images of the frame span the ambient space, the simplest direction of descent is lost. Stationarity itself gives linear relations among those images. The [first variation and averaging argument](descent.tex) shows how to turn remaining real or complex degrees of freedom into a family of perturbations with negative average curvature. [Extreme eigenvectors](boundary.tex) handle a dimension transition.

For the [converse](obstruction.tex), the existence of a cancelling random perturbation is a convex feasibility problem. With [suitable traceless tests](constructions.tex), covariance identities force every candidate perturbation to vanish. Separation then selects the previously free blocks of the observables. When the Hessian has zero modes the proof controls the actual loss near the plane. [The coexistence proof](coexistence.tex) restricts the separator to leave room for a perfect code, and [the topology argument](topology.tex) uses the index bound above the threshold.

## An exact test case

For $D=9,k=3$, the proposed theorem guarantees descent from $n=25$. The conjectured threshold for existence is $19$. At $n=24$ the following files specify all eight observables and certify a strict positive local minimum alongside a regular exact code.

1. [example.py](example.py) fixes the Gaussian integer matrices $K_j$ and $B_j^*$. The top block is $K_j/128$. [certificate.txt](certificate.txt) consists of eight groups of 21 rows. Each row lists the 21 real parts followed by the 21 imaginary parts of a row of the bottom block multiplied by 4096.
2. [verify.py](verify.py) uses integer arithmetic for the characteristic polynomial of the scaled quadratic form on the 126-dimensional real tangent space. It also checks rank 64 modulo 65537 for the derivative at the zero. The binary64 calculations prior to integer conversion use Gaussian integers with exact small components. [Output](checks.txt)
3. [An independent check](reviews/audit-cert.py) forms the quadratic coefficient by direct contraction and tests positivity by exact leading principal minors. It uses a different positive scaling. [find.py](find.py) is an optional numerical least-squares search using SciPy. The supplied certificate is sufficient for both verifiers. Copy the files to a scratch directory before running the search to avoid overwriting it.

~~~sh
python3 -B verify.py
python3 -B reviews/audit-cert.py
python3 -B reviews/audit-integers.py
~~~

The integer case scans provide additional bounded diagnostics. The mathematical proof covers the unbounded ranges. The reviews are internal. No worldwide priority determination or external specialist evaluation is implied.
