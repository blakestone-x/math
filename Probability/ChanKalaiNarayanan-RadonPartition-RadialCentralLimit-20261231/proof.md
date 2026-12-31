# Central limit laws for Radon partitions of all fixed radial distributions and all beta balls

Primary source: S. H. Chan, G. Kalai, B. Narayanan, N. Ter-Saakov, M. White, Unimodality for Radon Partitions of Random Vectors, Discrete Comput. Geom. 76 (2026), 2399–2423, DOI10.1007/s00454-026-00870-6, arXiv:2507.01353; actual published primary https://pmc.ncbi.nlm.nih.gov/articles/PMC13759641/ . Theorem2.4 (preprint v1 Theorem2.3) gives the Gaussian Radon-size CLT with variance 1/4−1/(2π). Section7.1 explicitly asks for analogous CLT in the convex-body model, mentioning the unit ball and known Kabluchko–Panzo formula. We prove this unit-ball CLT and more: every fixed positive radial distribution, every positive fixed scale mixture of Gaussians, and all beta laws including parameters varying arbitrarily with dimension. We do not assert the paper's ultra log-concavity/unimodality for these distributions, or CLT for uniform arbitrary convex bodies.

The broad independent-radius extension and weighted empirical-CDF simplification were suggested in collaborative cold reconstruction by the geometry lane; this proof combines those insights with the original column-normalization/projective-angle mechanism.

## 1. Main theorem

Let n=d+2→∞. Take n independent points X_i in R^d in one of the following models. Their directions are uniform and their radial variables as stated. Let S_n denote the size of one of the two parts of their almost surely unique affine Radon partition, chosen by an independent fair coin.

(A) Fixed radial law: X_i=R_i U_i, where U_i are independent uniform unit vectors on S^{d−1}, and R_i are iid with any fixed probability law on (0,∞), independent of the directions. Put V=1/R. There is no boundedness or moment assumption on R. Then
    (S_n−n/2)/√n ⇒ N(0,σ_R²),
    σ_R² = 1/4 − (E V)²/(2π E V²), if E V²<∞,
    σ_R² = 1/4, if E V²=∞.
All positive integer moments of the centered scaled variable converge to their corresponding normal moments; indeed all fixed positive absolute moments converge.

(B) Fixed Gaussian scale mixture: X_i=G_i/V_i, where G_i are independent standard Gaussian d-vectors and V_i iid positive with any fixed law, independent of the G_i. The same variance formula in terms of V holds (the infinite second-moment case again has variance1/4). This is a direct application of the conditional line calculation below, without a normalization error. In particular a multivariate Student distribution with ν>0 fixed, including Cauchy at ν=1, has V proportional to a chi variable with ν degrees of freedom and limit variance
    1/4 − [Γ((ν+1)/2)/Γ(ν/2)]²/(πν).
For Cauchy this is 1/4−1/π². The beta-prime family with exponent (d+ν)/2 is the same model up to scale.

(C) Beta laws of any varying real parameter β_d≥−1: for β_d>−1 draw iid points in the Euclidean unit ball with density proportional to (1−||x||²)^β_d, and for β_d=−1 use uniform surface measure on the sphere. Then the same conclusion holds with σ²=1/4−1/(2π), uniformly in the sense that every chosen parameter sequence β_d≥−1 has this limit and the moment conclusions. In particular this proves the source's desired CLT for uniform balls (β=0) and all ellipsoids by affine invariance. Arbitrary invertible affine images of each of (A)–(C) in each dimension do not change the partition.

## 2. Signs and a Haar-plane bound

For n=d+2 points in affine general position every d+1 are affinely independent, and the augmented matrix with top d rows the coordinates and final row all ones has a one-dimensional kernel. A nonzero kernel vector has all n coordinates nonzero, sums to zero and has both signs. Separate its positive and negative coordinates, normalize each side's coefficients by their common mass, and obtain equal convex combinations. Thus its sign classes are the unique Radon partition. All distributions here have general position almost surely for d≥2: a fixed proper affine hyperplane meets every positive-radius sphere in surface-measure-zero, and independence lets one successively condition on previously sampled points; the same is immediate for standard Gaussian points. Random scaling by a positive number preserves coordinate signs of a coefficient vector.

