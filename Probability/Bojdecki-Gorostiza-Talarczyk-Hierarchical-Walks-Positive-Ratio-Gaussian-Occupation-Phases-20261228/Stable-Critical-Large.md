# Hierarchical infinite-variance branching: exact critical summability split and all large-dimension stable temporal limits

28 December 2026. Companion to [the strict intermediate stable theorem](Stable-Intermediate.md). Two independent cold mathematical/source reviews passed. New scope is upper critical/large ratio regimes with full joint temporal finite-dimensional limit; no new named Section 4.5 count. No J1 or C process convergence at jump limits.

## 1. Statement and source/priority

Source Bojdecki–Gorostiza–Talarczyk arXiv:1201.5084 https://arxiv.org/html/1201.5084 §4.5 selects exact offspring pgf z+(1−z)^(1+β)/(1+β), and strict intermediate normalization; the earlier companion answers that regime. Here we extend to βν≥1+β, including all marginal summability possibilities of the general ratio law in Section 4.4. Dawson–Gorostiza–Wakolbinger arXiv:math/0005231 Theorem 2.5.1 already proves a general one-final-time stable field under ∫(Gφ)^(1+β)<∞ with classical t^(1/(1+β)) norm; explicitly credited. Their §2.5 says only this classical norm infinite variance case is covered. BGT arXiv:math/0511745 proves Euclidean critical/large dimension temporal stable limits; Miłoś arXiv:0802.0187 proves Euclidean equilibrium analogues. We claim only hierarchical all-ratio temporal transfer and exact critical summability split, not new high-dimensional one-time or Euclidean result. Direct indexed prior checks from strict companion cover source IDs and relevant titles; direct WRS broad stable/hierarchical and Luminary queries were negative, Diderot exact source gate cleared in same program. Historical priority provisional.

Use the strict companion notation: Ω_M hierarchy, motion unit rate r_j jumps with r_(j+1)/r_j→a∈(0,1], λ_j=M/(M−1)r_(j+1)+Σ_(k≥j+2)r_k, w0=1−1/M, p(t)=p_t(0). Let p=1+β∈(1,2) and ν=log M/log(1/a) if a<1, infinity if a=1. Branching rate B>0, exact source pgf, intensity m>0 fixed. Start homogeneous Poisson or its canonical equilibrium (full mean by the same argument as strict companion because βν>1). Put g(x)=∫_0∞p_s(x)ds and Gφ(x)=Σ_y g(x−y)φ(y), g_k=g(x) for |x|=k. Assume βν≥p. Consider normalized centered occupations X_T=F_T^-1 ∫_0^(Tt)(N_s(φ)−mΣφ)ds, all finite signed spatial tests and finite collections of times.

(i) If Σ_x g(x)^p<∞, choose F_T^p=T. For either start the limiting finite-dimensional joint law is a spatial p-stable Lévy random field
 X(t,φ)=∫_([0,t]×Ω_M) Gφ(x) Z(du,dx),
where Z is spectrally positive independently scattered stable random measure with control (mB/p)du times counting measure and convention E exp(−∫f dZ)=exp(∫ f^p dκ) for f≥0. Joint increments over disjoint times independent, stationary. All ν>p/β (including a=1) fall in this regime, and exactly the summable part of critical ν=p/β also does. This recovers DGW one-time law and extends joint temporal distribution for hierarchical ratio laws.

(ii) If ν=p/β (necessarily a<1) and Σ g^p=∞, define n=n(T) via Tλ_n≥1>Tλ_(n+1) eventually as before, R_n=Σ_(|x|≤n)g(x)^p, norm F_T^p=T R_n. Then both starts have joint finite-dimensional limit
 X(t,φ)=(Σφ) L_t,
where L is spectrally positive p-stable Lévy process, E exp(−λ L_t)=exp[(mB/p)t λ^p] for λ≥0. Here R_(n(T)) positive slowly varying, diverging, all oscillations average out at this critical normalization. No fixed regular variation rate beyond this summation criterion. For exact geometric λ_j=b a^j at ν=p/β,
 R_n~w0 [c_g/b]^p n, c_g=w0/(1−1/(Ma))−a=Ma(1−a)/(Ma−1).
 Thus F_T^p=T log T with scalar law whose Laplace exponent coefficient is (mB/p)w0(c_g/b)^p/log(1/a) if using unadjusted T log T norm. Note that c_g and b are motion constants, not arbitrary scale factors.

