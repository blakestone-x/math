# Full heat-capacity finite normal shells: uniform optimized thin limit and ellipse separation

**Post-audit status (December 26, 2026):** Two independent cold mathematical and primary-source checks PASSED: [geometry-audit.md](geometry-audit.md), [prior-audit.md](prior-audit.md). Frozen pre-status SHA-256 114a8f3de6433e54be9be379a5a20499d53c0c26fedbf43b7a5b6b03481467ad. Historical candidate wording describes pre-audit state. Research priority provisional, no human peer review or full Lean formalization claim. See [priority review](priority-screen.md). Private working paths replaced by descriptive references.

Candidate, December 26 2026, companion to the independently audited HLL/BBN planar disk conjecture counterexample and the arbitrary-enclosing-shell massless model theorem frozen manuscript Optimal-Insulation-All-Convex-Cores-Arbitrary-Finite-Shell-Exact-Volume-Uniform-Lower-Thin-Limit-Strict-Ellipse-Transfer-Companion-20261226.md. Same insulation research program; no separate named-solve count. This companion concerns the **full heat-capacity two-phase eigenvalue model** for positive-thickness normal graph shells, and not arbitrary shells or measured real-world performance.

Primary Emanuele Cristoforoni, Federico Villone, *Symmetry-breaking and local stability of a two-phase eigenvalue problem in optimal insulation*, [arXiv2607.07218v1](https://arxiv.org/pdf/2607.07218), Eq(1.1) pp1–2 defines −Δv=λv in core, −aΔv=λv in shell, flux and temperature transmission, a∂νv+βv=0 on outer surface; variational denominator ∫_A v² over both phases. They optimize outer shape around fixed inner core, proving local results; §5.2 explicitly discusses known fixed-prescribed-thickness thin limit and its symmetry breaking. In contrast the Della Pietra–Oliva 2025 DOI10.1007/s00526-025-03009-2 finite massless model has denominator ∫core v². The main arbitrary-shell uniform lower bound applied only to that massless model. Here the new uniform estimates require controlled normal thickness and account for nonzero heat capacity in shell; no claim against CV local stability theorem or its unrestricted outer-shape optimization.

## 1. Exact finite model and statements

Let K⊂R^d, d≥2, be a bounded open convex body with C∞ boundary, surface S=|∂K|. In global exterior normal coordinates Ψ(y,s)=y+sν(y), the volume Jacobian J(y,s)=∏(1+s κ_i(y))≥1 because convex. Let h∈C∞(∂K) be strictly positive, define A_h as K with its interface and normal graph shell {Ψ(y,s): 0<s<εh(y)}, and always require *actual* shell volume |A_h\K̄|=εm for fixed normalized mass m>0.

Full heat-capacity eigenvalue exactly as CV Eq(1.1) with a=ε:

F_(ε,β)(K,A_h)= inf_{U∈H¹(A_h), ∫_(A_h) U²=1} [∫_K|∇U|²+ε∫_(A_h\K̄)|∇U|²+β∫_∂A_h U²].

For β=∞ use H_0¹(A_h), omit outer term (Dirichlet outside). The associated weak Euler equation has eigenvalue mass on both phases, not a harmonic shell. Material conductivity contrast ε and normalized heat capacity density equal1 in both phases are mathematical model choices matching source, not general physical material law.

Define thin optimal value λ_(m,β)(K) exactly as in massless parent: ∫core u² normalized, ∫h=m, boundary energy ∫ u²/(β^-1+h), with the standard Dirichlet β=∞ interpretation. Define λ_(m,β)^H(K) similarly imposing cap h≤H a.e., where H>0 and m≤H S.

**Theorem A (uniform normal-shell bound).** For every fixed K,m,β there exist finite constants C,c depending only on K (and choice of fixed collar, not the shell profile) such that whenever max physical thickness δ=ε||h||∞≤c, every admissible smooth normal shell satisfies

F_(ε,β)(K,A_h) ≥ λ_(m,β)(K) (1−Cδ)/(1+C λ_(m,β)(K)(δ+δ²/ε)).   (1)

If h≤H and m≤HS, the same bound holds with λ^H in place of λ (after adjusting C only by fixed K geometry). In particular for max thickness≤ε H with H fixed, the full two-phase value is ≥λ^H−O(ε) uniformly over all such exact-volume shells, no derivative bound on h. For max thickness δ_ε=o(√ε), the lower error tends to zero uniformly even if h grows with ε. No such lower bound is claimed for shells of arbitrary shape or arbitrary depth; the shell mass could then be large relative to its own energy.

**Theorem B (optimization limits).**
(i) For fixed H>0 with m≤HS, optimize F over positive smooth h≤H with exact physical volume εm. On any nonempty admissible class the optimal value tends as ε↓0 to λ_(m,β)^H(K); in fact the class is nonempty for every ε>0 by scaling the constant profile m/S down to match physical volume.
(ii) If the cap is instead physical δ_ε=o(√ε) with δ_ε/ε→∞, optimizing over smooth normal shells of max thickness≤δ_ε and exact volume εm converges to unrestricted λ_(m,β)(K). This is uniform optimized-value convergence, not merely fixed h Γ-convergence. No assertion about attainment or shape convergence.

**Theorem C (strict ellipse transfer).** Take the explicit rational planar ellipse, unit disk and mass m=93/50 from the companion polynomial witness (semiaxes103/100 and100/103, exact area π, strict thin Dirichlet inequality certified by fractions). There exists H0 finite such that for every fixed H≥H0 and all sufficiently small ε>0, a smooth positive normal coating of the ellipse with exact volume εm and max thickness≤εH has a full heat-capacity two-phase eigenvalue strictly less than *every* smooth positive exact-volume coating of the disk with max thickness≤εH. The same applies to the universal proportional mass witness and to every strictly separated finite-β thin pair of the previous program with smooth convex cores and positive smooth trial coating. More generally, under the growing-cap δ_ε regime of B(ii), the ellipse beats every disk normal coating within that cap for all sufficiently small ε. This uses the full eigenvalue denominator and actual finite shell conductivity of CV. It does not imply superiority against arbitrary-depth or non-normal shell geometry, nor a finite specific ε range without further quantitative computation. 

## 2. Uniform estimate of shell heat-capacity mass

For δ≤c choose c small fixed so supremum J(y,s)≤C_J on 0≤s≤c, depending only on K. For a normal shell and any smooth U, trace f on ∂K, along each ray write U(y,s)=f(y)+∫₀^s ∂_rU(y,r)dr. Elementary Cauchy gives
|U(y,s)|² ≤2|f(y)|²+2s∫₀^s |∂_rU(y,r)|²dr.
Integrate from 0 to l(y)=εh(y)≤δ using J≤C_J:
∫₀^l |U|² J ds
≤2 C_J δ|f|² + C_J δ² ∫₀^l |∂_s U|² ds.
The second factor follows exactly by changing order ∫₀^l 2s∫₀^s g(r)dr ds=∫₀^l (l²−r²)g(r)dr. Since J≥1, |∂_s U|²≤|∇U|², integrate on ∂K to get

M_shell:=∫_(A_h\K̄)|U|² ≤ C [δ ||f||²_(L²∂K)+δ² ∫_shell |∇U|²].   (2)

All statements extend to H¹(A_h) by smooth density and traces; constants independent of h's derivatives, because ray inequality uses only δ and fixed core Jacobian. No change of tangential coordinates on outer shell required. The fixed core trace estimate ||f||²≤C_K [∫_K U²+∫_K|∇U|²]. If total norm1 and E is the finite energy numerator (always nonnegative; trace β≥0), then ∫_K U²≤1, ∫_K|∇U|²≤E, ε∫shell|∇U|²≤E. Hence

M_shell ≤ Cδ + C(δ+δ²/ε) E.   (3)

This is the key uniform control over the **previously excluded denominator**. It holds for every normalized trial, no a priori energy or minimizer assumption.

## 3. Exact-volume lower with cap

For any U on this normal shell, normalize its core mass if nonzero. The massless parent inequality then gives E≥λ_(m,β)(K)∫_K U² (if core mass zero this is trivial by E≥0). The same proof with h cap yields E≥λ_(m,β)^H(K)∫_K U²: normal 1D energy and outer area Jacobian≥1 lower bound boundary resistance 1/(β^-1+h), and J≥1 implies ∫h≤m. If h≤H, m≤HS, one can increase h to exact m while maintaining cap; for ∫h< m use h'=h+θ(H−h), θ=(m−∫h)/(HS−∫h)∈[0,1], and if ∫h=m choose h'=h. Increased thickness decreases boundary energy. This proves exact massless cap lower for every shell and every trial, including Dirichlet traces.

Set λ equal to either applicable thin optimum. Since ∫core U²=1−M_shell, combine E≥λ(1−M_shell) with (3) to obtain
E[1+Cλ(δ+δ²/ε)] ≥ λ(1−Cδ).
For δ small enough the RHS positive; inf over trials proves (1) and cap analogue. In the capped case δ≤εH, RHS≥λ^H−C'(K,m,β,H) ε (finite λ^H since constant thickness admissible), giving uniform convergence lower. In growing cap case δ=o√ε yields δ+δ²/ε→0.

## 4. Optimized recovery and cap density

For a fixed smooth normalized u on K̄ and smooth positive h of mass m, the massless parent constructs exact-volume hε=sε h with 0<sε≤1, sε=1+O(ε), and Uε glued to u by the appropriate linear normal profile (finite β outer value f/(1+βhε), Dirichlet outer zero). Its numerator converges to ∫core|∇u|²+∫trace f²/(β^-1+h), indeed O(ε) error for fixed u,h. These conclusions use J=1+O(ε), bounded derivatives with fixed h and positive lower bound, exact volume scalar, and outer area cofactor; detailed proof in massless parent §4. Crucially now the denominator over A_hε is ≥1, since core norm1, so the full model's Rayleigh quotient is no larger than the massless test numerator. In fact its shell mass is O(ε) for this fixed bounded profile, so denominator→1 too. Thus no assertion of harmonicity of the full eigenfunction is needed: arbitrary Rayleigh tests suffice.

If h≤H then hε≤H exactly. To establish density of smooth positive *capped* thicknesses of mass m in thin optimization:
- For m=HS, only h=H a.e., already smooth positive. Approximate u in H¹ with smooth normalized functions; boundary multiplier constant bounded.
- For 0<m<HS, given any admissible h∈[0,H] a.e., mix hη=(1−η)h+η m/S, η∈(0,1). This has same mass, uniform strict margins at both endpoints. For β finite its boundary energy converges by dominated convergence as η↓0 (coefficient ≤β). For β=∞ for any finite energy trial, f=0 a.e. where h=0, and where h>0 we have f²/hη≤(1−η)^-1 f²/h; dominated convergence as η↓0. Now at fixed η, boundary coefficient bounded since hη bounded below, so approximate u by smooth normalized functions. Approximate hη by smooth functions via local chart mollification and partition of unity preserving its value interval, with L¹ convergence on compact boundary. Their masses converge to m, so add a constant tending to zero to impose exact mass. Strict margins ensure cap and positivity retained. Pass boundary energy by a.e. subsequence and bounded coefficient against fixed trace². This establishes density for all β including ∞, even if optimal singular/zero thicknesses occur. 

For growing cap δ_ε/ε→∞, any fixed positive smooth h eventually fits its cap and scaling down only helps. Ordinary smooth positive profile density in unrestricted thin value proved in massless parent. Therefore limsup≤every admissible thin test, hence optimized limit upper in both B cases. Combined with uniform lower proves B. No rate of optimized upper claimed without regularity of the optimal thin profile; fixed smooth competitor has O(ε) upper error.

## 5. Transfer of strict shape comparison with full shell heat capacity

Let K1 and K2 be any fixed convex smooth equal-volume cores with a thin trial on K1 at strictly lower energy Q<λ_(m,β)(K2), positive smooth h1 of mass m and normalized smooth u1. If only strict thin optimum separation known, smooth recovery density permits choosing such trial. Let H0>max(h1), and if desired enlarge to m/|∂K2| to ensure disk cap class nonempty. For each fixed H≥H0, recovered exact-volume layer of K1 lies in cap ε H and has full Rayleigh energy≤Q+O(ε). Every normal shell of K2 within cap ε H has full value≥λ_(m,β)(K2)−O(ε) by unrestricted version of (1), uniform regardless of smooth thickness oscillations. Strict fixed gap implies claim for all sufficiently small ε. Likewise growing cap fits trial eventually and lower error tends to zero. 

In particular the rational polynomial ellipse witness gives explicit smooth positive trace profile h1=m|u1|/∫|u1| on E (trace strictly positive; normalization does not change h1), so the required H0 is finite and determined by this explicit function. This proves the claimed full two-phase finite model separation over all thickness-capped smooth normal disk shells, including the exact full heat capacity normalization. It neither addresses arbitrary enclosing A (CV's larger class) nor proves a new optimal shape/unique shell theorem. The physical cap ensures genuine thin geometry with contrast ε; numerical eigenvalue validation, measured insulation performance or fabrication still absent.

## Prior gates

Current direct source CV arXiv2607.07218v1 Eq(1.1), printed pp1–2, confirms total outer-domain denominator and two-phase eigenvalue; §5.2 Eq(5.16)–(5.18) explicitly credits earlier fixed profile thin model, Thm5.8 gives alternative fixed-ball symmetry breaking. Existing fixed profile Γ/asymptotic results (Acerbi–Buttazzo and Della Pietra–Oliva, plus Acampora et al. 2024) fully credited. The distinct contribution is uniform bound independent of derivative/oscillation of normal coating, exact physical volume with cap, optimized limit including growing caps, and strict full two-phase ellipse transfer. Earlier sources arXiv2503.11903/2606.14991 deal with heat-loss/forced problem. Direct literature queries for finite shell cap uniform eigenvalue mass and optimized normal coatings returned these adjacent works, not an exact matching uniform full-capacity optimization theorem. Repo/source check of this companion should be repeated before publication; CV model source was not previously used for a claimed theorem. Priority provisional; no external acceptance or hardware inference.
