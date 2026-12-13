# The connected path sum at eight and nine edges

Let n distinct points in the plane have largest three distinct
lengths D>1>d after scaling. Write μ for unordered multiplicities,
p=D²−1 and δ=1−d². Suppose their diameter graph is a path of
t=8 or t=9 edges together with any number of isolated vertices.
A cut is a unit pair of isolated vertices. Let ℓ be the number
of connected components of the cuts on their incident sites,
less one, or zero if there are no cuts.

**Theorem.** If δ≤p, then

    μ(1)+μ(d) ≤ 2n+t−2−ℓ.

In particular the conclusion of
[L: the long path account](../connected-long-diameter-path-2196/theorem.md)
extends down to t=8. No richness assumption is imposed and no
second rare distance is inferred. The t=9 example of L §5 has
n=23, multiplicities 9,29,24, ℓ=0 and D>1.084. Thus the sum
is tight there, and the original four-edge scale restriction
would incorrectly omit an attained equality case.

We first give the wider local tests, then check the terminal
and window transfers. In particular **no four-edge matching**
is assumed or extracted in this proof. Use the local references

* [G: split geometry](../low-deficit-single-fan-diameter-2064/geometry.md)
  and [B: its account](../low-deficit-single-fan-diameter-2064/theorem.md);
* [O: the occupied-strip comparisons](../pure-matching-all-cut-pairs-2040/theorem.md);
* [A: shared end panels](../adjacent-diameter-hinge-account-2146/theorem.md),
  [H: the local hinge](../low-deficit-diameter-single-hinge-2094/theorem.md)
  and [R: the linear windows](../path-forest-two-rank-sum-2171/theorem.md).

## 1. Wider four-charge obstruction

Use the local configuration in G §3, with **only**
0<δ≤p≤1/3 in place of its smaller scale. Thus PU=QU=TN=D,
TU=1, with T,P,Q consecutive, U on the opposite row,
and T,P,N,U in convex order. The sides TP,PQ and UN are
at most d, as is TQ. As in G, X=J(T,P) and J=J(P,Q) are
actual junctions, XJ≤d, TJ=XQ=d. We claim that if PN∈{1,d}
there is no W with

    WU=1,    WP≤1,    WX=d,    WN∈{1,d}.

Here the junctions have their actual support-arc orientations,
as checked in §3. We provide the details and a short exact
interval certificate for the full continuous ranges.

Let α_r=acos(r/2) and β=∠XPJ. The P-arc lies inside the
angle TPQ: J lies strictly inside triangle PQU, and the
forward rays PT,PQ at radius one miss the disks of the
mates of T,Q respectively (they pass T,Q). The arc is
connected. Thus in order we have PT,PJ,PX,PQ, by strict
increase of distance to T from the ray PT in this angle.
Here 0<β<π/3 by XJ≤d<1. For r=PT and for r=PQ,
subtraction of the two squared distances from one gives

    δ = 4r sin(β/2) sin(α_r−β/2).

For 0<r<1, the r-dependent factor
r sin(α_r−β/2)=sin(2 asin(r/2)+β/2)−sin(β/2) is strictly
increasing. Hence PT=PQ=b.

Put z=p/(2b), θ=∠TPQ, k=δ/p, A=√(1−b²/4),
H=√(1+p−b²/4). By Ptolemy on T,P,N,U,

    D²≤b·UN+TU·PN≤b+1,   so   0<z≤1/2.

Orient PT horizontally right and Q above it. With ν=0 for
PN=1 and ν=k for PN=d write

    P=(0,0),    T=(b,0),       X=(b/2,A),
    U=(b/2+z,u),               N=(b/2−(1+ν)z,v),
    u=√(1−(b/2−z)²),           v=√(1−b²/4+(1−ν)bz−(1+ν)²z²).

The positive signs follow from the polygon orientation. By
adding the angles TPU and UPQ, and by the seam projection
formula TJ²=1−p+2(H−A)b sin θ in G §3,

    cos θ=((b/2+z)b/2−uH)/(1+p),
    sin θ=((b/2+z)H+ub/2)/(1+p),
    k=1−2b sin θ/(A+H).

Use letters l,r for the slopes

    l=(A−u)/z=(z−b)/(A+u),
    r=(A−v)/[(1+ν)z]=[(1+ν)z−b(1−ν)/(1+ν)]/(A+v).

For W=(ξ,y), subtract WX² from WU² to obtain
ξ=b(1−k)+ly. Substitution into WX²=d² gives

    a y²−2B₀ y+C=0,  a=1+l²,
    B₀=A+lb(k−1/2),   C=k[p−b²(1−k)].

The certificate below verifies strict negativity at y=1,
positive discriminant factor and L₀=B₀+√(B₀²−aC)>0.
Thus WP≤1 forces the smaller root,

    Y=y/b=k[2z−b(1−k)]/L₀.

