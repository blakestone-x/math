# The maximum-likelihood out-of-sample adjacency spectral embedding has the oracle Gaussian limit

Candidate complete resolution of the asymptotic normality conjecture of Levin, Roosta, Mahoney and Priebe (ICML 2018, PMLR 80, 2975–2984), restated by Levin, Roosta, Tang, Mahoney and Priebe (JMLR 22 (2021), 1–59, article 19-852). Independently internally audited; wider priority screening remains provisional. No Lean or external review asserted.

## 1. Source and result

The 2018 source https://proceedings.mlr.press/v80/levin18a.html and https://arxiv.org/abs/1802.06307 introduces the plug-in constrained maximum-likelihood (ML) out-of-sample (OOS) adjacency spectral embedding (ASE), proves its consistency rate, and conjectures a CLT analogous to its Theorem 3 LS CLT. The expanded 2021 source https://jmlr.org/papers/volume22/19-852/19-852.pdf (also https://arxiv.org/abs/1910.00423) gives the ML estimator in Eq. (9), the same-model concentration Theorem 8 (p.13), the LS CLT Theorem 11 (p.15), and explicitly reiterates the ML CLT conjecture in §4.1, p.18 (Fig.2). The theorem below uses precisely the strict-margin assumptions of Theorem 8 and proves the ML distributional conjecture with explicit covariance, including Procrustes alignment as used in their experiments. This is not a claim that the ML and LS covariance are identical.

Let d be fixed and F a probability law on R^d with compact support K, positive definite second moment matrix Delta=E[XX^T], and some eta>0 such that eta<x^T y<1−eta for all x,y in K. Draw X_1,...,X_n iid F. Regard X as the n by d matrix with rows X_i^T. Given X, draw a loopless undirected random dot product graph with independent Bernoulli(X_i^T X_j) edges i<j; A_ii=0. For fixed w in R^d satisfying eta<X_i^T w<1−eta for every possible X_i in K, independently of A given X draw conditionally independent new-edge indicators a_i with Bernoulli(p_i) laws, p_i=X_i^T w.

Let Xhat denote the ASE from the d leading eigenvectors of A in absolute eigenvalue order with square-root absolute eigenvalues, as in the source. Let Q_n be an orthogonal alignment with Y=Xhat Q_n^T minimizing ||Y−X||_F. On high probability events the d leading eigenvalues are positive, so AY=Y(Y^T Y). Fix 0<epsilon<eta. The exact source ML estimate what maximizes
    sum_i [a_i log(Xhat_i^T v)+(1−a_i)log(1−Xhat_i^T v)]
subject to epsilon <= Xhat_i^T v <=1−epsilon for all i.
On the event of no feasible optimizer define an arbitrary measurable fallback. Let uhat=Q_n what, so its corresponding objective is evaluated using rows Y_i.

Define I(w)=E[XX^T / ((X^T w)(1−X^T w))]. This matrix is positive definite.

**Theorem.** With the above assumptions, with probability tending to one the feasible set is nonempty and compact and the ML optimizer unique and interior. Its exact asymptotic linear representation is
    sqrt(n)(uhat−w)
      = I(w)^(-1) (1/sqrt(n)) sum_{i=1}^n X_i(a_i−p_i)/(p_i(1−p_i)) + o_P(1).
In particular it converges in law to N(0, I(w)^(-1)). This is exactly the Fisher covariance of the oracle ML estimator with known in-sample latent positions. The aligned plug-in and oracle optimizers differ by o_P(n^(-1/2)) on the same data. The result also holds jointly for any fixed finite number of OOS vertices with fixed latent positions satisfying the margin and conditionally independent new-edge vectors, with independent Gaussian blocks. For iid OOS positions with law F independent of the in-sample data the corresponding limits are conditionally independent centered normals given the positions, and hence the marginal limit is the appropriate mixture of normals.

