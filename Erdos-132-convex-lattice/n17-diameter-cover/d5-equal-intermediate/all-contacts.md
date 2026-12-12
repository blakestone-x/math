# Adjacent-equal five-chord arc: the intermediate last gap is impossible at seventeen points

**Proposition.** A seventeen-point planar set with at most eight distances cannot have a degree-four true crossing whose supporting short arc has successive gaps \((a,a,z)\) with \(0<a<z<2a\). This includes the reflected orientation and all extreme-contact flags. It does not decide the distinct \(z<a\) regime or the lower-chord or lower-degree branches.

## 1. Angle profiles and support tests

Use \(P\) before the arc and \(Q\) after the arc, with signed arc offsets \(0,a,2a,\delta=2a+z\). The natural order of the five old nonunit labels is now
\[
 a<z<2a<a+z<\delta .
\]
By the [necessary-two-novel result in this chamber](two-novel-necessary.md), both distinct novel labels \(n_1<n_2\) are present in the two lists. Thus all eight palette values are available on the support. In each of the four contact flags, choose increasing tags from the five old nonunit and the possible two novel labels, append unit only in the final contacting slot, and reverse the \(Q\)-list. Both novel labels must occur across the resulting arrays.

Apply the exact strict contraction and rotor inequalities, the two-variable Fourier–Motzkin projection, and the shared-span sign branches used in the [adjacent-equal long-gap checker](../d5-equal-long/all-contacts.md#1-exact-profile-and-support-covers), with the replaced label order and ratio line. The line of normalized gap triples joins \((1/4,1/4,1/2)\) (the boundary \(z=2a\)) to \((1/3,1/3,1/3)\) (the boundary \(z=a\)); the strict inequalities are \(a>0,z>a,2a>z\). The rotor is attached only to an actual contact and applied to the opposite endpoint using its actual near offsets. It bounds any old assigned label no greater than the chord angle at its offset. A shared pair of tags, including any shared novel or unit tags, has ordered spans by the strict radius signs, and equal spans at equality. At equal radius, equality of opposite near or far labels forces equality of the other opposite pair as well (the deviation functions have the same radius); retain all other compatible equality phases, including isolated ratio points.

In the zero-contact case each endpoint has some old tag and all incidence angles are less than \(2\delta\) by contraction from an old one, giving \(1<3\delta\) by a triangle through an old \(P\)-incidence. In the one- or two-contact case contraction from an old nonunit tag to the unit gives \(\pi/3<2\delta\), hence \(\delta>1/2\). Therefore the scale cover may start at \(1/3\) or \(1/2\), respectively; the upper cover is \(22/21\), with the direct aperture check \(\cos\delta>1/2\). Separately eliminate the other novel angle to obtain an outward box for each novel variable.

The [oriented two-circle reconstruction](../d5-sum/two-contacts.md#2-endpoint-reconstruction-without-a-fully-known-anchor-pair) applies even with no fully paired anchor. It uses the midpoint frame of any two assigned radii at one endpoint: from \(u,v\) at half-span \(h\), the coordinate perpendicular to the midpoint ray is \((u-v)/(4\sin h)\), and the other coordinate takes the negative square-root branch because the endpoint's ray lies outside the whole arc and its radius is \(<1\). Use old labels and novel interval labels as available; intersect the reconstructions, transfer tightened novel intervals between the endpoints, and check all the old incidences, correct side sectors, radial labels, and \(PQ=1\). Include the pairwise incidence triangle inequalities and diameter-radius tests. When both opposite pairs match, reflect about \(O\)'s midpoint ray \(\delta/2\) and enclose the two endpoints using that their ordinate difference in this frame equals one. In some cells the [eight-label finite extension test](../d5-sum/two-contacts.md#3-exact-enlargement-and-boundary-gates) records fewer than ten possible extra points, thus excluding seventeen; it takes the full palette with both novel labels. No clustering or new band argument is used in this chamber.

## 2. Two exact boundary guards

The exact support checks leave two equality-radius profiles for direct inequalities. These are valid exclusions at every phase in their profiles, not just at the collapsed endpoint of the numerical enclosure.

**No contacts.** The arrays, in anchor order, are
\[
 p=(n_1,a,z,n_2),\qquad q=(n_2,a+z,2a,n_1).
\]
Their opposite near and far labels match, so the two endpoints are reflected about the midpoint ray, exchanging \(A_0,A_3\). This follows from the unique oriented two-circle reconstruction: the reflected \(P\) has the same distances to both extremes as \(Q\), and both lie on the same forced side of the extreme chord. In midpoint coordinates \(P=(H,-1/2),Q=(H,1/2)\). Anchor \(A_2\) has strictly positive angle \(2a-\delta/2=a-z/2>0\) there, since \(z<2a\). Consequently \(P A_2^2-Q A_2^2=2\sin(a-z/2)>0\). But the assigned tags satisfy \(z<2a\), so \(P A_2^2=S_z<S_{2a}=Q A_2^2\), a contradiction.

**One contact, equal radii.** The arrays are
\[
 p=(2a,n_2,\delta,\pi/3),\qquad q=(\delta,n_2,2a,n_1).
\]
Since \(p_1=q_1\) and the radii are equal, the two endpoints reflect about \(O A_1\): their deviations from that ray are opposite and equal, and \(PQ=1\) makes their ordinates \(-1/2,+1/2\) in its frame. Put \(t=a+z\), the angle of \(A_3\) in this same frame. The vertical component of the unit segment \(P A_3\) has size \(1/2+\sin t\), so \(t\le\pi/6\). The assigned \(A_0\) labels have squared difference exactly \(2\sin a\) by reflection; they also have the old-angle difference formula
\[
 S_\delta-S_{2a}
 =4\sin((3a+t)/2)\sin((t-a)/2).
\]
Thus \(R(a)=2\sin((3a+t)/2)\sin((t-a)/2)/\sin a=1\). Holding \(t\) fixed, \(a<z<2a\) is exactly \(t/3<a<t/2\). Put \(u=(3a+t)/2>a\) and \(v=(t-a)/2<a\); the angles \(u,v,a\) are positive and acute throughout. The logarithmic derivative is
\[
 \frac32\cot u-\frac12\cot v-\cot a<0
\]
because cotangent strictly decreases. At the left endpoint \(a=t/3\) the continuous expression has value \(2\sin t\le1\). Therefore \(R(a)<1\) in the chamber, a contradiction.

## Replay

The standalone Python 3 checker uses only the standard library. Every geometric check is rational/integer directed enclosure or one of the two exact profile guards just proved. Any unresolved phase is a hard failure. The three printed SHA256 ledgers digest the ordered per-profile closure records.

`python diameter-degree-four-d5-equal-intermediate-all-contacts.py | diff -u diameter-degree-four-d5-equal-intermediate-all-contacts-replay.txt -`