Finally WN²−WX²=p[(1+ν)q−ν], with

    q = 1−k+(l+r)Y.

The required q is therefore ν/(1+ν) or (ν+k)/(1+ν).
The certificate proves instead

    0<q<k        for ν=0,
    q<k/(1+k)    for ν=k.

**Certificate.** Run `python3 -IB verify.py` and compare
[replay.txt](replay.txt). The [code](verify.py) starts with
the full closed box 0≤b≤1, 0≤z≤1/2 for each of the two
values of ν, using p=2bz. All tested expressions extend
to zero in these variables; no masked division by b, z or
p occurs. An interval is a pair of integer endpoints in
units of 2⁻⁴⁰; products and positive divisions enclose all
endpoint combinations by integer floors and ceilings. Square
roots use integer square root and one upper unit, intersecting
with the nonnegative domain. Subdivision is by two closed
halves including the common boundary, recursing on both;
no depth-limit box is accepted.

Discards require one of p>1/3, k≤0, TQ²=2b²(1−cos θ)>d²,
(2+ν)²z²>d² (the horizontal component of UN alone),
or v²<0 throughout. No equality at an allowed bound is
discarded. The other leaves check the quadratic conditions
and the asserted strict q tests, except that in case ν=0
a normalized lower test is also available. Indeed then r=l.
If z≥b then Y>0 for b,z>0, so q≥1−k>0. For z<b and Y≤0
the same conclusion holds. Otherwise

    1−k ≥ b²(u+H)/[(1+p)(A+H)],
    −2lY ≤ 4kz(b−z)/[(A+u)L₀] ≤ kb²/[(A+u)L₀].

Thus strict positivity follows from the final cross product
in the code. This handles also boxes containing a formal
zero where strict positivity of q itself is not required.
There are 16 and 50 leaves, respectively, with no unresolved
boxes. The argument only uses the original d and unit tests,
not feasibility of a matching outside these four actives.

## 2. Saturated strips at p≤1/3

We need both the one-slot comparison of O §1 and the seam
exclusion at the end of B §5. Use D≤2/√3<1.155,
σ=D−1. For O §1's saturated strip, the two lists each
have one member, called X,Y there, all four arms are one
and both legs d. In the notation of that section

    x=PX,   y=UY,   0<x,y<.52,   √3 xy<p≤2xy,   p−δ=x²y².

These follow from the isosceles trapezoid and the two exterior
corners at separation one: its half-base angles are <π/6 since
the base lengths are ≤d<1. In particular δ>p/D by
x²y²<p²/3 and D(D+1)<3.

The computation of O for a possible slot P→X writes
P=(0,0), U=(D,0), X=(u,v) with v>√5 x/3, and W=(w,z)
with PW=1, XW=d, UW≤1, w≥D/2. The v bound uses only
x,y<.52 and p>√3 xy, as there. The radial step has squared
distance from X greater than d² by δ>p/D, so z>0.
The identity is

    2vz= δ−p/D + x²σ/D + (p+x²)(1−w)/D.

As in O, δ−p/D≤p²/4. If z≥p, using (1−w)/z<1/√3
and p≤1.04x bounds the right side by
(.26+.26+1.56/√3)xz < 2√5 xz/3. Thus z<p. If z≥p/2
we now have (1−w)/z=z/(1+w)<1/5 since p≤1/3, giving
instead (.52+.52+1.56/5)xz < 2√5 xz/3. Hence z<p/2.

A simultaneous U→Y position Z reflects this estimate.
As in O the two acute tilts give WZ²≥(2−D)²>d².
Their cosines exceed √(1−p²/4)>D/2, and therefore

    WZ² < (2−D)²+p² < 1,

since p²/σ=p(D+1)<2−σ. This excludes the two simultaneous
slots. The reflected end is identical.

For the seam-flank exception in B §5 use its seam frame with
pivot height H and seam height H₀, b₁=PM, b₂=UN in B's
notation. Were MJ=d then

    0<M_y=(p−δ)(H+H₀)/(2p)<.36p,
    M_y < (2.155/2)·.52 b₁/√3 < .33 b₁.

Indeed H≤D, H₀≤1 and b₁,b₂ play exactly the roles of x,y.
The first-quadrant argument there uses only the two cut
sites and the other pivot mate: N is above the seam base
with positive first coordinate (PN=1, QN≤d);
the ray PM rotated clockwise by acos(b₁/2)>π/3 reaches PN.
Thus PM cannot be in the closed first quadrant by the
height bound. It points left. But then

    UM²≥D²−2H M_y>1

since 2·1.155·.36<1. Hence the required spare survives at
each end of the strip.

## 3. Applying the connected account

