# From circuit extension to random intervals and back

**Question.** Can a computation generate the ordering and density used by a chain clock, and can an observer with only local outcomes read anything about that order? Here is a conditional positive result and a limitation. The gate theorem concerns general operational theories. This note uses one specific realization, ordinary finite-dimensional complex quantum circuits. Selecting a three-dimensional ball alone does not establish the availability of all these circuits.

## 1. A comparison made by composition

A checkpoint is a specified surviving branch of a binary filter on a complex system of dimension $r\ge2$. Let $K$ be its surviving amplitude map, a square contraction. Its other branch can be taken to have amplitude $\sqrt{I-K^\dagger K}$. The pair defines an isometry, so adding an initialized binary auxiliary and completing columns gives a unitary implementation. Relabeling the surviving output by a unitary leaves all future filter possibilities unchanged. The invariant of this relabeling is $A=I-K^\dagger K$, the cumulative loss effect. Equality of these Grams implies equivalence by polar decomposition and extension of a partial isometry. Every $0\le A\le I$ occurs.

Say that checkpoint $B$ extends $A$ if the surviving map at $B$ is obtained by appending a contraction $L$ to that at $A$. For $A<I$ with $I-A$ positive definite,
$$
K_B=LK_A,\qquad L=K_B K_A^{-1},\qquad
I-L^\dagger L=K_A^{-\dagger}(B-A)K_A^{-1}.
$$
Thus strict extension by $\|L\|<1$ is equivalent to $B-A>0$. The non-strict version for singular maps follows by defining $L(K_Av)=K_Bv$ on the range and setting $L$ to zero on its orthogonal complement. The Gram inequality makes this well-defined and contractive. This is the finite-dimensional contraction factorization behind the Douglas lemma [1]. All uses of strict extension below start with $A<I$.

For a fixed strict chain $0=A_0<A_1<\cdots<A_m=I$, take $K_j=\sqrt{I-A_j}$. The extensions telescope. The probability of first loss at tap $j$, on input state $\sigma$, is $\operatorname{tr}(\sigma D_j)$ where
$$
D_j=K_{j-1}^\dagger(I-L_j^\dagger L_j)K_{j-1}=A_j-A_{j-1}.
$$
Here $L_m=0$. Measuring until the first loss realizes the complete measurement with effects $D_1,\ldots,D_m$. Sequential decompositions of measurements are established [2]. Each selected chain has this implementation. A set of alternative compatible continuations does not automatically form one realized execution history.

## 2. How to draw the checkpoints

An $r$-level system with a binary auxiliary in a fixed pure state, acted on by a Haar random unitary on $2r$ dimensions, gives an isometry from the first $r$ input columns. Splitting the output in two blocks of size $r$ gives the two branch maps. The loss effect $X$ is exactly uniform for affine volume on $\mathcal W=\{0<X<I\}$, of real dimension $D=r^2$. This known result is a special case of [3, Theorem 5.9 and Corollary 5.14]. Different independent gates give independent checkpoints. Haar sampling and a clean binary auxiliary are substantive choices. For unequal output sizes $a,b\ge r$ the density is proportional to $(\det X)^{a-r}(\det(I-X))^{b-r}$ [3, Theorem 5.13].

For any $0\le A<B\le I$ write $\Delta=B-A$. The map $Y\mapsto A+\sqrt\Delta Y\sqrt\Delta$ sends $\mathcal W$ onto the open order interval $(A,B)$. In an eigenbasis of $\Delta$ each real diagonal scales by $\lambda_i$ and the two real coordinates of each off-diagonal pair together scale by $\lambda_i\lambda_j$. Thus
$$
\Pr(A<X<B)=(\det\Delta)^r.
$$
Conditionally the point pulled back to $\mathcal W$ is uniform. In particular interval volume has the same dependence on $\Delta$ as the $r^2$-th power of normalized chain duration.

## 3. A converse from records alone

**Finite-record theorem.** Fix a probability law $\mu$ on the open window $\mathcal W$. For each deterministic strict chain, prepare a fixed joint state $\rho$ of $k$ inputs, with one copy of the route measurement acting separately on each input. For every consecutive window of taps declare a hit exactly when all $k$ losses lie in that window. Demand that its probability equal the probability that one independent point $X\sim\mu$ lies between the two corresponding checkpoints. The same state is used for all routes. This requirement is equivalent to the following three conditions.

