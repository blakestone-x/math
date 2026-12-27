# A quantitative two-snapshot repair of unknown-initial potential recovery

Same source program as exact14786B Cristofol-Kawano-OneSnapshot-UnknownInitial-Diffusion-Potential-Theorem1-1-Lipschitz-Obstruction-Exact-Dense-Semigroup-Cancellation-Review-20261228.md. Cristofol–Kawano arXiv2609.18814v1 https://arxiv.org/pdf/2609.18814 Theorem1.1 aims one full snapshot H² stability for unknown initial states and known potential on an arbitrary interior region. Literal homogeneous (1.8) impossible; nonhomogeneous proposed positive-boundary repair and natural support-positive homogeneous variant do not admit uniform one-snapshot Lipschitz stability, by parent. Here we give a valid quantitative two-full-snapshot alternative with only L² required on earlier snapshot and H² on final snapshot, explicit constants, a short-time criterion for arbitrary evolving reference, all interval lengths for stationary or separable reference, and sharpness of the final H² regularity. This is not first inverse-source semigroup formula or first known-initial inverse potential stability; classical Choulli–Yamamoto 1997 DOI10.1088/0266-5611/13/1/003 local fixed/known-initial final-data coefficient result is credited, and standard spectral solution of constant source is prior, e.g. Jin–Rundell tutorial DOI10.1088/0266-5611/31/3/035003. Our explicit two-snapshot inequality and repair interpretation are elementary model-specific. No external acceptance or empirical claim.

Important earlier related primary prior: M. Choulli and M. Yamamoto, *Uniqueness and stability in determining the heat radiative coefficient, the initial temperature and a boundary coefficient in a parabolic equation*, UTMS2007-14, direct https://www.ms.u-tokyo.ac.jp/preprint/pdf/2007-14.pdf , Nonlinear Analysis publisher https://www.sciencedirect.com/science/article/abs/pii/S0362546X07007067. Their §2 proves uniqueness using time analyticity and known local potential in a smooth Robin setting, while their Thm3.1, Eq.(3.5) for the potential (Eq.(3.6) instead concerns the Robin coefficient), uses one-snapshot norm H² PLUS local analytic norm N(h|U)+N((Δ+p1)h|U) summing all local differential powers with factorial weights, not ordinary H² alone; §4 addresses estimates of that stronger norm. This is a valid different direction of repair and prior uniqueness mechanism. We do not claim first single-snapshot uniqueness. Current source/prior screening as parent plus exact two-time/small-time inverse searches returned known-initial and additional spacetime-data results, no identical explicit estimates below. Priority provisional, no public edits.

## 1. Statement

Let Ω be a bounded connected C^{1,1} domain, D(x) real symmetric uniformly elliptic Lipschitz matrix sufficiently regular for standard Dirichlet H² graph realization (e.g. smooth D on closure as in source). Let p_i real measurable with ||p_i||∞≤P, P≥0. Heat equations
 y_{i,t}=div(D∇y_i)+p_i y_i
have same prescribed Dirichlet boundary trace (possibly zero or common nonhomogeneous) and arbitrary unrelated initial states; consider weak solutions on [t1,t2], Δ=t2−t1>0, whose difference v=y1−y2 has homogeneous boundary and the usual mild equation for L² forcing and initial v(t1)∈L²; assume final v(t2)∈H²∩H¹_0. These hold in source smooth settings. Set q=p1−p2. Suppose q=0 a.e. outside a fixed measurable S⊂Ω, which may be whole Ω (positive-boundary case) or a compact interior set (known outside S case). Assume reference y2 restricted to S is bounded and temporally Lipschitz into L∞(S) on the observation interval. Let m>0 and L≥0 satisfy
   |y2(x,t2)|≥m a.e. S,
   ||y2(·,t2−s)−y2(·,t2)||_{L∞(S)}≤L s  (0≤s≤Δ).
Then with \(B=m-L\Delta(e^{P\Delta}/2+1/e)\), if B>0,
   B ||p1−p2||₂
       ≤ Δ^-1 ||v(t2)||₂ + ||A_1 v(t2)||₂
         + Δ^-1 (e^{PΔ}+1/e)||v(t1)||₂,               (A)
where A1=div(D∇)+p1 with homogeneous Dirichlet realization. The term ||A1 v(t2)||₂ is bounded by C_D||v(t2)||_{H²}+P||v(t2)||₂, so this is a uniform global Lipschitz estimate in the stated measurements, no operator-norm knowledge of unknown p1 beyond its fixed bound required. “Global” means all p1,p2 in this bounded class whose y2 satisfies these fixed positivity and time variation bounds, not all unrestricted unknown potentials. For fixed m,L,P, Δ sufficiently small fulfils B>0. Earlier state not observed before t1; this first additional snapshot is all that is required, not a full time trace. The initial uncertainty on time interval [0,t1) is irrelevant. 