The standard errors are consistently estimable in the original ASE coordinates. In the aligned coordinates let
    Ihat = (1/n) sum_i Y_i Y_i^T / [(Y_i^T uhat)(1−Y_i^T uhat)].
Then Ihat -> I(w) in probability, and
    n(uhat−w)^T Ihat (uhat−w) -> ChiSq_d
in distribution. These give usual asymptotic confidence ellipsoids modulo the unavoidable rotation of the whole embedding.

The covariance I(w)^(-1) is no larger in Loewner order than the source's LS covariance
    Sigma_LS(w)= Delta^(-1) E[p(1−p) XX^T] Delta^(-1).
In particular there is an explicit asymptotic efficiency gain rather than merely equal consistency rates.

## 2. A self-contained spectral linearization

Use Euclidean vector norm, operator norm ||.|| and Frobenius ||.||_F. Write P=XX^T, S=X^T X, W=A−P (including the deterministic diagonal −||X_i||²). Since d fixed and X bounded by 1 (take x=y in the margin), the law of large numbers gives lambda_min(S)>=cn and ||S||<=Cn with probability tending to one. Conditional on X, W has independent centered bounded off-diagonal entries indexed by unordered pairs and bounded diagonal. For a fixed real unit vector v, v^T(W−diag W)v=2 sum_{i<j} v_i v_j W_ij has bounded squared coefficient sum, at most 2. Hoeffding and a union bound over a 1/4-net of the unit sphere of size <=9^n show ||W||=O_P(sqrt(n)); the net controls the symmetric operator norm within a factor two. Weyl's inequality therefore separates the d eigenvalues of P of order n from every other eigenvalue of A, whose magnitude is O_P(sqrt(n)). In particular the d leading absolute eigenvalues are positive with probability tending to one, and
    ||Xhat Xhat^T−P|| <= 2||W|| = O_P(sqrt(n)),
because the residual after truncating A has norm O_P(sqrt(n)) bounded by ||W||. The rank of the difference is at most 2d, so its Frobenius norm has the same order. Both factors have Frobenius norms O_P(sqrt(n)).

We first show that minimizing Procrustes alignment guarantees ||E||_F=O_P(1), where E=Y−X. This can be obtained by standard factor perturbation, but here is a direct argument. Put U=X S^(-1/2), so U^T U=I and X=U H with H=S^(1/2). On the good event let Xhat=U Z+R, Z=U^T Xhat, R=(I−UU^T)Xhat. The eigen-embedding identity, projected onto U-perp, gives
    R=(I−UU^T) W Xhat (Xhat^T Xhat)^(-1).
Consequently ||R||_F=O_P(1). By the factor Gram bound,
    ||ZZ^T−H²||_F=O_P(sqrt(n)).
Both ZZ^T and H² have smallest eigenvalues of order n. Put H'=(ZZ^T)^(1/2), and write Z=H'O with orthogonal O via polar decomposition. If D=H'−H then
    H'D + D H = H'^2−H².
For positive definite H',H with eigenvalues >=c sqrt(n), the Frobenius operator inverse of D -> H'D+D H has norm at most 1/(2c sqrt(n)) (diagonalize H',H separately on the left and right). Thus ||D||_F=O_P(1). The trial alignment Xhat O^T differs from X by U(H'−H)+R O^T, Frobenius O_P(1). The optimum Procrustes alignment can only be better. It also ensures X^T Y symmetric positive semidefinite: if X^T Xhat=V D U_0^T is an SVD then the maximizing orthogonal trace alignment gives X^T Y=V D V^T; on the good event X^T Y has full rank because ||E||_F=O_P(1) and S has eigenvalues of order n. Hence C=X^T E=E^T X is symmetric.

Now plug Y=X+E into AY=Y(Y^T Y). Cancelling XS gives
    WX + WE = E S + X C + X E^T E + E(2C+E^TE).                 (1)
Left multiplying by X^T gives
    CS + SC = X^T W X + X^T W E − 2C² − (S+C) E^T E.           (2)
