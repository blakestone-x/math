# Exact one-hop sector in Yu's extremal vertex-weighted burning problem

This is independent strengthening of 1330 computable C* characterization. Let C0=4/√15. We prove every rooted-tree test from 1330 with q=1 and τ/√ρ≥C0 passes, and q=1 failure supremum exactly C0 over all rooted trees. Thus the one-hop sector is completely settled, not just exhaustive small gadgets. This does not prove full C*=C0; q≥2 remain. We also reduce remaining sectors to endpoint uniform-radius fractional cover inequalities and give an explicit finite range. Fresh audit requested.

## 1. Rooted tree one-hop cover tradeoff

Let (H,a0) be arbitrary rooted tree of order m; targets all vertices except root. Let radius-one ball price1 and singleton price α≥0. Define F_H(α) minimum cost to cover targets by arbitrary numbers of these two kinds of balls. For α∈[0,1],
 F_H(α) ≤ m min{α, 4(1+α)/15}.                       (1)
The singleton bound immediate. Put κ=4(1+α)/15. For α≤4/11, α≤κ, so nothing else needed. Assume 4/11≤α≤1.

Repeatedly remove from the remaining rooted tree a deepest vertex whose rooted subtree has at least 3 vertices, with that whole subtree as one piece. All its child subtrees have order≤2, hence the piece is a depth-two spider with l private length-two arms and s private length-one arms, order m'=2l+s+1≥3. Remaining connected root subtree eventually has order at most2 (or empty). Cover each removed piece completely, including its root. A residual root-only/empty piece costs0 for original target set; a residual order2 costs at most α for the one nonroot target, ≤2κ since α≤1 and 7α≤8.

Case l=0: star of order≥3, a single radius-one ball costs1≤κm' since κ≥4/11>1/3.
Case s≥1,l≥1: select the hub and pay l singleton leaves at ends of long arms. Cost1+αl. As m'≥2l+2,
 15(1+αl)−4(1+α)(2l+2)=7+(7α−8)l−8α≤−1−α≤0
because 7α−8<0 and l≥1. Thus cost≤κm'.
Case s=0,l=1: path of order3, one middle ball costs1≤κm'.
Case s=0,l≥2: either hub plus l singleton leaves costs1+αl, or l inner-arm centers cover everything at cost l. The ratio min(1+αl,l)/(1+α) is maximized at α=(l−1)/l (increasing before, decreasing after). There
 15l²≤4(2l−1)(2l+1)=16l²−4
because l≥2. Consequently min(1+αl,l)≤4(1+α)(2l+1)/15=κm'. Summing all pieces proves (1).

For α>1, any singleton can be replaced by a radius-one ball at cost1, so F_H(α)=F_H(1); for any nonnegative price vector (p0,p1), normalize p1=1 if positive, and if p1=0 cost0. Thus validity of a convex resource cap can be checked with α∈[0,1]. By separating hyperplane / LP duality, a convex resource cap (m v0,m v1) holds iff for every nonnegative price vector p the minimum of p·z over cover count vectors Z is ≤m(p0v0+p1v1). This criterion is equivalent to the original test feasibility, since conv(Z)+R_+² is closed convex, and any separating witness must have nonnegative coordinates (otherwise unbounded downward along nonnegative directions).

## 2. Exact q=1 sector

At ratio target τ0=C0√ρ, q=1 is admissible and τ0≤1 iff 4/15≤ρ≤15/16 (τ0≥ρ always). For α∈[0,1], normalized capacity cost is
 α ρ+(τ0−ρ)=C0√ρ−(1−α)ρ.
It is concave in ρ on this interval, hence at least the lesser of endpoint values:
 at ρ=4/15, value 4(1+α)/15=κ;
 at ρ=15/16, value (1+15α)/16≥α.
Therefore (1) ensures price-weighted feasible cap for every nonnegative price vector by the preceding separation criterion. All rooted tests pass at τ0. If an admissible q=1 trial has τ/√ρ≥C0, then τ0∈[ρ,2ρ] and τ0≤1 (since τ≤1), so increasing top capacity from τ0 to τ preserves passing.

The lower family from Yu exactly gives failure supremum C0 in q=1: H is root with two length-two arms, m=5, target four private vertices. Any radius-one ball covers at most two targets, singleton at most one. At τ=2ρ and ρ<4/15 close to 4/15, total expected count capacity covers at most 5(ρ+2ρ)=15ρ<4 targets. Thus test fails and τ/√ρ→4/√15. q=0 has trivial ratio≤1. This proves exact q=1 sector, including all rooted tree sizes.

## 3. Endpoint reduction for the remaining sectors
Let for each integer k≥1 statement R_k be: every rooted tree H of order m admits a probability distribution on covers of targets dist(root,v)≥k−1 using radii 0,...,k−1, with expected count at every radius ≤(16/15)m/k². (Any inclusion-minimal cover uses ≤m balls, so finite convex interpretation.) R_1 immediate and R_2 proved by (1) price dual at equal cap 4m/15 each.

For q≥1 trial τ0=C0√ρ, admissibility gives ρ∈[C0²/(q+1)²,C0²/q²], with additional τ0≤1 if q=1; for q≥2 this latter automatic. For price vector p=(p0,...,pq)≥0, capacity weighted cost at τ0 is
 C0 p_q√ρ + ρ(Σ_{r<q}p_r−q p_q),
a concave function of ρ. At lower endpoint it equals C0² Σ_{r≤q}p_r/(q+1)²; R_{q+1} precisely certifies cost below that for targets at depth≥q. At upper endpoint it equals C0² Σ_{r<q}p_r/q²; R_q certifies this even for larger target set depth≥q−1, using only radii≤q−1. Thus if R_q and R_{q+1} hold, all q sector tests pass at τ0 and above.

We need only q≤16 for deciding whether C*=C0: per 1330 small ρ<δ=1/256 gives asymptotic <C0, large ρ>1 ratio≤1. For ρ≥δ and trial τ0=C0√ρ≤1, q=floor(C0/√ρ) ≤16 (since 16C0≈16.525<17). If all R_k for k≤17 hold, upper argument of 1330 can choose τ=τ0 for all such ratios (integer rounding adding slots, potential q crossing at most1, or use original real capacities and add O(1) extra highest slots; precise rounding as follows). At any fixed M, choose q=floor(τ0/ρ). Pass at (q,ρ,τ0), actual T=ceil(τ0 n); radius multiset retains at least floor(n v_r) old capacity, plus top slot rounding, because W integer gives n v_r=W below q and top ceil(T−qW) ≥ n v_q. Thus same separator + finite rounding argument yields upper C0+16/M, then M→∞. Lower Yu gives C*=C0. This is a finite family of local fractional-cover conjectures over arbitrary rooted trees, not a proof of remaining R_k. In particular only k=3,...,17 remain sufficient after today's exact R_2.

Prior art: Yu arXiv:2612.24508v1 Q5.1 explicitly connects q=2W trials to partial domination, but no matching all-rooted fractional one-hop upper found in targeted searches. Masinan arXiv:2612.02839v1 uniform radius capacities, Yu Prop2.1. R_2 proof here elementary depth-two subtree decomposition and cost dual. No claim full constant or novelty beyond targeted search; independent audit requested.