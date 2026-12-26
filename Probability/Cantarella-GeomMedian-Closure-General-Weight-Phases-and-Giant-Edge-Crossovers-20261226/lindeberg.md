# Complete all-Lindeberg length classification for geometric-median polygon closure and its corrected sampler

**Review status:** Independently internally mathematically audited; original frozen source SHA256 `555d5b917d9fdbaf91a06d193139e4bb54774b72577ea74b41dbd117e7a6faf9`. No external peer review or settled priority.

Companion to the exact internally audited Cantarella–Chapman–Reiter–Shonkwiler Conj22–23 manuscript (SHA51c70f857236c4cfdbcc5a558a09affc9623831eee08140714da3d5f71fa69ce), relative local-arc companion (SHA5aedc184...), and corrected scaled median sampler companion (SHAc8c87980...). Source arXiv1806.00079, J Phys A 51 (2018), no.43,434002, DOI10.1088/1751-8121/aade0a. The source fixed-edge-space geometric median and induced Riemannian closed-polygon measure are unchanged. This result removes uniform positive upper/lower length bounds and identifies the extreme-heterogeneity c→0 total singularity phase. CoBarS arXiv2310.19134 prior concerns a distinct Möbius closure and exact importance weighting, credited. The main coarea and inverse-chart construction are reused. No new separate named-problem count, external review or priority assertion. Full proof below; independent audits required.

## Theorem

For each n let arbitrary w_i=w_(ni)>0, d≥2 fixed. Set V=Σ_i w_i², S=Σ_i w_i, m=max_i w_i/√V, and c_n=S²/(nV)∈(0,1]. Assume only m→0 (usual Lindeberg/no-dominant-edge condition). Length ratios may diverge; no absolute scale normalization needed.

Let U_i iid uniform directions. The original map uses weighted median x minimizing Σ w_i||U_i−x|| and output v_i=(U_i−x)/||U_i−x||, when unique and not a sample point. Its induced probability submeasure on closed tuples is P_n. The corrected map uses weighted median y minimizing Σ||U_i−w_i y|| and output v_i=(U_i−w_i y)/||U_i−w_i y||, accepting only ||y||<1/max w_i. Its submeasure is P'_n. Let Q_n be normalized induced Riemannian volume in original edge coordinates w_i v_i, closure Σw_i v_i=0.

Both submeasures have mass→1. Define continuous Ψ:[0,1]→[0,1] by Ψ(0)=1, and for c>0
 Ψ(c)=1−E min{1,c^(d/2) exp((1−c) Z/2)}, Z~χ²_d.
Then
 d_TV(P_n/P_n(M_n),Q_n)−Ψ(c_n)→0,
 d_TV(P'_n/P'_n(M_n),Q_n)→0.
In particular original sampler is asymptotically unbiased iff c_n→1, and asymptotically mutually singular in total variation when c_n→0. Corrected sampler works for every Lindeberg array. No claim outside m→0.

For selected edge set A and C=complement:
(i) If V_A/V→0, where V_A=Σ_(A) w_i², then Q_{n,A} tends in TV to independent directions σ^A, with no count restriction on |A|.
(ii) If |A|=o(n), V_C/V→s∈(0,1], η_n→0, then uniformly in essential supremum on {||F_A||≤η_n√V}, F_A=Σ_(A)w_i v_i, the marginal density dQ_{n,A}/dσ^A tends to s^(−d/2). Hence exact relative probability factor s^(−d/2) for any events in this region, including arbitrarily rare local knot events of such a subarc when radius r=o(√V). For s=1 this is the source relative local equivalence; for heterogeneous arrays the variance fraction, rather than count fraction alone, determines the central relative factor. No general relative claim at s=0.

## 1. Uniform LLT under Lindeberg-only weights

Put a_i=w_i/√V, so Σa_i²=1 and max a_i=m→0. For U uniform S^(d−1), write φ(t)=E exp(i t·U). The original proof's facts: real even, near zero 1−||t||²/(2d)+O(||t||⁴), |φ(t)|<1 for nonzero t, and global Bessel bound |φ(t)|≤C(1+||t||)^(-(d−1)/2), imply there exist constants C_1>0 and γ>0 depending only on fixed d with
 |φ(t)|≤(1+C_1||t||²)^(-γ) for all t.
