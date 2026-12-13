# An obstruction to extending an equal-leg trapezoid

Let P,W,H,U be distinct planar points (pair names denote distances),
with

    PH=WU=1,     PU=WH=d<1,     PW,UH≤d.

Take two further points P′,T such that PP′=UT=D>1, the segments
PP′ and UT cross in their relative interiors, and

    WP′, HT ≤ d.

**Lemma.** One has TP′≤d.

Indeed PH,WU are disjoint diameters of the first four points, so
they cross properly. One can see this by placing the first diameter
horizontally: in its closed unit lens two points different from its
ends on the same closed side of the line are strictly less than one
apart, and both project inside the segment. Thus H,U are strictly
on the same side of PW. With x=PW take

    P=(0,0),    W=(x,0),    H=(g,h),    U=(x−g,h),    h>0,

by the swapped distances to P,W. Here
2xg=x²+1−d², so y=UH=2g−x>0 and g=(x+y)/2.

Write

    P′=(g+r,h+A),      T=(x+s,−B),       p=D²−1>0.

Subtracting WP′² from PP′², and HT² from UT², gives

    2xr = p+d²−WP′² ≥ p,       2ys = p+d²−HT² ≥ p.

Suppose TP′>d. Then

    2(rs−AB) = 2(P′−H)·(T−W)
             = WP′²+HT²−TP′²−WH² < 0.

In particular r,s>0 and A,B must have the same strict sign.
If both are positive, then

    p=(2g+r)r+(2h+A)A > 2gr,
    p=(2g+s)s+(2h+B)B > 2gs.

This requires both x>g and y>g, impossible.

If both are negative, then T lies strictly above W and P′ strictly
below H. Since the vertical projections of PP′ and UT must overlap
at an interior crossing, necessarily

    0 < T_y < P′_y < h.

The vertical separation of P′ and T is thus strictly smaller than
the vertical separations in **both** WP′ and HT. Their signed
horizontal difference g−x+r−s lies between g−x−s and g−x+r.
Taking the larger absolute value of those two extremes gives
TP′<max(WP′,HT)≤d, also impossible.

**Application.** Normalize the largest three lengths of a finite
planar set as D>1, 1 and d, with PP′ and UT disjoint diameter
pairs, TP′=1 and PU=d. If W,H are single sites supported by
U,P respectively (one unit neighbor each and no diameter neighbor)
then WH<d. Indeed WP′,HT,PW,UH≤d and the diameter segments cross,
so equality WH=d would contradict the lemma. This rules out the
reverse request at a singly deficient jump without an angle,
size, minimum or deficit hypothesis; it does not exclude a reverse
special with PU<d. More generally, only the displayed metric
hypotheses and crossing are needed.
