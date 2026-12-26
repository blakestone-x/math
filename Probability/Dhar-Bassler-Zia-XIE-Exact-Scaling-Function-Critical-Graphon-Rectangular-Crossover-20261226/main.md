# Exact scaling function and extreme Thouless transition of the XIE dynamic network

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `70b26901b28a2f1c1ad6656b9d2247a97f455877acffb0901946cdb6935629c4`. No external peer review or settled priority.
Independently internally audited manuscript, 26 December 2026. Exact analytic answer to the explicitly stated scaling-function problem and rigorous critical graph law. No external acceptance or historical priority claim.

## 1. Source and main statements
D. Dhar, K. E. Bassler and R. K. P. Zia, *The Many-agent limit of the Extreme Introvert-Extrovert model*, arXiv:1605.08517v2, https://arxiv.org/pdf/1605.08517, Chapter in Econophysics and Sociophysics (2017), DOI10.1007/978-3-319-47705-3_13. Section 4 Equations(12)–(14) derive fixed-z perturbation results away from the transition and propose the normalization [Ω(z)]^{1/n}/n!=n^{1/2} f(ε n^{1/2}) with z=e^{-ε}; §6, PDF index7, explicitly asks for an exact calculation of f(x). They predict f(0) finite, continuous at zero, f(x)∼1/x as x→∞ on the low-density side. We rigorously calculate it.

The original extreme introvert/extrovert model (XIE) is introduced in W. Liu, B. Schmittmann and R. K. P. Zia, EPL100 (2012)66007; expanded in arXiv:1408.5421, 1504.06927 (PRE91 042102), and R. K. P. Zia et al. *Exact results for the extreme Thouless effect in a model of network dynamics*, arXiv:1809.00373, https://arxiv.org/pdf/1809.00373. The latter credits simulations and a self-consistent mean-field approximation (PDF index4 explicitly replaces stochastic degree by its mean) for the approximately flat critical edge-density distribution. We credit these earlier predictions and fixed-field asymptotics. We prove a rigorous random constant-graphon limit at criticality, its exact field window and the scaling function requested in 2016; not a first observation of the plateaux. Conventional exact title/author/id, critical scaling and factorial-integral searches, and live internal repository source-ID searches 1605.08517 and 1809.00373 found no exact later proof; priority remains provisional. No claim about their approximate soft-wall scale f₀ in the 2018 paper, or about the discrete time mixing time.

Let A be an n×m zero-one incidence matrix of introvert-extrovert links. Let X=Σ_{ij} A_ij, row degree k_i=Σ_j A_ij, column missing degree p_j=n−Σ_i A_ij. For z>0 let its stationary law have weight
 W(A)=z^X ∏_{i=1}^n k_i! ∏_{j=1}^m p_j!,
 Ω_{n,m}(z)=Σ_A W(A).                                     (1)
This is the source reversible steady state when extrovert vs introvert selection weights per person are z vs 1. Indeed if a zero ij becomes one, addition transition rate relative to reverse deletion is z(k_i+1)/p_j, exactly the corresponding weight ratio. Thus (1) applies to square n=m with z=1 (unbiased), to unequal populations with z=1, and to source biased square. Every matrix communicates by positive one-entry flips so stationary law unique.

Write Ω_n(z)=Ω_{n,n}(z), φ(v)=(2π)^−1/2 e^{-v²/2}, Φ(v)=∫_{−∞}^v φ. Then:

**Theorem A (full scaling function).** For all fixed x≥0,
 [Ω_n(e^{-x/√n})]^{1/n}/(n!√n) → f(x),
 f(0)=√(2π),
 f(x)=√(2π) e^{-x v(x)−x²/2} Φ(v(x))   for x>0,              (2)
where v(x) is the unique real solution φ(v)/Φ(v)=x. Equivalently f(x)=max_{t∈R} e^{-t²/2} ∫₀∞e^{-u²/2+(t−x)u}du for x>0. It is continuous on [0,∞), f(x)∼1/x at infinity. For x<0, Ω_n(z)=z^{n²}Ω_n(1/z), giving the exact corresponding high-density normalization e^{x√n}[Ω_n(e^{-x/√n})]^{1/n}/(n!√n)→f(|x|). Without this deterministic factor the stated quotient diverges. This is the source's two-sided distinct normalization under inversion symmetry.

For every fixed x>0, under z=e^{-x/√n},
 X/n^{3/2} → v(x)+x
in probability and mean, and probabilities of any fixed positive deviation decay exponentially in n. By symmetry n²−X has same law on high side.

