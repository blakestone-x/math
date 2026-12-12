# Opposed junctions and a marked trapezoid

**Theorem.** In a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132, assume the seven strict
hull vertices H are diameter-active and each has a spoke
to one of the other twelve sites I. Suppose exactly four
pairs in H have the second-largest distance.

* At sixteen spokes, **at most one** site of I is a
  nonvertex of its own hull.
* At seventeen spokes, at most **105** of the 297 labeled
  rows in the [trapezoid reduction](../n19-h7-active-seventeen-spoke-trapezoids-1276/theorem.md)
  remain under the tests below.

The first assertion is a bound on nonvertices, not unsupported
sites. The second counts necessary incidence rows only.

## A local incompatibility

Normalize the second-largest distance to 1. Write D>1 for
the diameter and R<1 for the diameter of I, here the third-largest
distance. Every hull-inner distance is at most 1. Set
`p=D²−1` and `Δ=1−R²`.

Suppose there is a full marked trapezoid as in the linked
reduction, with bases a,b<=R. Then
```
       p=ab,   R=l_a+l_b−L,
       l_v=sqrt(1−v²/4),    L=sqrt(1−(a−b)²/4).
```
We first bound
```
         p < 3/4,         Δ < 3p/5.                         (1)
```
By the fixed-product monotonicity in that reduction,
R<=2l−1 where l=sqrt(1−p/4) (put a=b at fixed product).
Thus Δ>=p l/(1+l)>p/3, while p<=R²=1−Δ. This gives
the first bound. For the other, rationalize:
```
  1−R = (p/2 − 2(1−l_a)(1−l_b))/(L+l_a+l_b−1).
```
Since L,l_a,l_b>sqrt(3)/2>43/50 and L<=1, we have
R>18/25, so 12L+R>11. It follows that
```
 Δ/p <= (1+R)/(2(2L+R−1)) < 3/5.
```

Now let A,P,Q,B be four distinct hull vertices with
```
 AP=PQ=QB=D,         AQ<1, PB<1.
```
Suppose X,Y in I satisfy AX=QX=PY=BY=1 and XY=R.
Call this an opposed pair of junctions. No disjointness
from the trapezoid is assumed.

Put h=AQ/2<1/2. On the perpendicular bisector of AQ,
P is at offset sqrt(D²−h²) from its midpoint, and X at
offset sqrt(1−h²). These offsets must have the same sign,
since their sum exceeds 1 and PX<=1. Thus
```
 PX = p / (sqrt(D²−h²)+sqrt(1−h²)),
 PX²/p < p / (sqrt(3/4+p)+sqrt(3/4))²
       = (sqrt(3/4+p)−sqrt(3/4))/(sqrt(3/4+p)+sqrt(3/4))
       < (sqrt(2)−1)/(sqrt(2)+1) < 1/5
```
by (1). The same argument at Q gives QY²<p/5.
For the vectors u=X−P and v=Y−Q, expansion gives
```
 R² = XY² = XQ²+PY²−PQ²−2u · v = 2−D²−2u · v.
```
Consequently Δ=p+2u · v>3p/5, contradicting (1).
A full trapezoid therefore excludes any opposed pair of
junctions in the same configuration.

## Applying the tests

At sixteen spokes the [shorter-spoke reduction](../n19-h7-active-shorter-spoke-nonvertices-1281/theorem.md)
excludes three or more inner nonvertices and leaves fourteen
rows with two. At seventeen spokes use the 297 rows cited in
the theorem. Both reductions give the required third-largest
rank of R, complete hull D and 1 markings, and lists of
the first and last contact for each center (twice if a singleton).
Every junction with two spokes is listed at both centers.

We also use the [full versus incomplete incompatibility](../n19-h7-three-pair-junction-incompatibility-1279/theorem.md).
Its geometric proof uses the same three lengths and the
specified six-site configurations, not the total number of
marks or spokes. For an R-edge ZW between two junctions
with four distinct supporting centers, try both pairings
of these centers across the two junctions as diameters.
Require the two same-junction bases below 1 and the other
two cross-pairs at most 1. Count how many of those latter
two equal 1. A full instance (two) precludes any one-mark
instance.

Every input row has a full instance. For the opposed test
try each D-edge PQ with a second D-partner A at P and B at
Q, requiring four distinct sites and unmarked nondiameter
flanks AQ and PB. Test each shared contact X of A,Q and Y of
P,B for an R-edge XY. The counts in the indicated order are
```
 spokes   input   one-mark   opposed   left
   16       14        8          6       0
   17      297      192          0     105
```

## Replay

With assertions enabled and Python 3.10+ in the repository:
```sh
python3 ../n19-h7-three-pair-full-support-1249/verify.py --residual > rows.txt
python3 verify.py rows.txt
```
The checker runs both preceding enumerations. Use `--ledger`
to add the lists, local marked-trapezoid witnesses keyed by
mark count, and the opposed tuple (A,P,Q,B,X,Y) if any.
Use `--residual` to print the surviving seventeen-spoke rows.
Earlier exact classifications and interval tests are inherited.

