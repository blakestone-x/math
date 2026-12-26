# Roth–Schreiber's stochastic LPA noise-threshold conjecture: exact equality classification

Mathematical manuscript, December 26, 2026; two independent internal cold mathematical and source audits passed. No claim of settled priority or external acceptance.

## 1. Exact source and scope

G. Roth and S. J. Schreiber, Persistence in fluctuating environments for interacting structured populations, J. Math. Biol. (2014), author PDF https://schreiber.faculty.ucdavis.edu/wp-content/uploads/sites/568/2021/06/JoMB2014.pdf pp.1279–1280 (printed pagination), preprint https://arxiv.org/abs/1304.1862, §5.1, equation (14), Theorem 5.2 and following discussion. They conjecture that when centered multiplicative log noises are not perfectly correlated, the critical birth rate always decreases. Their theorem allows bounded jointly stationary ergodic temporal environments, with adult survival factor bounded strictly below one and bounded log habitat volume. They give a small-noise calculation and also separately conjecture persistence with Gaussian noises. We address the first conjecture within the exact bounded stationary ergodic class. The counterexample has three equal positive log variances and nonperfect pairwise contemporaneous correlation for at least two pairs. Thus the failure is not an unequal-variance or zero-noise artifact. In an iid-in-time environment the intended strict conclusion is true at arbitrary amplitude. We do not address the separate Gaussian persistence conjecture here.

A conventional search for exact author/title/source wording, LPA/critical birth rate conjecture and temporal correlation returned the original paper and related general Lyapunov work, but no exact equality classification or counterexample. Live math repository commit search for Roth Schreiber returned no match. This is a provisional priority screen; generic Perron–Jensen, positive-matrix product and diagonal conjugacy mechanisms are standard. The original small-noise result is credited. There is no claim of first general matrix-product lower bound.

## 2. Model and theorem

