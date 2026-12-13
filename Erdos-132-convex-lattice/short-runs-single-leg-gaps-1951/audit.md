# 1951 independent analytic audit — PASS

Target short1951/theorem.md SHA-256
73135593482be608582455563b44dc8cd51aa1ee1501f3f3ac13defd53b61a47.
I checked the transfer against adj1946/theorem.md
785a7a3e2b3d262e60e4b34e9ed67d1c238b7f452c57e21ab19bacd82e435d8a
and sep1939/theorem.md
6e26b0848a90b851e705b11c4cc85a938d20eecbb508d059ca97c210f3ad569c.
This is an internal proof review, not external peer review or formalization.

1. The one-retained-leg local geometry and chamber decomposition in
   1946 and the full-jump lemma of 1939 only depend on the indicated
   jumps. No assumption that the rest of the cycle is full is needed
   except for the separate circumradius criterion, whose conclusion is
   an explicit hypothesis of 1951. A shared vertex is between exactly
   two successive deficient jumps. For a proposed single–single edge
   across a missing leg, the support at its exterior end would be
   good (missing the leg itself, not its mate's leg). Thus the 1946
   inventory is unchanged, including its split-charge case and the
   two incident doubled special groups. Each retained-leg special
   group has at most one edge by the product comparison; a minimum
   angle rather than an arbitrary selected single is necessary.
2. Reconstructed the full receipts separately: at a clean vertex
   receiving one or two the 1939 argument bounds ordinary cost by
   S+1 or S. At an exterior vertex a receipt selects X1,Z1; when
   UQ=d, the two arcs are populated, a next chord or junction flank
   is impossible, bad singles do not tie, and good singles have at
   most one active pair by the receipt threshold. For adjacency,
   UX1 is beyond UQ since its angle with UP is >60 degrees whereas
   angle PUQ<60 degrees. Hence X1Z0<X1Z1 by U-circle order,
   and all other T-arc sites are closer than X1 to Z1, as in 1939.
   Thus the stronger ordinary cap S holds before paying this receipt.
   This leaves a genuine unused unit after any assignment, even if a
   separator is just one full jump.
3. At an exterior demand UQ=d without a receipt, a T-single rules
   out next chords. With both arcs populated it cannot tie; if U has
   a single then adjacency is forbidden (including the enlarged
   adjacency, which would require Z1 to be the sole U-site).
   Otherwise one adjacency is available, giving at most S+1.
   With T-singles absent, X0 is forced. P'Q is below UQ by active
   order and the other next chord excludes X0. For both arcs
   populated, no mixed junction contributes. A U-single precludes
   X1Z0 by the two-arc extremality condition. To check X0Z1, put
   r=UX0≤d. Then r²+d²−rd≤d²<1 proves angle X0UQ>60 degrees,
   while UP=1 and PQ≤d imply angle PUQ<60 degrees. The two
   rays UP and UX0 are on the same side of UT opposite UQ.
   Therefore UX0 extends beyond UP, so X0Z1 is the strict minimum
   distance to the U-arc, impossible at d with any other site present.
4. With that opposite arc empty the last possible saturation needs
   X1Q=d. I obtain the following independent calculation. The lower
   bound for cos(PUX0) is (r²+δ)/(2r), and cos(QUX0)=(r²−δ)/(2rd),
   where δ=1−d². Their difference is at least
   (1+d)δ/(2rd)−(1−d)r/(2d), decreasing in r>0. At r=d the
   difference minus 3δ/4 is
   δ(1−d)(3d²+6d+2)/(4d²(1+d)), strictly positive. Lipschitz
   continuity of cosine in radians then gives angle PUQ>3δ/4.
   If X1Q=d, set w=UX1≤d. The ray UX1 extends beyond UQ as
   in step 2. Subtracting the angle at U of the triangle with legs
   d,w and opposite d from acos(w/2) gives precisely
   asin(w/(2d))−asin(w/2). The derivative is at most 2/√3
   throughout the interval, giving an upper bound
   w(1−d)/(d√3)≤(1−d)/√3<3δ/4. Thus saturation is excluded.
5. No endpoint double use: a deficient run of length 1 has two
   exterior ends and needs at most one, length 2 has two distinct
   exterior ends and each edge can use its own. The cyclic seam
   interchanges mate labels but not those endpoints. No shared
   vertex is required to pay. Summing gives μ(d)≤a+s+e+2t, and
   j≥t+e+1 reduces this to n−1. The proof does not include
   three consecutive deficiencies, missing both legs or a failure
   of the stated interior contact premise without another argument.
