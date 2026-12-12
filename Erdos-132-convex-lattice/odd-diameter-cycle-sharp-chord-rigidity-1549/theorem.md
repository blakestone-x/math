# A sharp second-chord threshold for odd diameter cycles

Let n=2m+1≥5. Consider a strictly convex n-gon whose
diameter graph is a cycle through all its vertices. Count
unordered vertex pairs at the second-largest distinct
distance.

**Theorem.** If at least n−2 pairs attain the second
distance, the polygon is regular. The maximum for a
nonregular polygon in this class is exactly **n−3**,
attained arbitrarily close to the regular polygon.

We also classify locally which three chords can drop out
of the second-distance class. Write the vertices in
counterclockwise order as H₀,…,Hₙ₋₁, and set

    Vⱼ = H_(mj mod n),       q = exp(2πi m/n).

Use cyclic subscripts; i in a complex exponential denotes
the imaginary unit. The candidate chords are
Vⱼ₋₁Vⱼ₊₂, one per index j. A given triple of indices
can be exactly the three missing candidates in nonregular
examples arbitrarily close to the regular polygon **if and
only if** their q-powers form a triangle containing zero
in its interior. There are n(n²−1)/24 such labelled triples,
not modulo symmetry.

This extends the two-block argument of
[1546](../n19-h9-eight-centers-nine-cycle-at-most-thirteen-spokes-excluded-1546/theorem.md).
No restrictions on smaller distance multiplicities or on a
minimum gap are needed; this is a polygon theorem, not a
claim about all planar sets. No literature-priority claim is made.

## The walk and its winding

Disjoint diameters cross: otherwise the two diagonals of
their quadrilateral would have strictly greater total
length. After removing the ends of any diameter from the
cycle, the other n−2 vertices therefore alternate along
the resulting path between the two open hull chains cut
by that diameter. These chains have sizes m and m−1. Thus
the diameter pairs are precisely the step-m chords and
the walk V indeed follows them. In fact no other diameter
would be possible even if one only assumed this cycle as
a subgraph: the chord H₀Hₖ with 1≤k<m misses the
disjoint diameter HₘH₂ₘ.

The second distance can occur only at hull step m−1.
Indeed, for 1≤k≤m−2 compare H₀Hₖ to the disjoint
noncrossing diameter H_(k+1)H_(k+1+m). If H₀Hₖ
attained the second distance, both diagonals would be
diameters by the same strict sum inequality. But the
diagonal H₀H_(k+1) has smaller step. Since 3m is
congruent to m−1 modulo n, the n distinct candidates
are exactly the third-step pairs along V. For n=5 these are the five hull
side pairs (3m=6≡1), with no smaller hull step to test.

Scale the diameter to one. Let Eⱼ=Vⱼ₊₁−Vⱼ be complex
unit vectors, and aⱼ the angle between the two diameter
rays at Vⱼ. Each angle lies in (0,π/3), since the
opposite chord is strictly below one. Each consecutive
triple of V is counterclockwise as 2m=n−1. Thus

    Eⱼ = −exp(−i aⱼ) Eⱼ₋₁.

In particular the sum of the aⱼ is an odd multiple
of π. It is **π**: for each diameter ray u leaving a
vertex and any other vector v from that vertex to a
distinct vertex,

    2u·v = 1 + |v|² − |u−v|² ≥ |v|² > 0.

Thus the whole shorter angular interval between the two
diameter rays lies inside the open inward normal cone at
that vertex. Indeed each intervening ray is a positive
combination of them. The open cones at distinct vertices
are disjoint, since in each direction the corresponding
vertex uniquely minimizes the scalar projection. The
angle sum is therefore at most 2π.

The squared lengths of the candidates are

    hⱼ = F(aⱼ,aⱼ₊₁),
    F(a,b)=3−2 cos a−2 cos b+2 cos(a+b).

This follows by summing three consecutive edges. The
function is symmetric and strictly decreasing in each
variable on the indicated square, since
sin(a+b)−sin a=2 sin(b/2) cos(a+b/2)>0 and likewise
with the variables exchanged.

## At most two missing indices

Call an index marked when hⱼ is maximal among the
candidates. Cut the cyclic list of angles at two
different joins so all remaining joins are marked:
cut exactly the missing joins if two, the missing
join and any other if one, any two if none. The two
blocks have orders d=2r+1 and 2s, where r≥0 and s≥1.
The marked equations imply alternation by strict
monotonicity. After relabelling let a₁,…,aₙ be

    A,B,A,…,B,A    |    C,E,C,…,C,E.

The first block is just A if r=0, when B can be chosen
arbitrarily in (0,π/3). The letter E without subscript
is an angle. Put

    α=A/2,    β=B/2,    x=α+β,    y=(C+E)/2.

Then α+rx+sy=π/2. Rotate so E₀=1, giving
E_d=−exp(−2i(α+rx))=exp(2isy).

The two edge sums below partition all n vectors; the first
sum includes both end vectors. Pairing consecutive terms,

    exp(−isy) ∑_{j=0}^d Eⱼ
       = exp(−isy)(1−exp(−iA)) ∑_{k=0}^r exp(−2ikx)
       = 2 sin α · sin((r+1)x)/sin x.