Use column population vectors in larva/pupa/adult order (the paper's displayed linearization uses row vectors). Put c=1−μ_a∈(0,1), l=1−μ_l∈(0,1), b>0, and

B = [[0,0,b],[l,0,0],[0,1,c]],   A_t=diag(exp ξ_l(t),exp ξ_p(t),exp ξ_a(t)) B.

These are precisely the rare-population linearizations of (14); its nonlinear density terms only multiply the corresponding reproductive and transition entries by positive factors at nonzero density. Habitat volumes and positive cannibalism coefficients satisfying the source assumptions remain arbitrary.

Assume ξ(t) is a bounded stationary ergodic sequence of centered real triples. Define
M_t=ξ_l(t)−ξ_a(t)+ξ_p(t+1)−ξ_a(t+1).
Let r(b) denote the quenched top Lyapunov exponent of A_{n−1}⋯A_0. Write ρ(b)>0 for the Perron root of B.

**Theorem.** For each b>0,
r(b)≥log ρ(b), with equality if and only if M_0=0 almost surely.
More quantitatively, for each fixed b and uniform noise bound there is C>0 depending only on c,l,b and that bound such that
r(b)−log ρ(b)≥C E M_0².

Consequently under all source Theorem 5.2 assumptions, the critical birth rate b_crit is at most b_0=μ_a/(1−μ_l), and equals b_0 if and only if M_0=0 almost surely. The strict decrease claimed in the source holds in iid time if and only if the three noises are not identical almost surely. In the broader ergodic temporal class it is false.

A concrete counterexample: fix h>0 small enough c exp(2h)<1. Let Z_t be iid taking values ±h with probabilities 1/2, and set

ξ_l(t)=−Z_{t+1}−Z_t,
ξ_p(t)= Z_{t+1}+Z_t,
ξ_a(t)= Z_{t+1}−Z_t.

Then all three means are zero and all three variances equal 2h²>0. Their same-time correlations are −1 between larva and pupa, and zero between either and adult. In particular they are not all perfectly positively correlated (and not even all correlated in absolute value). The triples form a stationary ergodic 1-dependent process, with bounded adult factor c exp ξ_a≤c exp(2h)<1. Choose constant habitat volume and any admissible positive cannibalism coefficients. The source strict critical-rate conjecture fails: b_crit=b_0 exactly.

## 3. Perron reduction and exact log Jensen gap

Let v>0 be a right Perron vector of B. The matrix P=ρ^{-1}diag(v)^{-1}B diag(v) is row stochastic, irreducible and primitive. Its first row is deterministic adult, second deterministic larva, and third mixes pupa and adult with probabilities p∈(0,1) and 1−p. Let π>0 be its stationary row distribution.

For any positive column y_0, evolve
y_{t+1}=diag(exp ξ(t))P y_t.
Conjugation gives the original exponent less log ρ. The exponent is independent of positive starting vector: for any nonnegative product Q, min_i y_{0,i} times Q1 ≤ Qy_0 ≤ max_i y_{0,i} times Q1 coordinatewise, and ||Q1||_1 is between the matrix 1-norm and three times that norm. Existence of the top exponent follows directly from Kingman's subadditive ergodic theorem; log norms are bounded above linearly by bounded entries and below linearly by following the positive adult self loop, and the base shift is stationary ergodic.

All coordinate ratios of y_t are uniformly bounded above and below for t≥4. Indeed C=sign(B) is primitive with C⁴ strictly positive, as checked in the source. Every four-step product of diag(exp ξ)P has entries between constants 0<a≤A<∞: each pair has at least one length-four path, its weight at least the fourth power of the minimum positive entry lower bound; the upper bound follows from the row norm bound. Applying any such product to a nonzero nonnegative vector gives coordinates between aΣy_i and AΣy_i. In particular d_t=log(y_{t,l}/y_{t,a}) and e_t=log(y_{t,p}/y_{t,a}) lie in a fixed compact interval for t≥4.

Define Φ(y)=Σ_i π_i log y_i, and L(e)=log(1−p+p exp e). The exact update is

Φ(y_{t+1})−Φ(y_t)=Σ_i π_i ξ_i(t)+π_a g(e_t),
g(e)=L(e)−p e.

To verify, expand log(Py)_i as log y_a, log y_l, and log y_a+L(e), respectively. Subtract the stationary-weighted linear combination of the input logs, using πP=π. Only the mixing adult row contributes a Jensen gap. Strict convexity gives g(e)≥0, with equality precisely at e=0. Moreover g''(e)=p(1−p) exp(e)/(1−p+p exp e)², so g(e)≥k e² on the compact interval, for some k>0.

Because bounded coordinate ratios imply |Φ(y_t)−log||y_t||_1|≤C_1, divide the telescoped identity by t and use Birkhoff for centered noises. This proves the nonnegative exponent difference and identifies it as the limit of nonnegative average gaps.

## 4. A local two-time mismatch forces strictly positive Lyapunov gain

The two ratio recursions are exactly

d_{t+1}=ξ_l(t)−ξ_a(t)−L(e_t),
e_{t+1}=ξ_p(t)−ξ_a(t)+d_t−L(e_t).

Substituting the first into the next instance of the second yields

M_t=e_{t+2}+L(e_t)+L(e_{t+1}).

Since L(0)=0 and 0<L'(e)<1, |L(e)|≤|e| for all real e. Thus M_t²≤3(e_t²+e_{t+1}²+e_{t+2}²). Summing t=4,...,n−3, each squared ratio occurs at most three times, giving
Σ M_t²≤9Σ_{t=4}^{n−1} e_t².
By ergodicity (M_t is strictly stationary and bounded), the asymptotic lower bound from the preceding section is
r(b)−logρ(b)≥π_a k E M_0²/9.
This is an explicit positive lower bound whenever the mismatch is not identically zero.

Conversely suppose M_t=0 almost surely for every t (simultaneously, by countability). Define D_t=diag(exp(ξ_a(t)−ξ_p(t)),1,1). Position l receives from adult only, p receives from larva only, and adult receives only from p and adult. Direct entry comparison using M_t=0 proves
A_t=exp(ξ_a(t)) D_{t+1} B D_t^{-1}.
The product telescopes:
A_{n−1}⋯A_0=exp(Σ_{t<n}ξ_a(t)) D_n B^n D_0^{-1}.
Bounded D's and inverses imply that the exponent is logρ(b), since the scalar average is zero by ergodicity. This proves the iff. The proposed example is exactly a diagonal conjugacy of this form, with D_t=diag(e^{-2Z_t},1,1) and common scalar exp(Z_{t+1}−Z_t). This also verifies the example directly.

If noises are iid across t, the two centered summands of M_0 are independent. Hence E M_0²=Var(ξ_l−ξ_a)+Var(ξ_p−ξ_a). Its vanishing is equivalent to ξ_l=ξ_p=ξ_a almost surely. No small-amplitude approximation is involved.

## 5. From rare growth to the exact birth-rate threshold

The Perron equation for B is ρ³−cρ²−bl=0. Since ρ>c and x²(x−c) increases strictly on x>c, logρ is strictly increasing across zero at b_0=(1−c)/l=μ_a/(1−μ_l).

Under Theorem 5.2's original boundedness and strict survival factor assumptions, its proof defines critical b by the zero of the rare growth exponent, applying the stochastic persistence and extinction theorem. Our result uses this existing nonlinear result, not a replacement. For clarity the exponent is continuous in log b: positive matrix entries compare coordinatewise between exp(−|log b'−log b|)A_t(b) and exp(|log b'−log b|)A_t(b); products preserve the inequalities, so |r(b')−r(b)|≤|log b'−log b|. It is strictly increasing. For b'>b choose an integer L for which every ordered pair in the primitive three-state graph has a path of length L using at least one adult-to-larva transition. Such an L exists explicitly: each start can reach adult in at most two steps, traverse the three-step cycle adult→larva→pupa→adult, then reach any final vertex in at most two steps, with arbitrary adult self loops to fill length L=7. In each L-step product at b', every entry increases by at least a uniform positive fraction of the corresponding entry at b: one path through the b transition has weight at least a fixed positive lower bound times b'/b−1, while each original entry has a fixed finite upper bound. Thus Q_{b'}≥(1+δ)Q_b for every block, and multiplication and log growth show r(b')≥r(b)+L^{-1}log(1+δ). This argument is local in the two b values, and requires no temporal independence.

