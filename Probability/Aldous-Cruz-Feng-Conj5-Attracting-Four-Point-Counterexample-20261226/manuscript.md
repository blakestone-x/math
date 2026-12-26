# An attracting four-point fixed distribution disproves the finite metric-space convergence conjecture

Research manuscript, 26 December 2026. Independently reconstructed and internally audited; definitive priority and external peer review remain pending.

## Abstract

Aldous, Cruz and Feng (arXiv:2403.18153, 2024, Conjecture 5) conjectured that iterating their stationary-distribution mapping on any finite metric space with distinct distances converges, for almost every starting law, to a point mass or uniform law on two points. We disprove this by an explicit metric on four points and the order statistic j=40 of k=66 samples: its full-support uniform distribution is a strictly attracting fixed point, and hence attracts an open, positive-measure set of initial laws. The space is also a Euclidean tetrahedron with all six distances distinct. We give an exact integer certificate for the derivative eigenvalues, and show that the attraction persists for an infinite range of order-statistic parameters as k grows. The uniform fixed point from a Latin rank matrix itself is known and credited; the new point is strict attraction on the full-dimensional simplex, in contrast to the previously observed unstable or lower-dimensional examples.

## 1. Source and target

David J. Aldous, Madelyn Cruz and Shi Feng, *Markov chains and mappings of distributions on compact spaces II: Numerics and Conjectures*, arXiv:2403.18153, 27 March 2024, https://arxiv.org/pdf/2403.18153, §5.1 p13 Conjecture 5. Their model on a compact metric space S and fixed integers 1≤j≤k, k≥2: from state s, sample k independent points from θ, and jump to the j-th closest to s. Its unique stationary law is π_{j,k}(θ). Their Conjecture 5 is that on a finite space with distinct distances, for almost all initial laws θ (natural uniform measure on probability simplex, explicitly clarified p14), the iterates π_{j,k}^m(θ) converge to a point mass or uniform measure on a pair. No restriction to j=1 is imposed in that conjecture. Their distinct Conjecture 7 is about π_{1,2} for planar Euclidean spaces and is not addressed here.

The source already supplies non-uniform full-support invariant distributions and examples stable along certain special lower-dimensional perturbations yet unstable generically. It explicitly notes that a Latin square rank matrix is sufficient for the uniform fixed distribution (§5.2, Lemma 6). We do not claim these observations as new. The issue is an attracting non-omnipresent fixed point on a set of initial conditions of positive simplex measure.

The companion Aldous–Feng, arXiv:2404.01348, ALEA 21 (2024), 1407–1416, DOI10.30757/alea.v21-53 proves general convergence to a unique stationary distribution for the single θ-dependent Markov chain. Our iteration is of the stationary mapping itself, not the single-chain trajectory. No uniqueness issue arises in the full-support neighborhood used below.

Conventional literature searches 26 December 2026 for exact source ID, Conjecture 5, stable attracting finite metric fixed points, and authors found the original source, its companion and the MathDB problem entry, with no matching attracting counterexample. The direct author home page and source were checked. Specialist archives were not exhaustively checked. No first-priority claim.

## 2. Four-point metric and transition matrix

Use the Klein group V=(Z/2Z)^2 with elements 0,1,2,3, the group operation bitwise XOR (denoted +). Let distance between unordered pair {s,t} be as follows:
    d(0,1)=100, d(2,3)=101;
    d(0,2)=102, d(1,3)=103;
    d(0,3)=104, d(1,2)=105.
Set d(s,s)=0 and symmetry. All six distances are distinct, and the triangle inequality holds because any side≤105 while the other two sum≥200. For every s the four points in nearest-to-farthest order are s+0,s+1,s+2,s+3. Thus the rank table is a symmetric Latin square; the actual metric need not itself be translation invariant, but its rank order is.

