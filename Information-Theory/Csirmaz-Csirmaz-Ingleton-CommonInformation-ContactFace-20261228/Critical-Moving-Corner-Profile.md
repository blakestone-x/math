# Critical moving-corner profile of the Ingleton lower envelope: all finite common-information sources; fair-bit closed form

Internally audited companion; independent cold mathematical review and director reconstruction passed, external priority provisional. This is the full critical scaling between previously frozen fixed-side strip and zero-height corner, not a full finite-x solution of source Conjecture2. After this packet the local-regime program stops absent a genuinely global theorem.

Primary source L. and E. P. Csirmaz, arXiv:2612.04559v3 (22 Dec2026), https://arxiv.org/pdf/2612.04559v3 , Def1 Eq(5), Def2 Eq(8), §7 Conjecture2 conjectures entire ordinary fair-bit envelope. Source already gives a four-atom extremal candidate. Fair-bit strict enlargement Conj3 is explicitly prior Correia and Riis (v3 p27 footnote1; Correia DOI10.5281/zenodo.25021542, v2.1 cited; full note inaccessible, exact priority caution). No first fair-bit strict result and no full Conj2 claim. Program earlier direct source-ID live repo search no matching code, specialist current title queries no confirmed overlap on these all-finite local regimes. New contribution candidate is exact crossover upper and lower asymptotics unrestricted aux alphabets, not source's lower construction.

## 1. Statement and profile

Let Z have positive finite law p on [m], m≥2, H=H(p). Define F(q)=KL(q||p) on probability simplex Δ_m with natural logs and TV distance d(q,v)=(1/2)||q−v||_1. For a≥0 let
`Φ_p(a)= inf Σ_j w_j F(v_j)/F(q_j)`
over all finite probability mixtures (w_j≥0, Σw_j=1) with q_j,v_j∈Δ_m, q_j≠p, subject to
`Σ_j w_j d(q_j,v_j)/F(q_j) ≤ a.` (1)
This is an explicit finite-dimensional convexification: nonnegative, at most1 (choose v=q), convex and nonincreasing by concatenating mixtures; hence continuous on (0,∞). It is a deterministic optimization involving only posterior pairs of dimension m, not a supremum over unrestricted auxiliary alphabets or source tensorizations.

Let x↓0, ε_x=x/log(1/x), and take u=u(x)>0 with u/ε_x→b∈(0,∞). Put y=H−u. For the ordinary lower Ingleton envelope z_p(x,y) of the pair (Z,Z),
`z_p(x,H−u)/u → Φ_p(1/b).` (2)
The same holds for every finite pair A,B with deterministic common Z and A⊥B|Z, by the parent lower-envelope equivalence. This covers the complete critical moving-corner window including the zero-height transition.

In addition let `C_p=max_i log(1/p_i)/(1−p_i)`, the exact zero-height rarest-atom constant in preceding exact5894B theorem. Then
`Φ_p(a)=0` iff a≥1/C_p. (3)
Thus positive critical profile occurs exactly for b>C_p.

For a Bernoulli law p=(1−θ,θ), put T_+=1−θ,T_−=θ and F_+(t)=KL(Bern(θ+t)||Bern θ), F_−(t)=KL(Bern(θ−t)||Bern θ). Define endpoint functions for t∈{+,−}:
`φ_t(a)=F_t((T_t−a F_t(T_t))_+)/F_t(T_t).`
Then Φ_p is exactly the lower convex envelope of the two functions (equivalently the infimum of their convex mixtures with weighted a-cost at most a). In particular for a fair bit both curves coincide, so
`Φ_{1/2}(a)= [log2−h(min(a log2,1/2))]/log2.` (4)
Consequently in the fair case
`z_{1/2}(x,log2−u)/ε_x → 0` for b≤2log2,
and for b>2log2 it tends to
`(b/log2)[log2−h(log2/b)].` (5)
This is exactly the critical moving-corner asymptotic of source Conjecture2's proposed surface. It does not establish that surface outside the scaling regime.

## 2. Uniform small-error decomposition with dependent auxiliaries