For b sufficiently small, r(b)<0. Choose b=0 first: the support becomes lower triangular in larva/pupa/adult order and each product of length n≥2 has only possibly its adult row nonzero. Under strict survival c exp ξ_a≤1−δ, the norm decays exponentially with a bounded prefactor after at most two steps. Choose a fixed L large enough that all such length-L products have norm ≤1/2. Each product entry is a polynomial in b with coefficients uniformly bounded at fixed L, so for sufficiently small b all length-L products have norm ≤3/4, proving negative growth. For large b, logρ(b)>0 and our lower bound applies. There is exactly one zero. The source nonlinear theorem then gives extinction below and persistence above it, without requiring a conclusion at the zero itself. If mismatch vanishes, zero is exactly b_0; otherwise r(b_0)>0, so the unique zero is strictly smaller. This completes the proof of all assertions.

## 6. Priority and interpretation

The original source's small-noise formula invokes Ruelle and Tuljapurkar. Our counterexample is temporally correlated, so it should not be interpreted as contradicting a small-noise formula explicitly assuming independent contemporaneous vectors across time. The source's larger theorem allows stationary ergodic environments; the statement immediately after Theorem 5.2 does not explicitly restrict its conjecture to iid time. Our result gives both precise readings: literal full-class strict assertion false; iid-time strict assertion true, for all bounded amplitudes. The exact two-time zero-mismatch condition fully characterizes equality in the full original class. It is not a statement about extinction or persistence at the critical value, nor about normally distributed unbounded noises. No biosafety or empirical ecological claims are made.