This is even a Euclidean tetrahedron. For the three vectors from vertex 0 to vertices 1,2,3, twice their required Gram matrix is
    A = [[20000, 9379,10207],
         [ 9379,20808,11019],
         [10207,11019,21632]].
The leading principal minors are 20000, 328194359, 4613026193110, all positive; hence A/2 positive definite by Sylvester. Vectors with this Gram matrix in R^3 realize exactly the six prescribed distances by the polarization identity. No claim about a planar realization or Conjecture 7.

For general fixed j,k define
    F(t)=P(Bin(k,t)≥j)=Σ_{v=j}^k binom(k,v)t^v(1−t)^(k−v).
Then F(0)=0,F(1)=1, and by differentiating the binomial sum and telescoping,
    F'(t)=k binom(k−1,j−1)t^(j−1)(1−t)^(k−j).             (1)
For a probability law θ=(θ_s), and for each row s, let
    C_r(s)=Σ_{l=0}^r θ_(s+l), r=0,1,2,3;
    C_(-1)(s)=0.
The chain's transition matrix is
    P(θ)_(s,s+r)=F(C_r(s))−F(C_(r−1)(s)).                 (2)
Indeed the j-th closest lies among the first r+1 ranks iff at least j of the k samples lie there, including repeats. Distinct nonzero distances guarantee a unique rank position; duplicate samples at the same point cause no ambiguity in the chosen location. Each row sums to one.

At the uniform law U=(1/4,1/4,1/4,1/4), put w_r=F((r+1)/4)−F(r/4). Then P(U) is the convolution matrix with P_(s,s+r)=w_r; all columns sum to one, so U P(U)=U. This uniform invariant law is already known from the Latin-square observation. In the interior of the simplex all entries of P(θ) are positive (each at least θ_(s+r)^k, the all-samples-identical event), so stationary law unique. The map Γ(θ)=π_{j,k}(θ) is real-analytic locally around U: solve the linear stationary equations with normalization, replacing one redundant equation by sum=1. The resulting square matrix is invertible at every interior θ because the eigenvalue 1 of positive stochastic P is simple, and its coefficients are polynomial by (2); Cramer's rule gives rational functions with nonvanishing local denominator. This also justifies differentiating the stationary identity.

## 3. Exact derivative in the Klein Fourier basis

Work on the three-dimensional zero-sum tangent space. We use row vectors for perturbations h and stationary distributions. Differentiating Γ(θ)P(θ)=Γ(θ) at U gives
    DΓ_U[h](I−P(U))=U DP_U[h],   Σ_s DΓ_U[h]_s=0.       (3)
The three nonconstant group characters χ:V→{±1}, in vertex order 0,1,2,3, are
    χ_A=(1,−1,1,−1), χ_B=(1,1,−1,−1), χ_C=(1,−1,−1,1).
They form an orthogonal basis of the tangent space. Since P(U) is the symmetric convolution by w (group elements have order two), χ as a row vector is its eigenvector of eigenvalue
    e_χ=Σ_{r=0}^3 χ(r) w_r.
By positivity of the w_r for 1≤j≤k, each e_χ<1, as each nonconstant χ takes a negative value at two group elements.

For h=χ, its prefix perturbation in row s is
    DC_r(s)[h]=Σ_{l≤r} χ(s+l)=χ(s) S_r,
    S_r=Σ_{l=0}^r χ(l), S_(-1)=0.
Set F_i=F(i/4), f_i=F'(i/4). Then by (2)
    DP_U[χ]_(s,s+r)=χ(s)[f_(r+1) S_r−f_r S_(r−1)].
Fix target t. Summing over all rows s=t+r with uniform stationary weights 1/4, and using χ(t+r)=χ(t)χ(r), gives
    (U DP_U[χ])_t = b_χ χ(t),
    b_χ=(1/4)Σ_{r=0}^3 χ(r)[f_(r+1)S_r−f_r S_(r−1)].
