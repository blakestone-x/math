# Planar confined encounters: exact logarithmic principal-decay phase diagram

Candidate proof for independent cold review, 2026-12-27. Separate spectral statement from the equilibrium-start law, and from the higher-dimensional two-phase theorem.

## 1. The result, exact source, and prior

Let Omega⊂R² be bounded connected C², volume V, and let independent reflected Brownian centers have generators D1 Delta, D2 Delta, with D1≥D2>0. Kill the pair at separation e↓0. Write D=D1+D2, p=D2/D∈(0,1/2], L=log(1/e) (fixed length units), and c_e=2π/L. If Lambda_e is the bottom killed eigenvalue, define the truncated logarithmic mobility exponent
  a_e = min{1, log(1/p)/(2L)}.
No limit of a_e is required.

**Theorem.**
  V Lambda_e/(D c_e) = 1/(1+a_e)+o(1)       (1)
uniformly over all p∈(0,1/2]. In particular if p=e^(2a+o(1)) for a≥0, the normalized principal decay rate tends to 1/(1+min(1,a)); the same endpoint 1/2 holds for superpolynomially slow mobilities. The inverse eigenvalue/typical mean ratio tends to 1+a when a_e→a: the independent uniform-start result in the earlier companion is E tau_e∼V/(D c_e) for every sequence including exactly static target. In a disk of center radius Rbar this gives the source time T asymptotic to (1+a_e)Rbar² log(Rbar/e)/(2D), instead of the fixed-mobility coefficient 1. The dimensional contrast is precise: for d≥3 the companion proves a crossover at p on the power scale e^d, whereas in d=2 the whole logarithmic power interval p=e^(2a+o(1)), 0<a<1, gives distinct limits.

If a_e→a>0, the normalized principal eigenfunction u_e (||u_e||²=V²) concentrates in a corresponding slow-coordinate collar on the logarithmic scale:
  μ_e({|b_e(y)−a|>η})→0 for every η>0,
where g_e(y)=V^(−1)∫u_e(x,y)dx, μ_e(dy)=g_e²dy/∫g_e² and b_e(y)=min(1,max(0,log(1/h(y))/L)), h(y)=dist(y,∂Omega). Thus in particular the eigenfunction's overlap with the uniform initial state tends to zero whenever the correction is nontrivial. At a=1 the statement is truncated, not a localization at a specific width or an upper bound on log(1/h).

Primary source: F. Le Vot, S. B. Yuste, E. Abad, D. S. Grebenkov, Phys. Rev. E 105, 044119 (2022), DOI 10.1103/PhysRevE.105.044119, arXiv:2201.05388, https://arxiv.org/pdf/2201.05388. Eq.(1)–(5) physical p.2 exact common reflected center domain and encounter separation. Eq.(12)–(13) defines long-time spectral decay, and sections VI–VII plus conclusion Eq.(72) p.17 explicitly discuss slow mobility and the singular static limit; d=2 fitted coefficient C2≈1 for fixed positive ratios and small but finite e. The formula above reconciles this with nonuniformity in the simultaneous slow limit; it is not a statement of a finite-size fitting error or the distribution for a prescribed fixed target position. Earlier Lawley–Miles 2019 boundary/interior mobile-target matched-asymptotic mean is related d=3 prior, and classical fixed-target near-wall/narrow-escape logarithmic capacitances are prior. The specific theorem here concerns simultaneously small encounter size and arbitrary interior slow mobility, with principal eigenfunction free to localize, not a constrained surface target. Conventional and repository searches before freezing located no exact full logarithmic phase theorem; negative search provisional. The same research group already has (private candidate) equilibrium law 16405 B SHA f76a1c4d93fa2a9684a72b333f7fe22871019471bdad5b449272b0bab658cfca and d≥3 spectral companion 12531 B SHA219dc70e24603bb853e98538190a557b2824052a12010770eea9f0a9e82a321c; this is not a separate named source count.

## 2. Reduction and basic bounds

Scale D to one, and write E_e(u)=(1−p)∫|∇_x u|²+p∫|∇_y u|² on the reflected product kill part-form domain, zero extended across |x−y|≤e. Both mobilities positive here. The radial cutoff f_e(|x−y|), zero at radius e and one from fixed radius R, logarithmically linear between, gives E_e≤V c_e(1+o(1)) and squared norm tending V²; this follows by integrating in x−y and using overlap volume≤V. Consequently the normalized first eigenfunction u_e has E_e(u_e)≤C c_e, and its fast-coordinate fiber average g_e(y)=V^(−1)∫u_e(x,y)dx satisfies
  ||u_e−g_e||²≤C c_e,
  ∫ g_e²→V,
  ||∇g_e||²≤C c_e/p.
