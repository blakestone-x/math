# Critical logarithmic fourth-tail boundary: independent Gaussian and giant-edge Poisson processes for extreme Laplacian eigenvalues

**Post-audit status (December 26, 2026):** Two independent cold mathematical/source audits passed: [critical-formal-audit.md](critical-formal-audit.md), [critical-energy-audit.md](critical-energy-audit.md). Pre-status text SHA-256 47ce37c9398b7bd7d66e83bacb852df6f7a40083ddd0292b52c14d992576bb2d. Historical candidate wording below refers to the internal pre-audit version; mathematical audit completion is documented. Novelty and external review remain outstanding. See [priority review](priority-screen.md).

Candidate 26 December 2026. Source Campbell–Luh–O'Rourke, *Universality for the extreme eigenvalues of Laplacian random matrices*, arXiv:2610.09076v1 §1.1 Theorems1.4–1.6 and weak-moment conjecture. The preceding exact-threshold companion shows that the two-sided Gumbel/PPP laws are equivalent to x^4 P(|ξ|>x)/(log x)^2→0. This new companion determines the full critical boundary, including the joint finite Gumbel-scale point process and diverging particles, not merely coarse maximum. Prior source Gaussian/sub-Gaussian laws and classical Bandeira–van Handel norm bound arXiv:1408.6185 Cor3.6/Remark3.13 credited. Ordinary heavy-tail Wigner/adjacency giant-edge mechanisms are classical and not claimed here; the Laplacian sign-sensitive factor2, Gaussian floor, fine law and independent counts are the distinct target. Conventional primary/source search found no equivalent critical Laplacian two-scale law; exact live source ID gate previously only source reference in other older packet. Priority provisional and no first-priority or external acceptance claim. Same program, not extra named problem count.

## 1. Model and exact statements

Let ξ centered real with variance one, and suppose both limits exist:
  lim_{u→∞} u^4 P(ξ>u)/(log u)^2=c_+,
  lim_{u→∞} u^4 P(ξ<−u)/(log u)^2=c_-,
with 0≤c_±<∞ and c_++c_->0 for genuine critical boundary. Case c_±=0 recovers the earlier theorem. As before A_ij=ξ_ij/√n iid upper-triangle, diagonal zero, D=row sum, L=D−A, eigenvalues λ_1≥…≥λ_n,
  a_n=√(2log n), b'_n=a_n−(loglog n+log4π)/(2a_n), b_n=b'_n+1/a_n.
Let reflected signed spectra λ_j^+=λ_j, λ_j^-=−λ_j (order irrelevant for counts), and write
  G_{n,σ}(x)=#{j:a_n(λ_j^σ−b_n)>x}, σ∈{+,-}.
Define giant-edge point processes on (0,∞) by positive and reflected negative edges at scale twice their normalized magnitude:
  J_{n,+}=Σ_{i<j:A_ij>0} δ_{2A_ij/a_n},
  J_{n,-}=Σ_{i<j:A_ij<0} δ_{−2A_ij/a_n}.
Let J_σ be independent PPP with tail intensity μ_σ((t,∞))=(c_σ/2)t^-4, t>0 (zero process if c_σ=0). Independently of J_+,J_-, let G_σ be two independent PPP on R, intensity e^-x dx.

**Theorem.** Jointly:
(a) The two J_{n,σ} converge to J_σ vaguely on (0,∞), also on counts of upper rays. The two spectral outlier processes Σ_j δ_{λ_j^σ/a_n} restricted to (1,∞) converge to J_σ restricted there, coupled with their corresponding edge processes (counts differ by probability o(1) on finite prescribed intervals/upper rays with endpoints >1).
(b) For each finite collection of real x thresholds,
  G_{n,σ}(x) ⇒ J_σ((1,∞))+G_σ((x,∞)),                        (1)
jointly with all giant and spectral outlier counts above. In particular the fine centered/scaled spectra converge *vaguely on R* to independent G_σ, jointly independent of J_±. The nonzero giant outlier count is exactly the extra mass escaping to +∞ in the centered coordinates; upper-ray counts retain it, compact interval differences cancel it.
(c) Joint coarse extrema
 (λ_1/a_n,−λ_n/a_n)⇒(max(1,M_+),max(1,M_-)),