Thus equation (3) is diagonal in this orthogonal basis, with the real derivative eigenvalues
    DΓ_U[χ]=v_χ χ, v_χ=b_χ/(1−e_χ).                      (4)

For the chosen j,k both j>1 and j<k, hence f_0=f_4=0; also S_3=0 for each mode. Direct substitution of the three sign patterns yields the following exact formulas:
    v_A=(f_1+f_3)/[4(1−F_1+F_2−F_3)],
    v_B=f_2/[2(1−F_2)],
    v_C=(f_1+f_3)/[4(F_3−F_1)].                          (5)
For clarity e_A=2F_1−2F_2+2F_3−1 and b_A=(f_1+f_3)/2; e_B=2F_2−1 and b_B=f_2; e_C=1+2F_1−2F_3 and b_C=(f_1+f_3)/2. All denominators positive and numerators nonnegative. These are exact derivative values, not inferred from simulations.

## 4. Exact rational certificate for j=40,k=66

Let Q=4^66=5444517870735015415413993718908291383296. For i=0,...,4 put
    B_i=Σ_{v=40}^{66} binom(66,v) i^v (4−i)^(66−v),
    A_i=264 binom(65,39) i^39 (4−i)^26.
Then by (1), F_i=B_i/Q and f_i=A_i/Q. We only need the three interior values, all integers:
    B_1 = 5309808287155508992984350880240
    B_2 = 296336844041332410334036940137997271040
    B_3 = 5426636484977372286387735465507728144112
    A_1 = 672794914275871999071892094234880
    A_2 = 9765169710707482068589918221828662231040
    A_3 = 1072652406113051073176296219356836586240.
Formula (5) therefore gives
    v_A=(A_1+A_3)/(4(Q−B_1+B_2−B_3)),
    v_B=A_2/[2(Q−B_2)],
    v_C=(A_1+A_3)/[4(B_3−B_1)].
All three are positive. The strict rational comparisons
    100(A_1+A_3) < 86·4(Q−B_1+B_2−B_3),
    100 A_2 < 95·2(Q−B_2),
    100(A_1+A_3) < 5·4(B_3−B_1)                           (6)
hold by the displayed integers, giving v_A<0.86, v_B<0.95, v_C<0.05. No numerical eigenvalue tolerance is used. For reference only, their approximate values are 0.8534300331, 0.9484097063, 0.04941611083.

The following complete short Python standard-library certificate checks (6) from the input j,k without trusting the integer prose. It uses integer arithmetic only:

    from math import comb
    j,k=40,66
    Q=4**k
    B=[sum(comb(k,v)*i**v*(4-i)**(k-v)
           for v in range(j,k+1)) for i in range(1,4)]
    A=[4*k*comb(k-1,j-1)*i**(j-1)*(4-i)**(k-j)
           for i in range(1,4)]
    b1,b2,b3=B
    a1,a2,a3=A
    denA=4*(Q-b1+b2-b3)
    denB=2*(Q-b2)
    denC=4*(b3-b1)
    assert min(denA,denB,denC)>0
    assert min(a1,a2,a3)>0
    assert 100*(a1+a3)<86*denA
    assert 100*a2<95*denB
    assert 100*(a1+a3)<5*denC

The exact inequalities already constitute a human-checkable finite certificate; the code is optional reproducibility. Separate internal verifiers reproduced the exact integer comparisons and Gram minors using independent implementations.

## 5. Open-basin attraction disproves the conjecture

The tangent basis χ_A,χ_B,χ_C is orthogonal for the Euclidean norm on the simplex's affine span, and (4) is diagonal in that basis. Hence the operator norm of the derivative there is max(v_A,v_B,v_C)<0.95. Real-analyticity gives continuity of the derivative; there exists a small radius ε>0 for which the affine Euclidean ball centered at U of radius ε is contained in the positive simplex and the operator norm of DΓ on its tangent directions is ≤q_* for some fixed q_*<1 (for instance 0.98). For every θ in this ball the segment between θ and U lies in it, so the fundamental theorem of calculus along that segment gives
    ||Γ(θ)−U||_2≤q_*||θ−U||_2.