Consider any finite witnesses with H(Z|C)=x, I(Z;D)=u, z=I(C;D). It suffices for the lower bound to consider arbitrary subsequences with z=O(u)=O(ε_x), since otherwise their normalized z diverges. This restriction will not be used to assume independence of C,D.

Take MAP predictor G(C)∈[m], with row error r(C)=P(Z≠G(C)|C), mean e≤x because posterior entropy ≥−log max posterior≥r. Set L=log(1/x), η=xL². Split into good rows r≤η, bad r>η. The good error e_g≤x/log(1/η)=(1+o(1))ε_x since row entropy ≥h(r). The bad mass B=P(bad)=O(L^-3), since r≤1−1/m and for sufficiently small η the minimum of h(r) on [η,1−1/m] equals h(η)≥η log(1/η). These estimates are uniform over all alphabets.

For each D outcome let β(D)=P(bad|D). Data processing yields
`E KL(Bern β(D)||Bern B)=I(1_bad;D)≤I(C;D)=z=O(ε_x).`
Let τ=L^-11/4. If B=0 all bad corrections vanish. Otherwise on β>τ,
`KL(Bern β||Bern B)≥β log(β/B)−β≥β[log(τ/B)−1],`
because (1−β)log(1−β)≥−β and −(1−β)log(1−B)≥0. Since τ/B→∞ (at least order L^{1/4}), this proves
`E[β 1_{β>τ}]=o(ε_x).` (6)

Write posterior vectors q(D)=P(Z=·|D), v(D)=P(G=·|D), and decompose
`q−v=g(D)+b_{m err}(D),`
where g=E[(E_Z−E_G)1_good|D], b_err the analogous bad component. They sum to zero coordinatewise in total, and
`E |g|_TV≤e_g,quad |b_err(D)|_TV≤β(D),quad E |b_err|_TV≤e≤x.`
The notation | · |_TV denotes half the L¹ norm for signed zero-sum vectors. Define b_low=b_err 1_{β≤τ}. Let w=q−b_low (sum one, possibly with negative coordinates), let n=Σ_{w_i<0}(−w_i), and set
`q'=w_+/(1+n).`
This is a probability vector. We have n≤|b_low|_TV, because q is nonnegative. For any probability vector v, replacing negative coordinates of w by zero reduces its L¹ distance to v by exactly n; shrinking the positive part by total mass n increases that distance by at most n. Thus
`d(q',v)≤(1/2)||w−v||_1,quad d(q',q)≤2|b_low|_TV.`
Combined with (6), these give
`E d(q',v)≤e_g+E[β1_{β>τ}]≤(1+o(1)) ε_x,`
`d(q',q)≤2τ,quad E d(q',q)≤2x.` (7)

## 3. The modified posterior energy differs only by o(ε_x)

Let α=L^-9/8. On outcomes where d(q,p)≤α, both q and q' are within α+2τ of p. For p fixed positive finite, all their coordinates are then bounded away from zero. The gradient of F(q)=Σq_i log(q_i/p_i) equals entries 1+log(q_i/p_i); when integrated along the chord from q to q', the constant1 part vanishes because the displacement sums to zero. The remaining gradient entries are O_p(α+τ)=O_p(α). Thus
`E[|F(q')−F(q)|1_{d(q,p)≤α}]≤O_p(α) E d(q',q)=O_p(x L^-9/8)=o(ε_x).`

