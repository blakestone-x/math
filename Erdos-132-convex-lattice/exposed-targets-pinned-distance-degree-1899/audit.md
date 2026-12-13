# 1899 / fresh independent nonauthor audit / PASS

Reviewed 2026-12-13 UTC, flagship-132. Exact SHA256 of theorem.md:
a6c32c6b4bcc70a84dbe39bf684975d0af95667be5396ab7d9f8520e54bdbff3.
Internal analytic audit, not external peer review or formal verification.

## Pinned comparison

All sites are distinct and |S|≥2, so any witness disk has positive radius. It contains the convex hull and its supporting tangent at the boundary site Q meets that disk in Q alone. Thus Q is not a convex combination of other sites, even if X is itself interior. With X translated to zero, take coordinates P=(L,0), reflect the half-plane containing Q,R upward. For 0<q-angle<r-angle<π/2 and |r|≥|q|, the coefficient of r in q=αp+βr is q_y/r_y∈(0,1), and the coefficient of p is |q|sin(r-angle−q-angle)/(L sin(r-angle))>0. If α+β≤1 then Q belongs to the closed triangle XPR, impossible. No angular seam or global cyclic ordering is implicit.

Let w be the position of the particular witness for Q relative to X. Its radius need not be L. From |w−p|≤|w−q|≤L=|p| we get w·p≥|w|²/2 and w·p−w·q≥(L²−|q|²)/2>0. The same difference calculation for r gives w·r−w·q≥(|r|²−|q|²)/2≥0. For a direct contradiction,

    0 = w·(αp+βr−q)
      = (α+β−1)w·p + (1−β)w·(p−q) + βw·(r−q) > 0.

This uses neither a sign hypothesis for w·q nor a witness for X,P,R. All targets at d are acute or forward because 2p·q≥L²+d²−D²>0. A forward site with 0<d<L is interior to XP and invisible. Equal d on a fixed ray identifies a single site. Thus at most one visible target per signed side can survive the comparison. L=D allows every 0<d<D and all sites farthest from an actual site qualify as targets at scale D.

## Third rank and examples

For C an end of a unit pair with both ends outside A, the other end has no longer partner, so does witness it at scale one. A source in H with unit partner uses the theorem directly, one without it is a diameter endpoint and uses scale D. Hence all sources in H, including those not themselves visible, see at most two d-targets in V₁. Summing degrees over H∩V₁ gives the stated internal count, and A∪C is an induced restriction when A⊆V₁. Disjoint diameters must cross since noncrossing chords of the convex endpoint polygon would force diagonal sum >2D. Accordingly a strict second-coordinate decrease in the oriented lift would nest two such chords (the outer span is <a, so the four endpoint labels would be distinct). Each full period therefore has ≤2a ordered entries by coordinate increments. This yields the needed independent diameter bound, also for the segment.

For a unique-mate witness shifted by s=(D−1)/D from P toward Q, the inequality 2(Q−P)·(T−P)≥|T−P|² uses only QT≤D; PT≤1 for T≠Q uses precisely degree one at P. The residual s²D²≤s is equivalent to D(D−1)≤1. The third-rank assumption even gives D<√2<φ. For a regular even active polygon, W of radius 1−R on the opposite ray is in its convex hull since 0<1−R<R. It sees Q at one, all other active sites at most one by the triangle inequality, and every inactive site at most one by convexity of that inactive site's unit disk containing the active polygon.

No correction needed. The result does not infer visibility from a unit partner only in A. The simultaneous right-angle boundary could separately be included by using r-angle≤π/2 in the first comparison (strict increase of sin still holds); that possible extension is not presumed in the frozen text.