Take the vertices v₀,…,v_t in diameter order. L §1's active
polygon order consists of the even indices followed by the
odd indices, each increasing, and all cuts are on its two
opposed row-end gaps. Edges 01, 34, (t−1)t induce exactly
a crossing matching. The average projective separation gives
a pair separated by γ≤π/3. Adding their directed diameter
vectors and swapping heads gives 2D cos(γ/2)≤2, since the
two crossed lengths are nondiameters. In particular

    D≤2/√3,   p≤1/3,   d≥√(2/3),   D≤√2 d,   D²<1+d².

The shorter cyclic stride of every diameter is at least four:
the two rows start at indices 0 and 5. Thus every side is
strictly shorter than d and every **two-step chord is at
most d**. In fact scanning toward its target from the last
mate on the chosen side passes at least two nonmates for
a side, at least one for a two-step chord. The first is ≤1
and the immediate successor is strictly below one by the
[acute scan](../exposed-targets-pinned-distance-degree-1899/theorem.md).
Only this weak bound on two-step chords is used below.

Here are the checks needed in L §§2–4 at these hypotheses.

* In each four-vertex window the seam widths x,y are
  strictly below d, the diagonal is ≤1. H §1's angle range
  holds since D√(2−D)>1 (equivalently D²<D+1 for D>1).
  The starting tilt satisfies 2θ₀<ω since
  θ₀≤(D−1)/√3 and ω=acos(D/2)>π/4. The comparisons
  θ₀<β/2 and VJ<UV use only this range, x<1 and the
  diagonal bound. Radial feasibility at a terminal pivot
  uses σ²+1/D<1, again D²<D+1. Thus seams, arc order,
  visibility and the clipping on both sides are unchanged.
  For ordinary junction locality G §1's removed caps have
  vertices within **d** of the support, while a junction
  has support distance one. The strict margin comes from
  d<1, not a strict bound below d. The exterior comparison
  uses the same facing diameters at the jump. The radial
  and bisector comparisons of G §2 and H §2 use only
  δ≤p and these strict seam witnesses.
* At the final window P,U,Q,V=v_{t−3},…,v_t, let T₀,N
  follow V,Q on their rows in the active polygon. In the
  two cases (T₀,N)=(v₁,v₀) or (v₀,v₁), respectively,
  both T₀U and NP are two-step chords, so ≤d. Moreover
  NU≤d by scanning from N past V. With cuts the actual
  next N after Q has NQ,NU,NP≤d by the exterior side and
  contact order of L §2 (the only possible active unit
  partners come from the opposite bounding ends).
  These weak bounds suffice for the four-charge test
  (its TQ is T₀U in the present letters), the bisector
  suppression and the terminal comparison when VN=1.
  Reflect for the other end. Both end blocks of four
  vertices are disjoint and no diameter joins them, since
  at least index 4 is omitted. A lifted word with at most
  four coordinate advances cannot cover the whole path.
  Thus L §2's scan and slot inventory apply with the same
  opposed (t=8) and parallel (t=9) ownership.
* L §3's pin cone uses span ≤π/2, including equality.
  The middle-pivot test uses TV≤d there, not TV<d, and
  4(1−√3/2)·2<2. In the two receipt tests, two distinct
  common d-neighbors of sites at separation ≤1 would be
  at least √(4d²−1)>1 apart. The same-side cone test for
  a pivot receiver uses only the unit and d contacts in
  A §4. The tests excluding two-single requests use the
  local [full-leg comparison](../separated-missing-cross-legs-1939/theorem.md),
  [reverse obstruction](../reverse-single-jump-obstruction-2023/theorem.md),
  and the clipping and wing tests of A §§2–3. They use
  sides ≤d, support order and the named legs. The E mark
  and transfer calculations use A's two adjacent terminal
  panels, not any regular-component receipt or regular
  two-jump exposure estimates. In particular no small-p
  regular-vertex angle inequality of B §3 is used.
  The endpoint and strip tests of B §§4–5 now use §§1–2
  above at their only narrow-scale steps. They see one
  actual jump with a separate list and separate slots at
  each end. Hence the charges for simultaneous senders
  and for a single owner of a shared junction remain
  precisely those of L §3.
* For the directed payment in L §4 the other endpoint of
  an inner arc projects strictly closer to the target than
  the next pivot does, since its other support is within
  one of the target. The strict comparison for the
  before-radial single uses NP≤d above if VN=1, giving
  the original cosine bound ≥1/(2d)>ρ/(2d) for ρ<1.
  The inequality D+1>2x²+δ still holds by x<d.
  Neither the monotonicity of a central pair nor the
  unit-diagonal reflection in R §3 uses the narrower
  scale. The payments still follow the linear windows
  with distinct support vertices.

Accordingly use exactly L (2) and the d allowance at the
end of its §4. In its notation these are

    μ(1)=2+c+o−ℓ−g−2e−a+s+2j+2ε+v,
    μ(d)≤c−o+a+2i+g+2e+4+3(t−2)−v+s.

Since n=t+1+c+s+j+ε+i, these give the stated bound.
We make no assertion here at t≤7.
