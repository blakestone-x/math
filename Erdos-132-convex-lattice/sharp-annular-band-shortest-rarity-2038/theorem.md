# A sharp annular width for shortest-distance rarity

Proof and sharpness examples, 2026-12-13 UTC. No priority claim.

**Theorem.** Let S contain n≥5 distinct planar sites. About some origin, assume the positive radii of its sites lie in [r,R], r>0. The origin may be included. Let m>0 be the global minimum pair distance, with m≤r. If the origin is included assume m<r. If

    R < √(r²−m²/4) + (√3/2)m,                                  (1)

then m occurs on at most as many unordered pairs as there are noncentral sites. Hence S has two distinct rare distances. Neither the number of occupied radii nor any angular regularity is restricted.

**Proof.** Write u=m/(2r) in (0,1/2], s=√(1−u²), q=R/r≥1 and c=(R−r)/m. Inequality (1) is q<s+√3 u, which also gives c<1. A pair of positive radii ρ,σ and minor angular separation θ has squared distance (ρ−σ)²+4ρσ sin²(θ/2); with Δ=|ρ−σ|, note ρσ≤R(R−Δ). Put K=min(q⁻²,(1−c²)/q). The inequality

    sin²(θ/2) ≥ (m²−Δ²)/(4R(R−Δ)) ≥ K u²

holds: the second claim after multiplication is concavity of m²−Δ²−4Ku² R(R−Δ) in Δ, with nonnegative endpoints at 0,R−r. Thus all noncentral directions are distinct and any two have minor angular separation at least 2 asin(√K u).

We need K>1/[2(1+s)]. For the first term, q≤1+√3/2 implies q²≤7/4+√3<2+√3≤2(1+s). For the second term, direct algebra gives

    4u²(q[ (1−c²)/q − 1/(2(1+s)) ])
       = 4u² − (q−1)² − 2(1−s)q = 3u² − (q−s)² > 0,

using q≥1≥s and (1). We have K≤1 and K u²≤1/4. The half-angle identity  sin²((asin u)/2)=u²/[2(1+s)] therefore implies asin u<2 asin(√K u).

No shortest pair uses the origin. Each shortest pair has θ≤2 asin u≤π/3 by the distance formula. Since 2 asin u<4 asin(√K u), no third site direction can lie inside its minor angular arc: that arc would split into two angles each at least 2 asin(√K u). Each shortest pair thus maps injectively to a consecutive cyclic gap among the noncentral directions. This proves the count. The planar diameter is rare and cannot equal the minimum for n≥5 (no four mutually equidistant planar points).

**Sharpness for every normalized minimum.** Fix any u=m/(2r) in (0,1/2] and write θ=asin u. Take three sites at radius r and angles −2θ,0,2θ, and two sites at radius R*=√(r²−m²/4)+(√3/2)m and angles −θ,θ. Each outer site is the exterior equilateral apex on one of the two adjacent inner chords. The inner chord angles are 2θ,2θ,4θ; the outer chord angle is 2θ; and the mixed angles are θ (four pairs) or 3θ (two pairs). All these angles are at most π, so for each fixed radius pair the distance increases strictly with angle. Thus the minimum m occurs on the two adjacent inner chords and all four triangle legs, giving six pairs on five sites. This proves sharpness for minimum rarity at every allowed m/r; it is not a counterexample to the existence of two rare lengths.

**Regular boundary examples.** For any integer k≥6 take the inner vertices of a regular k-gon of radius r, so m=2r sin(π/k)≤r, and add the k exterior equilateral apices on its successive sides. Each apex is on its corresponding gap midpoint ray at radius R*=√(r²−m²/4)+(√3/2)m. Inner adjacent distances are m, outer distances are all bigger since R*>r, and the two closest inner vertices to each outer apex are its base vertices at distance m; other inner vertices have larger angular separation and hence larger distance. Thus there are k+2k=3k shortest pairs for 2k sites at equality, demonstrating sharpness of the radius condition for the minimum-rarity conclusion at these normalized values of m/r. This does not disprove two rare distances there. For k=6 it gives R*−r=(√3−1)m, so the simpler sufficient bound R−r<(√3−1)m cannot be relaxed to a non-strict bound uniformly. The sharp ratio (R*−r)/m tends to √3/2 as k→∞.

**Related work.** Previous discussion of the planar problem and incidence criteria: https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/. In this program, 2033 treats two arbitrary concentric positive radii without a narrow-band requirement above its population threshold. This short note instead treats an arbitrary number of radii in a restricted band and claims no priority over other work.
