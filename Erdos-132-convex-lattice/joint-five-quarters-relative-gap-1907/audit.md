# Independent referee receipt: uniform relative-gap upper bound (1907)

2026-12-13, internal adversarial reconstruction by the rectangle/verification worker. **PASS**, analytic, diagnostic and scope gates. Not external review. No priority or optimality assertion.

Frozen files in astra-discovery-2130/relative-gap-1890/uniform_v1, SHA-256, in order:

    c4812a13e90918c941f797033fa1016f0e4d8212057352e4733ad499c3f64c39 theorem.md
    e0e0fc376829ad8dbe117b6c4a3c07fcfa3db1d489cb6b6f7bc09c98892ca160 scope.md
    3f6b937729bd8a94f35a9495e1b449b7d2a1a315f7019f53f86dbce30a020c5b verify.py
    abcf0e91e83e8319c405b1832be4ba5cdff593cf895645d50b0bcb5d05350c16 replay.txt

SHA-256 of concatenated bytes 1f941d0e5ce4294a233a90f68b4fd3bcce53537c4cb5e3e9bdab1cd7879fe085. Python 3 -IB isolated replay matched byte for byte (including 170 ties, 96 projection boundaries and 1,323,868 weighted-accounting tests). Separately, independent.py SHA-256 f7afeaa54f5bd1a1029de41deac5947bc1b96a28505fa7583635b2a3428ccb7a constructs 276 and 92 exact rational five-site examples of the matched site with outgoing edge to a U site or a funded single respectively. These tests exercise local cases, not the existence of global equality sequences nor a substitute for proof.

## Inputs and uniformity

The 1878 top-gap bound and active count cover D≥√2 or a≤2 at additive cost 28, regardless of τ, when N>n. Otherwise the 1872 leaf charge on H is applicable at a≥3, D<√2; deleting U does not change either long rank, any active degree, any funded single or cut. Its concluding counts give v+2q≤a and ≤b−l independently. In the separated case m<D−1 the triangle inequality gives equality of diameter-mate sets across every shortest active edge, and no shortest mixed edge. Two active vertices cannot share two mates (radius-D intersections are at distance ≥√3 D); shortest chords on a common mate circle use consecutive leaves in its short arc. This costs ≤L. The complementary 1872 §1 Brass estimate costs b+3u+4, including trivial small layers.

For m≥D−1 the 1890 §§2–3 input really holds through τ=D+1≤3, not just τ≤1; I checked the argument and its signs again. Small nτ gives 3n≤600√(n/τ). Otherwise R=√(nτ)/200≥1, W=Rm, β=τ/100. Tile projection mismatch is O(θW) not O(W) before the two-axis inversion, hence the O(1/τ) bad-tile count since p/θ≤100m. The two convex layers each have O(R) sites per bad tile. Cut and discarded edges cost O(n/R+R/τ); no U-volume bound is needed. The normal mismatch lower bound τ/(8D)>β applies throughout distance 4m. In particular the active-pair leaf conclusion and active-to-unit-neighbor rule apply to every close pair in the tile, not just retained edges. The orientation tilt ≤3β satisfies 3β<τ/(2D); this directs all mixed and A–U edges into A. Shortest outdegree ≤3, and ≤1 to B∪U from B. Bounded n costs an absolute error; no asymptotic lower bound on m enters.

## New incidence proof

A funded X with two active shortest contacts i,j has i,j within 2m, so both are leaves with the common mate P. The radius-D points i,j on the circle at P are symmetric in the radius PX; the positive cosine (D²+1−m²)/(2D) pins the short, not long, midpoint. Every leaf strictly between them is strictly closer to X. Different X cannot use one adjacency twice since their position at radius one on this midpoint ray is forced. Thus at most one excess incidence per leaf adjacency, independent of any A–A use.

A nonsingle mixed endpoint X has all its unit contacts among the mates of i. For Y outside A write r=|i−Y|, w=(i−Y)/r. Expanding |Y−P|² gives w·v_P≥(p+r²)/(2Dr)>0 with equality exactly at unit contact. A double tie puts two distinct normals at the endpoints of the closed allowed arc of width <π; hence exactly the same two extrema for every double tie. At r=m the only feasible direction is the inward bisector, so X is the unique *outside* shortest neighbor of i, even if another shortest edge were discarded. Since i is a nonleaf there is no distinct active site in its own good tile within 4m. This proves both directions of the matching and within-tile separation >2m. Only within-tile separation is needed.

If X points to Y in B then |Y−i|≤2m. Two unit contacts force the same extreme mates, but the distinct unit-circle intersections have spacing ≥√(4−D²)>1≥m. Thus Y is funded and cannot itself be mixed: its only possible active endpoint in the tile is i, which has only X. It cannot be used twice. For Y in U there is likewise at most one such X. In fact no retained active neighbor of Y is possible by the same uniqueness (the proof allows one). From X's unit constraint at P, v·e≤0 and v·e>−sin ξ for e=(Y−X)/m in the open outgoing semicircle. Any forward step d=(T−Y)/m to B∪U obeys v·d≤−v·e≤sin ξ; intersecting the open semicircle with that cosine bound leaves just [π/2−ξ,π/2+ξ), because the direction ξ−π/2 has zero projection. Its width 2ξ≤.18<π/3 forces at most one such step. The spare-slot claim follows.

Finally the local charges sum to L+(s+L)+t+(b−t)+(l−s)+3u. No retained edges are omitted: all A–U are counted by U, and bad tiles have only U–U. From the two bounds on v, N+M≤3n−2a+L−q+error and a≥N−n+u+L+q imply 3N+M≤5n−2u−L−3q+error. The global min bound follows since 4min≤3N+M in this regime. The error is o(n) precisely as nτ→∞ along n→∞. This is a uniform conditional improvement for *specified ranks*, not a new unrestricted optimum, not a sharpness theorem, and not a solution of the two-rare-ranks assertion.