More generally for ANY interval Δ>0, if reference is separable on S, \(y2(x,t2−s)=b(s)y2(x,t2)\) with measurable scalar b(s) bounded above and below by positive constants, b(s)≥b_*>0 (and |y2(x,t2)|≥m on S), then
   m b_* ||q||₂ ≤ Δ^-1||v(t2)||₂+||A1 v(t2)||₂
                  + Δ^-1(e^{PΔ}+1/e)||v(t1)||₂.       (B)
In particular stationary reference b=1 gives all Δ without time restriction. A positive separated eigenmode (homogeneous heat case with q supported away boundary) also gives (B), choosing b_* as minimum exponential ratio over that interval. We make no existence claim for chosen reference under unknown potentials; these are explicit sufficient conditions on the admissible class.

Final H² is sharp as a Sobolev exponent for uniform Lipschitz from these two snapshots in general. For any 0≤σ<2 and any smooth Ω and interior nonempty open S, there exist smooth positive-boundary stationary reference and smooth bounded perturbations p_i differing only inside S, with exactly equal experimental states at t1, such that ||v(t2)||_{H^σ}/||q||₂→0. Hence replacing final H² by H^σ fails even if initial condition at t1 known exactly and reference stationary. All fixed smoothness upper bounds with slack about reference can be satisfied by shrinking perturbation amplitudes. This is no claim of weaker-modulus failure.

## 2. Exact spectral multiplier inequalities

Let A=A1, selfadjoint bounded above by P via form sign, domain D(A)=H²∩H¹_0 in stated regularity. Spectral calculus for G=G_Δ(A)=∫_0^Δ e^{sA}ds, scalar g_Δ(λ)=(e^{Δλ}−1)/λ (at λ=0 equals Δ), g>0 on real line. For λ≤0 write x=−Δλ≥0. Using e^x≥1+x,
 g_Δ(λ)^-1=Δ^-1 x/(1−e^-x)≤Δ^-1(1+x)=Δ^-1+|λ|.
For 0≤λ≤P, g≥Δ hence inverse≤Δ^-1. Conversely inverse is comparable to 1+|λ| on λ≤P with constants depending on Δ,P: on large negative λ, g≤1/|λ| so inverse≥|λ|; on bounded interval inverse continuous positive. Thus G is bijective L²→D(A) and its inverse is the closed spectral multiplier with domain D(A). In particular
       ||G^-1 u||₂≤Δ^-1||u||₂+||Au||₂.              (1)
This follows by pointwise bound and spectral triangle inequality; no commutation with unknown q required.

For s∈(0,Δ] and λ≤0,
       g^-1 e^{s λ}≤(Δ^-1+|λ|)e^{−s|λ|}
                     ≤Δ^-1+1/(es)
by maximum of t e^{-st}. For 0≤λ≤P it is ≤Δ^-1 e^{PΔ}. Combining and spectral calculus,
       ||G^-1 e^{s A}||_{L²→L²}
                ≤Δ^-1 e^{PΔ}+1/(es).                (2)
This is exactly a bounded operator on all L² for fixed s>0, although G^-1 itself is unbounded on L². We will use its integrable product with a difference vanishing linearly as s↓0. These bounds are independent of spatial dimension, potential derivatives, lower spectral tail and prior known region.

## 3. Duhamel identity, proof of (A)

The difference satisfies v_t=A v+q y2(t), homogeneous boundary. Since q supported S, y2 bounded there, forcing is L²; exact Duhamel identity on [t1,t2]:
 v(t2)=e^{ΔA}v(t1)+∫_0^Δ e^{sA} q y2(t2−s) ds.
Write f=q y2(t2)∈L², B_s=q[y2(t2−s)−y2(t2)], so ||B_s||₂≤L s||q||₂. Then
        v(t2)−e^{ΔA}v(t1)=G f+R,
        R=∫_0^Δ e^{sA} B_s ds.
By (2), integrand after G^-1 has integrable L² norm:
 ∫_0^Δ ||G^-1 e^{sA}B_s||₂ ds
       ≤ L||q||₂ ∫_0^Δ (sΔ^-1 e^{PΔ}+1/e) ds
       = LΔ(e^{PΔ}/2+1/e)||q||₂.
To justify unbounded operator interchange, integrate first over [ε,Δ]: there e^{sA} has range D(A), graph-Banach integrals legitimate by bounded measurable forcing and uniform graph bounds. Then as ε↓0 integrals converge in both L² and graph of G^-1 by displayed estimate and ordinary Bochner bound. Closedness establishes R∈D(G^-1)=D(A) and exact interchange. Thus ||G^-1R|| bounded as above. Also e^{ΔA}v(t1)∈D(A) by spectral calculus, even with earlier snapshot only L². Applying G^-1 to identity,
       m||q||₂ ≤ ||f||₂
               ≤ ||G^-1 v(t2)||₂ + ||G^-1 e^{ΔA} v(t1)||₂ +||G^-1R||₂.
