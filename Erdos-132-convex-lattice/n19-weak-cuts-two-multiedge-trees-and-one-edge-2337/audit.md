# Independent audit of the two multiedge trees and one edge at nineteen sites

**PASS for the exact 2337 source below.** This is internal nonauthor review, not external peer review or formal verification. I did not contribute private code or arguments to 2337. My earlier independent review of public 2334 shares its prerequisites; here I reconstructed the two new incidence readings and both interval charts, adapting my own independent 2334 arithmetic, palette and circle-capacity code. No reliance on a two-component result outside the explicitly cited public structural lemma or on unpublished inputs.

SHA-256 in alphabetic concatenation order:

    ca.cpp       9fa943ea802405208e1544df248d38100affc7aaf30f24b675acb54634e5699f
    ca.txt       8e630b755aa6b175586c998a011e09b756bb89ed6f5b510f6b3cea9b73ca92e1
    cc.cpp       41bb6cb24bf71e30d87d4c00cf43eafef23b0443e4f900142f639cd44bc2e20a
    cc.txt       32deeb8dc0ae9352852e6337bf6c112d3993166256c123108705e17d01c6bdcd
    grid.hpp     8a9b1bb07bd906dabdb7f624b820e5e38b3523e12dac9a944be9c33c585b2093
    theorem.md   412019e1ef756ef23d736dbcb46d2efc5ee3c7493d1841b0c58093bd9171ee6c
    aggregate    3fd9c0fd727cc15f98572529a57264a436ba9ac8e2a26d575cb797f064153a8e

Both original C++20 replays matched the supplied output byte for byte, both under GCC -O3 and with undefined-behavior sanitization. The extra trailing newline of grid.hpp belongs to the signed files.

## Reduction and literal contacts

I checked the hypotheses against main at de38f7ce163c33936097d8cb6f4ae0a9c05ab3b9. Failure of the two-rare assertion on this forest makes every nondiameter rank rich. At most seven lows can be present, 1319 permits the upward factor two and prepending halvings gives the stated lower bound. The full weak minimum condition includes equality. Only the structural implication for one edge and two other blocks from 2334 §§3–4 is needed, not its conclusion for at least three multiedge blocks. The paths of two or three edges give precisely the three short cases covered by 2172, 2180 and 2183, which all allow the isolated points and cuts. Otherwise the nonstar bound in 2334 §1 applies.

* Every vacancy touches either the long path or the single edge; at the latter any vacancy has the other neighbor occupied. Thus all vacancies are A₂. Distinct actual doubles account for two points each, with no missing terminal arm at any occupied jump. On subtracting the original actives and these selections the excess number of cut sites over two per occupied jump is bounded by nine minus the sum of the two path lengths. This gives exactly the nine listed length pairs.
* With one occupied neighbor, reversal chooses it before the edge. The last cell in the two lists really is last-last by coordinatewise monotonicity and coverage. Interchanging chains takes the unit leg to WS. Opposite arms and the actual two doubles leave 18 lows among eight, including all four pairs to the next diameter from the cut pair. The extra sites of a longer cut list contribute no new unit in these slots.
* With both neighbors occupied, four nonsingleton adjacent shores alone would cost at least four extra sites, impossible even if the third jump is occupied. Any singleton can be put at T by reversal and chain exchange; its mate Z is the last before W. The first after W is N, paired to the first after R, namely S. The original preceding edge AB supplies AT at the singleton; A is not a support at the other jump. The original unmarked leg AR and same-chain AW are low, as are all cross-gap pairs of the two cuts. There are exactly thirteen required lows among the seven; B is a further site only, not an extra rank restriction on pairs between the other unknown sites.
* A path of at least four edges has disjoint terminal edges with no other diameter among their four endpoints. Adding an edge from the other path and the single edge keeps the matching induced. The two cuts cross each other and all diameters by 1960. One positive traversal of the selected endpoints starting at W contains the single edge's first end, the right cut's first end, the three other chosen diameters' first ends, the left cut's first end and then the opposite ends in the same order. Pairwise positive determinants for the corresponding directions show this is also their projective order. Thus neither the projective seam nor picking a different edge in the other path can put the cuts together. Four gaps pay at least χ and two at least 2ψ by the exchanged-head bounds. At p=1/8 the cosine of χ+ψ is strictly below 61/90 by replacing the radical by 14/5; 61/90 is below 1/√2. Both angles increase, so even the endpoint is excluded. The numerical chart keeps the endpoint conservatively.

