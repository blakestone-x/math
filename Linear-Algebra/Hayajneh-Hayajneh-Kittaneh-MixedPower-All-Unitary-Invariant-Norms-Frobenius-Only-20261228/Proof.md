# Mixed-power monotonicity: exactly the Frobenius norms, for every fixed nontrivial interior exponent pair

Independent internal mathematical/source review passed on the frozen proof. Source M. Hayajneh, S. Hayajneh, F. Kittaneh, On some classical trace inequalities and a new Hilbert–Schmidt norm inequality, Mathematical Inequalities & Applications 21 (2018) 1175–1183, DOI10.7153/mia-2018-21-81, direct https://files.ele-math.com/articles/mia-21-81.pdf printed p1177 Conjecture 1. It asks whether ||A^sB+BA^{1−s}|| ≤ ||A^tB+BA^{1−t}|| for every unitarily invariant norm, A positive semidefinite, B Hermitian, 1/2≤s≤t≤1. Source Theorem 1 pp1178–1179 proves Hilbert–Schmidt case over full range and p1179 proves (s,t)=(1/2,1) for all UI norms. Those are prior. Mandatory further prior: trureturing / Omega Institute exact trace-norm counterexample and formal verification, https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Quantum/Matrix/HayajnehConjectureRefutation.html and https://www.trureturing.org/research/hayajneh-2018-unitarily-invariant-norm/ already refute Conjecture 1 in dimension two, fixed s=1/2,t=3/4. Their matrix-specific discussion explicitly does not establish arbitrary p≥2 or operator norm. No first conjecture disproof claim. Distinct contribution is complete classification of **every** UI norm in each dimension, for **each fixed** interior nontrivial pair, giving in particular strict counterexamples for every Schatten p other than 2 and every interior pair, rather than some trace counterexample. The standard representation of UI norms by symmetric gauges, differentiability of locally Lipschitz functions a.e. (Rademacher), and elementary singular-value derivatives are classical. Direct title/author and exact repo keyword search returned no matching classification; specialty search located the prior trureturing refutation above, not full classification. Priority provisional. No external publication or external acceptance.

## Theorem

Fix an integer n≥2 and real exponents 1/2≤s<t<1. Let N be any unitarily invariant matrix norm on M_n(C). The following are equivalent:
(i) N(A^s B+B A^{1−s})≤N(A^t B+B A^{1−t}) for every positive definite A and every Hermitian B of size n.
(ii) N(X)=c [tr(X*X)]^{1/2} for every X, for some c>0.
Thus norm classification is already forced by strictly positive definite A (no singular-power conventions needed) and real symmetric B (the witness proof below uses only this restricted type), even with one single fixed interior parameter pair. For n=1 all norms are a positive multiple of absolute value and sufficiency is trivial. The statement classifies every norm for the conjecture’s full range as an immediate corollary. It does not classify the pair t=1 with s>1/2 separately; source endpoint s=1/2,t=1 remains known affirmative for all norms. Equality parameter s=t is tautological.

## Proof of necessity

For a UI norm let φ(x)=N(diag(x_1,...,x_n)) be its symmetric gauge on R^n. It is a norm invariant under signs and permutations. Singular-value decomposition gives N(X)=φ(σ(X)), with any ordering of the singular values. Since φ is Lipschitz with respect to Euclidean norm in fixed dimension, it is differentiable Lebesgue-a.e. on the positive orthant. Fix any differentiability point x in that orthant with all coordinates pairwise distinct; these points have full measure (hyperplanes removed). Choose arbitrary two coordinates i,j, ordering them so x_i>x_j. Define u=(x_i−x_j)/2>0 and v=√(x_i x_j)>0. On that two-dimensional coordinate block put
  B_0 = [[u,v],[v,w]],       A_ε = diag(1, ε^{1/(1−t)}),
where w is any fixed real number, 0<ε<1. On every other coordinate set A=1 and B=x_l/2 and let all cross-block B entries zero. Thus A positive definite, B real symmetric for every allowed w and ε.

For an exponent r∈[1/2,t], the selected two-block of A^r B+BA^{1−r} is precisely
  M_r(ε) =
  [[2u, v(1+ε^{(1−r)/(1−t)})],
    [v(1+ε^{r/(1−t)}),
     w(ε^{r/(1−t)}+ε^{(1−r)/(1−t)})]] .
All spectator blocks are exactly x_l, independent of ε and r. At ε=0 both blocks have limit
  M=[[2u,v],[v,0]],
whose eigenvalues are exactly x_i and −x_j (sum x_i−x_j=2u, product −x_ix_j=−v²). The positive singular values x_i,x_j are distinct from each other and all spectators. Since s<t and s≥1/2, both s/(1−t) and (1−s)/(1−t) exceed 1 (t>1/2). Hence M_s(ε)=M+o(ε). At r=t, (1−t)/(1−t)=1 and t/(1−t)>1, so
  M_t(ε)=M+ε E+o(ε),    E=[[0,v],[0,w]].
All perturbations here are real. Spectator singular values remain fixed. For ε small, continuity and distinctness let us label singular values near their corresponding x_l, without changing φ by permutation. The left norm equals φ(x)+o(ε) (e.g. matrix norm Lipschitz or standard singular-value continuity/Lipschitz). 

For completeness, calculate first derivatives of the right singular values. If a real symmetric M has a simple nonzero eigenvalue λ with unit eigenvector q, and |λ| differs from all other singular values, then σ_{|λ|}'(0) = sign(λ) q^T E q. Indeed the corresponding eigenvalue of (M+εE+oε)^T(M+εE+oε) is λ²+ε q^T(ME+E^TM)q+oε; its simple first-order derivative is 2λ q^T E q, from the standard simple-eigenvalue perturbation formula for symmetric matrices (also immediate by multiplying perturbed equation by q^T). Taking positive square root gives the claim. In our block the unit positive-eigenvalue vector is (x_i,v)/√(x_i²+v²). Therefore
  σ_i'(0)= v²(x_i+w)/(x_i²+v²) = x_j(x_i+w)/(x_i+x_j).
