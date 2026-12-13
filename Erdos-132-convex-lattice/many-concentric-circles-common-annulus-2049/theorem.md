# Rare distances on many concentric circles in a bounded-width annulus

Let a finite planar set of n distinct points have minimum distance m. For some
center O, let the points other than O lie on k occupied concentric circles, all
with radii in [r m, (r+W)m], where W>=0 and r>=max(100,10W).
Define
$$
L=\max(6,4W),\quad
S_0=\binom{k}{2}\left\lfloor k(1+11W/5)\right\rfloor,\quad
B=2+k+\left\lfloor k(1+11L/10)\right\rfloor+(2k+2)S_0.
$$
If n>1+6B, at least two represented distances occur on at most n unordered
pairs. In particular, the cardinality threshold is O(k^4(1+W)). Width W is
measured in units of the actual minimum separation. Neither unrestricted
radii nor arbitrary numbers of radii at a fixed threshold are asserted.

## Geometry and short distances

Rescale so m=1. Denote the diameter by D. Its multiplicity is at most n by
Hopf–Pannwitz (see [Erdős, 1946, Theorem 3](https://users.renyi.hu/~p_erdos/1946-03.pdf)).
Assume for contradiction that every represented distance strictly below D
has multiplicity >n.

For positive sites P,Y of radii x,y in the band and distance at most a, with
a<=L, their smaller angular separation theta satisfies
$$
 y\theta\le
 \frac{a\sqrt{y/x}}{\sqrt{1-a^2/(4xy)}}\le(11/10)a.
$$
Indeed the cosine rule gives 2 sqrt(xy) sin(theta/2)<=a, and
arcsin u<=u/sqrt(1-u^2). Since L<=2r/5 and y/x<=11/10, the squared factor
is at most (11/10)/(24/25)<(11/10)^2. On each circle of radius y, any two
sites have minor angular separation at least 1/y, by the chord bound by
arclength. An interval of angular length at most (11/10)a/y therefore
contains at most 1+(11/10)a sites. For a fixed positive pin, all short
neighbors are covered by two such intervals on each ring; in a sector
on one side only one interval is needed on each ring. The center has no
neighbor at distance <=L because r>L.

Consequently when D>2W, there are at most floor(k(1+11W/5))
represented positive distances at most 2W. In fact each has multiplicity
>n, whereas the total number of pairs at distances at most 2W is at most
n k(1+11W/5). For W=0 there are no such positive distances; the argument
below has no dipole, and S_0 is still a permissible upper bound. If there
are no represented distances in [L,4r/3] strictly below D, there is no
need to count signatures; alternatively if a distance in that interval
exists, then D>=L>2W, as required.

## Moderate distances and short target pairs

Discard, for the moment, the diameter and at most k center-to-circle
lengths. For any represented distance l in [L,4r/3] remaining, at least
one positive pin P has two l-neighbors on the same open angular side
of OP. Otherwise every positive point has degree at most two at length l.
Same-ray and opposite-ray targets do not occur: their distances would be
at most W or at least 2r, respectively. There are no center edges at the
length under consideration. A same-side pair has distinct target radii,
since a circle about P intersects each target ring in at most one point on
each angular side.

In fact for any such same-side pair Y,Z at a common distance l from P,
its length z=|Y-Z| satisfies z<=2W. On the indicated half of the circle
about P, use the radius y=|OY| as coordinate. It varies strictly
monotonically between its extremes, and the whole interval between the
two target radii is traversed. The magnitude of derivative of radial
distance along the l-circle by arclength is |sin beta|, where beta is
the angle at Y between YO and YP. By the cosine rule
$$
 |\cos\beta|\le l/(2r)+W(1+W/(2r))/l.
$$
For example the negative part of the cosine is at most the second term;
for the other sign, bound y and x in [r,r+W]. The right side is convex in
l, so use the two endpoints. At L it is at most 1/5+21/80<3/4. At 4r/3
it is at most 2/3+63/800<3/4. Thus the arclength between the targets is
at most (4/sqrt(7)) times their radial difference, in particular at most
2W. These inequalities also exclude singular endpoints of the branch.

Call the unordered pair of distinct target radii together with the
represented short length z a signature. At most S_0 signatures are
available. Each signature determines the oriented-center configuration
of the two targets up to rotation and reflection, by the cosine rule.
After bringing a realizing target pair to one canonical configuration,
a source pin at a specified radius must lie on the perpendicular
bisector of their segment and the specified circle about O. There are
at most two possibilities, each giving at most one moderate length.
Thus there are at most 2k S_0 represented moderate lengths outside the
omitted k+1 labels.

## One-sided count

A closed sector of angle pi/3 contains at least (n-1)/6 positive sites
by averaging over rotations. Choose a pin P of minimum angle in that
sector, so all the other sites in the sector are on one side or on
the same ray. For any such site, the distance to P is at most
$$
 \sqrt{W^2+(r+W)^2}\le \sqrt{122/100}\,r <4r/3.
$$
This follows from the cosine rule using angle at most pi/3. There are
at most floor(k(1+11L/10)) other sites with distance <L by the one-sided
short interval count. Of the moderate neighbors count at most one
per represented label (at most 2k S_0+k+1), and then charge the excess.
For a label with t neighbors, t-1<=binom(t,2); each unordered pair of
neighbors creates a signature with z<=2W as above. The pair estimate
also applies to omitted moderate labels. A fixed signature can occur
at most twice in this excess over all labels at P: fixing its radius
gives at most two possible labels, and at a fixed label only one
target per ring lies on the sector side. Hence excess at most 2S_0.
Including P itself there are at most B sites. This contradicts n>1+6B.

The only external multiplicity theorem used is the planar diameter
bound. This is a common-annulus extension of the short-target-pair
method for three circles; no priority claim is made.