On the complementary outcomes Markov and Pinsker give probability ≤u/(2α²)=O(ε_x L^{9/4}), because F(q)≥2d(q,p)^2 and E F(q)=u. The ordinary finite-alphabet entropy continuity bound gives uniformly |F(q')−F(q)|≤O_p(h(2τ)+τ)=O_p(τ log L), by coupling and the bounded linear cross-entropy term. Their expected contribution is O(ε_x L^{9/4} L^-11/4 log L)=o(ε_x). Therefore
`u':=E F(q')=u+o(ε_x).` (8)

Furthermore the marginal law p_G of G differs in TV from p by at most e≤x. Hence F(p_G)=O_p(x²)=o(ε_x) by Taylor near p. The relative entropy chain identity yields
`E F(v)=I(G;D)+F(p_G)≤z+o(ε_x).` (9)
These estimates properly account for the nonuniform MAP-predictor marginal and do not incorrectly subtract a constant of order x.

## 4. Lower bound via the convexified transport profile

Restrict to D outcomes where F(q')>0, and give each weight P(D=d)F(q'(d))/u'. These form a finite probability mixture over pairs (q',v) as in (1). Its mean cost is
`Σ w_d d(q',v)/F(q') ≤ E d(q',v)/u' ≤ (1+o(1)) ε_x/u' →1/b`
as an upper limit (it need not approach the upper bound from below). Its objective is at most E F(v)/u' (discarded F(q')=0 outcomes have nonnegative energy). From the definition, monotonicity and continuity of Φ_p at positive 1/b, (7)–(9) give
`liminf z/u ≥ Φ_p(1/b).`
If ratio z/u unbounded along a subsequence the same conclusion trivial; taking a subsequence attaining the liminf handles arbitrary witnesses.

The source W is a closure. For any sequence of target points x_j↓0, u_j/ε_{x_j}→b and finite lower-envelope heights, choose a finite approximant per point with all three coordinate discrepancies o(ε_{x_j}), also o(x_j), possible by definition. Then the same proof applies to their x'_j∼x_j, u'_j/ε_{x'_j}→b, and normalized z discrepancy vanishes. Upper-bound instead of equality constraints follow by independent erasure of C or D to raise the first two conditional entropies when needed, which cannot increase z. Thus lower bound applies to full closed envelope, not just realized points.

## 5. Constructive upper bound, arbitrary finite mixture

Fix any finite mixture in (1) with mean cost at most 1/b; its q_j≠p are fixed, zero weight terms omitted. To ensure an eventual strict entropy budget, replace each v_j by v'_j=(1−δ)v_j+δ q_j with fixed δ>0, so its TV displacement shrinks by factor 1−δ and its energy ratio tends to original continuously as δ↓0.

For a small scalar λ>0 draw D with rare outcomes j of probability t_j=λ w_j/F(q_j), and a common outcome * with remaining mass 1−Σt_j. Conditional on rare outcome j give Z posterior q_j and define C to be a random variable on [m] with posterior v'_j, jointly coupled to Z by an optimal total variation coupling, so conditional mismatch equals d(q_j,v'_j). On common outcome choose Z posterior
`q_*=(p−Σ_j t_j q_j)/(1−Σ_j t_j),`
which is a probability distribution with all entries positive for sufficiently small λ since p fixed positive. Set C=Z on this common outcome. This constructs the exact prescribed marginal p of Z.

Directly
`I(Z;D)=Σ_j t_j F(q_j)+(1−Σt_j)F(q_*)=λ+O(λ²).`
Since q_* depends smoothly on λ near 0 and is near interior p, derivative of this expression at zero is1 and it is locally strictly increasing. Tune λ so this mutual information equals the target u exactly; λ=u+O(u²). The total mismatch probability is
`E=P(C≠Z)=Σ_j t_j d(q_j,v'_j)≤(1−δ)λ/b≤(1−δ+o(1))ε_x.`
Fano (or conditional chain rule with mismatch indicator) gives H(Z|C)≤h(E)+E log(m−1)≤x for sufficiently small x because E≤(1−δ+o) x/L, h(E)≤E log(1/E)+E, and the last upper bound divided by x tends to at most 1−δ. If the average cost is zero, E=0 and the same holds. Erase C independently if needed to reach exactly x, without increasing I(C;D).

