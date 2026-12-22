# Full joint path-and-cycle signed/PSD tropical profile; all max-degree-two binomial inequalities
Dec 22. Extends [cycle-only.md](cycle-only.md) §1 from cycles to joint path+cycle lists, using path spectral weights. No common entry bound assumed, each individual kernel bounded. New independently internally audited theorem, verify broader prior art before novelty claim. Prior BR arXiv:2108.06377v2 studies ordinary nonnegative graph NUMBER profiles of paths and even/odd cycles separately; the signed/PSD density domain and mixed profiles here differ.

## 1. Statement and exact LP
Let L_P be finite distinct positive integers (path edge counts), L_C finite distinct integers >=3 (cycle lengths). P_0=K1 density1 not included. Write x^P_k and x^C_e for log absolute tropical exponent coordinates. E_P consists of even L_P in signed domain and all L_P in PSD domain; analogously E_C for cycles. Connected path/cycle positivity precisely those designated sets (PSD path positivity by spectral nonnegative eigenvalues; signed odd negative on constant −1). Absolute tropical profile means all finite coordinate limits of log_R of nonzero densities as R→∞, across individually bounded kernels.

Then exact profile is projection of polynomial-size homogeneous rational LP:
(A) For each cycle k∈L_C, introduce a_k>=0,b_k real, with
 a_k+k b_k=x^C_k,
 a_k+e b_k<=x^C_e for each e∈E_C.
(B) For each path k∈L_P, introduce c_k<=0,d_k real, with
 c_k+k d_k=x^P_k,
 c_k+p d_k<=x^P_p for each p∈E_P,
 e d_k<=x^C_e for each e∈E_C.
Every point admits arbitrary independent signs for each signed odd path and cycle, and positive signs for E_P,E_C. O((|L_P|+|L_C|)^2) rows, integer edge-count coefficients.

## 2. Spectral identities and necessary inequalities
For symmetric Hilbert--Schmidt kernel T_U with eigenvalues λ_i and ON eigenvectors e_i (zero eigenspace included if needed), define μ_i=|<1,e_i>|²≥0. Sum μ_i≤1 across nonzero eigenvalues, with remaining mass on eigenvalue0. Then t(P_k,U)=<1,T_U^k 1>=Σ μ_i λ_i^k for k>=1. Cycle identity t(C_e,U)=Σ λ_i^e for e>=3. All sums absolutely converge since bounded operator, Hilbert--Schmidt, and weights summable. In PSD domain λ_i>=0.

Cycle LP (A) necessity exactly 1232: for nonnegative coefficients β_e with s=Σβ_e>=1 and Σeβ_e=k, unweighted ℓ_p monotonicity and Hölder give |S_k|<=prod S_e^β_e. Those are dual upper bounds for affine supporting lines of nonnegative intercept; primal always feasible and dual characterization exact.

For path LP (B), write W_p=Σ μ_i |λ_i|^p, M_e=Σ |λ_i|^e, and Λ=sup |λ_i|. For all α_p>=0 (p∈E_P) and β_e>=0 (e∈E_C) such that Σα_p<=1 and Σpα_p+Σeβ_e=k, we have
 |t(P_k)| <= Σ μ_i |λ_i|^k
 <= Λ^{Σeβ_e} Σ μ_i |λ_i|^{Σpα_p}
 <= prod_e M_e^{β_e} prod_p W_p^{α_p}.
Last step uses Λ^e<=M_e and generalized Hölder under a probability distribution (add residual λ=0 mass; include constant function1 with residual weight 1−Σα_p). If cycle coefficient sum zero, omit Λ factor, even if Λ=0. When weighted exponent sum0 interpret λ^0=1, including zero eigenvalue; total mass1. This gives precisely x^P_k<=Σ α_p x^P_p+Σβ_e x^C_e for all such families. Indeed maximize c+k d subject c<=0,c+p d<=x^P_p,e d<=x^C_e; dual nonnegative coefficients α,β,γ (γ for c<=0) with Σα+γ=1, Σpα+Σeβ=k. Primal feasible by d negative large, c<=0. If unbounded, a line above prescribed x exists; otherwise finite optimum attained and dual test sufficient. Decrease d to equality if needed, preserving inequalities since p,e,k positive. This includes empty E sets. Thus actual log tuples and limits satisfy (B) by closedness of projected polyhedral cone.

## 3. Exact constructive sufficiency and sign independence
Fix any feasible x and supporting lines. We build finite multiset of eigenvalues with associated nonnegative weights μ_i totaling1. Disjoint blocks of eigenvalues freely concatenate; assign μ=0 for all cycle blocks.

