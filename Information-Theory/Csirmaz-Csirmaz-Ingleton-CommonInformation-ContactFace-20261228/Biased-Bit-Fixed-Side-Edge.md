# Exact second-order near-edge excess of the ordinary Ingleton envelope for all Bernoulli sources

Internally audited companion; independent cold mathematical/source review and director reconstruction passed. Complements the exact supporting-face and sharp zero-height corner companions; not a full answer to Csirmaz–Csirmaz Conjecture2.

Source and attribution: L. and E. P. Csirmaz, arXiv:2612.04559v3, https://arxiv.org/pdf/2612.04559v3 , §7 printed pp26–27, Conjecture2's four-atom fair-bit envelope. Strict stabilization Conjecture3 already Correia and Riis (v3 footnote1; Correia DOI10.5281/zenodo.25021542); full Correia note not retrievable by web tool, so same priority caution. Four-atom lower-envelope candidate is source prior. The present theorem verifies its second-order asymptotic along every fixed nonendpoint edge strip, even for all biased common bits, with a new universal upper-information/lower-slack argument. No complete finite-x formula or novelty claim on source witness.

## 1. Statement

Let Z have P(Z=e)=p_e>0 for e=0,1, p_0+p_1=1, H=h(p_1)>0, all entropies in natural logs. Let z(x,y) denote the ordinary Ingleton lower envelope for (Z,Z) on [0,H]^2. Fix y∈(0,H). For each e∈{0,1}, let g=1−e and q_e(y)∈(0,1) be the unique solution of
`F_e(q)=(1−p_e q) h(p_g/(1−p_e q))=y.` (1)
Here F_e(q) is the conditional entropy of Z under a two-output channel giving an exclusive symbol on state e with conditional probability q and otherwise a shared symbol. It decreases strictly continuously from H at q=0 to 0 at q=1. One can check derivative `F_e'(q)=p_e log(1−p_g/(1−p_e q))<0` in (0,1).

Then
`z(x,y)=H−x−y+ (c(y)+o(1)) x/log(1/x),quad c(y)=−log(max{q_0(y),q_1(y)}),` (2)
as x↓0. This is the strictly positive second-order distance from the stabilized plane at every fixed interior y. The same holds with x,y exchanged. For the fair bit both q_e equal, and this agrees with the second-order expansion of source Conjecture2's proposed four-atom law. By the previous common-information source reduction this applies to any pair A,B with common deterministic Bernoulli Z and A ⫫ B|Z.

The previous corner theorem for zero height z=0 as x→0 is distinct: there y→H, and coefficient c(y) here diverges, so no uniform moving-y claim is made.

## 2. Source envelope conventions and slack identity

For the common bit the first two coordinates are H(Z|C),H(Z|D). As in source Def2 Eq(8), taking either equality constraints or upper bounds on both gives the same infimum: choose independently to erase one auxiliary to bring its conditional entropy up to the desired coordinate. The erase flag is independent, and the operation cannot increase I(C;D). This may be done successively. For finite witnesses at equality, the sharp nonnegative slack is
`Δ=I(C;D)−(H−x−y)=H(Z|C,D)+I(C;D|Z).` (3)
The identity follows from the chain rule. Source defines W as a closure; the last section below handles this precisely with uniform estimates, so no finite cardinality assumption on prospective minimizers.

## 3. Uniform per-row entropy inequality

Let Q_e be the law of D given Z=e in any witness with H(Z|D)=y. For each C=c, let g=g(c) be its most likely state, e=1−g, r=P(Z=e|C=c)∈[0,1/2]. Put R_i=P(D=·|Z=i,C=c); for zero conditional weights choose an arbitrary R_i. Its local contribution to the right side of (3) is
`ell = H_r(Z|D,C=c)+(1−r)KL(R_g||Q_g)+r KL(R_e||Q_e).` (4)
Indeed conditional MI is the expectation of these relative entropies across C rows. Whenever a state has positive conditional weight, R_i is supported in Q_i. The first entropy uses the row prior r. For r=0 the needed bound ell≥0 is immediate.

