# Diffusion can increase the oscillation of a logistic steady state: a smooth connected-domain counterexample in every dimension at least two

Two independent internal mathematical/source audits passed ([A](audit-a.md), [B](audit-b.md)); priority provisional.

## 1. Exact source and scope

King-Yeung Lam, Shuang Liu and Yuan Lou, *Selected Topics on Reaction-Diffusion-Advection Models from Spatial Ecology*, Mathematics in Applied Sciences and Engineering 1(2) (2020), 150–180, arXiv:2004.07978v2, directly accessible https://arxiv.org/pdf/2004.07978 and published https://ojs.lib.uwo.ca/index.php/mase/article/download/10644/8576 . Section 2.1 Eq.(2) (published Eq.(2.2)), arXiv printed p2, assumes bounded smooth domain Ω in R^N and strictly positive C² spatial resource m. The final paragraph before §2.2 (arXiv printed p4, published p153) explicitly conjectures that the maximum-minus-minimum of its unique positive stationary logistic solution decreases monotonically with diffusion d. The source separately notes known nonmonotonic minimum (He–Ni 2016, source ref.[63]) and the unresolved general maximum monotonicity (Li–Lou 2019, ref.[97]). We specifically disprove the oscillation conjecture, not the different maximum-only conjecture.

Current live repo main 6ab47ad792722bdf7264d2f0b159e0be6a744755 exact 2004.07978 query zero; broad logistic oscillation / diffusion monotonicity queries led to unrelated KPP time monotonicity, not this question. Focused current conventional source and author searches and indexed certXiv/WRS/aiXiv/LeftToSolve exact source-ID searches located source and Li–Lou's maximum/minimum literature but no matching oscillation counterexample. Negative searches are not priority guarantees; full direct specialty catalogs not independently verified. Prior minimum nonmonotonicity and classical logistic existence/uniqueness, large-d homogenization, capacity-zero removability are explicitly credited. The source's Eq.(2) exact scalar logistic law, strictly positive smooth resource, and connected smooth domain are retained; no graph/variable-diffusion substitution.

**Theorem.** For every integer N≥2 there exist a bounded connected C∞ domain Ω⊂R^N, a resource m∈C∞(closure Ω) with min m>0, and 0<d_1<d_2 such that, for the unique positive solution θ_d of

 d Δθ_d+θ_d(m−θ_d)=0 in Ω,   ∂νθ_d=0 on ∂Ω,

one has strictly

 max θ_(d_2)−min θ_(d_2) > max θ_(d_1)−min θ_(d_1).

Thus the conjecture as stated is false even with smooth strictly positive resources on a smooth connected ordinary Euclidean domain, in each dimension N≥2. No claim in dimension one, for a convex prescribed domain, or concerning maximum monotonicity alone.

The central idea is to hold the maximum almost fixed using a high constant-resource chamber, while a second chamber has a stationary minimum at one diffusion above its resource average, which becomes its density at large diffusion. A sufficiently thin link preserves both chambers at the latter finite diffusion. To avoid relying on a nonuniform extrema convergence theorem on degenerating domains, we use a global smooth subsolution at d_1 and only chamber averages at d_2.

## 2. A prescribed stationary profile whose minimum exceeds mean resource

We first construct on a fixed smooth chamber U a smooth function v≥0, equal to zero in a collar of one flat end and constant in a collar of the opposite flat end, depending solely on the first coordinate x, with

 ∂νv=0,  Δv≤1,  integral_U v < (3/4) integral_U |∇v|².          (3)

Here is a concrete approximation construction. For small h∈(0,1/4), define the continuous function V_h on the whole real line by

 V_h(x)=(1−h)²/2 if x≤h;
 V_h(x)=(1−x)²/2 if h<x≤1;
 V_h(x)=0 if x≥1.

