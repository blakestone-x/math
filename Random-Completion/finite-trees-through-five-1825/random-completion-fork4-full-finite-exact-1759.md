# Exact all-p random-completion theorem for four-edge fork
The only nonstar, noneven-path tree with exactly four edges is the short broom/fork with adjacent internal vertices degrees 3 and 2, hence all four-edge trees are covered given the independently audited proof. Primary Zhao–Wang–Zhou arXiv:2612.25514v1 Conj6.1. No matching external proof found in targeted search; novelty provisional. This is an analytic moment inequality plus tiny exact rational certificate (62 subdivision nodes), not a numeric optimizer. Independent cold audits by Thin and Move passed.

## 1. Gain moment expansion and ANOVA bound
Let ρ=E W, d=W1, f=d−ρ, β=1−ρ, V=E f², μ3=E f³, μ4=E f⁴. Denote I=∫ f(x)W(x,y)f(y), J=∫ f(x)² W(x,y)f(y). Write t_fork=∫ W(x,y)d(x)^2 d(y)=ρ⁴+4ρ²V+ρ μ3+2ρ I+J. Other subgraphs: 3-edge subsets comprise 2 paths P4, one 3-star and one disjoint two-star+edge; their total deviation from 4ρ³ is 8ρ V+2I+μ3. Two-edge subsets comprise 4 adjacent and 2 disjoint; deviation 4V. Thus with q=1−p, C=1+q+q²+q³, a=q³/C, x=ρ−a, and h(ρ)=(p+qρ)^4−ρ⁴,
 Ψ/p−h(ρ)/p = [4p q²+8q³ρ−4Cρ²]V−C[x μ3+2x I+J].
ANOVA decompose W=ρ+f(x_label)+f(y_label)+Z, Z zero rows and columns, ||Z||HS²≤ρβ−2V since W²≤W. Then I=<f,Zf>, J=V²+<f²−V,Zf>. Let g=f²−V+2x f. By f∈[−ρ,β], polynomial f²(f+ρ)(β−f)≥0 yields μ4≤(1−2ρ)μ3+ρβ V. If V=0 graphon regular; else t=μ3/V∈[−ρ,β], and
 ||g||²≤V[(4x+1−2ρ)t+ρβ+4x²−V].
The square bracket is nonnegative because upper bound on actual norm. Cauchy for <g,Z f> and Young sqrt(A B)≤A+B/4 with A=ρβ−2V, B=(4x+1−2ρ)t+ρβ+4x²−V give
 −x t−<g,Z f>/V ≤5ρβ/4+x²+(1−2ρ)t/4−9V/4.
Hence total deviation bounded by K0 V−13 C V²/4, with
 K0=C[−15ρ²/4+(6a+1/2)ρ+a²+1/4]+4p q², for ρ≤1/2;
 K0=C[−15ρ²/4+(6a+1)ρ+a²]+4p q², for ρ≥1/2.
Here maximize t at β or −ρ according to sign(1−2ρ); at ρ=1/2 formulas coincide. If K0<0, irregular V>0 gives strictly below scalar gain. Otherwise unconstrained quadratic gives Ψ/p≤h(ρ)/p+K0²/(13 C).

## 2. Exact certificate q≥1/8
Put z=q^{1/3}∈[1/2,1], N=1+z+z², D=1+z+z²+z³. Then Λ_4/p=N³/D³. Let H=h(ρ)/p=p³+4p² qρ+6p q²ρ²+4q³ρ³−Cρ⁴ (polynomial extends q=1). Define K=4 C K0:
 low half ρ≤1/2, K=C²(−15ρ²+2ρ+1)+24Cq³ρ+4q⁶+16Cp q²;
 high half ρ≥1/2, K=C²(−15ρ²+4ρ)+24Cq³ρ+4q⁶+16Cp q².
Define
 G=208 C³ (N³−D³ H)−D³ K².
Then G>0 implies H+K0²/(13 C)<Λ_4/p. Checker random-completion-fork4-bernstein-checker-1759.js uses exact BigInt bivariate polynomial construction and rational Bernstein conversion on z∈[1/2,1], each ρ half. It recursively splits boxes at midpoint, alternately z and ρ. On a box if all Bernstein coefficients of K negative then K0<0; if all coefficients of G positive then G>0. All boxes covered, including boundaries, by strict coefficient certificates. Exact output:
 low half: nodes25, negative K leaves4, positive G leaves9, max depth7, failures0.
 high half: nodes37, negative K leaves12, positive G leaves7, max depth10, failures0.
Checker converts polynomial monomials to Bernstein coefficients after substitutions z=(1+t)/2 and ρ=t'/2 or (1+t')/2, multiplying common positive factors 2^{deg_z+deg_ρ} deg_z! deg_ρ!. De Casteljau midpoint subdivision uses integer additions and multiplying by powers of 2 to maintain a common positive denominator. Degree bound z45, ρ4 (actual calculated). The polynomial representation packs monomial exponents key=100*z_degree+rho_degree; rho degree≤4 prevents carry. Certificate is readily independently replayed or manually export leaf paths. No optimization/numerical error involved.
If V>0, on every box either strict scalar deficit K0<0 or strict gap G>0; if V=0 regular scalar maximizer unique. Thus exact desired gain and extremizers q≥1/8.

## 3. All q<1/8: self-contained universal entropy lemma
For any m-edge tree, ρ>0, use Markov-tree embedding with stationary marginal d/ρ and transition W(x,y)/d(x), root arbitrary. Its joint density is (∏ W)/(ρ∏_v d(x_v)^{deg(v)−1}) on its support. Therefore t(T,W)≥ρ exp((m−1) E_{d/ρ} log d)≥ρ^m exp((m−1)V/(2ρ)), by Jensen and 1-strong convexity of x log x on [0,1]. Put ρ_eff=ρ exp((m−1)V/(2mρ))≤1. For centered K=W−ρ, a nontrivial connected residual subtree with ≥2 edges has absolute density ≤V: integrate two distinct terminal leaves to f, prune remaining branches by |K|≤1, and bound connecting path by Schur/HS≤1 (if same neighbor, integral f²). One-edge residual zero, disconnected nonzero residual bounded by V (all factors ≤1). With A=p+qρ, expansion gives
 t(T,p+qW)≤A^m+binom(m,2)q²(A+q)^{m−2}V.
On other hand (p+qρ_eff)^m−A^m≥q(m−1)/2 A^{m−1}V, strictly if V>0. Sufficient mq≤(1−q)^{m−1} ensures first extra ≤second, since A≥1−q. Includes q≤1/(2m) by Bernoulli (indeed stronger, asymptotic threshold W(1)/m). Thus gain≤scalar at ρ_eff, strict irregular. For m=4 q≤1/8 this applies. ρ=0 trivial strict. Entire fork all p now self-contained without dependency on earlier missing endpoint receipt.