Initially ||C||_F=O_P(sqrt(n)) by ||X|| and ||E||_F. Every term on the right of (2) has Frobenius norm O_P(n). For X^T WX this uses more than the operator norm: conditional on X every entry of its off-diagonal contribution is a centered sum of O(n²) independent bounded variables with bounded coefficients, variance O(n²). The diagonal contribution is O(n). All other terms follow directly from the already established bounds. The Sylvester inverse for S yields ||C||_F=O_P(1), since its eigenvalues are >=cn. Returning to (1) gives the key expansion
    E = W X S^(-1) + R_n,     ||R_n||_F=O_P(n^(-1/2)).           (3)
Indeed WE, XC and XE^T E all have Frobenius norm O_P(sqrt(n)), while E(2C+E^T E)=O_P(1), and multiplying by S^(-1) divides these by order n.

This derivation needs no simple eigenvalues of P or A. It is also unaffected by the loopless graph's bounded diagonal error.

Uniform row consistency follows from (3): conditional on X the entries of WX have bounded deterministic diagonal and centered off-diagonal sum of O(n) independent bounded terms; Hoeffding plus union over n rows and fixed d columns yields max_i ||(WX)_i||=O_P(sqrt(n log n)). Therefore
    max_i ||E_i|| = O_P(sqrt(log n/n)).
We have proved both root-n Frobenius accuracy and the stronger weighted cancellation needed next.

## 3. Cancellation of the plug-in score bias

All subsequent calculations may be made on events of probability tending to one where the foregoing bounds hold and q_i=Y_i^T w is separated from 0,1, with q_i in the strict interior of [epsilon,1−epsilon]. Set h(t)=1/[t(1−t)]. It and its first derivatives are bounded on a fixed compact subinterval of (0,1) containing all p_i,q_i on the good event. For fixed w the true and plug-in scores are
    G_X(w)=sum_i X_i h(p_i)(a_i−p_i),
    G_Y(w)=sum_i Y_i h(q_i)(a_i−q_i).
Subtract and separate noise and signal:
    G_Y(w)−G_X(w)
       = sum_i [Y_i h(q_i)−X_i h(p_i)](a_i−p_i)
         − sum_i Y_i h(q_i)(q_i−p_i).                            (4)
For the first term, condition on X,A. The a_i−p_i are independent centered bounded variables, and the sum of squared coefficient norms is at most C sum_i ||E_i||²=O_P(1). Conditional Chebyshev implies this term is O_P(1). To justify the unconditional claim with a random bound, first restrict to an event where that squared sum is <=M with probability >=1−delta, then use the fixed conditional Markov bound and let M increase. No independence of E_i across rows is needed.

In the second term replacing Y_i h(q_i) by X_i h(p_i) adds an error at most C sum_i ||E_i||²=O_P(1) by q_i−p_i=w^T E_i. Each coordinate of the remaining term has the form
    sum_i v_i (E_i^T w)=v^T E w
with v_i=X_{ik}h(p_i), bounded and measurable with respect to X (w fixed). By (3), |v^T R_n w|<=||v|| ||R_n||_F ||w||=O_P(1). For v^T WX S^(-1)w, conditional on X define t=XS^(-1)w. On the good S event ||t||²=w^T S^(-1)w=O(1/n), max |t_i|=O(1/n), and ||v||²=O(n). The diagonal term v^T diag(W)t has absolute value bounded by C||v||||t||=O(1). The off-diagonal part is sum_{i<j}(v_i t_j+v_j t_i) W_ij with mean zero and conditional variance bounded by
    2||v||²||t||²=O(1).
Conditional Chebyshev again gives O_P(1). Thus the whole score perturbation in (4) is O_P(1), much smaller than the oracle score's order sqrt(n). Ordinary Cauchy–Schwarz without (3) would bound the signal term only by O_P(sqrt(n)), not enough for the CLT.