For verification choose γ∈(0,(d−1)/4], first control small t via Taylor by sufficiently small C_1, large t via Bessel power with 2γ≤(d−1)/2 (reduce C_1 to control constant), then compact annulus via strict gap by further shrinking C_1. This is a uniform all-frequency bound.

For every s≥0, concavity of log(1+C_1 s x) on 0≤x≤m² and its value zero at x=0 imply log(1+C_1 s a_i²)≥(a_i²/m²) log(1+C_1 s m²). Therefore
 ∏|φ(a_i t)| ≤ (1+C_1 m²||t||²)^(-γ/m²).
For all m≤m_0 this is at most (1+C_1 m_0²||t||²)^(-γ/m_0²): the function log(1+ux)/x decreases with x>0 for fixed u≥0, by concavity. Choose m_0>0 sufficiently small that 2γ/m_0²>d; this is an integrable dominating function on R^d. For fixed t, the near-zero expansion and Σa_i^4≤m² give product φ(a_i t)→exp(−||t||²/(2d)). Dominated L¹ gives exact uniform scaled density local CLT
 sup_y |V^(d/2) p(√V y)−(d/(2π))^(d/2) exp(−d||y||²/2)|→0.
Here p is the density of Σw_i U_i, existing for sufficiently small m by Fourier integrability. This is valid for every sequence satisfying m→0 and uniform in the sequential sense. It applies to any subset B whose variance V_B is bounded below by a fixed fraction of V, since max w_i/√V_B ≤m√(V/V_B)→0 and |B|→∞. No comparability of weights or counts required.

## 2. Bridge and covariance concentration

Define exact weighted-sum bridge B_n by the unit-direction coarea formula (main Eq4). Its normalization p(0)>0 and exact marginal identity (main Eq5) follow by same large-block Fubini at level zero: choose deterministic blocks with variances V_1,V_2=V/2+o(V) by accumulating weights until V/2 (last weight squared ≤m²V). Each has cardinality ≥(V_j/V)/m²→∞, continuous density by LLT, and critical values finite signed-sum-radius spheres. Thus the null exceptional value and low-dimensional collinear-fiber arguments from main apply exactly. Exact marginal formula valid whenever complement has LLT density, by splitting or enlarging selected coordinates only where needed; details for selections in §6. Source weighted actual edge metric still gives Q_n/B_n density J_w/E_B J_w, J_w=√det Σ(I−v_iv_iᵀ), no change.

Each variance-balanced half under B_n has density bounded by a constant relative to independent product: maximum other-half density≤C V_other^(−d/2), denominator≥c V^(−d/2). For independent directions, entrywise variance of any matrix weighted sum Σ b_i v_iv_iᵀ ≤Σ b_i². Apply with three coefficient arrays:
 b_i=1/n, Σ b_i²=1/n;
 b_i=w_i/S, Σ b_i²=V/S²≤m² because V≤(max w)S;
 b_i=w_i²/V, Σ b_i²≤m².
Using half-density domination, transfer convergence in probability of each centered half sum and add. Consequently under B_n,
 (1/n)Σ vvᵀ→I/d,
 (1/S)Σw_i vvᵀ→I/d,
 (1/V)Σw_i² vvᵀ→I/d.
Thus J_w/n^(d/2)→((d−1)/d)^(d/2)>0 in probability and L¹ by boundedness, and d_TV(Q_n,B_n)→0.

The mixed conditional CLT also holds for every c_n→c∈[0,1], with G_n=n^−1/2 Σv_i,
 G_n⇒N(0,(1−c)I/d) under B_n or Q_n.
Use the main mixed Fourier fiber formula and t=z/√V. For fixed θ,z, the sum of squared arguments θ/√n+a_i z equals ||θ||²+2√c_n θ·z+||z||², and largest squared argument→0, so total fourth powers→0. Thus product limit gaussian with cross coefficient √c. Dominating integral: for y=C_1||θ||²/n≤1/2,
 1+C_1||θ/√n+a_i z||² ≥1+(C_1/2)a_i²||z||²−y
 ≥(1−y)(1+(C_1/2)a_i²||z||²).
Hence product modulus ≤(1−y)^(-γ n) times the integrable dominating bound of §1 with C_1/2, and first prefactor uniformly bounded for fixed θ. Ratio of gaussian integrals by completing square gives the CLT. Exact mixed Fourier formula holds by same variance-balanced block Fubini, since mixed block products remain integrable (the same estimate after appropriate scaling); no critical-value concern.

