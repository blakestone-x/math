# Independent proof audit: ordered rank windows, exponent 317/734

**Verdict: internal mathematical review passed on the four files below.**
I did not author the proof. I checked the changes against the parent
[1712 argument](../rare-distance-forty-one-over-102-growth-1712/theorem.md),
the stated three-anchor input and its uniformity, both shell regimes,
the parameter transfer, and the exact diagnostics. I found no unresolved
mathematical objection. This review is not external peer review, formal
verification, or a priority claim.

## 1. Scope and inherited assumptions

The assertion is about growing prefixes J = O(n^(317/734)/log(2n)^8)
when at most n/128 positive distances are rare. It gives o(nJ) total
edge count on that prefix. The contradiction sequence may be restricted
to J≥n^(1/4), by 1712 on any smaller growing subsequence. At the new
exponent, H/D=O(L) still makes the original heavy-circle loss negligible.
For the ordered pool the needed facts are the undirected steep-degree
cap B, the line and long-gap displacement bounds on subsequences, and
the circle cap O(n^(3/4)). None requires importing the old upper bound
on the exponent of B. For each use the parts are rebuilt on the current
test set P, keeping the whole of P for tests.

## 2. Collinear halves

In each selected part there are at least s/2 sites on the chosen line.
Ordering along the line, rather than using their possibly different
global ordering, gives two consecutive halves of comparable size,
each with order s consecutive triples. The orthogonal projection of
a test point lies in the interior of at most one of their closed
spans. On the other, squared distances, and hence the original ranks,
are monotone. This includes a projection at an endpoint or between
the halves. No spacing or general-position assumption is needed.

The four endpoints are fixed before a test chooses a half. At most
4B tests per part can have a steep pair to a chosen endpoint. Even
discarding all incidences for those tests costs O(sB) per part, hence
O(mB)=o(m²) in total. An interior site may be steep to the test.
That does not affect the telescoping identity: every consecutive
rank increment on a monotone half contributes at most twice to
the triple span sum. Only the two endpoints need be nonsteep for
every cut between their ranks to be an active column. Summing both
endpoint-pair bounds over at most B/s parts per group yields
O(mn√(B/s)). This explains the change of width without imposing
an unsupported steepness condition on the triple itself.

There are order m placements, even though adjacent triples share
anchors. The ordered collinear comparison from 1712 uses only the
rank-difference relation and line cap. The erased mass divided by
Mm is O(√(VB/m²)), with VB/m² ≪ B²q⁴/(sn). Normalized distinct
placements still determine distinct frames. The two union estimates
follow from V/(Mm) ≪ X/(ns) and the first two ranks alone, giving
η ≪ min(Xr/(ns),√(X/s)). These apply both on a radial line and on
an arbitrary qualifying line of a local part.

## 3. Noncollinear windows

In the other branch at least half the sites of a qualifying part
lie off any first pair's line. Thus M is of order ms² for the ordered
noncollinear triples. The comparison in 1712 only needs distinct
placements, their number, the common sign about each triple's own
circumcenter, and the line cap. In particular it does not require
including collinear triples. The borderline conic term has power
α+2σ/3−1/2=0 and residual log exponent −7/2+10/3=−1/6. All other
powers are negative.

