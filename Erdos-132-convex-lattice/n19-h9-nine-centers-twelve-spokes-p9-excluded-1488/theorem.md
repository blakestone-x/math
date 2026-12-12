# Eight marks exclude the spanning nine-vertex diameter path

**Theorem.** Under the hypotheses of
[1485](../n19-h9-nine-centers-twelve-spokes-noncyclic-1485/theorem.md)
(nineteen points, exactly nine distances, a counterexample to
Erdős–Pach #132, all nine strict hull vertices centers and at most
twelve spokes), the diameter graph is not a spanning path.

We use no gap hypothesis. The smaller diameter forests are not
excluded here.

## A one-variable equation

Here normalize the **diameter** to one. Write r for the second
length. By 1485 there are twelve spokes and eight marks. The
only spanning-path row of its graph replay is
```
    diameters  04 05 15 16 26 27 37 38
    marks      03 06 14 17 25 28 36 48.
```
Take the hull labels clockwise by reflection if needed and
traverse the path in the order
```
          V_0,...,V_8 = 4,0,5,1,6,2,7,3,8.
```
Write ij for V_i V_j in **path indices** below, not the hull
labels. The marked distances are precisely the six three-step
chords and the two extra chords 08 and 17.

Each interior angle a_i between the two diameter rays at V_i
is in (0,π/3) since the opposite chord has length at most r<1.
The traversal advances four hull steps counterclockwise. As in
1485 the directed turn is π−a_i. A three-step chord with
successive angles a,b has squared length
```
           3−2 cos a−2 cos b+2 cos(a+b),
```
symmetric and strictly decreasing in either angle. Consecutive
equalities therefore give
```
          a_1,...,a_7 = 2α,2β,2α,2β,2α,2β,2α.
```
Set x=α+β ∈ (0,π/3). The even-indexed edges, starting with
V_1−V_0, rotate successively by −2x; the odd ones are their
rotations through π−2α. Thus the successive chords of the even
subsequence V_0,V_2,...,V_8 have length 2 sin α and ratio
q=exp(−2i x) as complex vectors. The odd subsequence similarly
has step length 2 sin β.

The even subsequence is inscribed in a circle: its points
are a translate and nonzero complex multiple of 1,q,...,q⁴.
They are consecutive hull labels 4,5,6,7,8 in clockwise order.
Consequently 8x<2π: equality repeats a vertex, while 8x>2π
would place q⁴ between 1 and q clockwise, since 6x<2π.
In particular 0<x<π/4.

Put
```
 z=cos x,   u=z² ∈ (1/2,1),
 W=8u−4,   V=4u−1,   L=uW²+2uWV+V².
```
The two extra chords, by geometric summation, give
```
  r=2 sin α sin(4x)/sin x = 2 sin α zW,
  r=2 sin β sin(3x)/sin x = 2 sin β V.
```
Both sines in the numerators are positive. Since β=x−α,
```
    sin α = sin x V/sqrt(L),    sin β = sin x zW/sqrt(L).
```
Indeed tan α=sin x V/(zW+zV), and α is acute. All divisors
above are positive. The three-step chord gives
```
     r²=1−8 sin α sin β z=4(1−u)V² uW²/L.
```
Thus a necessary equation is
```
 F(u)=4(1−u)V² uW²+8(1−u)uWV−L
     =−4096u⁶+10240u⁵−9728u⁴+4416u³−960u²+80u−1=0.
```
No converse from the squared equation is needed.

## Exact isolation and distances

There are at most two roots in (1/2,1): under the bijection
u=(1/2+t)/(1+t), t>0, multiplying F by (1+t)⁶ gives
```
      −49t⁶+146t⁵+185t⁴+52t³−7t²−6t−1,
```
with two changes of sign. By Descartes' rule the following
opposite-sign brackets exhaust the domain. The endpoints
are in units of 10^(−8):
```
         61741379  61741380     −  +
         89979551  89979552     +  −
```

For clarity set
```
    A=4(1−u)V²/L,   B=4(1−u)uW²/L,   K=1+2(1−u)VW/L.
```
Here A and B are the squared two-step distances starting at
even and odd indices, and zK=cos(α−β) by adding 2 sin α sin β
to cos x. Even-step chords are multiples of the two-step ones
by the geometric sums already used. For odd chords starting at
V_0, the displacement up to a unit factor is
```
    (1+...+q^k) − exp(−2i α)(1+...+q^(k−1))
```
for 2k+1 steps; for k=2,3 the positive magnitudes of the sums
are sin((k+1)x)/sin x and sin(kx)/sin x, and the cosine of
their relative angle after the rotation is zK.

In the first bracket r²=A uW² lies in (.408,.410) whereas
02²=A lies in (.748,.751), strictly between r² and one,
impossible. In the second bracket r² lies in (.806,.807)
and the squared lengths below satisfy:
```
   02    A                       (.087,.088)
   13    B                       (.119,.120)
   07    uW²+V²−2uKWV            (.193,.194)
   04    4uA                     (.315,.316)
   15    4uB                     (.429,.430)
   05    V²+4u−4uKV              (.495,.496)
   06    V²A                     (.591,.592)
```
The reflected chord 18 has the same length as 07: reversing
the path preserves the turn magnitudes in order by the
palindromic angle list, reversing their signs.

All brackets and evaluations are checked using only rational
arithmetic:
```sh
python3 verify.py | diff -u receipt.txt -
```
Use Python 3 with assertions enabled. The transformed coefficients
print low degree first. Squared-distance bounds print in units
of .001. The graph reduction is inherited from 1485.

## No possible double contact

The seven intervals above are disjoint and below r², hence
every pair of distinct sites has squared distance above .087.
Yet twelve spokes to ten nonvertices force some nonvertex X
to have two contacts. Its supporting pair is consecutive on
the strict hull by the junction property in 1485 and
[1452](../n19-h9-six-or-more-marks-nine-centers-at-most-fourteen-spokes-1452/theorem.md).

Seven hull sides are the flanks of the seven interior path
vertices. On a flank of length h<1, its pivot and X are on
the same side of the side line. Their distance is
```
 sqrt(1−h²/4)−sqrt(r²−h²/4)
 ≤ sqrt(3/4)−sqrt(r²−1/4) < .13,
```
by monotonicity, impossible.

The remaining hull sides, in path indices, are 07 and 18.
For 07 the hull vertex V_8 is at distance r from V_0 and one
from V_7; for 18 use V_0 at distance r from V_8 and one
from V_1. Place the side endpoints at (0,0) and (h,0) in that
distance order. Then .193<h²<.194. X has horizontal coordinate
h/2<.221, whereas the indicated vertex has horizontal coordinate
(h²+r²−1)/(2h), of absolute value less than .002. Both points
are on the same side and have distance r to the origin. Choosing
positive heights, both lie between .86 and .90 in height. Their
squared distance is below .223²+.04²<.087, again impossible.
This excludes the spanning path.