Its distributional second derivative is 1_{(h,1)}−(1−h)δ_h, hence V_h''≤1 as distributions. Let v_h=V_h*ρ_(h/4) with any nonnegative C∞ even mollifier of support [−h/4,h/4], total integral 1. Then v_h≥0, v_h''≤1, v_h is constant for x≤3h/4, and vanishes for x≥1+h/4. On [0,1+h] its pointwise and derivative bounds are 0≤v_h≤1/2, |v_h'|≤1. As h↓0, for a.e. x∈(0,1), v_h(x)→(1−x)²/2 and v_h'(x)→−(1−x). Bounded convergence (including the extra length h) gives

 int_0^(1+h) v_h→1/6,     int_0^(1+h) (v_h')²→1/3.

Consequently the strict inequality in (3) holds for small h on the cylinder (0,1+h)×B^(N−1)(0,1). Its nonflat edge corners can be rounded inward in arbitrarily small neighborhoods, entirely within the two x-regions where v_h is constant. Keep the flat end disks of radius, say, 1/2, and lateral cylindrical boundary unchanged throughout the x-range where v_h varies. Such C∞ rounding is obtained by smoothing the two right-angle profile corners in the (x,|y|) plane with smooth tangent joins to the flat end and lateral side; rotation around the axis is smooth because smoothing occurs away from that axis and the flat faces are retained. The rounded domains converge in measure to the cylinder, so (3) continues to hold by strictness and bounded integrands. Fix one such smooth connected chamber U. On its vertical cylindrical sides ∂ν v=0 because v depends only on x; on the end and rounded regions v is constant, so the same condition holds. This proves (3) in every N≥2.

Choose a small fixed epsilon>0 and set

 u=1+epsilon v,     d_1=3/(4 epsilon),
 m_U=u−d_1 Δu/u=1+epsilon v−(3/4)Δv/(1+epsilon v).             (4)

Then u≥1, attains 1 on the right flat collar, and m_U≥1−3/4=1/4 by Δv≤1. Both are C∞ on the closure; near this collar m_U=1. Direct substitution verifies d_1 Δu+u(m_U−u)=0 and Neumann condition. By uniqueness u is the actual positive stationary solution at d_1 on U.

Integrate (4), using the boundary condition and integration by parts:

 int_U Δu/u = int_U |∇u|²/u²,

 int_U m_U = |U|+epsilon [int_U v−(3/4)int_U |∇v|²/(1+epsilon v)²].

The bracket is strictly negative for every sufficiently small epsilon, by (3) and dominated convergence. Fix such epsilon. Write a= |U|^{-1}int_U m_U. Then 1/4≤a<1. In particular min u=1 is strictly above the resource average, with all resource values positive. This is a self-contained construction of the already-known possibility behind minimum nonmonotonicity, with the extra constant attachment collar needed below. We do not claim the minimum phenomenon as new.

## 3. A finite larger diffusion makes the first chamber average smaller than one

For completeness, the usual scalar logistic positive solution exists uniquely for every d>0 on a smooth bounded connected domain with positive continuous m. Positive constants min m and max m serve as sub-/supersolutions; monotone parabolic evolution or elliptic monotone iteration gives existence between them. Uniqueness also follows from the equation for a ratio: if u,w positive solutions and R=u/w, then

 d div(w²∇R)=uw(u−w)=R(R−1)w³,  ∂νR=0.

Multiply by (R−1)_+ and integrate. The left side is −d int_{R>1} w²|∇R|²≤0, right side positive unless R≤1, so u≤w; reverse. The same ratio proof compares positive subsolutions to the solution (the sign becomes ≥ on the right). Classical elliptic smoothness gives the stated boundary regularity.

Let θ_d^U denote the positive steady state of m_U on the fixed chamber U. Its uniform bounds are 1/4≤θ_d^U≤M_U:=max m_U. Testing the equation by θ_d^U yields

 d int_U |∇θ_d^U|² = int_U (θ_d^U)²(m_U−θ_d^U) ≤ M_U³ |U|.

By Poincaré on U, along d→∞ every subsequence has a further subsequence converging in L² to a positive constant c. Integrating the stationary equation and passing to the limit gives c int_U(m_U−c)=0, hence c=a. Therefore θ_d^U→a in L² along the entire large-d limit. Choose a fixed finite d_2>d_1 so large that

 |U|^{-1}int_U θ_(d_2)^U < (1+a)/2 = 1−δ,   δ=(1−a)/2>0.      (5)

There will be no interchange of the limits d→∞ and thin-neck width→0: d_1 and this finite d_2 are henceforth fixed.

## 4. Attach a constant high-resource chamber by a thin smooth neck

Choose M>max(1,M_U). Let V be a congruent or separate smooth rounded cylinder with a flat end disk, placed across a fixed positive gap from the right flat end of U so that the flat end disk centers lie on the same axial line, and the bodies are disjoint. Set m=M on V. For each small neck radius s>0, join the two centers by a straight cylindrical channel of cross-section B^(N−1)(0,s), with the two junctions smoothed outward. The resulting Ω_s contains U∪V, is connected, bounded and C∞, and satisfies:

 (i) outside balls of radius Cs about the two attachment points p_U∈∂U,p_V∈∂V the original chamber boundaries are unchanged;
 (ii) added volume tends to zero and all Ω_s lie in one fixed bounded cylinder;
 (iii) every added region adjacent to U lies in the fixed axial collar where v=0.

One standard explicit smoothing description is to retain the channel of radius s outside junction collars of axial length 2s and retain the flat end face outside transverse radius 3s. In the two-dimensional axial/radial section the corner between the face and side of the narrow channel is replaced by an outward rounded arc contained in the square of side 2s about that corner, exactly tangent and flat to all orders at its ends (choose a smooth nondecreasing turning-angle function constant near both endpoints and integrate to a curve). The rounding removes no original chamber interior and keeps its other faces. The axisymmetric rotation is smooth at the rounded joins since radial coordinate is ≥s and smoothness on the axis follows from flat end/cylindrical geometry. Equivalently ordinary outward smoothing of the single right-angle junction localized to these neighborhoods gives (i)–(iii). All added volume is O(s^(N−1)) plus O(s^N) junction volume.

On Ω_s define smooth m_s=m_U in U, m_s=M in V, and in the neck interpolate only along the axial coordinate by any smooth nondecreasing function taking values in [1,M], identically 1 near the first end and identically M near the second. This is smooth across both junctions, because m_U=1 on its attachment collar and the other chamber is constant. Thus 1/4≤m_s≤M throughout.

Let θ_(d,s) be the unique stationary positive solution on Ω_s. At d_1 define w=u in U, and w=1 on the neck and V. It is smooth globally because u=1 in the attachment collar. Its normal derivative on Ω_s vanishes, since the chamber boundary was unchanged where u is nonconstant. It satisfies the stationary subsolution inequality d_1 Δw+w(m_s−w)≥0: equality in U, and m_s≥1 elsewhere. By the positive subsolution comparison already established, and constant upper supersolution M,

 1≤w≤θ_(d_1,s)≤M.

In particular osc θ_(d_1,s)≤M−1, exactly for every sufficiently small s, without any uniform boundary regularity estimate across the sequence.

## 5. At fixed d_2, weakly coupled chambers recover their separate equilibria

Write z_s=θ_(d_2,s). Always 1/4≤z_s≤M. Testing with z_s on Ω_s proves

 d_2 int_(Ω_s) |∇z_s|² ≤ M³ |Ω_s|≤C.

Restriction to fixed U and V is consequently uniformly H¹ bounded, and by Rellich has subsequential weak H¹ and strong L² limits z_U,z_V there. Pointwise bounds pass a.e. to the limits. We show they solve their respective separate Neumann logistic problems, despite the opening.

If ψ is a smooth test on closure U vanishing in a neighborhood of the attachment point p_U, extend ψ by zero outside U to Ω_s for all sufficiently small s. It lies in H¹(Ω_s): the only interior chamber interface is localized near p_U by (i), where ψ is zero. The global weak equation at d_2 now reduces exactly to its integrals over U. Passing to the limit in the gradient term by weak H¹ convergence and in reactions by strong L² plus uniform boundedness gives

 d_2 int_U ∇z_U·∇ψ = int_U z_U(m_U−z_U)ψ.                     (6)

Such smooth tests avoiding p_U are dense in the H¹ test space of U in dimension N≥2. Explicitly for N>2 take a smooth cutoff χ_r equal 0 at distance ≤r from p_U, equal 1 beyond 2r, with int |∇χ_r|²=O(r^(N−2)) and int |1−χ_r|²=O(r^N). For N=2 take a logarithmic radial cutoff increasing from 0 at r² to 1 at r, so gradient squared integral ≤2π/log(1/r) and L² error O(r²); smooth the endpoints or use the Lipschitz cutoff directly by approximation away from p_U. Multiply an arbitrary smooth ψ by χ_r; the H¹ error tends to zero using boundedness of ψ,∇ψ. Smooth tests are dense in H¹ on the fixed chamber. Therefore (6) holds for every H¹ test and is exactly the weak Neumann equation on U. The same argument at p_V gives separate Neumann equation on V with constant m=M.

Both limits are positive (≥1/4 a.e.), and uniqueness gives z_U=θ_(d_2)^U and z_V=M. This holds for any subsequential limits, so in fact

 average_U z_s → average_U θ_(d_2)^U < 1−δ,     average_V z_s → M.

For all sufficiently small s, average_U z_s≤1−3δ/4 (using (5)) and average_V z_s≥M−δ/4. Since global minimum≤a chamber average and global maximum≥a chamber average,

 osc θ_(d_2,s) ≥ average_V z_s−average_U z_s ≥ M−1+δ/2 > M−1 ≥ osc θ_(d_1,s).

Fix one such s>0. The fixed smooth connected domain Ω_s and smooth resource m_s are the actual counterexample, not a disconnected limiting problem or a degenerating-domain interpretation of the conjecture.

## 6. Further interpretation and limitations

The proof is an all-Euclidean-dimensions N≥2 counterexample to a monotonicity assertion in a classical logistic reaction–diffusion model. It converts a local minimum effect into global oscillation reversal using weakly coupled chambers and uses only robust averages at the second diffusion. This is qualitatively distinct from the source's established nonmonotonic biomass, known minimum-only counterexamples, and known decrease of Dirichlet energy. In particular there is no inconsistency with the latter: oscillation and energy measure spatial variation differently. The eventual homogenization of every fixed constructed domain as d→∞ still holds; the oscillation can increase at intermediate diffusion and subsequently tend to zero. No claim of a single universal profile or physical/ecological field validation. No claim that the separate maximum monotonicity question is solved.

Source prior He–Ni, *Global dynamics of the Lotka-Volterra competition-diffusion system with equal amount of total resources II*, Calc. Var. PDE 55 (2016), 25, credited by source as prior minimum counterexample; Li–Lou *Some monotone properties for solutions to a reaction-diffusion model*, DCDS B 24 (2019), 4445–4455, DOI10.3934/dcdsb.2019126, treats restricted maximum monotonicity and notes prior minimum failure. Source arXiv Lemma2.1 already includes steady biomass large-d convergence; our elementary compactness argument is not claimed new. Independent reviews checked smooth geometry localization, subsolution sign, mean-resource identity and capacity-zero test extension. No public edits.