## 3. Corrected median for all Lindeberg arrays

Use exact corrected chart of earlier companion, no length bound needed for its identities. With x=t/√V, ||t||≤R, we have w_i||x||≤Rm→0, so the fixed local integration ball is within acceptance region ||x||<1/max w. For fixed finite n all weights positive; noncollinear scaled sample cloud a.s., unique minimizer when accepted, exact ray chart inverse and Hessian H'=Σ w_i²/r_i (I−v_iv_iᵀ) positive. Thus exact subdensity f'_n=p(0)∫det H' ∏J'_i dx relative to B_n, mass≤1. Same J'_i as original corrected paper, q_i=a_i²||t||², z_i=a_i t·v_i, r_i=√(1−q_i+z_i²)−z_i.

Taylor remainders uniformly bounded by C_R Σa_i³≤C_R m→0 (and Σa_i^4≤m²). The linear term in Σlog J'_i is exactly −(d−1)t·Σ a_i v_i=0 by closure. Quadratic part tends in B_n probability uniformly ||t||≤R to −(d−1)²||t||²/(2d), using §2 w_i²/V matrix concentration. Also H'/V→(d−1)I/d uniformly because r_i=1+O_R(m). Since V^(d/2)p(0)→(d/(2π))^(d/2) and dx=V^(-d/2)dt, the local density f_n^{′R} converges in probability to
 L_R=(d/(2π))^(d/2) ((d−1)/d)^d ∫_{||t||≤R}e^{−(d−1)²||t||²/(2d)}dt.
