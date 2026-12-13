# A middle-contact test beyond the right-angle bound

Let S be a finite planar set with three largest distinct distances
D>1>d after normalization. Put p=D²−1, δ=1−d². Assume

    D≤6/5,     δ≤p.

Use pair letters for distances. At any Y∈S consider the distinct
d-neighbors of Y. No assumption that Y sees the entire set within
d is needed for the following lemma.

**Middle-contact lemma.** The rays to the d-neighbors lie on an
arc of width strictly less than 2π/3. Let L,T,R be any three in
that order along the arc. For any point W in the plane:

1. If W≠Y and WL,WR≤d, then WT<max(WL,WR)≤d.
2. If WT≥1 and WT≥max(WL,WR), then **both** WL,WR>d.

In particular for W∈S distinct from Y, WT≥max(WL,WR) implies
WL,WR>d. This is the local middle comparison used, for
example, in [the cut account, §3](../high-deficit-pure-matching-cuts-2000/theorem.md);
we do not require D≤√2 d, nor apply that paper's global theorem.
The second assertion allows equality in either hypothesis.

## Proof

We have d²≥2−D²≥.56 and hence D<√3 d.
Every pair of target rays makes a smaller angle at most
2 asin(D/(2d))<2π/3. Unwrap around any one ray: the two
outermost in this interval have angular difference <4π/3.
If it were at least 2π/3, their smaller angle would be at
least 2π/3. This proves the stated width. A repeated ray
would repeat the point since the radius d is fixed and
positive. With fewer than three targets only the width
assertion is needed.

Take Y as vector origin. Write C=∠LYR and A=∠TYR.
Then 0<A<C<2π/3 and

    T=sL+tR,   s=sin A/sin C,   t=sin(C−A)/sin C,
    s,t>0,     s+t>1.

The last inequality follows by strict triangle inequality,
since L,R have length d and distinct rays and T has length d.
For W≠Y and M=max(WL,WR)≤d we have
2W·L,2W·R≥|W|²+d²−M²>0. Thus
2W·T≥(s+t)(|W|²+d²−M²)>|W|²+d²−M², giving assertion 1.

For assertion 2 the potentially obtuse span makes it necessary
to allow s≥1. Suppose WR≤d. We have W≠0 since WT≥1>d.
The comparisons give W·L≥W·T and W·R≥|W|²/2>W·T.
Thus

    (1−s)W·T ≥ t |W|²/2.

If s<1 this is impossible by t>1−s and W·T<|W|²/2.
If s=1 the right side is positive and the left zero.
For s>1, Cauchy's inequality would imply

    1−d ≤ |W| ≤ 2d(s−1)/t.                              (1)

We check the key bound also at s=1. For s≥1, A+C≥π
as A<C<π, so C>π/2. Then LR>√2 d>1 forces LR=D.
As A<C and YL=YT=YR=d, the chord TR is strictly shorter
than LR, hence ≤1. The exact identity

    (s−1)/t
      = −cos((A+C)/2)/cos((C−A)/2)
      = (tan(A/2)tan(C/2)−1)/(tan(A/2)tan(C/2)+1)

includes A+C=π. All denominators are positive. Put
a=√(4d²−D²), b=√(4d²−1). The tangent product is at most
D/(ab), by the chord lengths. Thus ab≤D. Squaring gives
4d²(4d²−D²−1)≤0, hence d²≤.61.
Meanwhile a²≥.80, b²≥1.24 imply ab>.995. Consequently

    2d(s−1)/t ≤ 2d(D−ab)/(D+ab)
      < 2√.61 · (1.2−.995)/(1.2+.995) < .148 < 1−√.61.

All decimals denote rational bounds (use √.61<.782).
This contradicts (1). Thus WR>d; reflecting and interchanging
L,R proves WL>d as well. For W∈S the final implication follows
by the first assertion if WT≤d, and the second otherwise,
since no length lies strictly between d and one.

## A six-edge application

Suppose the diameter graph apart from arbitrary isolates is
one path with exactly six edges v₀v₁,…,v₅v₆. Then D<6/5
automatically. Take the disjoint diameter edges 01,23,56 in
index notation. Their directions are distinct modulo π:
disjoint diameters cross properly, by strict convexity at
their endpoints and the diagonal-sum inequality. Order
their directions in a projective half-turn. Each of the
three cyclic gaps γ can be read with directed representatives
at angle γ, also at the wrap by reversing one representative.
Add their vectors, then swap heads to obtain

    2D cos(γ/2) ≤ the sum of the two swapped lengths.

For each gap involving 56 both swapped lengths are ≤1.
For the remaining gap the only possible cross diameter
is 12, so the sum is ≤D+1, irrespective of orientation.
Hence

    π ≥ 4 acos(1/D) + 2 acos((1+1/D)/2).

At D≥6/5 the right side exceeds 4·.585+2·.410>22/7:
indeed cos(.585)>5/6 and cos(.410)>11/12 by the alternating
Taylor polynomial through the negative sixth-degree term.
This proves the scale assertion. In particular under δ≤p
the middle-contact lemma applies even at a site with three
or more d-neighbors that need not fit a right angle.

If D>√2 d and δ≤p then D²>4/3 and both terminal window
diagonals 03,36 must be unit. Indeed both gaps involving 56
are strictly greater than π/3. If 03≤d, the remaining
swapped sum is at most max(2,D+d), allowing also the
pairing not using 12. This is strictly below √3 D since
1+1/√2<√3. The third gap would also exceed π/3,
impossible. Reflect the argument in the path indices for 36.
No forced-unit claim at ratio equality is needed.

## The larger ratio really occurs

Here is an exact example, addressing the scale of the
six-edge application, not the existence of an obtuse
mark at a particular unsupported site. Let p be the
unique root on (.422,.423) of

    f(p)=p⁴−p³−3p²−p+1.

The signs at the rational endpoints are positive and
negative, and f′<0 on this interval. Put

    b=√p,     a=√3/2−b,    D=√(1+p),
    x=(1+p−p²)/(2b),       y=(1+p)/2.

Take the following seven points in path order:

    P=(b/2,1),   U=(−b/2,0),   Q=(x−b/2,y),
    V=(−b/2−a,1/2),
    Z=(x−b/2,1−y),   T=(−b/2,1),   R=(b/2,0).

The complete squared-distance table is

| pairs | squared distance |
|---|---|
| PU,UQ,QV,VZ,ZT,TR | 1+p |
| PV,VR,PR,UT,UZ,QT | 1 |
| PZ,QR | p+p² |
| PT,RU | p |
| UV,VT | a²+1/4 |
| PQ,QZ,ZR | p² |

Indeed (1+p−p²)²−p(1+p)(3−p)=f(p), giving x²+y²=1+p.
For QV=UQ the additional equality is
2ax+a²−y+1/4=0, or equivalently
√3(1−p−p²)=b(1+p−2p²).
Both sides are positive and the difference of their squares
is (3−4p)f(p). The other entries follow by substitution
and reflection about the line of height 1/2.
All 21 pairs are included, with positive distances, and
the displayed groups are in decreasing order since
.64<b<.66 and .20<a<.23. Thus d²=p+p², δ≤p by
p²+2p>1, and D²>2d² by p<1/2. In particular the
right-angle **scale hypothesis** fails. This is not
a counterexample to a multiplicity bound. No global sum
estimate for a six-edge path is asserted here.