These are f.d.d. results only: p-stable Lévy limits have jumps, whereas the integrated prelimit paths are continuous, so no C or usual J1 convergence to these jump paths. No M1 claim.

## 2. Green kernel and exact critical scale

As in strict companion,
 g_k=Σ_(j≥k)w0 M^-j/λ_j−M^-k/λ_(k−1), k≥1,
 g_0=Σ_(j≥0)w0 M^-j/λ_j.
For a<1 and Ma>1, dividing by M^-k/λ_k gives
 g_k~c_g M^-k/λ_k, c_g=w0Σ_(l≥0)(Ma)^−l−a>0.
Indeed λ_(k+l)/λ_k→a^l for each l and bounded below by a_-^l with Ma_->1, so dominated convergence; λ_k/λ_(k−1)→a. All g_k>0 because eventually positive radial jumps imply the position x can be reached by finitely many jumps: for x of radius k not directly active, choose active radius ℓ>k and take two jumps at ℓ summing to x. Thus finite early k can be absorbed into two-sided constants.

Denote s_k=M^-βk λ_k^-p (k≥1). Shell size w0 M^k, so w0 M^k g_k^p~w0 c_g^p s_k. Ratio s_(k+1)/s_k→M^-β a^-p. Thus if ν>p/β this limit <1 and summability, at equality ratio→1 and exact sum criterion. If R_n→∞ at critical, each fixed number of neighboring shell terms asymptotic to w0 c_g^p s_n, so s_n/R_n→0. If R_n finite limit, s_n→0. In divergent case R_(n(T)) slowly varying: fixed multiplicative shift T→zT gives n-change O_z(1), changing R by O_z(s_n)=o(R_n). Also R_(n(T))=T^o(1) since s_k ratio→1 implies s_k≤C_ε exp(εk) and n=O(log T). In geometric critical s_k=b^-p identically, hence the asserted log constant with n(T)~log T/log(1/a).

If a=1, eventually r_(j+1)≥e^-ε r_j for every ε>0. Hence λ_j≥c_ε e^-εj. For each A>0, p(t)≤C_A t^-A via e^-u≤C_Au^-A and Σ w_j λ_j^-A finite when ε small. Also g_k≤C_ε M^-k e^{εk}, giving g∈ℓ^p. This covers all such slow ratios without an artificial finite ν. Motion transient in every regime here. For a<1, strict companion heat bound p(t)≤CM^-n(t), and relative bounds with ν_-<ν<ν_+ can be chosen βν_->1. Note this upper critical/large proof does not require βν_+<p (which fails at critical). Consequently J(t)=∫_t∞p(v)dv≤C t M^-n(t) for large t and ∫_t∞p(v)^βdv≤C t M^-βn(t), by same relative estimates. In particular βν>1 yields persistence and equilibrium Section 3 of strict companion verbatim.

## 3. Positive tests and Laplace equation

For finite nonnegative list of spatial tests and positive time coefficients, take bounded step-in-time ψ(u,x)≥0 for 0≤u≤S and finite support spatially. q_T(s,x)=F^-1 ψ(s/T,x), a_T(r,x)=∫_r^(TS) P_(s-r)q_T(s)(x)ds, v_T=1−E exp(−occupation from one ancestor at r,x). The exact backward equation and centered Poisson Laplace identity from strict companion hold:
 0≤v≤a,
 a−v=∫_r^(TS) P_(s-r)[q_T(s)v_T(s)+(B/p)v_T(s)^p]ds,
 log E exp(−X_ψ)=m∫_[start,TS]Σ_x[q_T(r,x)v_T(r,x)+(B/p)v_T(r,x)^p]dr.
For equilibrium start full past r∈(−∞,TS], fixed-T transfer by finite-site concentration and bounded exp(negative positive occupation+deterministic mean), as already proved. Need only integrability of displayed terms, established below. Use φ≥0 aggregate of all tests so ψ≤φ; Gφ≤C g globally (outside fixed support ball exactly Σφ times g by ultrametricity, inside finite and positive g, bounded Gφ).

## 4. Summable Green p-power regime

Choose F^p=T. For r=Tu∈[0,TS], at every u not a jump of step ψ, ψ is constant on a right neighborhood of u, and
 F a_T(Tu,x)→Gψ(u,·)(x),