As R→∞, L_R↑1 by Gaussian integral. With f'_n≥f_n^{′R} and E_B f'_n≤1, bounded min(1,.) gives E_B min(1,f'_n)→1; hence mass→1 and E_B|f'_n−1|=1+E f'_n−2E min→0. After normalization and Q~B, corrected TV→0 for every Lindeberg array. No global Laplace tail bound needed.

## 4. Original median when c_n→c>0

The original exact common-shift chart main Eq13 is valid for arbitrary positive finite-n lengths, with H=Σ w_i/r_i(I−v_iv_iᵀ). Take x=t/√n for ||t||≤R. Local rays all near1 deterministically, same log expansion main Eq14, giving −(d−1)t·G_n−(d−1)²||t||²/(2d)+o_P(1) uniformly compact t by unweighted covariance concentration. Also H/S→(d−1)I/d uniformly by §2 weighted w/S concentration. Scale factors p(0) S^d n^(−d/2) tend (d/(2π))^(d/2)c^(d/2), since p(0)~(d/(2π V))^(d/2). Thus joint local density and G_n converge to D_R(G) as in main with total integral D(G)=c^(d/2)e^(d||G||²/2). G~N(0,(1−c)I/d); ED=1. The exact same lower-Laplace mass saturation and min argument gives mass→1, TV→Ψ(c). This is valid without bounded length ratios.

## 5. Extreme heterogeneity c_n→0: total variation tends to one

The preceding local saturation degenerates at c=0, so we prove this case separately from the original open-arm median itself. Write β=√V/S≤m→0 and W=Σw_i U_i/√V. Under the independent open product, W⇒N(0,I/d) by the weighted CLT, and (1/S)Σw_i U_iU_iᵀ→I/d by variance bound V/S²→0. Let H_0/S=I−(1/S)Σw_i U_iU_iᵀ. For ||x||≤r_0<1/2, the weighted geometric median objective F(x)=Σw_i||U_i−x|| is smooth, and H(x)/S differs from H_0/S by O(||x||) in operator norm uniformly in sample and weights (third derivatives of Euclidean distance uniformly bounded when distance≥1/2; mean value). Thus with probability→1 H(x)/S≥c_d I uniformly in this fixed neighborhood for some r_0,c_d>0.

For ||x||=Rβ inside this region, Taylor lower bound gives
 F(x)−F(0) ≥ −√V ||W|| Rβ + (c_d S/2)R²β²
 = (V/S)[−R||W||+c_d R²/2].
For any prescribed error probability choose R large via tightness of W, to make this positive uniformly on the sphere with probability≥1−error eventually. Convex coercive F has a minimizer; if it were outside the sphere, convexity along segment from0 would yield a point on sphere with value ≤F(0), contradiction. Thus x=O_P(β) and geometric median exists uniquely not at sample points w.h.p. (x interior ball). Taylor gradient at0, weighted covariance concentration and H local Lipschitz yield stationarity
 0=−√V W+S[ ((d−1)/d)I+o_P(1)]x,
 whence x/β = (d/(d−1))W+o_P(1).
These assertions extend to the original restricted subprobability by arbitrary definition on the reject event of probability o(1).

Uniform Taylor expansion for each original output direction:
 v_i=U_i−(I−U_iU_iᵀ)x+O(||x||²).
Multiply sum by S/(n√V)=1/(nβ) and use unweighted matrix concentration under the independent open law:
 Y_n:=Σv_i/(nβ)
 =√c_n (ΣU_i/√n)−[I−n^−1ΣU_iU_iᵀ] x/β+O_P(||x||²/β).
The first term tends0 because c_n→0 and ΣU_i/√n tight. Last term O_P(β)→0. Hence Y_n⇒−W_∞ ~N(0,I/d) under normalized original closure law P_n. Under Q_n, Y_n=√c_n G_n→0 in probability by mixed CLT §2 (tight G_n). For each fixed ε>0, the event ||Y_n||>ε has under P_n probability tending P(||W_∞||>ε), and under Q_n probability→0. Therefore liminf TV≥P(||W_∞||>ε); as ε↓0 this tends1 by nondegenerate Gaussian. Upper≤1, so TV→1. The source closed and original median output become asymptotically singular in this regime, despite each individual perturbation small.

At c↓0 the formula Ψ(c)→1 by bounded convergence of min against fixed chi-square Z, since c^(d/2)exp((1−c)Z/2)→0 a.s. At c∈(0,1] continuity also follows bounded convergence. Thus the subsequential results imply d_TV−Ψ(c_n)→0 for every sequence (compactness [0,1]), and original mass→1. The iff criterion remains exact.

## 6. Generalized local arcs and relative variance fraction

Assume V_C/V bounded below by positive constant (as in both claims), so complement C itself Lindeberg, split it into near-half-variance C1,C2 with both cardinalities→∞ and LLT. Exact bridge marginal identity dB_A/dσ^A=p_C(−F_A)/p_total(0) is valid even if selected A has small size/variance: enlarge A to A∪C1, both variance sizable (A∪C1 variance≥cV and remaining C2 similarly), apply exact Fubini block disintegration and integrate C1 independent coordinates to get convolution p_C. Similarly joint formula A∪C1 divides by A's marginal to give conditional C1 density.

For (i) V_A/V→0, V_C/V→1; under σ^A, E||F_A||²=V_A so ||F_A||/√V→0 in probability. Uniform LLT gives bridge marginal ratio→1 in product probability (both center densities, scaling ratio V_C/V→1). Nonnegative mean-one marginal densities converge in L¹ by E min(1,density)→1. Q/B total variation o(1) transfers to all A, no count restriction.

For (ii) V_C/V→s>0, ||F_A||≤η_n√V with η_n→0. Uniform LLT gives bridge marginal dB_A/dσ^A→s^(−d/2) in essential supremum on this region, and denominator p_C(−F_A)≥c V_C^(−d/2). Conditional marginal of C1 given A relative to independent product is p_C2(−F_A−F_C1)/p_C(−F_A), uniformly bounded on region, likewise C2. Transfer unweighted covariance Chebyshev by these bounds; the selected A contributes op norm ≤|A|/n→0. Hence E_B[J_w|v_A]/n^(d/2)→((d−1)/d)^(d/2) uniformly a.e. on region, since bounded determinant and uniform conditional concentration. Divide by analogous unconditional E_B J_w to get Q marginal same relative factor s^(−d/2). For any measurable event supported on region, integrate the uniform density estimate; ratio conclusion requires no event probability lower bound (if product probability0, closed probability0 by AC). A local knot in source sense has endpoint displacement ≤2r, so r=o(√V) satisfies region and |A|=o(n) gives relative law. This identifies precise variance fraction correction when short selected arc carries positive share of squared edge lengths; not all length sequences obey source count-only relative equivalence.

The proof uses only Lindeberg, fixed d, exact old chart/coarea formulas and elementary characteristic-function domination. No claims of finite-n exact bias, changing d, non-Lindeberg weights, numerical efficiency, or expert priority.
