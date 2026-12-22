# Equal-depth-two T_{J,l}: sharp domination threshold and finite-gap strategy audit
Dec22 20:45 UTC. Cold audit Tree random-completion-equal-depth-two-branches-domination-finite-reduction-2043.md. Primary Zhao–Wang–Zhou arXiv:2612.25514v1 domination theorem as cited. Independent check of proofs, no full residual claim.

## Sharp threshold
For l≥1,J≥1, T_{J,l} dominates every nonempty subgraph in normalized homomorphism density iff J≤l+1. Sufficiency Tree proof cold PASS: E A_l=E d^{l+1} by W symmetric, L_J norm gives ||d||_{l+1}≤r; conditional Hölder W d^k≤d^{1−k/l}A_l^{k/l} and subsequent global Hölder degree exponent J(j−K/l)/(J−K/l)≤J≤l+1 exactly. At K/l=J necessarily j=J, direct bound. Detached stars each ≤l edges give correct product. Positive-p expansion equality via positive single-edge and adjacent two-edge subforest terms forces E d and E d² equal r/r², hence regular. Endpoint equality from deletion of root-child edge leaves detached l-edge star, its density must attain r^l; since ||d||_l=r and ||d||_{l+1}≤r, power means imply regular. Includes J=1,l≥1. Residual count indeed Σ_{J=4}^{59}(J−3)=56*57/2=1596 after l=1 all-J, J≥60 all-l, J≤l+1.
Necessity new simple counterexample: W complete bipartite masses ε and 1−ε. T bipart sizes J and Jl+1, so t(T,W)=ε^J(1−ε)^{Jl+1}+ε^{Jl+1}(1−ε)^J~ε^J as ε→0. Its normalized density ~ε^{1/(l+1)}. Root-star subgraph K_{1,J} has t=ε(1−ε)^J+(1−ε)ε^J~ε for J≥2, root-normalized ~ε^{1/J}. If J>l+1 then latter strictly larger for small ε. Thus dominance route cannot cover any residual source pair; this does NOT imply failure of random-completion inequality.

## Exact scalar unimodality, simplification of finite certificate
Use Tree notation p+q=1, t=r^{l+1}, B=(p+qr)^l−q(1−r)r^l. For 0<p,q<1:
 B/t=q+[(p/r+q)^l−q]/r,
 B'/t'=q[1+(l/(l+1))((p/r+q)^{l−1}−1)/r].
Both positive decreasing in r∈(0,1], since p/r+q≥1 and strictly decreases; numerators in second terms nonnegative. Thus sign derivative of B^J−t^J equals sign of (B/t)^{J−1}(B'/t')−1, a strictly decreasing function with positive infinity at r→0 and endpoint q−1<0 (l≥2,J≥1). Unique peak. If a variance-safe threshold r0 is found with this ratio≥1 at r0, then scalar gain is increasing on [0,r0], and checking B(q,r0)^J−t(r0)^J<Λ excludes every lower r without a 2D subdivision. Uniform q-interval certificate: q_lo times positive brackets at q_hi lower-bounds B'/t'; B/t monotonic in q (B decreases q), so product lower bound valid. Normalized gain upper may use q_lo (decreasing in q as Tree noted) and target lower q_hi with fixed rational regular candidate. At q=1 normalized p0 scalar upper limit is J(1−r)(r+l)r^{m−2}, strictly log-concave for m≥3, hence one peak. At q=0 low-qJ gate already covers.
This is an algorithmic simplification, not a finite certificate. 

## Improved variance constants
Retain Taylor s^{J−2} factor (s=1−Ec) in Tree2031: sufficient (J−1)Var h/(2D)<s(1−q EuF/s)^{J−1} ≥ s−q(J−1)EuF ≥ 1−H*−q(J−1)EuF, since hard Ec<H*. Thus only one factor of H* instead of J H* contributes to right deficit. Let w=1−t, x=qJw, α=1/l, β=l/(l+1), κ=(-log(1−w))²/w. Tree2038 exact transformed moment δ/w≤α+β κ, term ε/μ≤w/(1−w), Var z≤2βD/q. Also H*≤qβ log²t/2, EuF≤l² log²t/(l²−1), from Tree2031/2038. Combining exact (J−1)/J factors yields sufficient criterion for w≤.5:
 x ((J−1)/J) β (sqrt(α+β κ)+sqrt(w)/(1−w))²
 + [β/(2J)+(J−1)l²/(J(l²−1))] x κ <1.
All terms increasing w, so easy scalar threshold bisection. At q≤.1, existing low-qJ proof allows qJ≤1/27 (not just .01): left 13qJ≤13/27, right strictly > (1−qJ)/2≥13/27 using s>.5 and Bernoulli. No new estimates needed.
Floating check over 1596 pairs, 100 q grid, improved sufficient criterion plus scalar peak test and low-qJ≤.03 yielded 1568 apparent passes, 28 fails only J≤12; several tiny q failures at qJ∈(.03,.037] removed by exact 1/27 gate. This is not certified, and residual gaps still require separate work. Monotonic peak test should drastically cut 2D interval branch count for bulk. 
Potential further scalar improvement: t≥E d^{l+1}=E z^{1+1/l}, uniform curvature ≥(l+1)/l² implies V=Var z≤2l²(t−μ^{1+1/l})/(l+1). Meanwhile D≥q V/(2β)+G, G=H(μ)−H(r^l)≥0. Hence V/D≤Vmax/(qVmax/(2β)+G), exact rational/power scalar bound for given μ; ratio may sharpen hard finite cases. Not yet integrated/certified. Parent and Tree notified. No GitHub writes.