Thus the ball is invariant and all iterates from it converge geometrically fast to U. This ball is full-dimensional (dimension 3) in the affine probability simplex, and has strictly positive measure relative to its natural uniform law. U has four nonzero coordinates, hence is neither a point mass nor a uniform law on two points. This contradicts the source's almost-everywhere assertion for this admissible metric and the fixed parameters j=40,k=66.

The basin assertion is stronger than merely exhibiting a fixed point (which might itself be a null exception) or attraction restricted to a symmetry-preserving lower-dimensional family. It demonstrates genuine failure on a positive-measure open set. No stability claim is made about other parameters such as the nearest-of-two map π_{1,2}.

## 6. A whole asymptotic interval of attracting parameter choices

The example is not isolated in the integer parameters. Let j=j_k be integers with j_k/k→q for a fixed
    1/2<q<log 2/log 3.
We prove all tangent eigenvalues (5) tend to zero on the same four-point metric. In particular every such sequence eventually provides attracting counterexamples.

Use binary relative entropy
    I(q||t)=q log(q/t)+(1−q)log((1−q)/(1−t)).
For each fixed t∈(0,1), Stirling's approximation of binomial probabilities and (1) give
    k^−1 log F'(t)→−I(q||t).
Indeed F'(t)=k times probability of exactly j_k−1 successes in k−1 trials, and (j_k−1)/(k−1)→q. If t<q, the binomial upper tail F(t)→0 and its logarithmic rate is −I(q||t): lower bound by its first mass at j_k, upper bound by (k+1) times its maximal summand in the tail, achieved at j_k for all large k since t<q and adjacent-binomial-mass ratios decrease. Similarly F(t)→1 for t>q, either by the law of large numbers or the analogous lower tail. These claims need fixed t only, here t=1/4,1/2,3/4.

Our range q lies in (1/2,3/4), so F_1,F_2→0, F_3→1, all f_i→0 exponentially. In addition,
    I(q||3/4)−I(q||1/2)=log 2−q log 3>0,
    I(q||1/4)−I(q||1/2)=q log 2+(1−q)log(2/3)>0.
The second is increasing in q and at q=1/2 equals (1/2)log(4/3)>0. Thus (f_1+f_3)/F_2→0 by the displayed exponential rates. Also F_1/F_2→0 because I(q||1/4)>I(q||1/2). In v_A's denominator, 1−F_1+F_2−F_3=(1−F_3)+(F_2−F_1)≥ F_2−F_1; therefore v_A→0. In v_B's and v_C's denominators 1−F_2→1 and F_3−F_1→1, so their numerators tending zero imply v_B,v_C→0. By the same contraction argument for each sufficiently large fixed k, U attracts an open simplex ball. We do not make a uniform claim about the basin's radius as k→∞.

This family has strict distinct distances and is a genuine Euclidean metric, and holds for many integer ratios rather than relying on exact equality of lengths or delicate floating-point stability. Order-type perturbations of the six distances preserving the matching ranks leave the entire mapping (2) unchanged, so also preserve this behavior.

## 7. Scope and verification

This is a full negative answer to Conjecture 5 as stated for all order statistics j,k on finite distinct-distance spaces. It does not resolve the different nearest-of-two conjecture, planar Conjecture 7, classification of all invariant measures, or global dynamics outside the attracting neighborhood. The rank-Latin uniform fixed point and source's earlier examples are credited; the exact derivative and open-basin mechanism are the claimed distinct contributions. No definitive priority, accepted publication, formal verification or external peer review is asserted. Independent internal audits checked the rank model, stationary differentiation, exact integer comparison, derivative spectral norm, asymptotic entropy family and source quantifiers.