For r>0 and λ>0 define M(d)=max(Q_g(d),λ Q_e(d)), A_λ={d:Q_g(d)<λ Q_e(d)}. Let R=(1−r)R_g+r R_e. Expanding entropy and KL gives
`ell = h(r)−H(R)−(1−r)Σ R_g log Q_g−r Σ R_e log Q_e.`
Since Q_g≤M and Q_e≤M/λ and using Gibbs' inequality for R versus normalized M,
`ell ≥ h(r)+r log λ−log Σ_d M(d).` (5)
All zero terms are interpreted by continuity, and positive R_i with zero Q_i would give infinite KL so cannot invalidate the lower bound. Also
`Σ M ≤1+λ Q_e(A_λ).` (6)

We bound the last event probability solely from y. Let t=Q_e(A_λ), u=Q_g(A_λ)≤λ t≤λ. Coarsening D to the indicator of A_λ cannot reduce conditional entropy of Z. For this binary tag the conditional entropy depends continuously on (t,u) in [0,1]^2, including zero-mass outcomes by the usual 0log0 convention. At u=0 it equals F_e(t) of (1), and uniform continuity of this finite probability-vector entropy expression on the compact square gives
`y ≤ F_e(t)+o_λ(1)` as λ→0,
uniformly over the original D alphabet and Q_g,Q_e. Strict monotonicity and continuity of F_e thus give
`Q_e(A_λ)≤ q_e(y)+o_λ(1).` (7)
For any compact neighborhood of an interior fixed y, the same conclusion is uniform since the continuous inverse is uniformly continuous there.

Set λ=r/q_e(y) in (5)–(7). Whenever r↓0, uniformly over all profiles Q and actual row channels satisfying the stated y constraint,
`Σ M ≤1+r(1+o(1)),`
and therefore, using h(r)=r log(1/r)+r+O(r²),
`ell ≥ −r log q_e(y)+o(r) ≥ (c(y)−o(1)) r.` (8)
The last bound holds uniformly in both predictor states. This local result does not require any additional dependence relations between the auxiliaries.

## 4. Ambiguous rows have a uniform positive cost

A separate uniform estimate for r≥ε is needed, since Jensen alone would permit all conditional entropy to reside on a very small set of high-error rows. For fixed ε>0 and fixed y>0 we claim ell≥κ(ε,y,p)>0 for every r∈[ε,1/2]. The proof is elementary.

Let E_p denote the Bayes error in estimating Z from D with original state prior p. If R_p(D) denotes its posterior error, its mean is E_p and E h(R_p)=y. By Jensen, y≤h(E_p), hence E_p≥h^{-1}_{[0,1/2]}(y)>0. In terms of Q,
`E_p=Σ_d min(p_0Q_0(d),p_1Q_1(d))≤ max(p_0,p_1) Σ_d min(Q_0(d),Q_1(d)).`
Thus overlap of Q_0,Q_1 is uniformly bounded below by some η>0 depending only on p,y. Under row prior (1−r,r) and reference channels Q_g,Q_e, the Bayes error is at least εη. Let δ_K be the total relative entropy `(1−r)KL(R_g||Q_g)+r KL(R_e||Q_e)`, at most ell. This is exactly KL between row joint laws with channels R and Q and the same prior r. Pinsker bounds their total variation by sqrt(ell/2). Bayes error is Lipschitz in total variation: minimize the probabilities of any classifier error event across all classifiers. The actual row Bayes error is therefore at least εη−sqrt(ell/2). By h(t)≥2log2·t for posterior error t≤1/2, actual row conditional entropy is at least 2log2 times that Bayes error. If ell<ε²η²/2 then sqrt(ell/2)<εη/2, so ell≥(log2) εη. It follows
`ell ≥ min(ε²η²/2,(log2)εη)>0.`
This is uniform over all auxiliary alphabets, also uniformly when y ranges in a compact interval disjoint from zero.

## 5. Integrating the row estimates: lower bound in (2)