since the integral on [Tu,Tu+δT] tends to full Gψ(u) while remainder bounded by C∫_(δT)^∞p_s(x−y)ds≤C J(δT)→0. Here δ>0 may depend on u. This convergence is pointwise, dominated by Gφ∈ℓ^p. Thus after integrating time and summing,
 ∫_0^(TS)Σ a_T^p→∫_0^SΣ_x (Gψ(u)(x))^p du.                    (3)
Product term ∫Σ qv≤C T/F²→0 because p<2 and transience; q only inside target horizon. The nonlinear error pointwise is bounded by
 a−v≤C F^-2 Gφ(x)+C F^-p G[(Gφ)^p](x).
Indeed qv≤C F^-2 φ by sup v≤C/F; and v^p≤F^-p(Gφ)^p. Integrate semigroup up to infinity. The last Green convolution bounded globally by g_0||Gφ||_p^p finite. Multiplying by F shows error→0 pointwise; 0≤v≤a then gives same dominated limit (3).

Remote-past initial term negligible in equilibrium: for v=−r∈[0,T], a_T(−v)≤F^-1 P_v Gφ, and P_v Gφ→0 strongly in ℓ^p because finite-support approximations and ||P_v f||_p^p≤||f||_1^p p(v)^β→0 for finite f, plus contraction. Thus Cesàro T^-1 ∫_0^T||P_v Gφ||_p^p dv→0. For v≥T, bound a_T≤F^-1 P_v G_(TS)φ whose mass ≤CT/F and sup≤CT p(v)/F, yielding
 ∫_T∞ Σ a_T(−v)^p dv≤C (T/F)^p ∫_T∞ p(v)^βdv.
For a<1 this is ≤C T^p M^-βn(T), comparable to s_n since Tλ_n bounded above/below. It tends zero both above critical (geometric s_n→0) and critical summable (s_n→0). For a=1 arbitrary polynomial heat decay gives same vanishing. Hence equilibrium and fresh exponents coincide. All integrals finite for fixed T. This proves stated temporal stable Laplace functional and no new one-time claim.

## 5. Divergent critical case: precise inner-shell integration

Now ν=p/β, R_n→∞, F^p=T R_n. Write unnormalized response a^raw=F a_T. For any r∈[0,TS] and |x|≤n, a^raw≤Gφ≤Cg; for |x|>n, support finite, a^raw≤CT M^-|x|. Thus
 Σ_x (a^raw)^p≤C R_n+C T^p Σ_(k>n) M^-βk≤C(R_n+s_n)≤C'R_n.       (4)
For any fixed K≥1, contribution of shells k>n−K is o(R_n) even before dividing: shells n−K<k≤n have O_K(s_n), and above n tail O(s_n). Any fixed finite inner ball similarly negligible. 

Fix u∈(0,S) not a jump of ψ and δ>0 so ψ constant on [u,u+δ] within horizon. For x outside support ball with k=|x|, compare a^raw(Tu,x) to Gψ(u)(x)=g_k Σ_yψ(u,y). Difference bounded by C J(δT), since all changing/future contributions or missing tail have times ≥δT. For k≤n−K,
 J(δT)/g_k ≤ C_δ (T M^-n)/(M^-k/λ_k)
 ≤C_δ (M a_-)^(-(n−k)) ≤C_δ (M a_-)^-K.
Here λ_k/λ_n≤C a_-^-(n−k) and Ma_->1. Thus on the dominant inner shells, a^raw/g_k is within C_δ(Ma_-)^-K of the spatial mass ℓ(u)=Σψ(u). This estimate valid even ℓ(u)=0. Normalized sum of g_k^p in these shells→1 (since remove finite ball and fixed K layers only o(R_n)). All other contributions negligible by (4). First T→∞ then K→∞ shows
 (1/R_n) Σ (a^raw(Tu,x))^p→ℓ(u)^p.
Dominating bound (4) and DCT over u prove
 ∫_0^(TS)Σ a_T(r,x)^p dr→∫_0^S (Σψ(u))^p du.                  (5)
Product term ≤C T/F²→0 as before.

For equilibrium past v=−r, v∈[0,T], contraction of P_v yields Σ (F a_T)^p≤CR_n, but at every fixed scaled v/T=z>0 the sharper mass/sup bound gives Σ (F a_T)^p≤C_z T^p M^-βn=O_z(s_n)=o(R_n). DCT over z∈[0,1] gives negligible contribution. For v≥T the same bound as previous section is ≤C s_n/R_n→0. Thus all remote past negligible and no missing equilibrium term.

