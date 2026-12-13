# The top diameter ratio at fixed size and fixed positive second-distance excess

For n distinct planar sites let D be the diameter with the
second-largest distinct distance normalized to one. Let λ>0 be
the number of unordered unit pairs minus n. Write

    H(k)=1/(2 cos(π/k)−1),      E(a)=sec(π/a),
    φ=(1+√5)/2,                 L=√(2+√3).

The size n is **fixed** in each assertion. This distinction matters:
a runner-up need not exist even when the maximum is attained.

## The classification

For λ≥4 the feasible sizes are exactly n≥2λ. Write k for the least
odd integer ≥λ and a₀ for the least even integer ≥λ.

* At n=2λ, odd λ admits only D=H(λ). Even λ admits maximum
  E(λ). For λ=4 this is the only value; for even λ≥6 the
  maximum is approached from below at that very size, so
  there is no greatest smaller value.
* At n=2λ+1 the maximum is H(k) and the greatest strictly
  smaller value is E(a₀). If a₀=4 these are the only values;
  if a₀≥6 the second value is approached from below at that
  very size, so there is no third value in decreasing order.
* At n≥2λ+2 the maximum is H(k). Both the maximum and the
  unrestricted-size runner-up are attainable at every such size.

The last assertion imports the [odd](../top-gap-runner-up-odd-excess-1893/theorem.md)
and [even](../top-gap-runner-up-even-excess-1896/theorem.md)
runner-up values; the first two size regimes and all maximum
statements are independent of those refinements.

For the three small excesses the following table gives all
feasible sizes and the sharp upper endpoint, a maximum except
where explicitly noted.

| λ | n | upper endpoint |
|---|---|---|
| 1 | 4 or 5 | √3 |
| 1 | ≥6 | L, not attained |
| 2 | 6 | √2 |
| 2 | ≥7 | φ |
| 3 | 7 | √2 |
| 3 | ≥8 | φ |

We also give a local family of dimension a/2−2 realizing the
accumulation phenomenon for even matching polygons of a≥6
diameter endpoints.

## The first two feasible sizes for λ≥4

Use the notation of the [jump deficit](../second-distance-occupancy-defect-1867/theorem.md)
and the [sharp bound](../sharp-odd-rounded-top-gap-1882/theorem.md).
In particular a is the number of diameter endpoints (active
sites), and at λ≥4 we have a≥3 and at least two other sites.
The structural inequality of the deficit gives

    n−2λ ≥ 3u+2b+2ρ+2q+3t+|2a−n−u+t|.

This requires n≥2λ. For n=2λ or 2λ+1 every nonnegative
integer u,b,ρ,q,t on the right vanishes, and a is one of
floor(n/2), ceil(n/2). The same structural dichotomy as the
deficit's extremal paragraph now holds, even at defect one:
the oriented diameter word cannot mix single and simultaneous
advances (b=0); all singles must alternate (u=0), and all a
possible active unit slots are present (ρ=q=0).

If all advances are single, then a is odd and the diameter graph
is the odd spanning cycle. Since there are a unit pairs within
the active polygon, a≥5 and its second chord rank is one.
By [odd-cycle rigidity](../odd-diameter-cycle-sharp-chord-rigidity-1549/theorem.md)
it is regular, hence D=H(a).

If all advances are simultaneous, then a is even and the diameter
graph is the matching joining opposite vertices. Write f=a/2.
The a active unit slots are precisely both cross legs between
each successive pair of oriented diameters. The positive
successive angular gaps sum to π in a half-period, each at
least 2 acos(1/D) by adding the two directed diameter vectors
and regrouping into the two cross vectors. Therefore

    D ≤ sec(π/a)=E(a).

Equality requires equal gaps and equality in the triangle
inequality for every consecutive pair of cross vectors. The two
unit vectors must coincide, so the two diameters have the same
midpoint. Thus the active polygon is regular. For a=4, even
without equality prescribed, the four unit sides give a rhombus
with equal diagonals, necessarily a square.

## Realizing the size bounds

In the odd model of size a≥5 use the regular polygon with second
chord rank one. As proved in the sharp bound, its closed unit
disk intersection K has diameter below one, with a junctions
and positive arcs between them. Each selected junction adds
two unit pairs, a nonjunction boundary point adds one.

In the regular even model of size a≥4 take circumradius
R=1/(2 cos(π/a)). Opposite pairs have length E(a), the
next chords have length one and multiplicity a, and all
other lengths are smaller. The a junctions of K are on the
rays opposite angular gap midpoints, of radius r solving

    r²+r+R²=1,     0<r<1/2.

Indeed in every direction the farthest vertices are angularly
nearest the opposite ray, so every point in K has radius at
most r. Thus here too K has diameter below one, a junctions,
and intervening positive arcs with one contact each.

In either model take λ junctions and n−a−λ further distinct
nonjunction boundary points whenever a≥λ and n≥a+λ. This
has exactly the prescribed excess. At n=2λ use a=λ, and at
n=2λ+1 use either a=k or a=a₀. The strict comparison
E(a₀)<H(k) follows also from the sharp bound, since its
equality would require the odd regular model, not the even one.

