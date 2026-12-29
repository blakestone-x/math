# Exact two-trace magnitude limit of a single corrugated hypersurface at odd critical Hölder regularity

Frozen Dec29 2026. Independent background research suggestion at 19:16 UTC (private note the relevant companion proof identified sphere global ripple and exact collar limsup; reconstructed and strengthened here to all compact smooth closed two-sided Euclidean hypersurfaces, with explicit one universal frequency base, two trace right inverse and thin parallel shell limit. Earlier same-team critical odd endpoint work (positive liminf only) immutable https://github.com/blakestone-x/math/blob/b0a7a1c52aa3802079ad9aa4a41dc02dbe374f5f/Geometry/Meckes-Euclidean-Magnitude-Odd-Critical-Holder-Exact-Lacunary-Discontinuity-20261229/manuscript.pdf ; negative near-isometric sphere/convex flattening and positive regularity threshold preceding papers immutable bb847b097a3b35fcf1b247685116738edb22b7e1 and 82ea93adcc5567fb63a43b88603a2f08f86fa64b. Prior shell collapse discontinuity in Meckes1904.08923 and related Gimperlein–Goffeng/Willerton literature mandatory, not new shell phenomenon or first sphere gap. New scope exact shell-like norm limit realized by ONE normal graph, connected if original connected, at precisely critical odd ordinary Hölder convergence. General hypersurface exact limit may or may not have positive jump; sphere has explicit strictly positive jump. Focused direct prior gate requested, dual HARD required. No public claims before.

## 1. Statement and notation

Let n=2m+1≥3, r=n/2=m+1/2 and s=(n+1)/2=m+1 integer. Let Σ⊂R^n be a nonempty compact smooth embedded closed two-sided hypersurface, with smooth fixed unit normal N and smooth tubular coordinate map Φ(p,y)=p+yN(p) for |y|<y₀. The real Hilbert RKHS H of kernel e^{−|x−z|} has norm proportional to the Bessel Sobolev norm H^s(R^n):
  ||f||_H²=(n!ω_n)^−1∫(1+|ζ|²)^s |fhat(ζ)|² dζ
with unitary Fourier normalization as in earlier papers. Classical magnitude variational principle for any nonempty compact E⊂R^n:
  Mag(E)=min{||f||_H²:f|_E=1}.
Pointwise restriction legitimate since s>n/2 and H continuously embeds into continuous functions. All constraints closed, unique affine minimizer. Normal trace Tr₁f belongs to H^{r−1}(Σ) by trace theorem (reproduced locally below); zeroth trace Tr₀f in H^r(Σ).
Define
  M₂(Σ)=min{||f||_H²:Tr₀f=1, Tr₁f=0}.
The feasible set is nonempty (fixed smooth function equal 1 near Σ), closed affine, so unique minimizer. Tr₀=1 here means pointwise as continuous trace (a.e. equality equivalent). Tr₁=0 is a Sobolev trace, not pointwise derivative evaluation on arbitrary H functions.

THEOREM. Choose any smooth Morse function φ:Σ→R (such functions exist on compact smooth manifolds, and its critical set is finite). Set a_K=K^−1/4, B_K=2^{K²}, λ_i=B_K 2^i, 1≤i≤K, and
  h_K(p)=a_K Σ_{i=1}^K λ_i^−r cos(λ_i φ(p)),
  Σ_K={p+h_K(p)N(p):p∈Σ}.
For large K these are smooth embedded hypersurfaces, single connected graphs if Σ is connected, with h_K→0 in C^{m,1/2}(Σ). Their magnitude converges exactly:
  lim_K Mag(Σ_K)=M₂(Σ).
Moreover the same limit is realized by the union of parallel hypersurfaces Σ_{+ε}∪Σ_{−ε}, Σ_{±ε}={p±εN(p):p∈Σ}, as ε↓0. This latter statement is a comparator, not first shell novelty. If Σ=S^{n−1} and N=p, radial graph bi-Lipschitz distortion tends to1, and for n≥5 each graph bounds a smooth strictly convex body (boundaries are the sets measured). For sphere explicitly
  M₂(S^{n−1})=D/(AD−C²)>Mag(S^{n−1})=1/A,
where for independent uniform θ,η on S^{n−1}, d=|θ−η|,
  A=E e^−d,
  C=−E[(d/2)e^−d],
  D=E[(1/d−d/4+d²/4)e^−d].
For n=3, d has density d/2 on [0,2], so
  A=(1−3e^−2)/2, C=−(1−5e^−2)/2, D=1−4e^−2.
Numerically sphere magnitude ~3.367036526, exact corrugated limit ~4.166376024. These are consequences of formula, not independent numerical evidence proof. No general strict gap asserted for all Σ.

## 2. Trace bounds and exact smooth density

Fixed smooth tubular charts with compact support give bounded H^s localization to flat R^{n−1}×R: for integer s use chain/product rule, bounded chart Jacobians and inverse derivatives on fixed compact supports, then density of C_c∞. For G∈H^s(R^n), flat traces T₀G=G(·,0), T₁G=∂_yG(·,0) act boundedly to H^r and H^{r−1}, respectively. Tangential Fourier variable ξ, A_ξ=(1+|ξ|²)^1/2. Fourier Cauchy–Schwarz in normal frequency η uses
  ∫η^{2j}(A_ξ²+η²)^−s dη = C_j A_ξ^{2j+1−2s}, j=0,1,
with convergence since s≥2>3/2. Combining finite charts and partition of unity gives global trace boundedness. All Σ-dependent constants fixed; no variable graph trace theorem is needed.

Here is a bounded simultaneous right inverse preserving smoothness. Choose smooth compactly supported even real ρ on R, ρ(0)=1, so ρ′(0)=0. On each flat chart and for tangential data (g,v), define by tangential Fourier multipliers
  (E₀g)^hat_x(ξ,y)=ρ(yA_ξ) ghat(ξ),
  (E₁v)^hat_x(ξ,y)=yρ(yA_ξ) vhat(ξ).
Their traces are exactly (g,0) and (0,v). For each tangential multi-index β and integer l, |β|+l≤s, Plancherel and normal variable rescaling show squared L² norms of corresponding derivatives bounded by
  C∫ A_ξ^{2(|β|+l)−1}|ghat|² dξ,
  C∫ A_ξ^{2(|β|+l)−3}|vhat|² dξ,
respectively: second kernel is A_ξ^-1 (yA_ξ)ρ(yA_ξ). Sum over derivatives to obtain H^r→H^s and H^{r−1}→H^s boundedness since 2s−1=2r and 2s−3=2(r−1). For smooth compactly supported data both outputs are smooth, including at y=0, by Schwartz Fourier tails and differentiation under integral. To patch globally, take finite smooth partition of unity subordinate to tangential charts, localize data by partition functions and extend by zero, multiply resulting extensions by fixed tangential cutoffs identically1 near the local data supports and normal cutoff identically1 near y=0, then transfer through tubular charts and sum. These operations are bounded in relevant Sobolev spaces; normal cutoffs leave both traces unchanged, as normal derivative zero at 0. Each smooth output localized to compact collar is smooth on R^n. Thus there is bounded right inverse E:(H^r⊕H^{r−1})(Σ)→H^s(R^n), preserving smoothness.

Let u be minimum of M₂. Approximate u by f_j∈C_c∞(R^n) in H^s. Trace errors (1−Tr₀f_j,−Tr₁f_j) tend to zero in their Sobolev norms, and are smooth on Σ. Correct via w_j=f_j+E(errors), giving smooth compactly supported functions with exact traces (1,0), and ||w_j−u||_H→0. This establishes density of smooth feasible functions for M₂; the limsup below first uses a single fixed such w, then j→∞.

## 3. Uniform Taylor on moving graph and critical Hölder estimate

For localized G∈H^s(R^{n−1}×R), partial Fourier/Fubini gives ∫||G(x,·)||_{H^s(R)}² dx≤||G||_{H^s(R^n)}². Choose 0<γ<min(1,r−1). One-dimensional embedding H^s(R)→C^{1,γ}(R) follows by Fourier Cauchy–Schwarz and integrability of |η|^{2+2γ}(1+η²)^−s. Thus for every bounded measurable h,
 G(x,h(x))=T₀G(x)+h(x)T₁G(x)+R_h(x),
 ||R_h||_{L²_x}≤C||h||∞^{1+γ}||G||_{H^s}.
By density, Fubini identifies the continuous fiber values with ambient continuous values and fiber derivative at zero with the Sobolev trace for a.e. x. More explicitly take smooth approximants H^s-converging, a subsequence converging in fiber H^s a.e.; fiber evaluations converge by embedding, and bounded trace maps give the same a.e. trace limits. This estimate is uniform over H-norm bounded f.

Define one-dimensional oscillatory function H_K(t)=a_K Σ λ_i^-r cos λ_i t. As in previous endpoint proof, for j≤m sup of jth derivative ≤C a_K B_K^{j−r}. The mth derivative 1/2-Hölder seminorm bound follows uniformly in K,B from
  Σ λ_i^-1/2 min(2,λ_i d)≤C d^1/2 (d>0)
by splitting geometric series at λ_i=1/d. Lower derivative seminorms bounded by their sup and Lipschitz bounds. Composition with fixed smooth φ on compact Σ, using the chain/product rule and bounded first derivative of φ, yields ||h_K||_{C^{m,1/2}}≤C a_K→0. Also ||h_K||∞≤C a_K B_K^-r. For every fixed integer ℓ≥0, all tangential derivatives up to ℓ satisfy in fixed smooth charts
  ||∂^β h_K||∞ ≤ C_ℓ exp(C_ℓK) B_K^{|β|−r}, |β|≤ℓ.    (3)
Indeed derivatives of H_K of order j bound by a_KΣ (B_K2^i)^{j−r}, ≤C_ℓexp(C_ℓK) B_K^{j−r}, and chain terms j≤|β|, so B_K≥1 suffices (the exponent never equals zero for integer j and half-integer r). This estimate supports all finite orders needed later. Tubular diffeomorphism gives smooth embedded graph for small height and diffeomorphism to Σ. For sphere C¹ closeness yields near-isometric radial map by |h(p)p−h(q)q|≤(||h||∞+(π/2)||∇h||∞)|p−q|. For n≥5, m≥2, so C² convergence yields positive curvature; as earlier sphere companion one may use smooth defining function |q|²/(1+h(q/|q|))² near sphere, interpolate to |q|² outside fixed annulus, Hessian≥I eventually, unit sublevel strictly convex with stated boundary.

## 4. Every bounded weak limit of graph potentials obeys both traces

Minimum potentials f_K of Σ_K have uniformly bounded H norm by using fixed cutoff 1 on a compact ambient ball containing all graphs. Let f_K ⇀ f along a weak subsequence. Evaluation kernel norm continuity ||K_x−K_y||²=2(1−e^{−|x−y|}) and uniform h_K→0 imply f|Σ=1 pointwise. Need Tr₁f=0 globally.

Away from the finite critical set of Morse φ, use any fixed local coordinate x with φ(p)=x₁ by submersion theorem, tubular y normal, and a fixed smooth localization cutoff equal1 near support of arbitrary ψ∈C_c∞ in this chart and near y=0. Then G=localized pullback of f_K has uniform H^s norm, and g=T₀G,v=T₁G satisfy ||g||_{H^r}+||v||_{H^{r−1}}≤C for this fixed chart. On supp ψ, the graph relation and Taylor give 1=g+h_K v+R, ||R||₂≤C(a_K B_K^-r)^{1+γ}. Define T=ψ Σ λ_i^r cos(λ_i x₁).

Uniform test estimates with the *single explicit* B_K=2^{K²} for every fixed ψ:
(a) ||T||_{H^-r}≤C_ψ√K+o(1). Each shifted Fourier term centered ±λ_i e₁; balls of radius B_K/4 around distinct centers disjoint. Retained weighted squared norms ≤C||ψ||² per term because |ξ|≥λ_i−B_K/4≥(7/8)λ_i. Thus sum inside own balls gives C√K norm. Off-ball norm of each term is bounded by C_{ψ,M}λ_i^r B_K^-M via Schwartz tail (drop weight≤1). Sum over 2K terms is ≤C K 2^{Kr} B_K^{r−M}=o(1) for any fixed M>r. Hence no interchange of fixed-K limit and growing K required.
(b) ∫T=o(1) by rapid Fourier decay, bound of same type C K2^{Kr}B_K^{r−M}, M>r.
(c) R pairing ≤||T||₂||R||₂≤C K2^{Kr} B_K^r (a_K B_K^-r)^{1+γ}=o(1).
(d) ||ψ cos(λ x₁)||_{H^{-t}}≤C_{ψ,t}(1+|λ|)^−t for t≥0 via splitting its shifted Fourier transform at radius |λ|/2 and Schwartz tail. The paired product ∫T h_K v has diagonal constant (a_K K/2)∫ψ v. All other frequencies |λ_i±λ_j| (excluding zero) or 2λ_i are ≥B_K. Coefficients at most 2^{Kr}a_K, count ≤2K². Using (d) with t=r−1>0 and bounded v gives total error O_ψ(a_K K²2^{Kr} B_K^{−(r−1)})=o(1).

Pair the Taylor graph equation with T. Zeroth trace pairing ≤C||T||_{H^-r}=O_ψ(√K); all other errors o(1). Therefore
  |∫ψ v|≤(2/(a_K K))(C_ψ√K+o(1))→0
since a_K K=K^{3/4}. The normal trace tested by ψ here equals the local trace of f_K because cutoff identically1 near y=0 on supp ψ. Weak H convergence and trace boundedness yield Tr₁f=0 distributionally on each submersion chart. This proof holds for every fixed chart/test with same prescribed B_K; constants depend on test but convergence is superexponentially dominated. The critical set is finite, hence measure zero; Tr₁f∈H^{r−1}⊂L²(Σ), so it is zero globally. Thus every weak limit is feasible for M₂. Take subsequence attaining liminf of magnitudes and weak lower semicontinuity:
  liminf Mag(Σ_K)≥M₂(Σ).

## 5. Exact graph limsup by shrinking collar correction

Let w be any fixed smooth compactly supported feasible function for M₂ (density §2). In tubular coordinates, w(p,0)=1 and ∂_y w(p,0)=0, so exact Taylor with integral remainder gives
  e_K(p)=w(p+h_K(p)N(p))−1 = h_K(p)² Q(p,h_K(p)),
  Q(p,y)=∫_0^1(1−t)∂_y²(w∘Φ)(p,ty)dt,
a fixed smooth function on compact collar with all derivatives bounded. By product/chain rule and (3), for every fixed ℓ and multi-index |β|≤ℓ,
  ||∂^β e_K||∞≤C_{w,ℓ} exp(C_{w,ℓ}K) B_K^{|β|−2r}.    (4)
Indeed the two explicit h factors contribute B_K^{j1+j2−2r}; derivatives falling on Q(p,h_K) produce smooth bounded coefficient times any number of factors ∂^{j}h_K, each with B_K^{j−r}≤B_K^j, with total derivative count bounded |β|. Thus exponent ≤|β|−2r, and finite combinatorial factors/exponentials absorbed.

Choose smooth compactly supported χ:R→[0,1], equal one on a neighborhood of 0. Define correction W_K in collar by W_K(Φ(p,y))=e_K(p)χ(B_K y), extend zero outside collar. For large K the support |y|≤C/B_K is strictly within tubular radius, so extension is smooth; B_K||h_K||∞≤C a_K B_K^{1−r}→0 since r≥1.5. Hence χ(B_K h_K)=1 exactly for large K, and w−W_K restricts to 1 on Σ_K. On compact smooth charts, any derivative of W_K of total order j≤s is bounded by Cexp(CK) B_K^{j−2r} by (4), normal derivative scaling, product rule and fixed chart derivatives. Support volume O(1/B_K) via smooth tubular Jacobian and compact Σ. Integer s implies H^s norm bounded by corresponding finite Euclidean derivative L² sum, giving
  ||W_K||_H≤C_w exp(C_wK) B_K^{s−2r−1/2}
           =C_w exp(C_wK) B_K^{−r}→0.
Thus limsup Mag(Σ_K)≤||w||_H². Now choose the smooth w_j from §2 approaching M₂ minimum; for each fixed j first take K→∞, then j→∞. This proves matching limsup, with exact rather than approximate graph feasibility. No pullback of entire unknown potential and no critical Hölder composition continuity are assumed.

## 6. Parallel-shell comparator

Let E_ε=Σ_{+ε}∪Σ_{−ε}. Minimum potentials uniformly H bounded by fixed cutoff. A weak subsequential limit has value 1 on Σ as above. On localized charts use Taylor for h=±ε
  1=g±ε v+R_±, ||R_±||₂≤C ε^{1+γ};
subtract to get ||v||₂≤C ε^γ locally, so weak limit normal trace zero. Thus liminf Mag(E_ε)≥M₂.

For fixed smooth feasible w of M₂, define e_±(p)=w(Φ(p,±ε))−1=ε² Q(p,±ε) via same Taylor. Set c₀=(e_++e_-)/2 and c₁=(e_+−e_-)/(2ε). Both are O(ε²) in every fixed tangential C^j norm, since Q is smooth and Q(p,ε)−Q(p,−ε)=O(ε) with derivatives. Fix a smooth normal cutoff χ₀ identically1 near 0 supported in collar. The correction W(Φ(p,y))=χ₀(y)(c₀(p)+yc₁(p)) exactly matches e_± at y=±ε for small ε and tends to zero in H^s by ordinary fixed-chart derivatives. Thus w−W feasible for E_ε and limsup≤||w||². Density concludes lim Mag(E_ε)=M₂(Σ). This provides comparator without relying on unknown general shell asymptotics; classical shell cases are prior.

## 7. Sphere exact Gram formula

Let Σ unit sphere S^{n−1}, σ uniform probability. For radius a>0 define k_a=∫ K_{aθ} dσ(θ)∈H, well-defined Bochner integral by continuous kernel vector. It represents averaged evaluation L_a(f)=∫ f(aθ)dσ(θ), and is rotation invariant. Define κ(a,b)=〈k_a,k_b〉=∬e^{−|aθ−bη|}dσθ dση. Let d=|θ−η|; squared distance D_ab²=(a−b)²+ab d². For a,b near1, D_ab≥c d, |∂_a D_ab|,|∂_b D_ab|≤1, and |∂_a∂_b D_ab|≤2/D_ab for d>0: derivative quotient −〈θ,η〉/D_ab minus product of projections (each ≤D_ab) divided by D_ab³. Hence |∂a∂b e^−D_ab|≤1+2/(c d) integrable on pair sphere for n≥3 (near a point chord density comparable to d^{n−2}). The diagonal θ=η has measure zero. Dominated differentiation for first derivatives and for mixed derivative, using mean value bound along a,b in fixed positive compact neighborhood, gives continuous ∂a∂b κ there.

The difference quotients (k_{1+h}−k_1)/h are Cauchy in H as h→0: their mutual inner products are rectangle averages of ∂a∂bκ tending to D=∂a∂bκ(1,1), including same h norms and both signs. Thus derivative vector k′_1∈H exists and represents averaged radial derivative L′_1(f). For smooth f this equals ∫Tr₁f dσ; both sides bounded linear on H (trace bound and representer), so equality extends by density. No pointwise derivative continuity on H is needed. Meanwhile L_1(f) is averaged zeroth trace. On the radial subspace these averaged constraints are equivalent to full constraints: radial H functions have rotation invariant zeroth trace and first normal Sobolev trace, hence constant traces a.e. (averaging either or Haar invariance), with zeroth trace continuous. The unique minimizer for full traces is radial by rotation invariance/averaging (H is rotation-invariant), and the representers k₁,k′₁ are radial, so minimum norm under the two averaged constraints equals M₂. Gram matrix G=[[A,C],[C,D]] with A=κ(1,1), C=∂_bκ(1,1), D=∂a∂bκ(1,1). It is positive definite since smooth radial compactly supported f can independently prescribe value and derivative at radius1, implying linear independence of the functionals. Standard Hilbert affine projection yields squared minimum norm (1,0)G^-1(1,0)^T=D/(AD−C²). Sphere magnitude itself is 1/A by single averaged constraint with radial representer.

For d>0, at a=b=1 one has D_ab=d, ∂a D_ab=∂b D_ab=d/2 and ∂a∂b D_ab=−1/d+d/4 (direct differentiation of a²+b²−2ab〈θ,η〉). Thus C=E[−d e^−d/2]<0 and D=E[e^−d(1/d−d/4+d²/4)], A=E e^−d. Since AD−C²>0 and C≠0, D/(AD−C²)>1/A. In n=3, fixing θ, dot product 〈θ,η〉 uniform on [−1,1], hence chord d density d/2 on [0,2]. Integration gives:
 A=1/2∫_0² d e^−d dd=(1−3e^−2)/2,
 C=−1/4∫_0² d² e^−d dd=−(1−5e^−2)/2,
 D=1/2∫_0²(1−d²/4+d³/4)e^−d dd=1−4e^−2.
These exact formulas yield the stated magnitudes. No external force, recording, or hardware claim. The shell comparator also follows in sphere case by averaged kernels at 1±ε, replacing the second by centered difference quotient with RHS zero and passing positive definite Gram limit; the general proof in §6 handles all Σ.

## 8. Scope

This is exact magnitude homogenization to a two-trace affine constraint on arbitrary compact smooth closed two-sided hypersurfaces in odd ambient dimension, with explicit critical Hölder-small normal graphs. It strengthens previous positive liminf gap and known shell collapse by realizing that exact competing limit on one graph (connected when original connected). Sphere computes exact jump, strictly convex *boundaries* for n≥5; no claim about bodies. No assertion that every Σ has strict gap, no even critical endpoint claim (previous positive continuity there), no first general magnitude discontinuity, no quantitative rate of magnitude convergence. Classical RKHS magnitude, Sobolev trace/lifting and shell prior mandatory; earlier immutable endpoint lacunary proof cited and independent background contribution credited. Two independent cold mathematical audits have passed (including the full arbitrary-hypersurface extension); direct exact focused priority screen completed, provisional. No external review.
