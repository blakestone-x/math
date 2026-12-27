# Fast diffusion on a road: an omitted surface mode in the large-diffusivity limit

Independent candidate for mathematical/source review, 2026-12-27. No ecological measurements or external acceptance claims.

## 1. Exact source and prior

H. Berestycki, R. Ducasse, L. Rossi, *Influence of a road on a population in an ecological niche facing climate change*, Journal of Mathematical Biology 81 (2020), 1059–1097, DOI https://doi.org/10.1007/s00285-020-01537-3, arXiv:1903.02221v2 https://arxiv.org/pdf/1903.02221. Section 3.2.2, after Proposition 3.4, physical p.28 of the arXiv PDF, explicitly conjectures the stationary-climate large-road-diffusion limit
    λ_1(D) → min{λ_Robin, μ}  as D→∞.                                 (C)
The author-hosted later manuscript https://www.math.unipd.it/~lucar/docs/papers/BDR2.pdf physical p.27 also has exactly (C), lines 1572–1579 in the accessible text. The final publisher page confirms the bibliographic record; its full text was not exposed by the web tool. No claim of an accepted erratum. The source defines the generalized principal eigenvalue via positive supersolutions and proves its decreasing convergence from bounded domains (Prop.2.1); source Prop.2.2, Eq.(2.17) is the crucial weighted Rayleigh form at climate speed c=0. We use those exact results, crediting the authors' earlier *Generalized principal eigenvalues for heterogeneous road-field systems*, arXiv:1810.13180 (cited as [5], Theorem 2.2 and Proposition 4.5), not claiming a new general eigenvalue principle. The conjecture concerns arbitrary fixed d,μ,ν>0, stationary niche, and source hypothesis limsup at infinity of the linearized growth rate m=f_v(·,0)<0. For literal globally Lipschitz KPP data take f=m v−K v²/(1+v) for v≥0, with K>max(0,sup m) and a linear extension f=m v for v<0 if needed. It has the same linearization; uniform saturation and strict per-capita monotonicity hold. Source §1.4 explicitly allows empty favorable zones in its f^L example; our counterexamples also include a nonempty favorable zone.

Before investment, live default-branch searches on blakestone-x/math gave zero matches for 1903.02221; broad road population climate change returned only question indices, broad Berestycki road diffusion Robin returned only general root indices. Current conventional indexed exact source/title, same-author follow-up, generalized road-field spectra, and specialist-domain searches located the original and adjacent prior articles, including arXiv:1810.13180, not the asserted corrected large-road-diffusion limit. The accessible author publication list was checked. Direct aiXiv and WRS root/search were unavailable through web tool; LeftToSolve homepage and search form available but exact query endpoint was not accessible through tool. No bypass or completeness claim. Priority remains provisional; homogeneous exponential trial and weighted form are elementary, no first-priority promise.

## 2. Main theorem

Put H=R×(0,∞), with road R×{0}. In the stationary climate (c=0) the exact source linearization and boundary condition are
    -D φ'' + μφ − νψ_0 = λφ ,
    -d Δψ − m(x,y)ψ = λψ ,
    -d ψ_y(x,0) = μφ(x) − νψ_0(x),                                (1)
where ψ_0 is the trace. Assume d,μ,ν>0, D>0, and m bounded real (with source regularity when using its generalized eigenvalue). Suppose
    m(x,y) → −a uniformly as |(x,y)|→∞ in H, a>0.                 (2)
Let λ_R denote the bottom of the Robin field operator -dΔ−m with boundary -dψ_y+νψ=0, equivalently d∂_nψ+νψ=0. Define k>0 uniquely by
    a−d k² = μ d k/(ν+d k) =: λ_∞.                                  (3)
Then k∈(0,√(a/d)), and 0<λ_∞<min{a,μ}. The exact limit is
    lim_{D→∞} λ_1(D) = min{λ_R, λ_∞}.                               (4)
For m≡−a one has the stronger identity λ_1(D)=λ_∞ for every D>0, whereas λ_R=a; this disproves (C) for every positive d,μ,ν,a. More generally the same (4) holds for a road R^j and field R^j×(0,∞), j≥1, interpreted as the bottom weighted selfadjoint operator; the proof is dimension independent and source equivalence is invoked only for its stated j=1 model.

The general large-D limit under (2) is a two-branch principle: the ordinary localized Robin eigenfunction, or an escaping road–field surface mode. The missing branch is strictly below μ because even in the hostile region the road is still exchanging population with the field, not irreversibly losing it.

## 3. Exact variational expression, boundary signs and homogeneous mode

Let the Hilbert norm N(φ,ψ)= μ||φ||²_{L²(R)}+ν||ψ||²_{L²(H)}. For real H¹ pairs, let
    Q_D^m(φ,ψ)= μD||φ'||² + νd||∇ψ||² −ν∫_H mψ²
                         + ||μφ−νψ_0||²_{L²(R)}.                    (5)