For the remaining edges use
E_(d+2k)=exp(2i(s−k)y) for 1≤k≤s−1 and
E_(d+2k+1)=−exp(2i(s−k)y−iC) for 0≤k≤s−1.
Hence

    exp(−isy) ∑_{j=d+1}^{n−1} Eⱼ
       = sin((s−1)y)/sin y − exp(i(y−C)) sin(sy)/sin y.

The first sum is real. Closure and 0<sy<π/2 imply
sin(y−C)=0, hence C=E=y. Both cut joins now have
value F(A,C).

If either cut join is marked then F(A,C)=F(C,C),
so A=C. If r>0 then F(A,B)=F(C,C) gives B=C as
well. All angles coincide and are π/n. The unit
edges of the walk then turn by π−π/n at each step,
so their successive partial sums lie on one circle
in the order of a regular star polygon (sum the
geometric series with ratio q). Its vertices in
hull order form a regular n-gon.

If neither cut join is marked, F(A,C)<F(C,C)
implies A>C, and for r>0 the marked equation
F(A,B)=F(C,C) gives B<C. Let γ=C/2 and take β=γ
if r=0. Then α>γ≥β>0. The real closure equation
would give

    2 sin α · sin((r+1)x)/sin x
       = cos((s−1/2)y)/cos γ
       = sin((r+1)x+γ−β)/cos γ.

But for b=γ−β≥0, sin(t+b)/sin t=cos b+cot t sin b
is nonincreasing on (0,π). Since
0<x≤(r+1)x=α+rx+β<π/2+π/6,

    sin((r+1)x+b)/sin((r+1)x)
       ≤ sin(x+b)/sin x
       = sin(α+γ)/sin x
       < 2 sin α cos γ /sin x.

The strict numerator difference is sin(α−γ)>0.
This contradicts closure and proves the threshold.

## Local coordinates for sharpness

Work near aⱼ=θ=π/n for j=1,…,n. **Before** imposing
closure, use the cyclic map hⱼ=F(aⱼ,aⱼ₊₁) on n
independent real angle variables, with aₙ₊₁=a₁.
Its differential at the regular point is

    δhⱼ=−c(δaⱼ+δaⱼ₊₁),    c=2(sin(2θ)−sin θ)>0.

This is invertible: a cyclic alternating kernel vector is
zero for odd n. The inverse function theorem therefore
gives smooth coordinates a=a(h) near the constant vector
hⱼ=h*=F(θ,θ).

For these angles form E₀=1 and
Eⱼ=−exp(−i aⱼ)Eⱼ₋₁ for 1≤j≤n. The three real
conditions to impose are

    W=∑_{j=1}^n aⱼ−π=0,      P=∑_{j=0}^{n−1} Eⱼ=0,

where P is complex. They ensure Eₙ=E₀ and that the
n unit steps close, so all cyclic third-step lengths
are indeed given by the chosen h. At the regular
point Eⱼ=qʲ. Differentiating,

    δW=∑ δaⱼ,
    δP=−i ∑_{j=0}^{n−1} qʲ ∑_{k=1}^j δaₖ
       = −i/(1−q) ∑_{k=1}^n (qᵏ−1)δaₖ.

Since ∑δhⱼ=−2c∑δaⱼ and
∑qʲδhⱼ=−c(1+q⁻¹)∑qʲδaⱼ, the kernel conditions
δW=δP=0 are equivalently

    ∑ δhⱼ=0,     ∑ qʲδhⱼ=0.                           (1)

Fix three distinct indices a,b,d (now indices rather
than angles). Prescribe hⱼ=u at all other indices and
set

    h_a=u−t,     h_b=u−v,     h_d=u−w.

At (u,t,v,w)=(h*,0,0,0) the derivative of (W,P)
in the three real variables u,v,w is invertible.
Indeed at δt=0 the second condition of (1) reduces to
qᵇδv+qᵈδw=0 since the q-powers sum to zero. Two
distinct powers are linearly independent over the
reals: q is primitive of odd order. Then the first
condition forces δu=0.

The implicit function theorem gives a unique local
branch u(t),v(t),w(t) through this point, with

    qᵃ+qᵇ v'(0)+qᵈ w'(0)=0.

Both derivatives are nonzero by the same pairwise
independence. They are both positive precisely when
the three powers surround zero strictly, by positive
barycentric coordinates. In this case every sufficiently
small t>0 gives all three deficits positive. Otherwise
at least one is negative for small positive t, excluding
any such nearby example by uniqueness.

For a positive branch, integrate the Eⱼ as successive
unit edges starting at V₀=0. The vertices in H order
remain strictly convex by continuity from the regular
polygon, since all oriented triples keep their signs.
All other pairs stay shorter than one and every
noncandidate nondiameter stays below the candidates,
by the strict finite gaps at the regular polygon.
Thus the polygon really has a diameter cycle and
exactly n−3 second-distance pairs. Conversely any
sufficiently close configuration of the specified
type, aligned and scaled as above, gives the same
local equations with t,v,w positive. This proves
both directions of the local classification.

For existence take indices 1,2,3: the relation
q+2 cos(π/n)q²+q³=0 has positive coefficients.
In particular this works for n=5 and n=7, and no
long-block hypothesis was used in the threshold proof.
Finally the q-powers are all n-th roots of unity.
A triple not surrounding zero lies in an open semicircle,
with a unique first point after its unique circular gap
larger than π (there are no antipodal pairs). The other
two are chosen among the next m points. Hence the number
surrounding zero is

    binom(n,3)−n binom(m,2) = n(n²−1)/24.