The C-marginal p_C=p+O(λ) differs from p due only to rare mismatch. Using the relative entropy chain identity relative to p,
`I(C;D)=Σ_j t_j F(v'_j)+(1−Σt_j)F(q_*)−F(p_C)=λ Σ_j w_j F(v'_j)/F(q_j)+O(λ²).`
Thus limsup z_p/u ≤Σ w F(v'_j)/F(q_j). Let δ↓0 and take mixtures approaching the infimum Φ_p(1/b). This gives the matching upper bound. No fixed finite bound on number of rare symbols needed; each approximating mixture is fixed before x→0.

## 6. Sharp zero transition

For all q∈Δ_m, convexity of φ_i(t)=t log(t/p_i), φ_i(p_i)=0, and the secant to1 yield φ_i(q_i)≤(q_i−p_i) log(1/p_i)/(1−p_i) when q_i≥p_i, while φ_i(q_i)≤0 otherwise. Summing gives
`F(q)≤C_p d(q,p)` (10)
with equality for the point mass at an atom attaining C_p. Thus choosing this q and v=p yields cost 1/C_p and objective0; Φ_p(a)=0 for a≥1/C_p.

Conversely fix 0≤a<a0<1/C_p. For all pairs q≠p with d(q,v)/F(q)≤a0, there is a uniform lower bound F(v)/F(q)≥κ>0. If not, take a sequence with ratio→0 and q,v converging subsequentially by compactness. As F(q) bounded, F(v)→0, so v→p. If limiting q≠p, continuity and (10) imply limiting cost ≥1/C_p>a0 contradiction. If q→p, then d(q,v)≤a0 F(q)=O_p(||q−p||²). Taylor of F around interior p (or its gradient with constant part canceled) yields |F(v)−F(q)|=O_p(||q−p||³)=o(F(q)), since F(q) comparable to ||q−p||² near p. Thus ratio→1, contradiction. In any mixture with mean cost≤a, Markov ensures at least 1−a/a0 of its weight on pairs of cost≤a0, so objective ≥κ(1−a/a0)>0. This proves (3).

## 7. Binary endpoint reduction and explicit fair formula

Let q be Bernoulli parameter θ±t with t>0, and choose sign σ matching q−θ. For any v at distance d=|q−v|, the minimum possible F(v) at distance no more than d from q is attained by moving toward θ, truncated at θ; KL strictly decreases on each such side toward θ. Hence
`F(v)/F(q)≥ f_t(A):=F_σ((t−A F_σ(t))_+)/F_σ(t),quad A=d/F(q).`
Put T=T_σ, f=F_σ. Strict convexity, f(0)=0, imply t/f(t)≥T/f(T). For any 0≤A≤T/f(T), both arguments in f_t(A) and f_T(A) are nonnegative. Their derivatives for interior arguments are respectively −f'(t−A f(t)) and −f'(T−A f(T)). Therefore the derivative of f_t−f_T has the sign of
`T−t−A[f(T)−f(t)]`
because f' increases. This starts nonnegative and can change sign only from positive to negative. At A=0 the difference is zero; at A=T/f(T) the second term f_T is zero and the difference is nonnegative. Thus the difference is nonnegative on the whole interval (first increases then decreases; endpoint derivatives may diverge, but the functions are continuous and derivative sign on open subintervals suffices). For A beyond T/f(T), f_T=0 trivially. This proves f_t≥φ_σ(A)=f_T(A). Conversely take q at the endpoint T and move v toward θ by min(Af(T),T); this realizes exactly φ_σ(A) at cost no larger than A. Hence the mixture optimization (1) is exactly the lower convex envelope of these two convex nonincreasing curves, with a-cost at most a. No claim of elementary closed formula for general bias.

When θ=1/2, the two functions coincide. Then F_σ(T)=log2, T=1/2, and φ_σ(a)=[log2−h(min(a log2,1/2))]/log2, convex and nonincreasing (on [0,1/(2log2)] directly by concavity of h; beyond constant0 with matching zero derivative). Its mixture envelope is itself by Jensen and monotonicity. This proves (4)–(5), including the transition b=2log2, which matches the source fair-bit candidate's critical asymptotics. The independent regime b<C_p can also be realized at exactly zero height using the exact zero-corner construction; no assertion of exact zero at the limiting transition itself.

## 8. Scope

Full finite-source critical moving scale u~b x/log(1/x) is characterized by an explicit posterior transport convexification with exact binary endpoint reduction and fair-bit scalar closed form. This is compatible with exact5894B zero-height and exact13044B fixed-interior-strip results, but does not imply a fixed non-small-x full Conj2 formula. No claimed uniform crossover when b itself→0 or ∞, and no external priority or Lean certification asserted.