Consequently
    (1/sqrt(n))G_Y(w) = (1/sqrt(n))G_X(w)+o_P(1).               (5)
Since the unconditional pairs (X_i,a_i) are iid for fixed w, each summand X_i h(p_i)(a_i−p_i) is bounded, centered and has covariance I(w). The standard multivariate CLT gives G_X(w)/sqrt(n) -> N(0,I(w)). (One can equally use a conditional triangular-array CLT given X.)

## 4. Actual constrained optimizer and Hessian

On the high probability events, w is feasible with a fixed margin. Y^T Y/n -> Delta, since X^T X/n -> Delta and the difference is bounded in Frobenius by (2||X||||E||_F+||E||_F²)/n=o_P(1). Thus Y has full column rank and the constraint set {v: epsilon <= Y_i^T v <=1−epsilon} is compact: ||Y v||<=sqrt(n), and sigma_min(Y)>=c sqrt(n), so ||v||<=1/c. The log-likelihood is continuous there, hence an optimizer exists.

Define the negative Hessian
    H_Y(v)=sum_i Y_i Y_i^T [ a_i/(Y_i^T v)^2 + (1−a_i)/(1−Y_i^T v)^2 ].
On the whole feasible set every bracket is >=1, so H_Y(v) is positive definite and >=Y^T Y. This gives strict concavity and uniqueness. On the segment from w to the optimizer v=uhat, Taylor's inequality and optimality imply
    0 <= ell_Y(uhat)−ell_Y(w)
       <= G_Y(w)^T(uhat−w) − (lambda_min(Y^T Y)/2)||uhat−w||².
Therefore ||uhat−w||<=2||G_Y(w)||/lambda_min(Y^T Y)=O_P(n^(-1/2)). Since w has a fixed feasibility margin, Y_i have uniformly bounded norms and the estimation error is o_P(1), the optimizer is interior with probability tending to one and hence satisfies G_Y(uhat)=0.

For the oracle Hessian H_X(w), iid bounded summands and conditional Bernoulli means give
    H_X(w)/n -> E[XX^T(1/p+1/(1−p))]=I(w).
The rowwise uniform ASE consistency and bounded derivative of the Hessian terms on a fixed compact interval away from 0,1 imply
    ||H_Y(w)−H_X(w)||/n -> 0
in probability. In fact each summand difference is at most C||E_i|| on this event. Uniformly along the segment from w to uhat, the same bounded derivative argument gives
    sup_{0<=t<=1} ||H_Y(w+t(uhat−w))−H_Y(w)||/n=o_P(1).
The matrix
    J_n = (1/n) int_0^1 H_Y(w+t(uhat−w)) dt
therefore converges to the positive definite I(w). The exact score identity yields
    sqrt(n)(uhat−w)=J_n^(-1)G_Y(w)/sqrt(n).
Equation (5), bounded iid CLT and Slutsky prove the theorem.

The oracle estimator with true X and the same constraints can be treated by the identical §4 argument with E=0. It has the same asymptotic linear representation on the same a, so the difference of aligned estimators is o_P(n^(-1/2)). The result is therefore not just a Gaussian approximation but first-order equivalence to the fixed-design latent-position oracle.

For a fixed finite number r of OOS latent positions w_1,...,w_r, repeat the estimates for each using the same Y and intersect finitely many good events. The stacked score summands indexed by i are iid bounded, and the conditionally independent new-edge indicators make the off-diagonal covariance blocks zero. Their joint CLT has block diagonal covariance; multiplying by the respective inverse information matrices proves the claimed independent Gaussian blocks. Edges among OOS vertices themselves are ignored, precisely as in the source estimator. For random independent OOS positions with F law, condition on the positions and integrate any bounded continuous test function by dominated convergence, obtaining the joint mixture and conditional normal statement (no independence of the random covariance matrices is required beyond the stated iid positions).

