# A quantitative missing-shadow bound for minimum five-set covers

Let H be a minimum family of 4-sets covering every 5-set of an m-point set. Let M consist of the triples belonging to no edge of H. Then for all sufficiently large m,
\[
 |M| < (2/9-1/10000)\binom m3.
\]
Consequently, using the pair repair from 4261, five-token domination on K_{2,m} is at most T(m,5,4)+T(m,4,3)+((1-t4)(1/9-1/20000)+o(1)) binom(m,3), where t4 is the limiting density of the triple cover. This quantifies the previous non-effective shadow gap but does not close the second-order coefficient or establish compatibility.

Proof. If false, take a sequence of minimum H with m→∞ and offending shadows, and pass to subsequences of all bounded normalized statistics used below. Delete at most binom(m,2) triples from M to get a cancellative family M' by 4271 (all but O(m²) triples); let y and x denote the limits of 6|M'|/m³ and 2|∂M'|/m², respectively. Thus y≥2/9−ε with ε=1/10000. Liu, arXiv:1912.11917, Theorem 1.3 inequality (2), gives y≤x(1−x), so x≤2/3+3ε: for x≥2/3, x(1−x)≤2/9−(x−2/3)/3. In particular x>0 since y>0.

Writing d(uv)=|{w:uvw∈M'}|, the average over edges abc∈M' of d(ab)+d(ac)+d(bc) is Σ d(uv)²/|M'|≥9|M'|/|∂M'|. Fix an edge attaining or exceeding that average at each m. The three sets N(ab), N(ac), N(bc) are disjoint: a common vertex w in N(ab) and N(ac) would give abw,acw,abc violating cancellativity. Each set is independent in the shadow, because two vertices u,v of N(ab) give abu,abv whose symmetric difference {u,v} may not be contained in a third edge. Name these sets A,B,C. Thus every M' edge entirely in A∪B∪C is transversal. Normalize the sizes by m and pass to limiting a,b,c, with d=a+b+c≥3y/x≥1−9ε (since 3y/(2/3+3ε)≥1−9ε). Every link in a cancellative triple graph is triangle-free (three link edges xy,xz,yz would give a cancellative violation). Hence the number of M' edges using the exterior is ≤(m−|A∪B∪C|)m²/4 by Mantel. If D is the limiting number of absent A×B×C transversals divided by m³, then
D≤1/27−y/6+(1−d)/4≤1/60000+9/40000<1/4000.
Also abc≥y/6−(1−d)/4>0.03678. Every part is bigger than .30: if some a≤.30 then abc≤a(1−a)²/4≤.30*.70²/4=.03675. The last function increases on [0,1/3]. Every part is at most .40 because d≤1.

Count forced H edges of disjoint types. First, if an AABB quartet is absent from H, each extension by a C vertex has an absent M' transversal; otherwise all other facets are forbidden by M'. Each absent transversal witnesses at most (|A|−1)(|B|−1) such extended quartets. So the limiting H density from all 2+2 types is at least
6Σ a²b² −24D Σ ab/c ≥ 18(abc)^(4/3) −24D/(.9) > .213.
The sums are over the three unordered pairs, each with its remaining part c. AM–GM proves the first term and Σab≤1/3 the second; for the numerical bound use (abc)^(1/3)>.3325 since .3325³<.03678; the resulting bound is 18(.3325)^4−24/(4000·.9)>.213.

Second, for each triple U⊆A let b_U, c_U be the numbers of unselected U+b and U+c. If both are unselected then at least one transversal {u,b,c} for u∈U is absent from M': otherwise each other facet of the 5-set contains an M' triple. Consequently Σ_U b_U c_U≤D_m binom(|A|−1,2), with D_m the unnormalized missing transversal count. Using b_U+c_U≤max(|B|,|C|)+sqrt(b_U c_U) and Cauchy–Schwarz, the H edges of types AAAB and AAAC number at least binom(|A|,3) min(|B|,|C|)−sqrt(binom(|A|,3) binom(|A|−1,2)D_m). Sum over the three parts. Their normalized contribution is at least
4Σ a³ min(b,c) −24 sqrt(D/12) Σ a^(5/2) ≥4(.30)d³/9 −24 sqrt(D/12)(.40)^(3/2) > .104.
Here Σa³≥d³/9 by convexity and Σa^(5/2)≤(.40)^(3/2) since Σa≤1. For the last rational check, d≥.999, first term >.1329 and error <.028 (squaring gives 24²(.4)³/(48000)=.000768<.028²). The two disjoint contributions sum to >.317, impossible given Giraud’s upper density 5/16=.3125 for minimum H (Sidorenko arXiv:2009.12955 §2). This proves the asserted eventual bound by contradiction.

The proof supplies a structural method: for each shadow with positive density the sizes of the three independent anchor neighborhoods are controlled by its edge-to-shadow ratio, and explicit missing-transversal counting forces a lower bound on the four-cover. No threshold m_0 evaluated. Primary comparison: Benítez-Bobadilla et al. arXiv:2611.15124v1 §3.2, Suvagiya arXiv:2612.00048v1 §2, Liu arXiv:1912.11917, Sidorenko arXiv:2009.12955, and repository 4261/4265/4271, checked Dec 21, 2026. Novelty claim not asserted beyond different explicit constant here.

A separate internal audit checked Liu’s bound, both charging arguments, the numerical threshold with .3325, the distinction between all sufficiently large orders and a stated finite cutoff, and the corollary using [4261](../five-token-shadow-upper-4261/theorem.md). No external peer review.