At all n≥2λ+2 the same construction attains H(k). For the
runner-up, the omitted-vertex model of the odd runner-up theorem
or the alternating path of the even runner-up theorem has
λ+1 active vertices and uses all λ+1 unit junctions, allowing
arbitrary further nonjunction boundary points. Thus those
values too are attained at every such size.

## Why the even matching maximum has no next lower value

Fix a=2f≥6. We deform the regular even polygon while keeping
all f matching diameters equal and all 2f cross legs unit.
Represent the plane by complex numbers. Let the real variables
z₀,…,z_(f−1) be small signed midpoint shifts and vary D near
D₀=E(a). Set

    θ_i = 2 acos(√(1−z_i²)/D),
    α₀=0,      α_(i+1)=α_i+θ_i,
    M₀=0,      M_(i+1)=M_i+z_i · i₀ exp(i₀(α_i+θ_i/2)),

where i₀=√(−1) and subscripts i run from 0 to f−1. Impose
three real equations:

    α_f=π,           Re M_f=Im M_f=0.

Then the endpoints

    P_i^±=M_i ± (D/2) exp(i₀ α_i)

close with the pair at f equal to the initial pair reversed.
The two cross lengths from P_i^± to P_(i+1)^∓ are unit:
their squared lengths are

    z_i²+D² cos²(θ_i/2)=1

since the shift is perpendicular to the angular bisector.

At z=0 and D=D₀ these are precisely the regular data,
θ_i=π/f. The first constraint has derivative
2f/(D₀√(D₀²−1))>0 in D, and zero in the z variables.
The midpoint constraint has derivative zero in D and columns

    i₀ exp(i₀(i+1/2)π/f)

in z_i. The first two columns are real-linearly independent.
The implicit function theorem therefore solves locally for
D,z₀,z₁ in terms of z₂,…,z_(f−1), giving f−2 free parameters.
They are genuine shape parameters for the labeled polygons:
the starting midpoint and direction are fixed, and the signed
shifts can be recovered from the midpoint differences. Forgetting
labels and allowing reflections adds only a finite ambiguity.

For nonzero free parameters D<D₀, since each θ_i is at least
2 acos(1/D) and at least one is strictly larger. By continuity
D remains greater than one. The finite other distances among
the endpoints stay strictly below one by their strict gaps
in the original polygon, and the points stay distinct. The
prescribed diameters and unit pairs are thus exactly those
claimed, including across the seam.

The original junctions also persist as distinct contacts.
Each is a transverse intersection of two circles (center
distance strictly between zero and two), strictly within all
other disks. For small perturbation choose the continuous
nearby circle intersection; it retains all strict inequalities.
An optional nonjunction boundary point is continued by
translation with its unique supporting center, preserving
its unit contact and the strict other inequalities. All
chosen extra sites remain distinct and pairwise at distance
strictly below one, because the original finite set of such
pairs had this strict property. Hence the same λ chosen
junctions and zero or one extra single as above work at the
same n. The constructed diameters converge strictly from
below to E(a), proving the two accumulation claims.

## Small excesses

Use the [small-excess theorem](../sharp-small-excess-largest-distance-1884/theorem.md)
and its preliminary estimates. At λ=1, n≤3 is impossible by
the pair count. For n=4,5 the estimates for D>√3 would require
at least the six sites of the three-junction star. Take instead

    (±√3/2,0),     (0,±1/2).

They have five unit pairs and diameter √3. For n=5 add
(1−√3/2,0), at distance one from just the leftmost point
and strictly closer to all others. For n≥6 the three-junction
star with n−6 boundary singles gives the strict supremum L.

For λ≥2 there cannot be only two diameter endpoints or zero
inactive sites, by the cited preliminary estimates. With just
one inactive site we would need λ=2, all a possible active
unit pairs and three unit neighbors of that inactive site.
But the active slot bound e≤a−b−u of the jump argument holds
without any inactive population requirement. Its equality
e=a again forces an alternating odd cycle (regular by rigidity)
or a full matching. Here we need this argument only for n≤6,
so a≤5. A triangle cannot have three active unit pairs, and
the only other possibilities are the square and regular
pentagon. In either, three vertices have circumradius strictly
below one and cannot share a unit neighbor. Thus at λ=2,3
and n≤6 we can assume at least two inactive sites.

Now the deficit requires n≥2λ. For λ=2 and n=4,5 only
a=3 with n=5 is possible, and a three-vertex diameter graph
is a triangle or a star, with λ≤1 by the jump bound (in
the triangle case there are zero active marks and no B).
At n=6, λ=2 leaves a=3 or 4, so a=4. The deficit two is
already consumed by |2a−n|=2, since u=t=0, forcing all active
unit slots and hence the square. Its four vertices and two
junctions attain √2.

At λ=3 and n=6 or 7, a lone inactive site cannot suffice
since it gives λ≤2. Defect zero or one again forces all
active slots and a∈{3,4}. Only the square survives, possible
precisely at n=7 by the balanced-size constraint, with three
junctions. For λ=2 at n≥7 and λ=3 at n≥8 take the regular
pentagon, λ junctions and n−5−λ singles, attaining the sharp
φ bound of the small-excess theorem. This accounts for all
the rows.