Let G be a standard Gaussian d×n matrix (columns G_i), E=ker G, so E is a two-dimensional Haar-uniform random linear subspace of R^n. Denote its orthogonal projector by P. We first give a uniform fact about signs of nearby directions in E, which will also provide all-moment uniform integrability. If q,q' are any possibly random unit directions in E and their oriented angle tends to zero in probability, then
    (#{i:q_i>0}−#{i:q'_i>0})/√n →0 in probability.       (1)
Furthermore
    Z_n(E)=sup_{q∈E, ||q||=1}|#{i:q_i>0}−n/2|/√n
has tails bounded by a common subGaussian function (up to absolute constants), hence sup_n E Z_n^p<∞ for every fixed p>0.

Proof of these two facts. A Haar plane in R^n has the law of the column space of B, an n×2 iid standard Gaussian matrix. Let Q=B(B^TB)^{-1/2} be its orthonormal basis, and put C=(B^TB)^{-1/2}; any unit direction is Q u with u a unit direction in R². Its coordinate signs equal those of B_i·C u in row i. Here B_i are iid rotationally invariant two-dimensional Gaussians, with iid uniform angles in [0,2π). Since B^TB/n→I_2 in probability by the ordinary law of large numbers, the condition number of C is bounded in probability (indeed tends to one). The map u↦C u/||C u|| on the unit circle is uniformly Lipschitz whenever this condition number is bounded: the normalized-vector difference is at most 2||C|| ||u−u'||/s_min(C), and chord distance and angle are comparable on the circle. Thus angular closeness in the Haar plane implies closeness of the corresponding testing directions for the iid row angles, except on an event tending to zero.

For the uniform angle sample, a positive dot product corresponds to inclusion in an open semicircle. As that semicircle rotates by angle δ≤π, the difference of counts is the difference of the numbers of sample angles in two antipodal arcs of length δ, with a possible endpoint discrepancy of at most four (iid continuous angles are distinct almost surely). The two arc expectations are equal. The empirical CDF process α_n(u)=√n(F_n(u)−u) for angles divided by 2π has the standard Donsker convergence to a continuous Brownian bridge; its stochastic modulus of continuity tends to zero in probability on any sequence of deterministic shrinking intervals. Equivalently for each ε>0, lim_{δ↓0}limsup_n Pr(sup_{|u−v|≤δ}|α_n(u)−α_n(v)|>ε)=0. Hence the normalized difference of centered counts in arcs of shrinking length is uniformly o_p(1); wrapped arcs split into at most two intervals. This statement is about the supremum over all nearby directions and thus does not require their independence from the plane. Combined with the condition-number event it proves (1).

For any semicircle, its centered count divided by √n is bounded by 2 sup_{u∈[0,1]}|α_n(u)| plus at most an O(1/√n) endpoint term, including a wrapped semicircle. The supremum is unaffected by the invertible direction map u↦C u/||Cu||. The classical Dvoretzky–Kiefer–Wolfowitz inequality gives Pr(sup|α_n|>z)≤2exp(−2z²), proving the moment and tail assertion. These empirical-process theorems are classical antecedents; no independence of chosen sign direction is required.

## 3. Conditional comparison line and its exact sign law

Let v=(v_1,…,v_n) be any positive vector independent of G, possibly random. Conditional on v, the one-dimensional subspace E∩v^⊥ is rotationally invariant under all orthogonal transformations fixing v: the Haar plane has this invariance. For almost every plane the intersection is exactly one-dimensional since Pv≠0. Therefore a fair orientation gives a uniform unit direction in v^⊥. It has the same conditional sign law as
    h−v τ,     τ=(Σ_i v_i h_i)/(Σ_i v_i²),                  (2)
where h_i are iid standard normals independent of v. Indeed this is an isotropic standard Gaussian projected onto v^⊥, whose normalization is uniform and does not affect signs. This exact conditional representation is a weighted version of the Gaussian source's sample-mean sign calculation (Lemma5.1); for constant v it reduces to that formula.

We also need a simple Haar projection estimate. For any deterministic nonzero v, ||Pv||²/||v||² has Beta(1,(n−2)/2) law by projecting a uniform unit vector onto two coordinates. Consequently ||Pv||/(||v||/√n) converges in law to the square root of χ²_2, a positive random variable. This law is the same conditional on any independent random v. In particular the ratio is bounded away from zero in probability in the usual inverse-tight sense: the probability that it is below a tends to zero as a↓0, uniformly for all large n. Also P_{ii} has the same Beta law, so E P_{ii}²=8/[n(n+2)].

## 4. Reduction of fixed radial model to (2), without moments

Couple X_i=R_i G_i/||G_i||; the directions and radii have exactly the stipulated independent laws. Put v_i=1/R_i and T_i=v_i ||G_i||/√d. Then X_i=G_i/(√d T_i), so the affine kernel vector has signs of a nonzero w∈E∩T^⊥: multiplying w_i by positive T_i gives the original linear dependence coefficients, and the affine sum-zero condition is T·w=0. Compare this line to E∩v^⊥.

Condition on v throughout this paragraph (finite coordinates are positive almost surely even if their moments diverge). Write δ_i=T_i−v_i=v_i(||G_i||/√d−1). Flipping the sign of Gaussian column i leaves δ_i and all δ_j unchanged; it changes the sign of P_{ij} for j≠i, because the kernel transforms by the diagonal sign matrix. Thus every off-diagonal expectation in δ^T Pδ vanishes. These conditional expectations are integrable since v finite and Gaussian moments finite. As ||G_i||² is chi-square with d degrees of freedom,
    E[(||G_i||/√d−1)^4]
     ≤ E[(||G_i||²−d)^4]/d^4
     = (12d²+48d)/d^4 = O(d^{-2}),
using |sqrt x−1|≤|x−1| for x≥0. Cauchy–Schwarz and the Haar leverage second moment therefore give
    E_G[||Pδ||² | v]
      = Σ_i v_i² E[P_{ii}(||G_i||/√d−1)²]
      ≤ C_0 ||v||²/(n d).
By conditional Markov, ||Pδ||/(||v||/√n)=O_p(d^{-1/2}) with an absolute uniform probability bound, regardless of the radial distribution. Section3's projection law then gives ||Pδ||/||Pv||=O_p(d^{-1/2}). Hence normalized PT and Pv are close in angle; rotate each by 90 degrees within E using the same measurable plane orientation and choose the same independent fair sign for each resulting direction. These are fair orientations of E∩T^⊥ and E∩v^⊥, and their angle tends to zero in probability. General position as noted ensures the actual line is nondegenerate almost surely. By (1), replacing the actual Radon side count by the exact conditional line count in (2) gives an o_p(√n) difference. This proves the reduction with no inverse-radius moment assumption.

For model (B) the kernel condition is already E∩v^⊥, since X_i=G_i/v_i, so the same reduction holds exactly without error.

## 5. CLT for the iid weighted line, finite or infinite second moment

First suppose m_2=E V²<∞, and put m_1=E V>0. In (2), the iid pairs (v_i,h_i) have positive v_i independent of standard normal h_i. The law of large numbers for v_i² and the CLT for v_i h_i imply
    τ= (Σ_i v_i h_i)/(Σ_i v_i²)=O_p(n^{-1/2}),
    √n τ = (1/m_2) n^{-1/2} Σ_i v_i h_i + o_p(1).
The sign count N=Σ_i 1_{h_i>v_i τ} equals n(1−F_n(τ)), where F_n is the empirical CDF of iid h_i/v_i. Its population CDF F(t)=E Φ(tV) is continuous, F(0)=1/2, and F'(0)=φ(0)m_1 by the mean-value bound |Φ(tv)−1/2|≤|t|v/√(2π) and dominated convergence. Here φ(0)=1/√(2π). The standard empirical CDF Donsker theorem for continuous F implies stochastic equicontinuity of the centered √n empirical process under the F-distance. Since τ→0 in probability, evaluating at τ instead of zero changes the centered process by o_p(1), without needing independence of τ. The differentiability expansion gives
    (N−n/2)/√n
      = n^{-1/2} Σ_i [1_{h_i>0}−1/2−(φ(0)m_1/m_2) v_i h_i]+o_p(1).
These summands are iid centered and square integrable. Their first-term variance is 1/4, the variance of v_i h_i is m_2, and the covariance is m_1 E[h_i 1_{h_i>0}]=m_1 φ(0). Consequently their variance is 1/4−m_1²/(2π m_2), the claimed strictly positive value (Cauchy–Schwarz gives m_1²≤m_2). The ordinary iid CLT proves the result. For a chi variable with ν real positive degrees of freedom, E V=√2 Γ((ν+1)/2)/Γ(ν/2), E V²=ν, giving the stated Student formula. Multiplying V by a deterministic constant cancels from the ratio, as required by affine scaling.

Now suppose E V²=∞. Conditional on v, τ has normal law with variance 1/Σ_i v_i². For any fixed C>0, |τ|≤C/√Σ_i v_i² except with probability Pr(|N(0,1)|>C), uniformly in v. On this event the absolute change in sign count from Σ_i 1_{h_i>0} is at most
    D_C=Σ_i 1_{|h_i|≤C v_i/√Σ_j v_j²}.
The conditional mean divided by √n is bounded using the normal density by
    E[D_C | v]/√n ≤ (2C/√(2π)) Σ_i v_i /√(nΣ_j v_j²).
The ratio on the right tends to zero almost surely: Σ v_i²/n→∞ by the extended law of large numbers (apply ordinary SLLN to each truncation and then raise the truncation). For any fixed M>0, the contribution from v_i≤M is at most M/√(Σ_j v_j²/n)→0, and the tail contribution by Cauchy–Schwarz is at most √(#{i:v_i>M}/n), which converges to √Pr(V>M). Let M→∞. The ratio is bounded by one by Cauchy–Schwarz, so its expectation also tends to zero. Conditional Markov now gives D_C/√n→0 in probability for fixed C; then increase C to make the complementary τ event arbitrarily unlikely. Thus the weighted sign count has the same √n limit as the ordinary iid sign count, namely N(0,1/4). This argument requires no moments of V at all.

For both models, the centered scaled actual sign count is dominated in absolute value by Z_n(E), as are the comparison counts. The uniform DKW tail established in §2 supplies uniform integrability at every fixed power; convergence in distribution hence yields all absolute and integer moment conclusions. This completes (A),(B).

## 6. All beta parameters including uniform ball

For each dimension d take arbitrary β=β_d≥−1. Independently of the Gaussian columns G_i, draw Y_i with chi-square law of real degrees of freedom 2(β+1), using Y_i=0 if β=−1. Define
    T_i=√(||G_i||²+Y_i),  X_i=G_i/T_i.
The radial squared law is Beta(d/2,β+1) for β>−1 by the independent gamma ratio identity (both have scale2), with uniform independent direction. The resulting Lebesgue density on the unit ball is proportional to (1−||x||²)^β (the radial density r^{d−1}(1−r²)^β), and at β=−1 it is exactly uniform sphere. This realizes all claimed distributions for arbitrary real β, not only integer ambient codimension.

The affine kernel signs are those of E∩T^⊥ as before. Let ν=d+2(β+1)≥d and δ_i=T_i/√ν−1. Marginally T_i² has chi-square law of ν degrees of freedom. Thus E δ_i⁴ ≤(12ν²+48ν)/ν⁴=O(ν^{-2}) uniformly. The same Gaussian column sign symmetry (Y unchanged) eliminates off-diagonal terms, and Cauchy–Schwarz yields
    E||Pδ||² =Σ_i E[P_{ii}δ_i²] ≤ C_1/ν.
Now P(T/√ν)=P1+Pδ, where ||P1|| has the same sqrt(nBeta) law bounded away from zero in probability as above. Their oriented perpendicular directions in E approach one another at rate O_p(ν^{-1/2}) uniformly over β≥−1. By (1), the sign counts of these two lines differ by o_p(√n). The line E∩1^⊥ is exactly the Gaussian Radon sign direction; equivalently apply (2)–(5) with constant v_i=1. This proves the source's Gaussian variance 1/4−1/(2π) for every beta sequence, in particular β=0 uniform unit ball. The DKW uniform bound again yields every fixed moment convergence. An invertible affine change of the point cloud preserves all affine dependencies, hence all statements on affine images follow.

## 7. Priority and scope
Direct actual source published DCG2026 §7.1, Theorem2.4 and Lemma5.1 checked; source preprint v1 numbers Theorem2.3 and §7.1. Gaussian sign representation also appears in F. Frick, A. Newman, W. Pegden, Youden’s demon is Sylvester’s problem, Mathematika71 (2025), 9, explicitly credited. Kabluchko–Panzo, A refinement of the Sylvester problem: probabilities of combinatorial types, arXiv:2501.16166, Theorems3.9 and3.13 give exact finite-dimensional beta and beta-prime type integrals; their CLT Corollary3.21 is for exchangeable-increment walk polytopes (and separate conic spherical partitions in §4), not the affine sphere/ball/radial limits here. These are exact adjacent antecedents. He WRS-P013213-v1 and P013228-v1 Dec27 2026 actual bodies inspected: stationary ergodic walk arbitrary law and multiple-walk Gaussian/step formulas under different observation models, not iid radial points. Own source exact ID2507.01353 search zero. Raw WRS14,045/AIRR5,021 source IDs, Radon partitions and Youden terms give the adjacent walk and restricted Tverberg papers only. Historical and current targeted exact queries for beta/ball/sphere radial Radon CLT and inverse-radius variance surfaced the original Gaussian source asking the question and those adjacent types, not the present statements. Classical Haar-plane law, empirical Donsker and DKW, chi-square and gamma/Beta laws, and ordinary CLT are credited. New result is the sign-flip weighted projection reduction, uniform angular sign-count comparison, and exact radial variance dichotomy (including infinite second inverse moment). No first general Gaussian CLT, no general iid nonradial universality, no finite-dimensional ultra log-concavity assertion. No external upload or outreach.