where M_σ=sup atoms of J_σ (zero if empty) independent, P(M_σ≤t)=exp[−(c_σ/2)t^-4], t>0. Hence for y≥1 the marginal CDF is exp[−(c_σ/2)y^-4], with an atom of size exp(−c_σ/2) at1. No convergence claim at the discontinuity when writing CDF at y=1; the weak limit is as stated.
(d) More precisely the normalized fine maxima a_n(λ_1−b_n) and a_n(−λ_n−b_n) converge jointly on extended real space R∪{+∞,−∞}, independently, with each sign's variable equal +∞ if J_σ((1,∞))>0, and otherwise the largest point of G_σ. For finite real x, limiting CDF is
  exp(−c_σ/2) exp(−e^-x).
Conditioned on the finite-n event J_{n,σ}((1,∞))=0, that sign's centered maximum converges to standard Gumbel. Conditioned on neither sign having supercritical giant edges, the two Gumbel limits are independent. The conditioning probabilities tend exp(−c_σ/2) and exp(−(c_++c_-)/2), strictly positive. These are conditioning on actual observable giant-edge events and exactly stated, not merely restricting to coarse maxima near1.

## 2. Giant matching and independent dense completion

Set cutoff M_n=√n/(log n)^2. Declare an edge giant if |ξ_ij|>M_n. The tail bound P(|ξ|>u)≤C u^-4 log² u, valid for large u, gives p_n=P(giant)=O(n^-2(log n)^10). Thus with probability tending1 giant edges form a matching: probability of two sharing a vertex at most O(n³p_n²)=O((log n)^20/n)→0. The number of incident endpoints V_n has size O_P((log n)^11), for example Markov with mean O(log^10 n). Let J be giant adjacency with these actual edge values and zeros elsewhere, and let F=L_J be its signed Laplacian. On the matching event F is direct sum of independent 2×2 edge blocks A_ij[[1,−1],[−1,1]], plus zeros, so each giant contributes eigenvalues 2A_ij and0.

Crucial independent coupling, exact even for asymmetric ξ. One may sample independently for each edge its indicator of giant status and conditional giant value (if selected), and additionally a full array of iid variables ξ^c_n distributed as ξ conditional on |ξ|≤M_n, independent of all giant indicators/values. Use these small variables on nongiant edges only in the actual A. Let C be the completed dense symmetric matrix with ALL entries ξ^c_n/√n and zero diagonal. Thus C independent of (J,V_n,F), and actual adjacency A=C+J−E, where E is C restricted to giant edges. Corresponding Laplacians:
  L=L_C+F−L_E.
When giant edges a matching, ||L_E||=2 max_giant |C_ij|≤2(log n)^-2=o(1/a_n). Therefore eigenvalues and threshold counts can be compared to those of K=L_C+F at o(1/a_n) Weyl error. This independent completion is essential to the claimed joint independence.

For t>0 fixed,
 binom(n,2)P(±2 ξ/(√n a_n)>t)→(c_±/2)t^-4.
Indeed at u=(t/2)√n a_n, log²u∼log²n/4, u^4=(t^4/16)n²(2log n)^2; multiplication by n²/2 gives c/(2t^4). Counts of disjoint intervals and upper rays in either sign process are multinomial from independent edges, probabilities O(n^-2) and asymptotic intensity differences. Elementary Poisson multinomial limit (joint pgf, or factorial moments) gives independent J_± on finite bins, and vague convergence (compact away from0) and upper-ray counts. For t>0 fixed, all edges with 2|A_ij|/a_n>t are giant for n large. In particular J_{n,σ}((1,∞)) counts exactly supercritical nonzero F eigenvalues in that sign on matching event. Giant process is independent of C by construction.

## 3. Dense triangular array precise row and matrix controls