## 6. Critical nonlinear convolution bound

The central issue at divergent critical is to justify replacing a by v although G^p not globally summable. For k=|x|≥1, show
      (G[g^p])(x)≤C g_k (1+R_k).                              (6)
Use three regions for y in Σ_y g(x−y)g(y)^p.

If |y|<k, ultrametricity gives |x−y|=k, contribution ≤g_k R_k. If |y|=k, g(y)=g_k and |x−y|≤k, sum ≤g_k^p Σ_(|z|≤k)g(z). From g_j≤C M^-j/λ_j and geometrically increasing 1/λ_j, the ball sum ≤C/λ_k. Dividing by g_k gives C g_k^(p−1)/λ_k≤C s_k. If |y|>k, |x−y|=|y|, contribution Σ_(j>k)w0 M^j g_j^(p+1). Shell terms have limiting geometric ratio M^-p a^-(p+1)<1, because at critical a=M^-β/p and exponent in M is −p+β(p+1)/p=−1/p. Thus tail ≤C M^k g_k^(p+1), after division by g_k at most C s_k. Since s_k≤C R_k from shell relation, combine these. For k=0 use directly finite sum Σ g^(p+1) (same geometric ratio) and positive g_0. All constants can cover finite early k. In particular G[g^p] finite at every x even though g^p nonsummable.

As in Section 4, with Gφ≤Cg,
 0≤a−v≤C F^-2 g_k+C F^-p g_k(1+R_k).
For k≤n divide by g_k/F:
 (a−v)/(g_k/F)≤C[F^-1+F^-β(1+R_n)]→0,
since F^p=T R_n and F^-β R_n=T^-β/p R_n^(1/p)→0 using R_n=T^o(1). This error is uniform over all k≤n (and r within target horizon), making the p-th power approximation valid on dominating inner shells: after multiplying by F and dividing by g_k, difference tends to 0 and a/g_k bounded, so |(Fa)^p−(Fv)^p|≤o(1) g_k^p. Sum over k≤n, divide by R_n, and integrate time scaled by T to get o(1). All k>n contribute o(1) by (4), and remote past errors bounded by a^p already negligible. Consequently actual v^p exponent has exact limit (5). This resolves nonlinear clustering at critical with no unjustified use of global ℓ^p Green integrability. 

## 7. Joint finite-dimensional law, stable increments and limits

As before use fixed finite list of nonnegative spatial tests and time occupations. Their centered real vector is tight: for each coordinate X, EX=0 and log E exp(−λX) bounded uniformly for λ=1,2 by the proved limits (or positive linear bounds). For h(z)=e^-z−1+z, on |z|≥b≥1, h(z)≥c b (on z≥b because h∼z, on negative side exponential); hence P(|X|≥b)≤C/b uniformly by E h(X)=E e^-X−1. Each weak subsequence has the positive-orthant Laplace transforms from Sections 4 or 6, using UI of e^(-λ·X) from bound at 2λ. Tilt by exp(−Σx_i) to get mgf equality on open neighborhood of zero, hence unique law; untilt. Arbitrary signed tests by joint positive and negative decomposition and linearity. The resulting exponent in summable case is (mB/p)∫Σ(Gψ(u)(x))^p du, exactly stable random measure with time×space counting control; in divergent critical it is (mB/p)∫(Σψ(u))^p du, scalar stable time measure, hence all joint increments over disjoint times independent and stationary (not just one-time equality). This is the full claimed finite-dimensional limit for both fresh/equilibrium. At least one test with nonzero Green kernel gives nondegenerate stable field; in critical, nonzero Σφ gives nondegenerate scalar law. No assertion of path convergence or any specific Skorokhod topology. All preceding statements use exact offspring law and fixed intensity.

Combined with strict intermediate companion, this establishes all βν>1 fixed intensity phase regimes for ratio a∈(0,1], including ν infinite, upper critical summable and divergent, and full strict intermediate source continuous functional limits. The lower persistence boundary βν=1 (possibly summable ratio) not claimed, nor density-varying/offspring-domain extensions. DGW high-dimensional single-time prior and Euclidean BGT/Miłoś multi-time prior explicitly preserved; distinct general ratio and critical Green summation and nonlinear proof are the contribution. No external peer review or historical first claim.