I checked [Solymosi and Zahl, Theorem 1.4 and §1.1, pp. 2–3](https://arxiv.org/pdf/2211.13294#page=2).
The three-point application is for any noncollinear anchors; the
polynomial estimate has degree-dependent constant. The proof here
uses the stated three-point estimate as an external theorem.

Here is an additional check that the anchor triangles need not be
quantitatively separated from collinearity. Write X,Y,Z for the three
squared distances from a variable point q to fixed noncollinear
anchors A,B,C. The differences Y−X,Z−X give invertible affine
coordinates on the plane of q. In those coordinates the equation is
X equal to a quadratic in the two differences, an irreducible
degree-two polynomial relation even over the complex numbers.
Its normal in the X,Y,Z coordinates is proportional to the barycentric
coordinates (a,b,c) of q, since
a(q−A)+b(q−B)+c(q−C)=0 and the differential of the parametrization
has rank two. Thus none of the three variables is absent.

Nor can the surface admit the local additive form in
[Raz, Sharir and de Zeeuw, Theorem 1.1(ii)](https://arxiv.org/pdf/1504.05012#page=2).
That form would imply on an open patch that a/b is a quotient of a
function of X and a function of Y, by taking the ratio of the first
two normal coordinates. The mixed derivative in X,Y of log(a/b)
would vanish. It is rational in q on the chart off the line AB, so
this vanishing would be an identity. But at a generic point of BC
we have a=0, b≠0 and both partial derivatives of a in the X,Y chart
nonzero. Indeed the fixed-Y tangent is perpendicular to q−B, and
the fixed-X tangent is perpendicular to q−A; neither is parallel to
BC at such a point. Thus the mixed derivative of log a has a
noncancelling double pole there, while that of log b is regular.
This checks the structural exclusions at fixed degree, including for
arbitrarily thin nondegenerate triangles. The degree-only bound
therefore does not bring in an angle-dependent loss.

After orientation, each point of the **union** has one fixed triple
of distances to the common anchors, regardless of how many frames
supply it. Its first rank assigns it to just one block. The other
two ranks are in the same or neighboring blocks even at exact gap
W; a shortened last block does not affect the bound. The enlarged
windows can overlap in rank values, but their assigned image sets
are disjoint. At most 3W distances per assigned set give O(W^(12/7))
points, with the anchors themselves safely removable. The number of
blocks is O(n/W) since W=o(n). Division by m gives
qW^(5/7) ≪ q^(2/7)(Xs)^(5/14), with log exponent
2/7+(5−3)·5/14=1. The collinear bound is smaller in power since
(α−σ)/2<h.

## 4. Both shell regimes

A violation of the uniform o(n/L²) assertion yields a dyadic window
of mass m ≫ n/L³ centered at one chosen v. Thus q=O(L³); the
original pool occupancy cap bounds T by O(n^(3/4)). The range
split assigns equality T=n^(3/5) to the first regime. There is no
change to the owner or test set during shell counting.

* For radial parts, the line construction gives a normalized image
  of v on the horizontal axis. This value occurs at most 2T times:
  the owner lies on a specified original circle and the distinct
  owner and center images determine the direct isometry. The lifted
  union has fibers of size at most two. The line term cubed is
  bounded by (X/s)^(3/2)/(qT) by taking the product of the two
  support bounds, and the point term is at most a constant times
  TX/(ns). The first worsens at the lower endpoint of the range,
  the second at the upper. The largest powers are −4/1835 and
  −133/7340 respectively across the low and high regimes.
* For the other parts the original pair width q√(Bs), **not** the
  collinear width, is used. There are order ms placements with
  the center off the anchor line. The common weak sign fixes the
  reciprocal radii, so the ellipse weight cap remains 4T and total
  weight is at most Mk≤n² eventually. The degree-eight family
  and weighted d=4 estimate from 1712 apply without change.
  Substituting k≤m/T before taking endpoints gives the nonlinear
  power (2+2α+ζ−6ρ)/8+2ε when T=n^ρ, not a mix of independently
  selected endpoints. With ε=1/5000 the largest of all four
  incidence powers is −15157/3670000 in the lower regime and
  −617/11010 in the higher. All powers absorb the remaining logs.

## 5. Final transfer and quantifiers

The first pin still yields a₁ ≫ ns/X after capping the number of
frames at m. The first density floor is of order at least 1/L;
hence trimming cost o(a₁ n/L²) is negligible. For t=2√n the
original small inverse classes have size ≤2√a₁≤t. The larger ones
are capped by the positive-radius shell argument after the next
pin. Equality at t is permitted. Substituting the new η only after
the penultimate inequality of the 1712 pin estimate gives the four
motion powers in the receipt. For the critical square-root term,
√B=√X/q² leaves q^(3/8); the net log power is −17/8. Thus no
positive error term survives. Finally, bounded K(A)/f(n) on a
subsequence would give a growing prefix with at least half its
lengths nonrare, a contradiction. The 3/7 corollary uses
317/734−3/7=17/5138>0. This is not an evaluated finite threshold.

## Fixed files (SHA-256)

```
df2b18a3b28e60568e1426afa0b25d02e5489e09b591027dd89dc1b58a7629c3  telescopes.md
bc18f64d7424fd7c05c0404cba3e2e4a6128eb114323ef89f4a5cea74e23f2fb  theorem.md
9778ddf19a88a701501dddefd2d82884d6bfee4d8bcabe5edc5c8b0302450203  verify.py
c4ad155abecca757855405fe8536b721c374aece161c5299bbd42b6014758d83  replay.txt
```

## Cold replay

`python3 -B verify.py | diff -u replay.txt -` produced no differences.
The finite examples and arithmetic checks are diagnostics, not a
proof of the asymptotic or external incidence theorems.

```
shell 1/10 largest exponents: lines -4/1835 ellipses -15157/3670000
shell 1/5 largest exponents: lines -133/7340 ellipses -617/11010
main conic exponents: -25/734 -171/367 -25/367 0 -299931/6422500 critical log: -1/6
motion exponents: -35/734 0 -5/734 -277/4404 critical log: -17/8
monotone half triples: 40998 total span 661939 <= 1075984 tied halves 1327 decreasing 11401 one valid half 6145
rank-window records: 973660 partial final blocks 164315 exact-width records 89700
```