1. $\mu$ is uniform for affine volume.
2. $k=r^2$.
3. Every vector in the support of $\rho$ is invariant under the common action $U^{\otimes k}$ of all $U\in\mathrm{SU}(r)$.

In that case **the entire joint law of hits on a fixed route agrees**, including overlapping windows. One realization uses $r$ independent copies of the $r$-input normalized antisymmetric state. In dimension two these are two independent singlets.

**Necessity of volume and number.** The hit probability on a window of increment $\Delta$ is $\operatorname{tr}(\rho\Delta^{\otimes k})$. In particular, for every translated scalar window $A+t\mathcal W$ entirely inside with $0<A<A+tI<I$, the required mass is $t^k$. These windows can occur on three-step routes. For any continuous test function $f$ supported on a compact subset of $\mathcal W$, extend it by zero. At sufficiently small $t>0$, integrate over translations using affine Lebesgue measure and exchange the nonnegative integrals for positive $f$.
$$
t^{k-D}\int f(A)\,dA
=\int_{\mathcal W}\int_{\mathcal W} f(X-tY)\,dY\,d\mu(X)
\longrightarrow |\mathcal W|\int f(X)\,d\mu(X).
$$
The substitution $A=X-tY$ gives the identity. Some nonnegative $f$ gives two strictly positive finite integrals since the probability is carried by the open window. Hence $k=D$. Varying $f$ now forces normalized affine volume, without assuming a density. The same argument works in any finite-dimensional ordered vector space with a bounded open unit interval and scalar all-pass probabilities $t^k$.

**Necessity of the input sector.** In any orthonormal basis choose $\Delta$ diagonal with entries $0<x_i<1$. The identity required is
$$
\operatorname{tr}(\rho\Delta^{\otimes k})=\prod_{i=1}^r x_i^r .
$$
Coefficients on the left are probabilities of the label occupancies in a common basis. Equality on an open set forces the support of $\rho$ into the subspace with exactly $r$ occurrences of each label. Positivity justifies passing from zero diagonal populations to annihilation of whole rows and columns. This applies in every common basis. Every special unitary diagonalizes in such a basis and acts as the product of its eigenvalues to power $r$, equal to one on the support.

**Sufficiency.** A vector invariant under all determinant-one diagonal phases in any chosen basis must have equal label occupancies there. With $k=r^2$ all occupancies are $r$. Thus the displayed polynomial identity holds for every positive increment by diagonalization. The determinant identity for a totally antisymmetric $r$-input vector gives the explicit construction. For qubits the invariant space is the total-spin-zero space. It need not factor into two pairs.

**Joint agreement.** A nonempty intersection of consecutive tap windows is a consecutive tap window. The event that all labels fall in every window equals the hit for the intersection. The same is true of interval membership of one point on a fixed chain. Empty intersections have probability zero under both rules. All joint occurrence probabilities thus agree, and inclusion-exclusion recovers every Boolean pattern. Equivalently the smallest and largest loss indices determine all hits. Independent repetitions give equality in law of the vector of all interval counts for any finite number of fresh points. The route must be fixed independently of those points. If it is selected using the same sample this argument does not apply.

**What is missing.** The count vector contains no ordering of points internal to a window. It does not by itself return its longest chain. Two fresh points lying between the same pair of successive checkpoints might be comparable or incomparable. Both cases have positive probability, and the hit records coincide. Thus the exact finite correspondence is with the volume clock. The link to the depth clock uses an additional limit theorem.

## 4. What is possible with only click labels?

Assume a destructive route measurement returns one classical loss label per invocation. The experimenter may prepare inputs jointly, retain references, choose inputs adaptively and use private randomness. No description or coherent access to the measurement is given. The protocol must work exactly for every such route. All claims in this section concern the uniform-point target.

**Worst-case cost.** In dimension $r$ at least $D=r^2$ calls are necessary in the worst case, and the preceding construction achieves them. To see this even for a binary route, take $D_1=tI$, $D_2=(1-t)I$. Labels are independent Bernoulli observations regardless of inputs. A finite transcript outputting a hit for the first tap with positive auxiliary probability and fewer than $D$ first labels would give probability larger than $t^D$ for sufficiently small $t$. The target is positive for $t>0$, proving the bound.