**Theorem B (critical network law).** For n=m,z=1, the edge density X/n² converges in law to U∼Uniform[0,1]. In fact the bipartite empirical adjacency graphon converges in distribution in cut distance to the constant random graphon U; all normalized individual row/column degrees differ from X/n² by o_P(1) uniformly. Any fixed finite collection of entries converges to conditionally independent Bernoulli(U), jointly with the edge density. In particular the limiting variance of density is exactly 1/12, maximal in the source's uniform-mesa sense.

More generally for z_n=e^{θ/n²} with fixed θ∈R, the same statements hold with U density
 e^{θu}/∫₀¹ e^{θv}dv,    0<u<1.                              (3)
If n,m both grow and their ratio remains bounded above and away from zero, z=1 and n>m along the sequence (even differing by one), density X/(nm)→0 in probability; for n<m it tends to 1. Thus the original maximal population-driven order-parameter jump is rigorously established, including near equal populations. No graphon claim for the unobserved continuous-time trajectory; all results stationary.

## 2. Exact latent-variable integral and conditional laws
Use the factorial identity k!=∫₀∞ e^{-u}u^k du separately for every row and missing-column factor. Expanding and summing all zero-one matrices (finite sum, all weights positive) gives
 Ω_{n,m}(z)=∫_{a_old,b≥0} exp(−Σ a_old−Σb) ∏_{i,j}(z a_old,i+b_j) da_old db.
Set a_i=z a_old,i to obtain
 Ω_{n,m}(z)=z^{-n}∫ exp(−Σ a_i/z−Σ b_j) ∏_{i,j}(a_i+b_j) da db. (4)
This is an exact mixture: under the normalized positive integrand in (4), conditional on a,b, all entries A_ij independent with probabilities a_i/(a_i+b_j). To recover (1), integrate their joint Bernoulli mass against (4); product denominators cancel and each a or b exponent is the appropriate degree/missing degree. No mean-field assumption has been made.

Conditional on b, all a_i are iid with density proportional to e^{-s/z}∏_j(s+b_j), s≥0; similarly conditional on a, all b_j iid with density e^{-s}∏_i(s+a_i). Their conditional one-coordinate laws are stochastically dominated respectively by Gamma(m+1,rate 1/z) and Gamma(n+1,rate1). Indeed ratio to the corresponding Gamma density on s>0 is proportional to ∏_j(1+b_j/s), a decreasing function; under a base probability law, weighting by such a decreasing ratio gives stochastic domination by the opposite covariance inequality for increasing tests. If b includes zeros the ratio still decreasing; under continuous integrand coordinates are >0 a.s. In particular for square and z≤1, using standard Gamma exponential Chernoff bound and union over 2n coordinates,
 P(max(a_i,b_j)>2(n+1))≤ Cn e^{-c n}.                     (5)
Take a slightly larger constant 3n for all sufficiently large n. For comparable rectangular dimensions at z=1 the same conclusion with 3 max(n,m) and exponential bound in min(n,m).

Let R_a=max_i a_i−min_i a_i and R_b analogous. For square z≤1 we show
 R_a+R_b=O_P(√(n log n)),                              (6)