This is the source Eq.(2.17), with the correct road and field weights. Variation in ψ gives the boundary exchange (1), since d∂_nψ=d(-ψ_y). The full-space infimum of Q/N is λ_1(D) for the source c=0 by Props.2.1–2.2: bounded half-ball/interval form domains embed by zero extension (except trace on the road, where no zero condition is imposed), and compactly supported smooth-in-closure pairs are dense in H¹ with continuous traces, by cutoff and standard approximation. Their supports fit some exhaustion radius. Thus the limiting infimum equals the full-space form infimum. Robin λ_R similarly has the usual form
    q_R^m(ψ)=ν[d||∇ψ||²−∫_H mψ²+ν||ψ_0||²],
    λ_R=inf q_R^m(ψ)/(ν||ψ||²).
This Robin identification also follows from scalar Dirichlet-exhaustion/minmax theory. In particular φ=0 is an admissible form trial, regardless of the derivative exchange boundary at the operator level. It gives λ_1(D)≤λ_R for every D.

For m≡−a, let k,λ_∞ satisfy (3). Existence/uniqueness follows by comparing the strictly decreasing left side a−d k², from a to zero, with strictly increasing right side μ d k/(ν+d k), from zero to a positive value. For H¹ ψ, the half-line integration identity
    ||ψ_y+kψ||²_H = ||ψ_y||²_H + k²||ψ||²_H −k||ψ_0||²_R
follows first from compactly supported smooth-in-closure functions, then density and continuous trace. Thus exact completion of squares gives
    Q_D^{-a}(φ,ψ)−λ_∞ N(φ,ψ)
      = μD||φ'||² +νd||ψ_x||²+νd||ψ_y+kψ||²
          +ν(ν+d k)||ψ_0−[μ/(ν+d k)]φ||².                         (6)
Indeed the φ² coefficient on the last term is μ²ν/(ν+d k)=μ(μ−λ_∞) by (3), the cross term −2μνφψ_0 is exact, and the trace square coefficient combines ν² from exchange and νd k from integration by parts. This identity proves the homogeneous lower bound λ_1≥λ_∞ for any D, and extends in j dimensions by replacing road and horizontal derivatives with gradients.

Let h be a nonzero smooth compactly supported function on R normalized in L², and h_L(x)=L^{-1/2} h((x−X_L)/L). Set
    φ=h_L,  ψ(x,y)=[μ/(ν+d k)]h_L(x)e^{-k y}.                      (7)
The last two squares in (6) vanish; the first two are O((D+1)L^-2). The norm N is fixed and positive. Thus taking L→∞ for each fixed D proves equality in the homogeneous Rayleigh bottom, not an actual L² eigenfunction constant along the road. In particular the unweighted positive mode constant in x and exponential in y solves (1) with λ_∞, but the Rayleigh proof avoids any unproved equality between different unbounded generalized eigenvalue notions. For the Robin homogeneous problem the form shows λ_R≥a; smooth wide bumps far above boundary with negligible gradient cost show ≤a, hence equals a.

For general (2), use (7) with X_L so large that the horizontal support escapes every fixed compact uniformly, e.g. X_L=L²+L for h supported in [-1,1]. The change in Q from m≡−a is bounded by νsup_support|m+a| ||ψ||²=o(1). For each D, taking L→∞ again proves λ_1(D)≤λ_∞. Together with φ=0:
    λ_1(D)≤min{λ_R,λ_∞} for every D>0.                              (8)
No positivity condition on m+a is needed.

## 4. Sharp lower bound for all localized heterogeneous niches

Take any sequence D_n→∞ and real approximate minimizers (φ_n,ψ_n) with N=1 and Q_{D_n}^m≤λ_1(D_n)+o(1). Uniform boundedness m and (8), using (5) and its nonnegative terms, show
    D_n||φ_n'||² + ||∇ψ_n||² + ||μφ_n−νψ_{n,0}||² ≤ C.            (9)
Thus φ_n bounded in H¹(R), ||φ_n'||→0, ψ_n bounded in H¹(H). Along a subsequence φ_n⇀φ in L² and ψ_n⇀ψ in H¹. Since ∂φ_n tends to zero in L², φ has zero distributional derivative and hence is an L² constant on R, necessarily zero. Trace convergence of ψ_n is weak in L²(R) by the bounded trace operator. On compact subsets of the half-plane closure, ψ_n→ψ strongly in L² by Rellich on bounded Lipschitz half-balls and a diagonal subsequence. Let w_n=ψ_n−ψ. Since m+a bounded and tending uniformly to zero, we have
    ∫_H (m+a)|w_n|² →0                                             (10)
by splitting large half-ball and its complement, regardless of sign. This is the only compactness needed for the variable coefficient.