The other normalized eigenvector is orthogonal. Since the two expectation derivatives q^T E q sum to tr E=w, the negative-eigenvalue vector has derivative w−σ_i'(0) before the minus sign for its singular value. Thus
  σ_j'(0)= σ_i'(0)−w = x_i(x_j−w)/(x_i+x_j).
For w arbitrary but fixed this calculation is valid and all first-order terms finite; ε small may depend on w. In particular derivatives have no ambiguity of singular value sorting because initial x_l distinct.

Let φ_i(x)=∂_i φ(x). Differentiability gives
 N(M_t⊕spectators)−N(M_s⊕spectators)
  = ε [ φ_i x_j(x_i+w)+φ_j x_i(x_j−w) ]/(x_i+x_j)+o(ε).
If (i) holds for all A,B, this coefficient must be nonnegative for **every real w**. The numerator is affine in w. A real affine function nonnegative on all of R has zero slope. Consequently
  x_j φ_i(x)−x_i φ_j(x)=0.
Since the pair was arbitrary, all φ_i(x)/x_i agree. Thus ∇φ(x)=k(x)x at every differentiability point with pairwise distinct positive entries.

Homogeneity of a norm gives Euler identity ∇φ(x)·x=φ(x) at every nonzero differentiability point: differentiate φ((1+h)x)=(1+h)φ(x) at h=0. Therefore k(x)=φ(x)/||x||_2². The locally Lipschitz function g(x)=φ(x)/||x||_2 on the open positive orthant has almost everywhere gradient
  ∇g=∇φ/||x||_2−φ x/||x||_2³=0.
To justify constancy without an exceptional-line issue: any open ball with closure in the orthant admits mollification on a slightly smaller ball; weak first derivatives of locally Lipschitz g equal its a.e. classical derivatives (standard local Sobolev fact, also follows by one-dimensional Lipschitz absolute continuity and Fubini). Its mollifications thus have gradient zero on the smaller ball, are constant there, and converge uniformly to g on compact subballs. Hence g locally constant. The positive orthant is connected, so g=c globally there. By continuity this identity extends to the closed nonnegative orthant, and sign symmetry extends it to R^n. Since φ is a norm c>0. The singular-value representation proves (ii).

Equivalently for any φ not proportional to Euclidean there must be a differentiability point with distinct positive x and a pair of indices for which slope x_jφ_i−x_iφ_j is nonzero; choose fixed w of suitable sign and large enough absolute value making the coefficient strictly negative, then some sufficiently small positive ε gives a strict reverse inequality. This establishes genuine counterexamples, not a failure merely at ε=0. It does not require identifying the derivative of a norm at a nondifferentiable point.

## Sufficiency (source theorem credited)

For completeness diagonalize A with positive eigenvalues a_i. In that basis B remains Hermitian, so |B_ij|²=|B_ji|². The squared Frobenius norm at exponent r equals Σ_i,j |B_ij|²(a_i^r+a_j^{1−r})². Group each i,j with j,i and observe that each paired expression is convex in r (sum of exponentials of affine functions with nonnegative coefficients) and symmetric under r↔1−r. Indeed swapping i,j sends (a_i^r+a_j^{1−r})² to the corresponding expression at 1−r. The diagonal terms are similarly convex symmetric. Convex symmetric functions on the real line are nondecreasing on [1/2,∞), by midpoint minimum and convexity. Thus the Frobenius norm squared is nondecreasing on [1/2,1]. This is a short independent derivation of already-established source Theorem 1; no novelty claim for sufficiency. Positive semidefinite A follows by continuity and consistent A^0=I convention at r=1.

## Explicit Schatten specializations

For every p∈[1,∞], p≠2, the Schatten p norm is not proportional to Frobenius when n≥2 (compare diag(1,0,...,0) and diag(1,1,0,...,0)); hence theorem gives reverse inequalities for every fixed interior s<t. One can obtain simple concrete parameter families in n=2 without the general Lipschitz theorem. Fix u=1 and tiny v>0. The eigenvalues of M are λ+=1+√(1+v²)=2+O(v²), λ−=1−√(1+v²)=−v²/2+O(v⁴). With x_i=λ+, x_j=−λ−, derivative of the pth power (finite p) of right Schatten norm is p[x_i^{p−1} σ_i'+x_j^{p−1} σ_j']. If p>2, choose w=−3. Then σ_i'~−v²/4, σ_j'~3, first negative term dominates as v→0 since 2(p−1)>2. For p=∞, σ_i' strictly negative for small v, so operator norm reverses directly. If 1≤p<2, choose w=1. Then σ_i'=O(v²)>0 and σ_j'~−1, hence the negative term of order v^{2(p−1)} dominates (also p=1 with exponent zero). B is even positive definite in this latter family for 0<v<1. For each fixed p and s,t choose sufficiently small fixed v, then sufficiently small fixed ε>0. This illustrates that the source p=2 case is the only Schatten survivor across any interior comparison, not a numerical optimization. For n>2, one may pad with A=I, B=0 on extra coordinates for these Schatten examples. The general gauge classification already covers all n.

## Scope

Complete norm family at every fixed interior pair using real matrices with positive definite A. Earlier trace-norm disproof explicitly credited; source theorem Frobenius sufficiency and special endpoint affirmative explicitly credited. No first conjecture disproof, not statement on Conjecture 2 of the same paper, no general classification for t=1,s>1/2, no claim B positive definite for p>2, no external peer review or formalization.