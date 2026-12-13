# Independent audit: P5 + P3, weak gap with a cut

**PASS for 2300** as stated, including $m=w$. This is an internal proof and interval-certificate review, not external peer review or formal verification. It is a case theorem, not an unrestricted rare-distance assertion.

Exact SHA-256 pins:

    theorem.md d57c1334f35a08f486041ce5ed43b5c99913414bc2c061c60bdbb63ae51f4d68
    verify.py  042c61d63257a404575a2bc09c4de157f1cbba36e863efdee774a05a294d96df
    replay.txt 3be946f2fde79c0e8d9c534bd677361dc2fd26b8211abdf0207f0c88ff548861

Alphabetical concatenation: 6efe1108667e86ae2771701d885da9b9d01801848d26bf60a96b2d8cbc3fd5a3. The author's replay matched byte for byte.

## Discrete and rank checks

* The diameter has six pairs; there can be at most eight other lengths, including one. The upward ratio bound at each rich lower length in 1319 thus gives $m\ge 2^{-7}$. The three disjoint edges $04,25,36$ have no extra diameter on their six endpoints, so exchanging heads at the smallest projective direction gap indeed gives $\sqrt3 D\le 2$.
* I separately scanned all $8!$ linear readings with rotation retained. Exactly 64 pass the diameter crossing test, all in the claimed symmetry orbit. Each yields the six possibly active marks after the corresponding relabeling, four seams, two cut placements, and just the ends of the opposite gap as possible active supports of each cut endpoint. Across all 128 cut placements, deleting either possible short leaf and directly looking for directed traversals of the seven remaining active letters gives a unique fit to the required diameter, mark and double lists. Both omitted leaves occur 64 times.
* The abstract degree bound 1030 needs a second inactive site, available here. The interpolation in §2 makes each active disk constraint genuinely visible; at a double the two tight positive arcs have consecutive active centers and the normal turn selects the left intersection. Every seam span is strictly below one, so its pivot displacement is strictly below $w$, even at the closed threshold. A unit from a non-cut double to a support is disjoint from each cut: both supports must lie across that cut. This rules out the occupied gap slots.
* The crossing and first/last arm requirements in 1960 apply on the original set. Each occupied jump contributes at most its combined shore size minus one cuts and at most four arms. For $r$ occupied jumps and $o$ ordinary doubles the unit excess over nineteen is at most $r+o-2$, with $o\le4-2r$. Reaching one forces $r=1,o=2$, all arms, all four marks and all remaining inactive sites supported. The two selected ordinary junctions have no additional unit partners, even one another. Thus all 23 residual pairs in the nine-site chart are **actual original** low pairs, not ranks recomputed in a deleted set. No local ten-isolate claim or strict-gap input enters.

## Reflections and interval coverage

Both $45$ and $34$ are supporting sides in the original active polygon after the appropriate reading. In the reflected reading the deleted leaf lies between new $2,3$, **not** on either required side. Distances to the two endpoints determine the same-side reflected partner uniquely, so $yu=zt=p>0$. The orientation signs of $(4,5,0)$ and $(4,3,0)$ are opposite. Solving $A=aU+gJU=bW-fJW$ gives the stated $W$, and the directed gaps $34,70$ give opposite signs on their normal displacements.

The four alternatives for a maximum $x$ cover every positive quadruple of equal products, ties included: its partner is $k=\alpha\beta/x\le\min(\alpha,\beta)$ and every parameter is in $[1/128,1]$. All of the author's clips are supersets of these closed conditions, including the rounded-up upper bound for $p$. Products and positive-denominator quotients use outward integer rounding; signed squares include zero, square-root upper endpoints are enlarged, and subdivision keeps the midpoint twice. The greedy interval test uses strict separation only.

The eight alternative squared-length enclosures are attached respectively to $45,02,34,07,XY,01,0X,4Y$. Indeed in the $W,JW$ frame $A=(b,-f)$, $X=(z/2,-R(z))$, $Y=(z/2,R(t)-f)$, while $01$ has differences $u/2$ and $g-h$ in the $U,JU$ frame. Intervals for the same pair cannot both occur in a disjoint family at a realization. The 23 direct enclosures match the declared low pairs exactly.

## Second certificate

Run **python3 -IB independent.py** and compare to [independent.txt](independent.txt). This separate implementation uses the $W,JW$ frame, $U=(C,-S)$ for the author's two components of $W$, integer centers and radii on a $2^{-46}$ grid, and **one interval per actual low pair**. It substitutes those eight short formulas directly and uses the same long-path chord formula at $12$ as at $01$; the other fourteen come from the rotated coordinates. Products of balls with centers $m,n$ and radii $r,s$ allow $|m|s+|n|r+rs$ plus a rounding allowance after rescaling. Reciprocals use positive denominator endpoints. The disjoint-family scan runs in descending lower-end order. It independently excludes every chart in 168,820 visits and 147,718 excluded leaves through depth twelve. The differing box counts are expected from the rotated frame and enclosures.