## Coordinates and enclosure checks

The side WZ has unit direction E with $r\cdot E=(z+p/z)/2$. Since $W,R,Z$ are positively oriented, $E$ has positive perpendicular coefficient in the $r,\mathcal Jr$ basis. Its numerator has square $D^2-(z+p/z)^2/4=1-(z-p/z)^2/4$. The triple $W,T,Z$ chooses the negative quarter-turn at the midpoint of WZ; resolving $r$ in the $E,\mathcal JE$ basis gives the stated RT square. The weak condition bounds $p/z$ by $z+\sqrt3$, not one. Multiplication by $z$ gives the second radicand exactly.

For C–A₂, Ptolemy gives $p<ab$ strictly from the missing unit leg. In the SW frame subtraction of squares gives the first coordinates and the cyclic order gives positive heights at N and R. The discarded X branch has horizontal coordinate at least 3/2 since $|i|\le1/2$ and $F(a),g\ge\sqrt3/2$. Reflection gives Y. I obtain $g-F(a)=(a/2-i)(a/2+i)/(g+F(a))$, so the rationalized small X coordinates used by the checker agree with the unit intersection. Also $XW=SY=1$ gives $XY^2=1-2X\cdot(Y-W)$, and expanding $NR^2$ gives the two stated cross terms with opposite signs. There are eight base lows and ten arm lows. The second coordinate range is closed including $u=0,1$.

For C–C, the second wing is the reflection of the first formula, with its own side length. The projection of T onto WR and its nonpositive ordinate follow from $WT=1$ and the positive triple $W,T,R$. Ptolemy gives $D^2\le AW\cdot BR+AR\cdot BW\le \rho+1$. The positive triples from W put both A and Z on the positive perpendicular branch of their unit circle through W at T. The determinant for $W,A,Z$ has the sign of $\rho F(z)-zF(\rho)$, forcing $\rho>z$ and giving the stated chord by the half-angle difference. Thus the truncated lower endpoint for the $\rho$ axis never drops a true site. For the actual terminal mate B, $BT\le1$ implies a turn with cosine at least $D/2$ from $T-A$, so the closed sine-half-angle interval and both signs suffice. Each of the six remaining mate pairs may be unit; the calculation requires a low slot only if one is outside the squared enclosure. This mate is one of the twelve possible sites beyond the seven, not a thirteenth required place.

Both searches use closed child boxes and reject via an axis only after both halves fail. The primary cap is never hit unresolved. Products have enough signed bits, square roots use exact integer correction and outward rounding, radicands are intersected with nonnegativity, denominators satisfy the asserted positive bounds and joins retain equality. The strictly disjoint rank constraints require the specified number of steps in squared ratios, including the final mandatory step to one. Seven distinct lows and the two top squares exhaust the list; with six, at most one low is missing. Known pairs use both circle signs, the equal missing pair uses the perpendicular bisector, and three missing anchor radii allow at most the circumcenter. At each additional site all compulsory or definitely unlisted squares meet one common missing interval. A merged rectangle with diagonal strictly below $1/128$ cannot contain two sites. The targets are eleven for C–A₂ and twelve for C–C. No arbitrary pairwise condition on further sites is imposed.

## Independent diagnostics

Run GCC C++20 with assertions:

    g++ -O3 -std=c++20 -Wall independent.cpp -o independent
    ./independent
    python3 -IB roles.py

Compare the combined output with independent.txt. The [incidence diagnostic](roles.py) constructs both alternating path words, the wrap and arms, all connected shore words within the space bound and either missing leg at every vacancy. It checks 5,680 C–A₂ readings and 8,256 singleton choices over 3,124 two-occupied-neighbor masks. Exactly 192 masks have only one available adjacent singleton. All 20,032 projective order checks preserve the intervening single edge and the other three diameters.

The [separate interval diagnostic](independent.cpp) uses a $2^{-40}$ grid, direct signed interval division, a rationalized minimum, rank propagation in left-end order and reverse greedy label selection. It uses different anchor order, no merging at seven low labels and a stricter square-merge rule at six. It runs an extra axis bisection and tests the mate by **tangent** of the half angle in $[0,3/5]$ and both signs, including a separate cosine evaluation for BT. C–A₂ ends after 46,089 primary visits at depth eight without needing a capacity call. C–C ends after 390,097 primary visits at depth eleven with 56,537 mate tests. Neither chart has an unresolved box.

This verifies the scoped two-rare-distance conclusion, not a specific later rank or a solution for all nineteen-point sets.