As before all Hilbert integrals ordinary Lebesgue; both gradients are Sobolev weak derivatives. These estimates follow from first-coordinate Poincare and Jensen. For p bounded away from zero the preceding weighted relative-center radial proof (or product Poincare and relative coefficient 1) gives the normalized principal rate→1. It suffices to treat subsequences p→0. The compactness subsequence argument in §6 gives uniformity.

We also need the slow-coordinate collar bound from the prior companion, rederived briefly. On a fixed uniform tubular neighborhood of the C² boundary, normal coordinates y=b+t n_b have uniformly bounded positive Jacobian. For an H¹ normal slice F(t) on (0,R0),
  |F(t)|²≤R0^(−1)∫|F|²+2∫|F F'|.
Indeed compare |F(t)|² to |F(s)|² for every s and average. Integrating over distance 0<t<r and boundary, and applying Cauchy–Schwarz, gives
  ∫_{h<r}g_e²≤C r(||g_e||²+||g_e||||∇g_e||)
                    ≤C r(1+√(c_e/p)).                 (2)
This holds for all sufficiently small r uniformly.

## 3. Sharp planar fiber inequality across the wall scale

Fix small R∈(0,1), independent of e. Uniform C² graph charts imply: for every y with h(y)<R/4 there is an inward angular interval Theta_y of the same measure ω_R=π−O(R)>0, centered about the normal of the nearest boundary point, whose rays from y of length R stay in Omega. Indeed in coordinates of that boundary point, graph |F(x')|≤C|x'|² and y has inward height h; directions with normal component ≥C'R stay above the graph along the ray. This yields a common angular measure ω_R↑π as R↓0. Measurability follows from the tubular nearest-point map. For h≥R/4 there is instead a complete inner disk of radius R/8.

Set k_R=2π/ω_R≥2. We establish the integrated estimate
  E_e(u_e)/c_e ≥ (1−p) ∫_Omega
      g_e(y)²/[1+(k_R−1)b_e(y)+C_R/L] dy −o_R(1),     (3)
where C_R is a finite constant chosen nonnegative and o_R(1)→0 as e→0 for fixed R. This bound is the heart: the two logarithmic resistances add, one in a full plane and one with only an inward half-plane available. The angular discrepancy must not be mistaken for a second energy payment.

### Interior h≥R/4

For a.e. y, along each radial ray inside B_(R/8)(y), u_e is zero at e. Average endpoint over the full circle and radii t∈[R/16,R/8] with fixed normalized weight t dt. Cauchy–Schwarz in r gives squared endpoint average divided by log(t/e) times 2π as a lower energy bound. Replacing the endpoint circle mean by g_e(y) costs o(1) in integrated squared means: Jensen, the fixed shell-volume change of variables, and ||u_e−g_e||²=O(c_e) show the integrated error in L² is O_R(c_e), and then Cauchy–Schwarz for the squared difference. Since log(t/e)=L+O_R(1) and b_e(y)=O_R(1/L), this is at least the interior portion of (3), after choosing C_R large enough.

### Very-near wall h≤8e

Use only the ω_R inward directions, radial interval e to t in [R/2,R]. The energy lower bound is ω_R times squared angular endpoint mean divided by log(t/e). Averaging t as above and replacing by g_e incurs O_R(√c_e) in the integrated squared means. The normalized lower coefficient is ≥1/[k_R+C_R/L]. Since b_e(y) lies between 1−log 8/L and 1 in this case, choose C_R sufficiently large to bound denominators by the one in (3), giving the very-near portion.

### Intermediate 8e<h<R/4

Fix y and t∈[R/2,R]. For any s∈[h/4,h/2], the inner full circle lies within Omega and is beyond e. Let m(s) denote the average u_e(y+sθ,y) over the full circle; m_+(r) its average on Theta_y for radius r≤R. The Cauchy–Schwarz estimate on [e,s] of the full angular radial energy is
  E_in≥2π m(s)²/log(s/e).
The corresponding estimate on [s,t] restricted to Theta_y is
  E_out≥ω_R [m_+(t)−m_+(s)]²/log(t/s).
These regions are disjoint up to a zero-volume sphere; their sum is bounded by actual full fast-coordinate fiber energy Q_e(y)=∫_Omega |∇_x u_e(x,y)|²dx. Angular derivatives are not additionally charged here. For real A,B and positive R1,R2, A²/R1+B²/R2≥(A+B)²/(R1+R2). Hence
  Q_e(y) ≥ [m_+(t)−Δ(s)]² /
                 [log(s/e)/(2π)+log(t/s)/ω_R],        (4)
where Δ(s)=m_+(s)−m(s). This is exact for a.e. (s,t,y).

The denominator in (4) multiplied by 2π equals
  L+(k_R−1)log(1/s)+k_R log t
  ≤ L+(k_R−1)log(1/h)+C_R,
because s≥h/4, t≤R<1. In this intermediate case h>8e and h<R<1, so log(1/h)/L=b_e(y) without truncation. Thus divide (4) by c_e=2π/L to get its lower bound with denominator in (3).

It remains to remove Δ(s) rigorously. Full-circle Poincare followed by Cauchy–Schwarz on the angular interval gives
  |m_+(s)−m(s)|² ≤ C_R ∫_0^{2π}|∂_θ u_e(y+sθ,y)|²dθ.
Average s over [h/4,h/2] with probability ds/(s log 2). The right side is bounded by C_R Q_e(y), since the angular gradient energy in polar coordinates is ∫(ds/s) ∫|∂_θ u_e|², and the inner annulus lies entirely in Omega. Integrate y: ∫Q_e(y)dy=O(c_e) because 1−p≥1/2. Hence the s-averaged discrepancy has integrated L² norm O_R(c_e). Likewise average t on [R/2,R] with fixed normalized t dt; Jensen and fixed shell Jacobian show the integrated L² error of m_+(t)−g_e(y) is O_R(c_e). The constants do not depend on h,e; s normalization has fixed log 2, even for tiny h. In (4) one can therefore replace the square of m_+(t)−Δ(s) by g_e(y)² with integrated error O_R(√c_e), using bounded L² norm of g_e and the fact the denominator normalized by L is≥1. The inequalities hold for each (s,t); taking the two averages is legitimate without counting new energy. This proves the intermediate portion. Sum over the three disjoint y-sets and multiply 1−p, dropping the nonnegative slow part, to obtain (3).

All radial/angular trace statements used here follow by Sobolev polar disintegration between positive radii (a.e. y,s,t), and the rays have zero initial values on the interior killed tube. In particular no exact harmonic extension, uniform pointwise lower eigenfunction, or boundary-contact trace assumption is required.

## 4. Lower spectral asymptotic

Take any sequence such that a_e→a∈[0,1] and p→0. For a<1, log(1/p)/(2L)→a untruncated. Fix η>0 small with a+η<1. In (2) put r=e^(a+η) (here e is the encounter radius, not Euler's number). Since p=e^(2a+o(1)), its collar mass tends to zero:
  e^(a+η)√(c_e/p)=e^(η+o(1))√c_e→0.
Consequently, outside a set of g_e² mass o(1), b_e(y)≤a+η. If a=1, b_e≤1 everywhere and no estimate of p/e² is needed. Since ∫g_e²→V and the denominator in (3) is positive,
  liminf E_e(u_e)/c_e ≥ V/[1+(k_R−1)(a+η)]
for a<1 (with η omitted and a=1 for the endpoint). Let η↓0 and then R↓0, so k_R→2. With ||u_e||²=V² and E_e=(Lambda_e/D)V² this yields the lower bound 1/(1+a) in (1), including a=0. If p has a positive limiting value, the fixed-positive weighted relative coordinate proof gives the same a=0 limit. Thus all lower sequences covered.

## 5. Upper spectral asymptotic

Again consider a_e→a. If a=0 the common radial test yields upper 1, matching the lower. Otherwise p→0; choose 0<β<α<a (necessarily α<1 even if a=1), and define l=e^α, r*=e^β, so e≪l≪r*. Here α and β are positive exponents, not angles. Since liminf log(1/p)/(2L)≥a, we have p/l²=o(c_e). Choose smooth/Lipschitz G_l(y)=constant times χ(h(y)/l), supported on h≤l and normalized ∫G_l²=1, with ||∇G_l||²=O(l^(−2)) by tubular coordinates. Let C be a fixed chart constant, and fix small R. For any y in this collar and any radial shell r∈[r*,R], the available x-directions from y have angular length at most ω_R^+=π+O(R), for all sufficiently small e. Indeed real graph height is at least −Cr² and y height≤l, so admissible θ_d≥−l/r−Cr≥−l/r*−C R; the extra angular area is O(l/r*+R), which is O(R) for fixed R eventually. Use a common upper angular bound ω_R^+→π as R↓0. For e≤r≤r* use only the trivial ceiling 2π.

Define a scalar radial cutoff f_e with f_e=0 on r≤e and f_e=1 on r≥R, and with derivative
  f'_e(r)=Q/(2π r) for e<r<r*,
  f'_e(r)=Q/(ω_R^+ r) for r*<r<R,
where Q=[log(r*/e)/(2π)+log(R/r*)/ω_R^+]^(−1) makes the total increase exactly1. The function is continuous, piecewise Lipschitz, and 0≤f_e≤1. For all y with h≤l,
  ∫_Omega |∇_x f_e(|x−y|)|² dx
     ≤ Q²[log(r*/e)/(2π)+log(R/r*)/ω_R^+] = Q.
Likewise for the y-gradient of f_e alone. Furthermore ∫_Omega f_e(|x−y|)²dx→V uniformly in y: for any fixed ρ>0, f_e(r)≥1−O_ρ(Q) for all r≥ρ, since eventually r*<ρ; the omitted ball volume≤πρ². Let ρ↓0 after e. Therefore the trial v(x,y)=G_l(y) f_e(|x−y|) has ||v||²→V and
  E_e(v) ≤ (1−p)Q+2pV||∇G_l||²+2pQ = Q+o(c_e),
because p/l²=o(c_e) and Q=O(c_e). Dividing by c_e and taking limit,
  limsup V Lambda_e/(D c_e)
      ≤ 1/[ (1−β)+(2π/ω_R^+)β ].
First let R↓0 and then β↑a while keeping β<α<a as needed. This gives 1/(1+a). The proof includes a=1 even if p/e² oscillates or is superpolynomially small: α<1 is fixed first, so the derivative penalty always vanishes. In particular no unproved transition-mobility homogenization is needed in d=2.

## 6. Uniformity and logarithmic localization

Any sequence e→0 and p∈(0,1/2] has a subsequence with convergent a_e∈[0,1] and p convergent. Sections 4–5 together with the positive p case give the limit on each such subsequence, proving (1) uniformly. More explicitly a violating sequence with an error bounded below by a fixed positive number would have a convergent subsubsequence contradicting these limits.

If a_e→a>0, define probability μ_e as in §1. For a<1 and any η>0, (2) already gives μ_e(b_e>a+η)→0 (trivial if a+η≥1). At a=1, the same is automatic. Suppose μ_e(b_e<a−η)≥δ>0 along a subsequence for some η>0; necessarily η<a. For a<1 choose small ζ>0 and discard the o(1) mass above a+ζ. The normalized integral in (3) is then at least
  δ/[1+(k_R−1)(a−η)] + (1−δ)/[1+(k_R−1)(a+ζ)]−o_R(1),
up to the factor ∫g_e²→V. For a=1 use a in place of a+ζ. First let ζ↓0 if needed, then R↓0. The lower limit is strictly larger than 1/(1+a), contradicting the proved upper limit. Thus μ_e(b_e<a−η)→0. This establishes the logarithmic concentration statement.

For any fixed interior cutoff h>R0>0, b_e(h)≤O(1/L); since a>0, the g_e² mass there tends to zero. The integral |∫g_e| is bounded by the collar volume square root times ||g_e||, plus V^1/2 times the vanishing interior norm. Let e→0 and then R0↓0, obtaining ∫g_e→0 and hence the normalized ground-state overlap ∫u_e/V²→0. This is the precise mechanism allowing the true long-time spectral coefficient while the typical equilibrium law is still Exp(1) on scale V/(D c_e).

## 7. Scope

All results are for the common center domain exactly modeled in source Eq.(1)–(5); equal physical radii in a fixed disk are obtained by spatial rescaling. No arbitrary unequal reflecting center domains, prescribed static boundary point law, finite-e correction, critical d≥3 phase, or experimental claim. The only d2 localization is a probability-in-L² statement for the truncated logarithm, not a sharp physical collar width. Current priority is provisional, and two independent cold mathematical/source reviews are needed before any release.