The empirical information Ihat is a law of large numbers plus the same bounded smooth perturbation argument, since max ||Y_i−X_i||=o_P(1) and uhat−w=o_P(1). Positive definite limit gives inversion and square roots continuous in matrices, so Slutsky gives the chi-square pivot. Expressing it in the original embedding frame simply conjugates Ihat by Q_n and rotates the parameter; no observable access to Q_n is needed for estimating covariance in that frame.

## 5. Covariance comparison and efficiency

Let v=p(1−p)>0 and Delta=E[XX^T]. Define vector influence functions
    B_LS=Delta^(-1)X(a−p),
    B_ML=I(w)^(-1)X(a−p)/v.
Both have mean zero, covariances Sigma_LS and I(w)^(-1). Their cross covariance is
    E[B_LS B_ML^T]=Delta^(-1) E[XX^T] I(w)^(-1)=I(w)^(-1).
Hence Sigma_LS−I(w)^(-1)=E[(B_LS−B_ML)(B_LS−B_ML)^T] is positive semidefinite. This requires no commutation of Delta and I(w).

Equality holds exactly when Delta^(-1)X = I(w)^(-1) X/v almost surely; because v>0 this follows by conditioning on X in the squared difference, and conversely. For example if d=1 with two distinct positive support points x_1,x_2 and w such that x_1 w(1−x_1 w) differs from x_2 w(1−x_2 w), both positive mass, the equality is impossible, so ML has strictly smaller limiting variance. In a saturated finite d-block model with exactly d linearly independent support points, equality may hold; we do not assert a strict matrix inequality in every case.

## 6. Prior and limitations

Direct primary checks, December 26, 2026: ICML2018 PMLR proceedings and arXiv1802.06307; expanded JMLR2021 PDF Eq9, Theorem8, Theorem11 and §4.1 Fig2; conventional source-title+conjecture, ML OOS CLT and RDPG Fisher information searches. The searches returned the two original papers, general spectral embedding work, and unrelated ML results, not a matching proof of the exact constrained ASE OOS plug-in CLT. Specialist prior art has not been exhaustively checked. Xie–Xu, *Efficient estimation for random dot product graphs*, JASA 118 (2023), 651–664, DOI 10.1080/01621459.2021.1948419 (arXiv:1910.04333), obtains Fisher efficiency for a one-step estimator of in-sample vertices; their global minimax Bayesian work (arXiv:1904.12070) is also distinct. These are important adjacent antecedents, not the exact constrained plug-in out-of-sample maximizer considered here. No claim of first efficient RDPG embedding is made. Priority is provisional; the absence of discovered prior is not proof of novelty. In-sample one-step proofs involve different dependence and do not automatically settle the exact Eq9 OOS maximizer. Source credits its alignment, constrained ML formulation, consistency and LS covariance; we use a self-contained spectral expansion to prove the previously conjectured distributional result and efficiency comparison. General spectral perturbation and Fisher information identities are classical; the proof does not claim these methods themselves are new.

Scope is the dense fixed-rank PSD RDPG with strict probability margin, exactly matching the source's ML concentration assumptions. Sparse graphs, growing embedding dimension, boundary probabilities, adversarially chosen OOS edges, nonpositive latent product signature, and covariance calculations for a maximum-likelihood Laplacian embedding are not claimed. This is a complete internally audited answer within the authors' actual ML theorem framework, not a proof of every related spectral-embedding question.

References:
- K. Levin, F. Roosta, M. W. Mahoney, C. E. Priebe, Out-of-sample extension of graph adjacency spectral embedding, ICML2018, PMLR80:2975–2984, https://proceedings.mlr.press/v80/levin18a.html.
- K. Levin, F. Roosta, M. Tang, M. W. Mahoney, C. E. Priebe, Limit theorems for out-of-sample extensions of the adjacency and Laplacian spectral embeddings, JMLR22 (2021), 1–59, https://jmlr.org/papers/volume22/19-852/19-852.pdf.