Expand Q_D^m(φ_n,ψ_n) after inserting ψ_n=ψ+w_n. The road energy remains entirely in the (φ_n,w_n) group. All field cross terms with fixed ψ vanish by weak H¹ convergence; the exchange cross terms vanish since w_{n,0}⇀0 and φ_n⇀0 in L² against fixed ψ_0. Therefore
    Q_{D_n}^m(φ_n,ψ_n)
      = q_R^m(ψ)+ Q_{D_n}^{-a}(φ_n,w_n)+o(1).
Here (10) justified replacing m by −a only in residual. Similarly
    N(φ_n,w_n)=1−ν||ψ||²+o(1), 0≤ν||ψ||²≤1.
Apply the Robin Rayleigh lower to ψ and (6) to residual:
    liminf Q_{D_n}^m ≥ λ_R ν||ψ||²+λ_∞(1−ν||ψ||²)
                         ≥min{λ_R,λ_∞}.                            (11)
This proves (4) by arbitrary subsequences and (8). Monotonicity in D, already a source result, is also evident from form (5); convergence is from below. The argument includes λ_R negative, zero, or positive, does not require an attained Robin ground state, and handles escaping mass. It also works for j≥1 by local Rellich and trace and the distributional fact that an L² function with zero gradient on R^j is zero.

A further rigorous interpretation: if λ_R<λ_∞, (11) forces every subsequential weak field limit of normalized approximate minimizers to have ν||ψ||²=1, hence φ_n→0 in L² and ψ_n→ψ strongly in L², with ψ attaining Robin bottom. If λ_R>λ_∞, (11) forces ψ=0; field mass escapes every compact, and φ weak tends zero as above. Equality allows mixtures. These assertions concern sequences with asymptotically minimizing energies, not pointwise or uniqueness of eigenstates. They articulate the distinct localized and escaping branches.

## 5. Exact rational counterexample and strictly positive niche counterexamples

Take d=μ=ν=1, a=3/2, m≡−3/2 and f(x,y,v)=−(3/2)v−v²/(1+v) for v≥0. All source growth/regularity/bounded unfavorable conditions hold, and the source allows an empty favorable set. Equation (3) has k=1, λ_∞=1/2 exactly. For every D>0:
    λ_1(D)=1/2, λ_R=3/2, min{λ_R,μ}=1.
This is an exact factor-two discrepancy, not numerical. The homogeneous mode obeys -ψ_y=φ−ψ_0 because ψ=(1/2)φ e^{-y}, and the first two equations give λ=1/2; (6) certifies it is the generalized principal bottom rather than just an arbitrary positive solution.

To ensure a genuinely nonempty favorable region, keep d=μ=ν=1 and a=3/2. Let
    m_δ(x,y)=−3/2+3 exp(−(x²+y²)/δ²), δ>0.
This is smooth, even across the road, tends uniformly to −3/2, has a nonempty bounded positive half-disk, and f_δ=m_δ v−K v²/(1+v) for K>max(0,sup m_δ) and v≥0 satisfies uniform saturation and KPP strict per-capita monotonicity. The branch λ_∞ remains 1/2. On the half-plane the standard H¹→L⁴ embedding (extend evenly across boundary and use the two-dimensional Sobolev/Gagliardo–Nirenberg inequality) gives
    ∫_H 3 exp(−r²/δ²)|ψ|² ≤ C δ (||∇ψ||²+||ψ||²),
because the coefficient has L² norm O(δ). Consequently
    q_R^{m_δ}/ν ≥ (1−Cδ)||∇ψ||² +(3/2−Cδ)||ψ||²+||ψ_0||².
For δ small enough, λ_R≥3/2−Cδ>1, so (C) would predict 1 but (4) gives 1/2. Thus the conjecture fails for legitimate positive smooth niches, not merely a no-birth everywhere edge case. More broadly (C) in class (2) holds exactly when λ_R≤λ_∞: because λ_∞<μ, if λ_R>λ_∞ the claimed min is strictly too large. This is a necessary and sufficient corrected criterion under the constant-hostile-far-field assumption.

## 6. Scope and next steps

The negative conclusion concerns the literal stationary-climate source conjecture for general favorable zones, and gives an exact corrected limit for every uniformly asymptotically constant hostile environment, including arbitrary localized heterogeneous niches. We do not claim an explicit corrected D→∞ value for all nonconvergent far-field profiles merely satisfying source limsup m<0, nor any moving-climate monotonicity claim. The positive niche example has positive principal value and is therefore in extinction regime under the source's persistence theorem, but the distinction here is rate/eigenvalue, not a proven new positive/negative biological transition. No real-world ecology, transport design, or measured extinction rate assertion. Prior source generalized variational framework fully credited; all novelty conditional on independent primary/specialist audit. No external publication.
