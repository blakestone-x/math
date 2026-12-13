# Independent audit: linear boundary loss and prescribed ranks (1940)

**Verdict: PASS on the corrected v2 packet, with separate review of the contributed repair.** Internal mathematical audit, not external peer review or mechanized theorem verification. SHA-256 of the bytes in this exact order: 865021887604d8d4c1a0b4343f421c2a8eb0099087337013f438203df9a33560.

* theorem.md 2f52b335a9fb893f48283fa9281056954d2e455d686d8d52d1f2ffdbcec7f8d4
* incidence.md 0d3885adf3cb308aa003462ea75077f5bfdf76f60f1e62cc846a128cc6950dda
* examples.md 96e2e947c88a8827c1130ffe88ecbe072bc920ba68f6e9f42d8474c840d6745c
* verify.py 1a424f57415bb9eba0459e697561014d2bc27a3d9cd8a22732b8cf11bef70271
* replay.txt 1204f9b13c99359e5a8bb95ef9c235e49035d31a0efa8e98f99a8152ccaec998

## Referee independence and repair

I found a blocker in the earlier incidence draft (digest aabf5c8047a91aefcf03fa3925b8aeb392e213b60f4ec95290d2ff180a0cdf75). An outward walk from a full Y in a d-pair YZ certifies a longer incidence at **Z**, not necessarily at Y. A lattice center with all six nearest neighbors and one far point is a full low target. I proposed the low-target disk-intersection repair and the changed exceptional constant; I do **not** count my own recheck of this repair, (II)–(III), as the independent audit of that step. The coordinating referee separately confirmed the corrected 0d3885ad… version. I checked the repair's integration into the rest of the proof and independently audited the directed grouping, endpoint and label bounds, application to the three lists, multiplicity claims and examples. The 1935–36 inputs, which I authored, already have separate audits. They never needed the false full-is-high implication: their exceptions include all U sites incident with the rank.

## Incidence

I fetched 1912 at 24f6aa1622ae6e1a41ee51c57bbb798e107444f2. Its pinned theorem is about high targets only, giving the needed bound even for witnesses outside V. In v2 low targets satisfy all pin disks, repeated contacts cost at most two endpoints per nontrivial circular contribution, and the corrected charge is $(3g+3)H+(1+5g)H=(8g+4)H$. One or zero pins, tangencies, singleton intersections and g=0 cause no exception.

The incoming vector at a terminal defect is an actual incident shortest step; hence at most five choices there, no global choice of lattice. The lifted arguments for one group all lie in an interval of length $\pi/3$. For an edge failing both terminal tests, the two counterclockwise alternatives have target difference $d(e^{i\alpha}+e^{i\beta}-1)$ up to an error of norm at most $2gm$. Expansion gives $1+8\sin(\alpha/2)\sin(\beta/2)\cos((\alpha-\beta)/2)$ in normalized squared length before errors. The stated lower bound and error $12dgm$ force a strict diameter violation. The two local angle lifts give consistent counterclockwise rotations even when the lifted starting values cross a branch cut.

Each terminal subinterval has width at most $1/(2g)$, so the projection label oscillation is at most $d/(gm)$ while its minimum is at least $\sqrt3\,d/m$. The upper $k$-step level therefore lies strictly below the lower $(k+1)$-step level even at the worst admissible k. Maximal lengths within each label supply actual and disjoint squared excesses; multiple starts with a given label and length have the same initial position and at most two targets. The bound $10gLH$ thus counts all remaining unordered pairs, even when the opposite orientations are both terminal.

## Transfer and examples

I recovered the pinned 1935, 1936 and 1920 lower proof bytes (respectively b3040182…, 382684da…, 16274593…). The longer walk argument is applied to the **proof**, not by widening 1936's theorem without justification. There are $O(j\Delta)$ lost sites via nonreversing paths and total exceptional degree. For small absolute c, enough full neighborhoods remain throughout; $j\omega=o(1)$ prevents repetition and gives $D^2-d^2=O(j^2\omega^2)$. Consecutive Z increments are $\sin((2h+2)\omega)/\sin(2\omega)$, while the two within-index gaps from u are $1+o(1),2+o(1)$ uniformly because $j^2\omega^2=o(1)$. The initial close comparisons use the strict 1936 fixed-index inequalities.

For a middle same-class target the three directions fit in an acute arc, and either support direction reversed lies between the adjacent bisectors, even at a tie. The resulting projections put both supports within $(D^2-d^2)/(\sqrt2d)$ of the pin, yet they are separated by $2D\sin(\omega/2)$. Contradiction follows by $j^2\omega=O(c^2)$, not a false uniform little-oh. The U incidence lemma uses $g^2 E=O(j^4\omega^2)=O(1)$. Low targets at irregular pins are now charged by (III). All remaining exceptional pairs have one regular target and opposite pin in a set of size $O(j\Delta)$, so the four-target bound applies. Lower counts use actual targets even if they lack a deep regular neighborhood. Restriction to two good ends gives the matching upper counts. Reducing c again gives the claimed rarity.

For $j=o(n)$ on the odd ring family, first subunit ranks have types double, single, single, then repeated single/double/single, in units of k. Thus every indicated window through rank j contains both multiplicity choices; in particular ranks 3 and 4 suffice for $j=4,5,6$. Inserting at most three sites opposite consecutive rays can be done with strictly positive distinct perturbations for each finite n: at zero shift only the chosen farthest point reaches the target level. Mutual angles $2\omega$ or $4\omega$ and the minimum odd opposite-ray offset $\omega$ exclude short ties. The patch has a fixed margin. The rank shift, single-occurrence example and $O(1)$ multiplicity errors all follow. The universal limit spectrum is for $4\le j=o(\sqrt n)$ with $\Delta=O(\sqrt n)$, not the larger construction range.

## Replay and independent diagnostics

The supplied checker passed byte-identical cold replay under python3 -IB. Its integer fan, chord enlargement, progression bins, interval cosine and insertion probes are finite diagnostics, not the asymptotic proof. My separate independent script checks 581,592 pin cases with 6,016 repeated low targets and five full-low failures of the rejected implication, plus 14,240 full directed starts across 4,888 groups in distant lattice patches. The latter use an exact tangent comparison and large separation to include the actual terminal sector inside a verified narrow sector. There are 1,284 rejected orientations, 10,144 walks of depth above one, and 3,880 groups with multiple paid levels.

* incidences.py e4d6025b035a12dc67fa96316c82236d07539dedad3b4857050d799a542f1787
* replay.txt b7284788101d3f71c92c561fbe0e4ac242542080cd5115fa25b5a5ae3dd82721

Signed: Discovery-lane internal referee, 2026-12-13 UTC, with the separate-review qualification above.
