# Independent proof audit: exact even runner-up

**PASS.** Internal reconstruction and exact finite model tests, not external peer review or formal verification. Scope: fixed even unit-pair excess λ≥4, cardinality free, maximum diameter strictly below the top value for that excess, normalized second-largest distinct distance one.

SHA-256:

* 1896 theorem 2a58d9d21ef205544028193c1f45e3b448fcfa880d1149ee1619b102ca93d78c
* 1893 theorem 5d125ccfb8308d291df31302279e4b4f55e76fd9012b4373e821bde3c8cd3c0e
* 1882 theorem 3961d2c6cb7a08627dc98fc9dec5822b9d1e971e676f09a62ce3e7b8a4aef949

## Reduction and coordinates

The previously checked bounds on twisted jump words in 1893 apply. In the open interval of angular parameters λ+1<W<λ+2, zero simultaneous jumps are excluded. At least three simultaneous jumps, or two and positive v, cost an extra 3·2(√2−1)>2. Two and v=0 force λ=4, and their angle sum is at least 4 acos(1/D); equality at √2 leaves no single jump. In that case there are just two disjoint diameters and four unit cross legs, hence a square. One simultaneous jump forces v=λ−2 and u=q=0, all possible active slots filled. The alternating run is of odd length, so the last entry has even path-index d first, d−1 second. The cross legs are exactly (0,d) and (1,d−1), not those from an odd path.

Adjacent single gaps are strictly below π/3 because there is no diameter triangle on the spanning path. Equal length-three chords imply alternation A,B by strict decrease of their squared-length function in each argument. The local half-sum and product estimates of 1882 give x=(A+B)/2≥g and A>3g²/π. Subtract the simultaneous gap, strictly more than 2√2g, from the full budget to obtain (d−2)x<π−2√2g−A. The displayed inequality in d proving x<π/d holds already at d=4; for d≥6, 2√2d/(d+2)>2 suffices. With q=exp(2ix), the two progressions rotate by q. Their radius-vector quotient (q−exp(iA))/(1−exp(iA)) is −exp(ix)sin(B/2)/sin(A/2), giving the claimed common center and relative signs. Chords within the two progressions give U,V. The difference of adjacent and three-step squared lengths is 2UV(cos x−cos 3x), giving the stated D* formula.

## Existence, uniqueness and strict lower comparison

For d=4, the left side of (1) equals the square of the stated positive decreasing ratio. The corresponding root satisfies 32 cos⁴x−24 cos²x+1=0 with cos²x=(3+√7)/8. The diameter is √2, strictly between H(6) and H(5). For d≥6 both U and V decrease, cos 3x is nonnegative and decreasing. For p and w as in the proof, 2p=cos x+cos w. Summing the horizontal and vertical components in (3) gives 1 and −sin x/(2p), verifying that identity. At the lower endpoint w=3x, and at x₁=π/(d+1) we have w=2x, 2p>1 and cos 2x−cos 3x>sin²x. Thus the root is unique and lies strictly between x₀=π/(d+2) and x₁.

At the root, cos w−cos 3x=sin²x/(2p). Substitution gives p−cos²(3x/2)=(1−cos x)(1−cos w)/(4p). The gain p₀−cos²(3x/2) is at least (3/2)sin(3x₀)(x−x₀), and the gain in the ratio sin(2x)sin x/[sin(2x₀)sin x₀] over one is at least cos x·(x−x₀)/sin x. Using (d+2)(x−x₀)≥sin²x/[2p sin(3x)] gives exactly the sufficient inequality (4). Its left side is smaller than 5π²/[2(d+1)²], the right side at least [3/(d+2)+16/(15π)](d+1)/(d+2). Even using π≤22/7 the two bounds are separated at d=6, and multiplying by (d+1)² makes the latter increasing. The identity H(d+2)²−1=sin(2x₀)sin x₀/p₀ completes the strict lower comparison. This is needed to justify restricting the original reduction to the open interval.

## Feasible endpoints and inactive sites

Both radii lie in (0,1); even at d=4 the smaller controlling angle (l−1)x is strictly above π/6. The parity arcs span less than π, so each contributes precisely its one endpoint unit chord. Opposite parities have strictly decreasing distance with index difference: exactly d diameter edges and d−2 additional unit edges. Thus every endpoint is forced active and all others must lie in K.

The origin is interior. A pair at distance at least one in K would give a pair at distance one there by convexity; neither center can coincide with an active endpoint because of its diameter mate. On each closed side the lens excluding its two centers has all pair distances strictly below one. Hence the path plus its closing unit chord, an odd cycle, cannot fit. This proves diam(K)<1, and the same contradiction uses a triangle of square vertices. For the path, the radial point on the segment to each intermediate vertex is strictly inside that vertex's parity disks by interpolation and tight at precisely the two flanking vertices by strict angular monotonicity. All defining circles thus contribute positive arcs, including the two odd-index vertices at d=4. Their intersections with all disks are connected because they intersect short arcs, and no center pair is tangent since its distance lies in (0,2). Positive arcs cover a simple closed boundary, meeting only at ends, so triple contact is impossible and exactly one junction occurs per center. For the square symmetry gives the same full participation.

Path excess is j−1−t, square excess j−t. Thus all junctions and no interior sites are necessary and sufficient in both cases, with arbitrary distinct additional boundary singles. The realized path cannot be the regular cycle required at equality in 1882. Consequently D*<H(d+1), completing the other strict comparison. All alternative cases with smaller W have therefore been accounted for.

## Exact finite check

Run python3 -IB independent.py. With z/Q=cos x, Q=2^72, the scaled Chebyshev recurrence for sin(jx)/sin x permits exact sign bisection of the root polynomial. Brackets for cos(π/k) use the largest such zero, between 1−6/k² and one. Positive monotonicity of the shorter factors follows from their root factorization to the right of all zeros. At every even d=4,…,124 the bracket width is at most 2⁻⁷², the two radius and two squared-diameter inequalities hold with interval separation, and the parity counts give 3,904 diameter, 3,904 unit and 156,892 remaining pairs in total. The finite tests do not replace the uniqueness, realization or classification arguments.