Consider any sequence of witnesses with x↓0, y fixed (or tending to this fixed interior y), and let Δ be their nonnegative slack (3). If Δ/(x/log(1/x)) is unbounded along a subsequence, that subsequence already satisfies the desired liminf lower bound; to establish it generally it is enough to analyze arbitrary subsequences on which this ratio stays bounded. Thus assume Δ=O(x/log(1/x)). Take any small fixed ε∈(0,1/2). By §4 and E ell=Δ, the total probability of C rows with r≥ε is O_{ε,y,p}(x/log(1/x)); their contribution to H(Z|C)=x is at most log2 times this, which is o(x). Therefore
`E[h(r)1_{r<ε}]=x(1−o(1)).`
Let e_ε=E[r 1_{r<ε}]. Jensen applied to the random variable r1_{r<ε} gives h(e_ε)≥E[h(r)1_{r<ε}], so
`e_ε ≥ (1−o(1)) x/log(1/x)`
because h^{-1}(u)∼u/log(1/u) at zero. For any ξ>0, choose fixed ε small enough in (8) to guarantee ell≥(c(y)−ξ)r for these good rows (and continuity around fixed y if y varies). Nonnegativity on all other rows yields
`Δ ≥ (c(y)−ξ)e_ε ≥ (c(y)−ξ)(1−o(1)) x/log(1/x).`
Let x↓0 first, then ξ↓0. This proves the lower bound on the second-order slack.

## 6. Sharp finite witness, arbitrary biased bit and fixed y

Choose e attaining max q_e(y), write q=q_e(y)>0, and let D have two symbols such that under Z=g it ALWAYS takes symbol 0, whereas under Z=e it takes exclusive symbol 1 with probability q and shared symbol 0 otherwise. This keeps H(Z|D)=y exactly by (1). Introduce binary C: normally C=Z; only on the event Z=e,D=1, flip C to g independently with probability ρ/(p_e q), where ρ∈(0,p_e q) tends to zero. This gives total mass ρ of wrong predictions C=g,Z=e, all detectable by D=1. Hence H(Z|C,D)=0. In fact the joint (Z,C,D) has at most four positive atoms.

The first coordinate is
`x(ρ)=(p_g+ρ) h(ρ/(p_g+ρ)) ∼ ρ log(1/ρ).`
It is continuous strictly increasing for small ρ, since its derivative equals log((p_g+ρ)/ρ)>0. Therefore every sufficiently small prescribed x is attained by exactly one small ρ. Also ρ∼x/log(1/x).

Under Z=g, C,D are constant. Under Z=e, the C-error indicator is Bernoulli s=ρ/p_e and only occurs when D=1. Thus
`I(C;D|Z)=p_e [h(s)−q h(s/q)] = ρ log(1/q)+O_{p,q}(ρ²),`
by the same h expansion. Its coefficient is c(y), and the reconstruction term in (3) is zero. This proves the matching upper bound and yields (2). For p_g=p_e=1/2, the witness specializes (after relabeling) to the source's four atoms in §7 with one small probability, and the lower construction is therefore prior.

## 7. Closed-region issue, and exact coordinates

The above lower estimates were uniform over all alphabets, all actual row channels, and y in a sufficiently small closed interior neighborhood of its target. To transfer to the source closure, at any chosen target x>0 and y∈(0,H), let a sequence of finite witnesses have triplets tending to (x,y,z). Their entropies x_n,y_n→x,y and corresponding slack Δ_n→Δ. The lower bound proof can be expressed in finite inequalities from §§3–5; in particular to prove an asymptotic liminf at target x_j↓0, pick one finite approximant per j with |x_n−x_j|+|y_n−y|+|z_n−z_j|=o(x_j/log(1/x_j)), which is possible by the definition of closure. This guarantees x_n/x_j→1 and Δ_n−Δ_j=o(x_j/log(1/x_j)). The already-proved finite-witness lower bound along this diagonal sequence transfers unchanged. The upper construction is exact finite at each x,y. If taking the source upper-bound formulation rather than exact coordinates, independent erasure attains exact first two coordinates while only reducing mutual information, as noted above; thus the infima agree.

This is a sharp second-order result for each fixed y, including nonbinary auxiliaries and closure. It is not uniform at y=0 or y=H, does not claim the entire Conjecture2, and is not a new solution of Conjecture3. Prior Corners and finite-face companions cover different regimes. No formal Lean proof is claimed.
