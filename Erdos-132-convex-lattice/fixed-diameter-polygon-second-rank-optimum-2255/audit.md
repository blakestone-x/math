# Independent nonauthor review of 2255

**PASS** for the fixed A, D and prescribed second length M optimization, not a claim about optimizing over A or about other ranks.

Reviewed SHA-256 (file contents):
- theorem.md bc4baf428d5705f45a1ec4b6d8b673f678ad67ee1925b51f0c49f3bd080bc191
- verify.py 8f49943255d33b5b5c18d9c3d87be65e1eae612503875584a3c1ed136353178d
- replay.txt a1cf1aef282fb4c215dc2c7e677a01b1ba4a894bcaf4e13f74890c63e404d8a9
- concatenating replay.txt, theorem.md, verify.py gives 67b2fd2d86614ab4dedc4107332fa3eac5268246936a1cf2eba2330e79886afc.

## Geometry

The M-to-D open interval must be tested on A first; no requirement to reach M can manufacture a missing diameter or an endpoint. Empty K and f=0 do not use the positive-arc count. A singleton has at least one tight disk, contributes exactly its active contacts for f=1 and has no room for f>1. For two sites the two-circle case has corners at separation sqrt(4M²−D²), giving the asserted strict/equal/absent split inclusive at D=sqrt(3)M, with singleton at 2M.

For M≤s<D in the positive-interior case, the middle of three tight directions has angular gaps α,β≤π/3: adjacent chords are strictly smaller than the extreme chord by the open semicircle and so are at most M. The opposite ray from the junction to the middle site's mate has angular displacement in [−α/2,β/2]. Angles to both outer rays from it are at most π/2; even an endpoint equality gives distances strictly above s because the junction is not the mate. All three would then lie on a second distinct circle. This excludes the otherwise problematic disappearing/singleton active arcs and makes the strict visible-center witness open and closed in the radius parameter. Near D the perturbed mate makes the extreme strictly farthest since cos γ+sin γ>1 at all other mate offsets. Conversely strict inner fan sites are excluded by short-arc clipping. Neither this reasoning nor the disjoint-spoke test for an inner leaf assumes a forest.

The projection argument places an interior K point in the relative interior of the old hull after perturbation. A point in a side line must be strictly between its old ends by strict exposure, so is strictly within M of every K point. Each pair at least M apart supplies two exposed insertions crossing every diameter. A second possible opposite gap for a fixed gap leaves an intervening nonempty block with no mate. A tight contact out of the two facing ends would skip a disjoint diameter. Thus the possible qualifying corner in each cap is unique (the other two-circle intersection is on the wrong side), including the two-site orientation. Over a closed cap, base, interior, and a smooth maximum are all impossible: in the smooth case the center would lie on a segment contained in K. Maximizing successively gives the two **strict** improvements unless the original pair already used those corners. This certifies the matching and separation of different matched opportunities; no uniqueness of all corners within a cap was assumed.

## Upper bound and realizability

In a used pair the participating cuts form a product-order chain, so at most m−1 edges on m participants. The start and end facing sites may be used at most once per group: in the indicated four-site cyclic order the two proposed segments would be noncrossing sides and their diagonals are both at most M. At strict excess at most one corner is usable, giving local excess ≤min(m,3). At equality only both corners qualify, giving excess three for two. The uniqueness of the cap maximum prevents an unused extra qualifying corner in a used pair. Unused single corners contribute at most one excess. This gives both independent global ceilings, including f odd.

For each strict pair the opposite boundary arc contains two points at the required distance by continuity on either side of the qualifying corner, starting at strict base endpoints. Neither is another corner; their mutual separation is strictly below M, and contacts with another chosen cap pair or an unmatched corner cannot reach M. Taking equality pairs first, then strict triples corner-first and individual remaining corners realizes every prefix through T+v; beyond, compact strictness in a base-endpoint neighborhood, or the absence of any pair reaching M in K, permits arbitrarily many distinct single-contact additions. Each positive prefix attains M; all new-site distances stay below D.

## Checks

Cold Python/SymPy replay matched byte-for-byte, including the mixed rectangle through f=13, the two loaded stars, the small triangle, and the 53,163 discrete optimization checks. The separate independent.py uses integer signs for adjacent and opposite corner distances on rational rectangles and direct product enumeration instead of the author's dynamic program. See independent.txt for 39,612 rectangle tests (14 mixed strict/equality) and 2,117 capacity cases. These are supplemental, not the general proof.