Use (1),(2) at s=Δ and absorb term when B>0. Gives (A) exactly. No independent initial state bound used. Uniform H² estimate for Av follows Lipschitz D and p bounded; if desired formulation in graph norm avoids spatial domain characterization entirely. Boundary compatibility only needs v=0 traces; common nonhomogeneous traces cancel. If S is all Ω and reference strictly positive from common boundary, no region prior is needed beyond that positivity. If homogeneous boundary, choose S compactly inside to avoid impossible all-domain lower bound.

For (B), replace G by \(G_b(A)=∫_0^\Delta b(s)e^{sA}ds\). Scalar multiplier positive and ≥b_* g_Δ(λ) as b positive; upper comparability by b bounded. Thus same domain for inverse, (1),(2) hold with factor b_*^-1. Duhamel then has no remainder R, yields (B) directly. This does not claim the spatial product q y2(t2) commutes with A; scalar b(s) is the separated time factor only. Example stationary y2=w positive nonhomogeneous as constructed in parent, any Δ, and p1 not necessarily close to p0 as long bounded and v terminal measured. If pure homogeneous and stationary reference principal φ_1 by taking p2=λ1, support S compact and w positive there.

## 4. Sharp terminal regularity

Take D=I, reference p2=p0 constant with 0<p0<λ1(−Δ_D), positive constant boundary H, stationary w≥H as in parent. Fix observation times and choose y1(t1)=w=y2(t1) exactly, no initial discrepancy. Let S contain small open ball, choose real nonzero smooth cutoff ψ compactly supported there. For integers n tending∞ set q_n=ψ(x) sin(n x_1), rescale by L² norm to obtain ||q_n||₂=1. Norm denominator tends ||ψ||₂/√2 by Riemann–Lebesgue (or direct oscillatory integral), hence q_n uniformly bounded in L∞ and converge weakly to0 in L² by Riemann–Lebesgue on products with L² test (L¹ due compact). Smooth compact support, all derivatives finite for each n.

Perturb potential p1=p0+ε_n q_n, ε_n>0 tending to0 sufficiently fast. Let A_ε=A0+ε M_{q_n}. With v(t1)=0, exact solution
       v(t2)/ε_n=G_Δ(A_{ε_n})(q_n w).
For each fixed n this tends to G_Δ(A0)(q_n w) in H² as ε→0 by bounded perturbation semigroup graph-norm identity (parent Section2): q_n w∈D(A0), uniform in s for fixed n. Alternatively use A_ε inverse formula if ε small preserving strict negativity. Operator G_Δ(A0):L²→D(A0) bounded by multiplier comparability, and D(A0) continuously embeds H² and compactly into H^σ for σ<2 (Rellich). Multiplication by fixed smooth w bounded on L². Thus G_Δ(A0)(q_n w)→0 in H^σ by compactness and q_n weak→0. Choose ε_n tiny so
       ||v(t2)/ε_n − G_Δ(A0)(q_n w)||_{H²}≤1/n
and p1 remains uniformly bounded, positivity if desired, all fixed smoothness bounds with slack (even p1→p0 in all C^k by choose ε_n||q_n||_{C^k}≤1/n for k≤n). Then
       ||v(t2)||_{H^σ}/||p1−p0||₂ →0,
while v(t1)=0. Reference time-Lipschitz L=0, positivity fixed and boundary common H, so these are exactly within the valid stationary two-snapshot class. If source's original initial time0<t1, one can take first snapshot at t1=0 for this sharpness example; or realize the same reasoning with a small positive t1 by choosing p_i stationary reference from earlier? We do NOT assert realization of equal state w at strictly positive t1 with differing potentials from earlier time, since backward compatibility may fail. Sharpness theorem is for a two-snapshot observation interval regarded as an initial value problem starting at its first time, as formulated. It shows uniform terminal Sobolev exponent cannot be lowered for that class, even with fully known initial state. We need not infer this sharpness on narrower histories reachable from any prescribed earlier t=0. Exact equality at t1 is admissible by setting initial time there.

## 5. Scope

This is a constructive mathematical correction path to the source's intended finite measurement inverse problem. It uses two spatial profiles (earlier L², later H²), explicit positivity and either short separation relative to reference evolution or separated reference, no observed entire time trace. Earlier stronger analytic-norm one-snapshot stability is prior Choulli–Yamamoto, as carefully distinguished. Classical known-initial inverse source/potential theory credited. No first generic two-time identification claim, no uniqueness in arbitrary reference beyond this sufficient criterion, no empirical sensor count or accuracy assertion. The measurement H² norm mathematically means full function with derivatives, not finite raw pixel samples. Independent review needed. AI assisted; no external priority or formal verification.