with a sufficiently large fixed constant giving probability tending to one, uniformly z≤1. Conditional on b having max≤3n, log unnormalized density l(s)=−s/z+Σ_j log(s+b_j) has l''(s)=−Σ_j(s+b_j)^−2≤−1/(36n) on [0,3n]. Its unique mode s_*≥0 is ≤nz≤n (including possible boundary mode since l'(s)≤−1/z+n/s for s>0). On either side, for s∈[0,3n] with |s−s_*|≥w>0, comparing midpoint y=(s+s_*)/2 gives
 l(s)−l(y)≤−c w²/n.
Derivation: l'(s_* )=0 if interior; on right of a boundary mode derivative≤0; integrate the negative curvature from s_* to y then to s, giving the −c(s−s_*)²/n bound. On left of an interior mode integrate the positive derivative backwards similarly. Hence the normalized probability of this restricted tail is ≤2e^{-c w²/n} (integrate s then ds=2dy and compare to full normalizer). This argument avoids any lower bound on log-density derivatives at zero. Choosing w=C√(n log n) and union over n conditional draws bounds range; (5) absorbs the coordinates outside 3n. Interchange a,b gives same estimate. In the comparable rectangular setting, curvature ≥c/max(n,m), mode≤ opposite group size, and identical argument proves (6) with n replaced by max(n,m). All needed constants may depend on the comparison ratio but not z≤1 in square.

Radial variable
 T=Σ_i a_i/z+Σ_j b_j
is exactly Gamma(nm+n+m,rate1), by setting u_i=a_i/z and using the radial decomposition of positive orthant at total T. The polynomial ∏(z u_i+b_j) is homogeneous of degree nm, Jacobian contributes T^{n+m−1}, and the simplex integral is independent of T. In square case
 T=n²+O_P(n√log n)                                    (7)
with a deterministic constant high-prob bound by variance nm+n+m and Chebyshev (mean differs n² by 2n). For comparable rectangular T/(nm)→1.

## 3. Exact translation coordinate
The central simplification is a degeneracy *before* approximation. Put
 t=min_i a_i, s=min_i a_i+min_j b_j,
 r_i=a_i−t, q_j=b_j−(s−t).
Then r_i,q_j≥0 each list with minimum zero, s≥0 and 0≤t≤s. On each of finitely many regions specifying the uniquely attaining row and column minimum indices (ties have Lebesgue measure zero), this is an invertible linear change of the remaining n+m variables with absolute Jacobian one. Indeed the two minimum coordinates a_min=t, b_min=s−t give determinant ±1 in (t,s); subtracting the minima from the other variables is triangular with unit determinant. The product ∏(a_i+b_j)=∏(s+r_i+q_j) depends only on s,r,q, whereas
 Σ a_i/z+Σ b_j=(n/z−m)t+ms+Σ r_i/z+Σ q_j.
Consequently conditional on (s,r,q,minimum indices), the t density is proportional to
 exp[−(n/z−m)t] 1_{0≤t≤s}.                         (8)
In balanced unbiased case it is exactly uniform. For n/z−m>0, it is an exponential with that rate truncated above at s. In particular its upper tail P(t>h|s,r,q)≤exp[−(n/z−m)h] for h≥0; direct integration gives (exp(−ch)−exp(−cs))/(1−exp(−cs)) for h<s, otherwise zero.

## 4. Critical law and rectangular order-parameter jump
For n=m,z=1, radial variable T=n s+Σ r+Σ q. By (6)–(7), s/n→1 in probability, and max r, max q=o_P(n). Conditional on s,r,q, choose U=t/s uniform on [0,1], whose unconditional law is exactly uniform. In fact U independent of the translation-invariant variables; s>0 a.s. Then
 max_{i,j}|a_i/(a_i+b_j)−U| →0 in probability
since denominators s+r_i+q_j≥s and numerator=t+r_i. For example difference is bounded by (max r+max q)/s. Conditional on latent variables, the average n² Bernoulli entries has conditional variance≤1/(4n²); therefore X/n²−U→0 in probability. For any fixed finite selection of distinct entries, conditional joint probabilities differ from independent Bernoulli(U) by at most a fixed multiple of the maximum parameter difference, proving their joint mixture limit and density coupling.

More strongly, the cut norm of the n×n centered independent conditional Bernoulli matrix divided by n² tends to zero in probability uniformly in conditional parameters: for each pair of row/column subsets the sum has bounded independent summands and Hoeffding gives tail ≤2e^{-2ε²n²}, union over 2^{2n} subsets. This is the cut norm of the step graphon since maximizing fractional weights in [0,1] occurs at 0/1 endpoints by bilinearity (absolute value handled by two signs). The conditional parameter graphon differs in sup norm from U by o_P(1), hence cut distance to constant U tends to zero. Row/column degrees similarly uniformly concentrate about their conditional means by Hoeffding and union over 2n rows or columns, giving claimed uniform degree proportions. Expectations of bounded continuous observables follow from the joint weak limit. Variance of X/n²→1/12 by boundedness.

For z_n=e^{θ/n²}, the matrix law (1) is exactly exponential tilting of unbiased law by e^{θ X/n²}; weights are uniformly bounded above and below for fixed θ. Thus every preceding joint convergence transfers with density tilt (3), and every o_P(1) statement remains true. This field scale N^{-2} for nondegenerate edge fraction is distinct from the N^{-1/2} source free-energy scale.

For n,m comparable, z=1 and n>m, equation (8) implies t=min a=O_P(1), since n−m≥1. R_a,R_b=o_P(min(n,m)) by (6). Hence max a=o_P(m) and T=Σa+Σb=nm(1+o_P(1)) implies mean b/n→1. Range b=o_P(n) gives min b/n→1. Then max conditional edge probability→0; X/(nm)→0 by conditional variance. If n<m interchange introvert-extrovert labels and take matrix transpose complement, probability law at z=1 invariant under that transformation, so density→1. No assumption that n−m→∞ needed.

## 5. Localization for the source free-energy scaling
Now square n=m, fix x>0 and z=e^{-x/√n}. We will rigorously expand (4) on a region with probability approaching one under its normalized latent density. By (8) c=n(1/z−1)∼x√n and P(t>1)≤e^{-c}; thus min a≤1 whp. Combine with (6) to obtain max a≤C√(n log n) whp. Using (7),
 Σ b = T−Σ a/z = n²+O_P(n^{3/2}√log n),
so average b differs from n by O_P(√(n log n)), and (6) gives the same uniformly all b_j. More precisely for a sufficiently large fixed C (may depend x), with probability tending1,
 0≤a_i≤C√(n log n),   |b_j−n|≤C√(n log n) ∀i,j.         (9)
For x=0 the same region carries at least polynomial (n^{-1}) probability up to constant: condition on translation-invariant events (6),(7) and s≤6n, which jointly hold whp by (5)–(7). Given these invariants at z=1, (8) gives P(t≤1)≥1/(6n). On this event the same argument yields (9), with a sufficiently large constant. Thus the full integral differs from its restriction to (9) by factor between 1 and O(n) for x=0, and 1+o(1) for x>0. Either is exp(o(n)). This gauge selection is necessary because at x=0 the true untranslated a coordinates typically have order n; no false quadratic expansion about a≈0 for typical unbiased states is being made.

In (9), change variables a_i=√n u_i (u≥0), b_j=n+√n w_j. Their range is bounded by C√log n in u,w. Then
 Σ_{ij} log(a_i+b_j)
 =n² log n+√n(Σu+Σw)
   −1/2[Σu_i²+Σw_j²+2(Σu)(Σw)/n]+o(n)
uniformly on the region: Taylor remainder for each log is O((log n)^{3/2}/n^{3/2}), giving O(√n(log n)^{3/2})=o(n). Meanwhile exp term in (4) contributes
 −n²−√n(Σu+Σw)−√n(1/z−1)Σu.
Since √n(1/z−1)=x+O_x(n^−1/2), the difference from −xΣu is ≤C_x√(n log n)=o(n) uniformly. The Jacobian is n^n. Let B_n=C√log n, and define the restricted quadratic integral
 Q_n^C(x)=∫_{0≤u_i≤B_n, |w_j|≤B_n}
 exp[−(Σu²+Σw²)/2−(Σu)(Σw)/n−xΣu] du dw.
For all sufficiently large n the w range obeys b≥0. Hence
 Ω_n(e^{-x/√n}) = z^{-n} n^n exp[n²(log n−1)+o(n)] Q_n^C(x),   (10)
where the o(n) is uniform in integration variables for each fixed x, and includes the factor from restricting (9). We now compute the leading exponential rate of Q_n^C.

## 6. Exact scalar variational integral for x>0 and endpoint
Temporarily integrate over all u_i≥0,w_j∈R without cutoff. The w Gaussian integration gives
 Q_n(x)=(2π)^{n/2} I_n(x),
 I_n(x)=∫_{u≥0} exp[−Σu_i²/2+(Σu)^2/(2n)−xΣu]du.
For x>0 this integral finite: the Gaussian shape directions control deviations from mean and the linear term controls common positive shift. Use the exact real Gaussian Hubbard–Stratonovich identity to write
 I_n(x)=√(n/(2π))∫_R [F_x(t)]^n dt,
 F_x(t)=e^{-t²/2} ∫₀∞ exp[−u²/2+(t−x)u]du
       =√(2π)e^{-xt+x²/2} Φ(t−x).                       (11)
Tonelli holds since integrands nonnegative. F_x positive continuous, tends to zero at both infinities and integrable for x>0: for right tail use exp(−xt), for left t−x<0 use ∫₀∞exp[(t−x)u]du≤1/(x−t), combined with e^{-t²/2}. Thus (I_n(x))^{1/n}→max F_x by elementary L^n limit (upper max^{n−1} ∫ F, lower positive interval near a maximizer, prefactor root→1). At x>0 the maximum is unique because
 d/dt log F_x(t)=−x+φ(t−x)/Φ(t−x).
The inverse Mills ratio decreases strictly from +∞ to0, since derivative −r(v)[v+r(v)]<0. Here v+r(v)>0 follows for v<0 by Φ(v)<φ(v)/(−v) (integrate Gaussian tail with s/(−v)≥1); for v≥0 obvious. Its limits follow standard elementary Gaussian tails (or integration by parts and simple bounds). The solving t=t_x=v(x)+x is positive. Inserting into (11) yields f(x) in (2).

We must verify removing coordinate restriction does not change the n-th root limit. Under the normalized joint positive measure in the Gaussian representation (11), the auxiliary t is distributed with density proportional to F_x(t)^n; uniqueness of maximum and integrability make t→t_x in probability. Conditional on t, u_i iid truncated normals with density proportional e^{−u²/2+(t−x)u}1_{u≥0}. For t in any compact neighborhood of t_x, Gaussian tails imply max u_i≤C₁√log n with probability→1 uniformly, by a union bound. Also mean ū remains bounded whp by finite uniform first and second moment and conditional Chebyshev. Given u, w_i independent real normals of mean −ū and variance1 (complete squares). Thus all |w_i|≤C₂√log n whp. This gives Q_n^C(x)/Q_n(x)→1 for sufficiently large fixed C. Increasing C in (9) never harms its probability, so a common C is available. Consequently
 (Q_n^C(x))^{1/n}→√(2π) f(x),   x>0.                (12)

At x=0 the unrestricted I_n diverges in translation direction; do not use (11) without cutoff at x=0. For the *upper* bound integrate w unrestricted but keep 0≤u≤B_n. The exponent after w integration is −Σ(u_i−ū)^2/2. In orthonormal coordinates along vector (1,…,1)/√n and its orthogonal complement, mean coordinate is between 0 and √n B_n and the other coordinates may be bounded by integration over whole R^{n−1}. Therefore
 Q_n^C(0)≤(2π)^{n/2} (√n B_n) (2π)^{(n−1)/2},
so limsup (Q_n^C(0))^{1/n}≤2π. For lower free-energy bound, original Ω_n(1)≥Ω_n(e^{-x/√n}) for all x>0 immediately from positive weight sum (1). Let x↓0; v(x)→+∞, x v(x)→0 by its defining ratio, so f(x)→√(2π). Combining this lower bound with (10) upper and Stirling gives exact limit also at zero. No uncontrolled integral over the critical flat direction is used.

Indeed Stirling n!=√(2π n) n^n e^{-n}(1+o(1)) and (10) give
 [Ω_n(z)]^{1/n}/(n!√n) = (z^{-1}/√(2π)) (Q_n^C(x))^{1/n} exp(o(1)).
Since z→1, (12) and x=0 bounds prove Theorem A. The symmetry Ω_n(z)=z^{n²}Ω_n(1/z) follows by complement transpose of A, which interchanges factorial factors and replaces X by n²−X. Thus its high-side claim is exact. By inverse Mills monotonicity and expression f is continuous for x>0 and at zero as proved. As x→∞, v(x)→−∞, and integration by parts Gaussian tail gives Φ(v)∼φ(v)/|v| and v+r(v)→0 (indeed r(−y)=y+O(1/y)); hence f(x)∼e^{−(v+x)^2/2}/|v|∼1/x, as the source predicts. The Mills ratio bound r(−y)≤y+1/y follows integration by parts from Φ(−y)≥φ(y)y/(y²+1), so all stated asymptotics elementary.

## 7. Edge-density order at source free-energy scale
Write L_n(x)=n^{-1}log Ω_n(e^{-x/√n})−log(n!√n). It is convex in x as log sum exponentials, with derivative L_n'(x)=−E_x X/n^{3/2}. Pointwise on (0,∞), L_n→log f differentiably: unique maximum formula permits differentiating explicit f or envelope; (log f)'(x)=−t_x=−(v(x)+x). For clarity calculate from log F_x(t_x): partial x derivative =−t_x+x−r(t_x−x)=−t_x, and t derivative zero. The smoothness of inverse ratio follows its nonzero derivative. Convex-function secant inequalities give L_n'(x)→(log f)'(x), proving convergence of the mean.

For probability and exponential bounds, for small |h|<x under x-tilted law, log E_x exp[h X/√n]=n[L_n(x−h)−L_n(x)]. For upper tail X/n^{3/2}≥t_x+δ choose h>0 small so log f(x−h)−log f(x)−h(t_x+δ)<−hδ/2 by differentiability; convergence and Chernoff yield ≤e^{-c n}. For lower choose negative h similarly. Thus convergence in probability with exponential fixed-deviation bounds, and mean already follows separately. No CLT or second-order free-energy expansion claimed.

## 8. Scope
The results solve the exact low-side scaling function question stated in 2016 and rigorously identify critical edge distribution including graphon and field crossover. Source 2018 mean-field plateau and its numerical soft-wall studies, as well as 2016 fixed-bias asymptotics, are important prior contributions, not claimed ours. No assertion of exact finite-n uniform density, exact soft-wall width, whole-process mixing time, elitist/egalitarian model, or other network models. Exact latent factorial integration is a straightforward classical identity; the proof uses its translation invariance and conditional concentration, then a controlled quadratic reduction for the requested free-energy window. Further literature priority and expert review outstanding.