Cycle blocks: as in 1232, each even (or any PSD) cycle k uses ceil(R^{a_k}) copies λ=R^{b_k}; signed case takes symmetric ± pairs to cancel all odd unweighted moments. Each signed odd cycle k uses fixed finite asymmetric spectrum with all other selected odd cycle power sums exactly0 and k-th prescribed nonzero sign (inverse function theorem generalized Vandermonde proof in 1232), scaled R^{b_k} and repeated ceil(R^{a_k}). Every E_C moment has exponent <=x^C_e, with its own block attaining equality and positive constant factor. Odd cycle exponents/signs exact. Since μ=0 these blocks contribute no path moments.

Path blocks: for each k∈E_P take one eigenvalue R^{d_k} in PSD; in signed take pair ±R^{d_k} each with equal weight. Total weight proportional to R^{c_k} times fixed positive constant (chosen small below). Every E_P path moment contribution exponent c_k+p d_k<=x^P_p with equality at own coordinate. Cycle E_C contributions exponent e d_k<=x^C_e (constant multiplicity), so they do not violate budgets; all signed odd cycle/path moments from symmetric block cancel.

For each signed odd path k construct a fixed pattern on pairs ±s_i with distinct positive s_i, one pair for each requested odd path length r_j∈L_P\E_P. Assign positive weights w_i^+,w_i^- with differences δ_i. The odd weighted moments equal Σ_i δ_i s_i^{r_j}. Generalized Vandermonde invertible (divide/differentiate/Rolle, as in 1232). Therefore choose δ to realize a vector with sole k-th coordinate nonzero and desired sign, others exact0; choose δ sufficiently small and put w_i^±=1±δ_i/2>0. The total weight is constant 2 times number of pairs. Unweighted odd cycle moments all zero by symmetric eigenvalues, regardless of weights. Scale the eigenvalues by R^{d_k} and each weight by a common fixed positive factor times R^{c_k}. Then its sole nonzero odd path moment has prescribed sign and exponent x^P_k. Its E_P/E_C contributions obey budgets exactly as above (constant finite spectrum). All other odd path pattern blocks do not contribute to that odd coordinate.

Since c_k<=0 for all path blocks, choose their common fixed weight factor small enough that total assigned μ<=1 for all R>=1. Add one zero eigenvalue with remaining mass (may have mass0); all positive length path/cycle densities unchanged. Concatenate all blocks. Every requested positive-coordinate moment gets own positive contribution achieving exponent and finitely many other positive contributions no larger exponent (cycle blocks have growing repetitions but each formula exactly a power times bounded factor). Every signed odd coordinate is sum of exactly one contributing block and others exactly0; hence independent signs and exponents. If list of paths empty, simply put full mass on an extra zero eigenvalue; if cycles empty, cycle budget constraints absent; both cases covered.

Realization: given finite spectrum λ_1,...,λ_n (including zero), weights μ_i>=0 sum1, choose uniform n-atom probability space. Its constant-one vector in normalized Euclidean Hilbert coordinates is v=(1/sqrt n,...,1/sqrt n). Choose an orthogonal matrix Q with Q^T v=(sqrt μ_1,...,sqrt μ_n), possible since both vectors unit. Define symmetric matrix operator A=Q diag(λ) Q^T, kernel entries U(i,j)=n A_ij. This finite kernel is bounded (no common bound required), PSD if λ_i>=0. Exact spectrum and constant overlaps by construction, hence desired density moments. This completes sufficiency.

## 4. All maximum-degree-two graph products
A finite simple graph of maximum degree≤2 is disjoint union of paths, cycles and isolated vertices. Its density multiplies over components; isolated vertex factor1. In signed domain positivity iff every distinct odd path/cycle type occurs even multiplicity; PSD all such graphs positive. Universal binomial inequality between products of these connected densities has exact same parity test as 1232:
left parity zero => LP implies c·x>=0;
left parity nonzero and differing from right => impossible;
same nonzero parity => LP implies c·x=0.
Necessity by independent signs at every profile point, suff by actual log tuples and continuity perturb U+ε1. All tests rational LP polynomial time in explicit input sizes and encoded integer powers. This concerns arbitrary mixed path/cycle signed or PSD density families, not ordinary entrywise-nonnegative graphs nor arbitrary polynomial inequalities (cycle-only undecidability previously established). Independent cold reconstruction passed. External review remains outstanding.