**Sharp scalar mean for the complete hit vector.** With $m\ge2$ scalar effects $p_iI$ and all $p_i>0$ summing to one, the minimum expected number of calls among universal exact protocols is
$$
1+\sum_{j=1}^{D-1}\left[(1-p_1)^j+(1-p_m)^j-(1-p_1-p_m)^j\right].
$$
Any output with span inside a proper window requires at least $D$ labels in that window. Send its total probability to zero keeping proportions inside and outside fixed, and apply the preceding transcript argument. The remaining output, the full span, requires seeing both extreme labels. Otherwise send an unseen extreme's probability to zero. The transcript retains positive probability while the full span becomes impossible in the limit. The earliest stop is therefore $D$ calls or the appearance of both extremes. The invariant-state construction can measure inputs one at a time and stop then, since the raw span cannot shrink. Summing the probabilities of still waiting after $j$ calls gives the formula. The result here is an optimality claim on the scalar family, with general achievability of the protocol.

**Two separate routes.** No almost surely terminating protocol using separate unknown destructive measurement boxes can return the corresponding hits of a *common* point on both routes for all choices. Take the two binary scalar checkpoints $xI,yI$, with $0<x,y<1$. A hit below $xI$ and a miss below $yI$ would have probability
$$
(x^{D}-y^{D})_+ .
$$
Each possible finite terminal transcript with positive auxiliary weight has positive probability throughout the open square. An output event of probability zero on $x<y$ must therefore also have probability zero on $x>y$. This contradiction holds even with unbounded expected running cost. The restriction is on a single universal exact sampler with separate boxes. Known parameters, a common refinement, or access to the actual latent point change the problem. A mathematical coupling of different routes exists by using the same $X$.

## 5. A shortcut preserving every final click record

**Proposition.** Suppose the route with $m\ge2$ taps is given in full and only its final loss label is required. Allow arbitrary binary instruments on the system with classical feedback. The label must be a deterministic function of the binary outcomes, with no extra source of output labels. The minimum worst-case number of binary measurement rounds is exactly $\lceil\log_2 m\rceil$. This is the balanced measurement tree of [2] with a matching leaf bound.

**Proof.** Strict increments make every label possible. A depth-$d$ binary tree has at most $2^d$ leaves. Conversely group adjacent labels in a balanced binary tree. For each node let $G$ be the sum of its leaf effects, with $I$ at the root. For each child with sum $H$ use the amplitude $\sqrt H\,G^{-1/2}$. The two adjoint products sum to $I$. The amplitudes telescope to $\sqrt{D_j}$ at leaf $j$. Thus all label probabilities agree, even on entangled probes, by equality of the local effects. Apply the tree to each probe in parallel to preserve every final joint count. This costs ten rounds for 1,024 taps. The construction assumes given matrices, permits recompilation and ignores synthesis costs. It cannot supply intermediate records on demand to another device that selects future settings during the run.

## 6. Interpretation

The order follows from extension of surviving maps and the uniform law follows independently from a particular random gate ensemble or from demanding exact local record statistics. The first comparison concerns *possible composition*. Interpreting every possible extension as a prerequisite is a separate causal postulate. A longest route is a maximum over alternatives, and a circuit can often skip intermediate filters. Neither the minimum number of gates nor wall-clock time is determined by this order. The model starts with direction of composition and probabilities. It contains no prior elapsed duration or background spacetime.

## Sources

1. R. G. Douglas (1966). [On majorization, factorization, and range inclusion of operators on Hilbert space](https://doi.org/10.1090/S0002-9939-1966-0203464-1).
2. E. Andersson and D. K. L. Oi (2008). [Binary search trees for generalized measurement](https://arxiv.org/abs/0712.2665). General precedent for sequential implementation.
3. T. Heinosaari, M. A. Jivulescu and I. Nechita (2020). [Random positive operator valued measures](https://arxiv.org/pdf/1902.04751). Theorems 5.9, 5.13 and Corollary 5.14.

See records_check.py for numerical and finite combinatorial tests. No result here is a claim about observations in a physical spacetime.