Write D^c=diag row sums of C. Conditional-law denominator P(|ξ|≤M_n)→1. Missing mean and variance moments bounded by O(M_n^-3 log² M_n) and O(M_n^-2 log² M_n) (tail integration). So normalized W=ξ^c_n/√n satisfies EW=O(n^-2 (log n)^8), E W²=1/n+O(n^-2 (log n)^6), E|W|³=O(n^-3/2), |W|≤(log n)^-2 (constants/log powers loose). For clarity first exponent: M_n^-3=n^-3/2 log^6 n, times log² and divide √n gives n^-2 log^8; second M_n^-2 log²= n^-1 log^6, divide n. The change of denominator adds O(p_n), negligible. These are exactly the same Gaussian tilted estimates as in the sharp-threshold companion: for fixed r and z between fixed positive multiples of a_n, log mgf of n−r sums, first two derivatives differ from t²/2,t,1 by O(n^-1/2+o(1)) for |t|≤Ca_n, Taylor cubic remainder times exp(Ca_n log^-2)=1+o(1). Tilt at z, Berry–Esseen tilted third moments and bounded-variation e^-zy 1{y>0} yield P(S>z)=(1+o(1))(1−Φ(z)) uniformly, likewise −S and weak inequalities. In particular nP(S>b'_n+x/a_n)→e^-x and P(S>βa_n+o(a_n))=n^-β²+o(1). This paragraph can be reproduced directly: tilt mean z+O(n^-1/2+o), variance1+O(n^-1/2+o), centered third total O(n^-1/2+o); normal comparison error little-o(1/z); exact tilted expectation ~1/(z√2π) via integral substitute v=z y; Gaussian exponent c_n(z)−z²=−z²/2+o. No independence of C and D^c assumed.

For finitely many rows and signs, remove internal shared edges, leaving iid independent outside row sums, condition on internal shifts V_i of absolute size≤r(log n)^-2. Now a_n max|V_i|→0 deterministically, so uniform Gaussian Mills comparison at u_n(x_i)−ε_iV_i yields joint exceedance probability n^-r exp(−Σx_i)(1+o(1)). Factorial-moment proof with disjoint intervals/upper rays as earlier gives joint independent diagonal processes with center b'_n, and leading order stats. In particular max_i ±D_i^c/a_n→1. This convergence is joint with J_± and independent by construction.

We need three uniform matrix bounds for C, for all m=o(n):
 ||C||=O_P(1), sup_{|S|,|T|≤m}||C_ST||=o_P(1),
 sup_{|S|≤m}||(C²)_SS−I_S||=o_P(1).                           (2)
Center C; mean matrix norm ≤√n |E ξ^c_n|=O(n^-1 log^8 n)=o(1). Bounded centered entries ≤2(log n)^-2 and row variances bounded; Bandeira–van Handel Cor3.6/symmetrization bounds expected norm by C_0(max row std+b√log n), giving tightness. Split further at fixed cutoff K, center each part: difference from fixed-K part has row variance ≤Eξ²1{|ξ|>K}/P(|ξ|≤M_n) and bound2log^-2 n, hence its expected norm limsup≤C_0√Eξ²1{|ξ|>K}→0. Fixed-K part has variance tending original fixed-K variance, uniform bounded law; bilinear Hoeffding exp(−cn) and sparse support/unit-sphere net union costs exp(o(n)); Gram outside S independent subGaussian coordinates of variance σ²/n, squared-sum Bernstein exp(−cn), same net and negligible inside part. This is exact argument of preceding threshold companion and works unchanged for n-varying denominator law (uniform K bound and variance convergence). Then K→∞ and ||C²−C_K²||≤||C−C_K||(||C||+||C_K||) prove (2). In particular these are uniform over data-dependent sets.

Fix β∈(1/√2,1), H={i:D_i^c>βa_n}, R=H^c. Conditional on shared edge C_ij bounded log^-2 n, two remaining row sums independent and high probabilities n^-β²+o(1) uniformly. Thus E||C_HH||_F²≤n^{1−2β²+o(1)}, giving a_n||C_HH||→0. Likewise for reflected lower. For every fixed ε0>0, B_ε0={i:|D_i^c|>ε0 a_n} has cardinal ≤m=ceil(n/√log n) with probability→1 by EΣ(D_i^c)^2=O(n) (mean negligible) and Markov. All sparse estimates apply to H,B_ε0,V_n. Finally by C independent of V and polynomial-log bound on |V|, for any fixed ε0>0 union conditional on V gives P(max_{i∈V}|D_i^c|>ε0 a_n)→0 using row moderate deviations n^-ε0²+o(1). Thus
   max_{i∈V}|D_i^c|=o_P(a_n),    H∩V=∅ whp                 (3)
for both signs.

## 4. Coarse spectral outliers and floor

In K=L_C+F, split V and its complement. The matrix is within o_P(a_n) operator norm of direct sum of F_VV and diagonal D^c_{V^c}: the offdiagonal C has tight norm and the omitted D^c_VV norm o_P(a_n) by (3). This direct sum has diagonal extrema outside V at scale a_n tending to1 for both signs since full D^c extremes at1 and D^c_V negligible. On V matching F has twice-edge nonzero eigenvalues and zeros. Thus for any fixed y>1, counts of λ_j^σ(K)/a_n>y equal J_{n,σ}((y,∞)) with probability→1: by Weyl, errors confined to a vanishing neighborhood of y, which contains no limiting PPP point at fixed y; outside V has no such eigenvalues whp. Simultaneous finite bins and upper rays, plus ||L_E||=o(1/a_n), give (a). For coarse extrema direct-sum and Weyl also imply joint limiting max(1,M_σ), establishing (c) with independence from edge PPP convergence. No approximation of fine fluctuations by this coarse argument.

## 5. Fine scale: indefinite Schur complement with isolated giant modes

This step proves fine laws even when there are supercritical giant eigenvalues, rather than conditioning first on their absence.

Work with positive upper sign, H as in §3 and R containing all V by (3). Fix a small δ>0. Consider event that **no** nonzero eigenvalue of F within δ a_n of a_n; equivalently no giant-edge positive twice-normalized value in [1−δ,1+δ]. For δ∈(0,1/2), complement probability has limsup≤μ_+([1−δ,1+δ]), tending0 as δ↓0 by the giant PPP. On this event and all the previous matching, small norm and sparse events, take λ∈[a_n−1,a_n+1] and set
 B0=λI_R−D_R^c,   B^J=B0−F_RR,   B=B^J+C_RR.
Here B0 positive diagonal with gap (1−β)a_n−1. B^J is block diagonal on V and R\V. On R\V it equals B0. On V it is λI_V−F_VV−D_V^c; the first two terms have singular gap at least δ a_n−1 for all nonzero F eigenvalues and λ for zero modes, while D_V norm=o_P(a_n). Thus with probability1−o(1) on the fixed-margin event, B^J invertible with ||(B^J)^−1||=O_δ(1/a_n) uniformly λ, and its number of negative eigenvalues equals J_{n,+}((1,∞)) by Weyl (negative iff a supercritical positive F eigenvalue, threshold λ differs from a_n by O(1)). B=B^J+C_RR differs by O_P(1), so same inertia negative count and inverse norm O_δ(1/a_n), and
 ||B^−1−(B^J)^−1||=O_P,δ(1/a_n²).
The indefinite matrix causes no problem: symmetric invertibility controlled by smallest absolute eigenvalue, and inertia is unchanged under norm perturbation less than that gap.

Moreover (B^J)^−1−B0^−1 is supported on V×V (both block diagonal agreeing on R\V), and has norm O_δ(1/a_n). By uniform (2) and sizes of H,V, ||C_HV||=o_P(1). Thus
 C_HR B^-1 C_RH = C_HR B0^-1 C_RH + o_P,δ(1/a_n)           (4)
on the fixed-margin event uniformly in λ (first comparison cost O_Pδ(a_n^-2)||C||²). The statement o_P,δ on event means intersection of any failure at fixed positive rescaled tolerance with that event has probability→0; no division by potentially rare probability needed.

Use (2) and C_HH small to get C_HR C_RH→I_H. Diagonal multiplier λ B0^-1−I has entries D_i^c/(λ−D_i^c), bounded O(ε0) for |D_i^c|≤ε0 a_n and O_β(1) otherwise in R. Thus sandwich error ≤C ε0||C||²+C_β||C_{H,R∩B_ε0}||²=o_P(1) after ε0↓0. Consequently for
   E(λ)=D_H^c−C_HH+C_HR B^-1 C_RH
we have uniformly
  E(λ)=D_H^c+λ^-1 I_H+o_P,δ(1/a_n).                        (5)
The same +1/a_n correction from dense rows remains, although the bulk B is now potentially indefinite.

Schur congruence for K−λI (upper high block and lower −B) gives
 #{j:λ_j(K)>λ}=#{positive eigenvalues of E(λ)−λI}
                 + #{negative eigenvalues of B}.
The latter equals J_{n,+}((1,∞)) on the margin event. For λ=b_n+x/a_n, λ−1/λ=b'_n+x/a_n+o(1/a_n). By (5) and Weyl, for any η>0 the first count is squeezed between diagonal counts centered b'_n at x±2η with failure probability→0 on event. Hence for fixed δ the probability of discrepancy with the count at x is at most limiting diagonal mass of (x−2η,x+2η] plus probability of the margin-event complement and o(1). Let η↓0, then δ↓0, using continuous limiting PPP intensities. Thus
  #{λ_j(K)>b_n+x/a_n}
    − J_{n,+}((1,∞)) − #{D_i^c>b'_n+x/a_n} →0 in probability.  (6)
All these differences integer, so convergence means equality with probability→1 at a finite fixed list of thresholds. For original L the ||L_E||=o(1/a_n) error by Weyl only shifts x by arbitrarily small η, and the giant count cancels in small intervals; same argument gives (6) for L. Repeat all for reflected negative sign; now margin event excludes negative giant magnitudes near1. Union bound handles signs and finite thresholds. Both diagonal processes and edge processes converge jointly independent by C–J independence, giving (1), jointly with coarse outlier counts from §4. Compact fine interval counts differences of (1) cancel J((1,∞)); expected/limiting tight interval counts by (6) and diagonal PPP, leading to vague convergence (approximate compact continuous tests by step functions, count tightness). This proves (b).

## 6. Conditional Gumbel and interpretation

For any finite x, a_n(max_j λ_j^σ−b_n)≤x iff upper-ray count G_{n,σ}(x)=0. By (6), limiting event for finite x is J_σ((1,∞))=0 and G_σ((x,∞))=0, with independent processes. This gives limiting CDF exp(−c_σ/2) exp(−e^-x). Joint two-sign finite CDF factorizes because all four processes independent. It defines extended-real probability law with missing mass at +∞ and no mass at −∞ (limit as x→−∞ zero). Distributional convergence on extended real compactification follows finite CDF convergence at all finite x (continuous there), tightness automatic; joint by joint CDF equivalently. For actual finite-n conditioning event J_{n,σ}((1,∞))=0, probabilities tend positive exp(−c_σ/2), joint convergence of integer counts gives numerator probability tending exp(−c_σ/2)exp(−e^-x). Divide; same two signs simultaneously, giving independent conditional Gumbels. This is an exact conditional limiting statement, not a claim that an unconditioned fine maximum remains Gumbel.

## 7. Scope and prior

Critical tail constants exist separately for each sign, no need them positive individually; if one zero that sign has ordinary Gumbel even with critical opposite giants, as the indefinite Schur argument shows. Coarse limit atom at1 and giant process sign factor2 explicit. No claim for arbitrary oscillating critical tails except prior exact-threshold necessity, no heavier-regime theorem, no all-n rate or localization, no n-dependent atom law, no exact finite sample eigenvalue distribution. All standard inputs (ordinary bounded-matrix norm, Berry–Esseen, Poisson rare events, Schur inertia, classical heavy-edge matching idea) credited. The distinctive mechanism is independent dense completion and indefinite signed Schur removing precisely supercritical giant particles, yielding independent fine+coarse point processes rather than only a tail exponent. Priority and independent audits pending.