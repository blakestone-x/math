# Odd saturation: the unique long chord of the common disks

Assume the saturated odd case of [the theorem](theorem.md):
$a=2k+1$ with $k\ge3$. We keep (1) and the notation there.
In particular $s$ singles and **both** ordinary doubles are the
only inactive sites, and $n=a+2+s$.

## 1. The two radii and the end rectangle

The total turn and the two unit legs give
$$
        2(k-1)x+\lambda<\pi,\qquad
        2r\sin kx=2R\sin((k-1)x)=1 .
$$
In fact $(2k-1)x<\pi$. Otherwise $\sin kx\le\sin((k-1)x)$
by subtraction of sines, so $r\ge R$ and by (1) $\lambda\ge x$,
contrary to the turn bound. Thus $r<R$.

Substituting the two leg identities in
$1=r^2+R^2+2rR\cos3x$ gives
$$
 \sin^2 x+4\sin kx\sin((k-1)x)\cos((k+1)x)\cos((k-2)x)=0.       \tag{2}
$$
Indeed with $A=kx,\ B=(k-1)x$ use
$\sin^2 A+\sin^2 B-4\sin^2 A\sin^2 B
 =\sin^2(A-B)+2\sin A\sin B\cos(A+B)$.
The last cosine in (2) is positive. Hence $x>\pi/(2k+2)$.
If $kx\ge\pi/2$, then $\cos((k+1)x)\le-\sin x$ since
$(k+1)x<\pi$. Also $\cos((k-2)x)>\sin(3x/2)>\sin x$
from $(2k-1)x<\pi$ and $x<\pi/5$.
But $\sin kx>\sin((k-1)x)\ge\sqrt3/2$, contradicting (2).
Consequently
$$
 \frac{\pi}{2k+2}<x<\frac{\pi}{2k}\le\frac{\pi}{6},\qquad
 \frac12<r<R<\frac1{\sqrt2} ,                                    \tag{3}
$$
using $(k-1)x>\pi/4$ for the last bound.

We record $D<6/5$. Take the three diameters at index pairs
$01,23,56$, possible already at $k=3$. For any pair of their
directions bounding a successive angular gap modulo $\pi$, orient
the vectors with that angle and interchange heads. For the pairs
involving $56$ the new lengths are each at most one, since the
active graph is precisely the path. For the other pair their sum
is at most $D+1$. The three gaps add to $\pi$, hence
$$
           4\arccos(1/D)+2\arccos((1+1/D)/2)\le\pi .
$$
At $D=6/5$ the angles exceed $.584,.409$ respectively by the
cosine series through degree six, already impossible. Both
increase with $D$. In particular
$$
             p<.44,\qquad \sigma<w<.231 ,
$$
as $w^2+\sqrt3w=p$.

Rotate the frame so the even row is the upper short arc and
the odd row the lower one. Each is symmetric about the vertical
through $O$. The left and right extremes are
$$
 E_\pm=(\pm1/2,b/2),\qquad U_\pm=(\pm1/2,-b/2)
$$
for the even and odd rows respectively, taking the rectangle center
as origin. Indeed their heights relative to $O$ are
$\frac12\cot kx$ and $-\frac12\cot((k-1)x)$, by (3) and the
leg identities. The diagonals are terminal diameters $D$, so
$$
 b=\sqrt p=\frac{\cot kx+\cot((k-1)x)}2,\qquad
 O=(0,c),\qquad c=\frac{\cot((k-1)x)-\cot kx}{4}\in(0,b/2).
$$
In particular
$$
       \frac cb=\frac{\sin x}{2\sin((2k-1)x)}>\frac16 ,
$$
since $0<\pi-(2k-1)x<3x<\pi/2$.

Put $h=\sqrt{1-p/4}>.94$ and $H=2h-1>.88$. The ordinary
junctions have coordinates
$$
                     J=(-H/2,0),\qquad K=(H/2,0),
$$
supported by $E_+,U_+$ and by $E_-,U_-$ respectively: the other
intersection on each side misses the opposite active disks.
These are actual sites by saturation. In particular $JK=H<1$,
so the actual third length satisfies $d\ge H$. We will use
$$
 1-H=\frac{p}{2(1+h)}<.57\sigma,\qquad
 1-H^2=\frac{ph}{1+h}<p/2<1.1\sigma.                            \tag{4}
$$

## 2. All active subunit distances are strictly below $H$

On each row the chords increase with step because $kx<\pi/2$.
The longest subunit same-row length is the even row's chord
of $k-1$ steps within that row, of length $r/R$. Indeed the
ratios $\sin((j-1)x)/\sin(jx)$ increase strictly for
$2\le j\le k$ by the determinant $\sin^2 x>0$. Now
$$
           1-(r/R)^2=\frac{2bc}{R^2}>\frac{2p}3>1-H^2 .
$$
Between rows the subunit lengths have odd path step at least
five, at most $2k-1$. Since $(2k-1)x<\pi$, their squares are
at most
$$
           1-4rR\sin4x\sin x=1-2p\cos2x<1-p<H^2 .
$$

## 3. The unique diameter of $\mathcal K$ is $JK$

First $\mathcal K$ is strictly inside the active polygon.
For a seam, its span $z$ satisfies
$$
           z^2/p\le\frac{R/r}{2\cos x}<1,
$$
by (1) and $R/r=\sin(kx)/\sin((k-1)x)<k/(k-1)\le3/2$.
Its common diameter mate has altitude $\sqrt{D^2-z^2/4}>1$
above the seam side, so its unit disk stays strictly on the
interior side. The ordinary sides $E_\pm U_\pm$ are tangent to
the unit disk centered at the opposite even extreme; the point
of tangency itself is active and not in $\mathcal K$.

It follows that $\operatorname{diam}(\mathcal K)<1$. Indeed each
point there is within one of every active vertex and thus strictly
within one of every interior point, by strict convexity of squared
distance. At either end of a diameter of $\mathcal K$ a single
tight disk would give a local maximum along an open unit arc,
requiring distance at least one from the other end. Hence only
junction pairs need be tested.

For a seam with pivot $P_i$ at radius $q=r$ or $R$, the junction
$S_i$ lies at radius $q-f(z)$ on the ray $OP_i$. This follows
from (1) by reflection in the ray: the chord of the two mates
is on the opposite side of $O$, and the junction is displaced
by $f(z)$ toward that chord with $0<\sigma<f(z)<w<q$.
The displacement is constant for pivots of a given row.

* Two seam junctions in one row have distance at most
  $1-\sigma/R<1-\sigma<H$ by (4).
* Across rows the distance is at most
  $r+R-2\sigma\le D\sec(x/2)-2\sigma<H$. For the first comparison
  with $D$ use (1), or
  $D^2=(r+R)^2\cos^2(x/2)+(R-r)^2\sin^2(x/2)$.
  For the strict comparison, $\cos(x/2)>.96$ and
  $p>\sqrt3\sin^2 x$ by (1),(3), so
  $$
  \sec(x/2)-1=\frac{\sin^2 x}{4\cos^3(x/2)(1+\cos(x/2))}
                <.15\sin^2 x,\qquad D(\sec(x/2)-1)<.24\sigma .
  $$
* For an ordinary junction, say $J$, put $q_0=JO$.
  Then $q_0^2=H^2/4+c^2<.36$. Writing $f=f(z)$, linear
  interpolation from $P_i$ toward $O$ and $JP_i\le1$ give
  $$
   JS_i^2\le 1-f\left[(1-q_0^2)/q+q-f\right]
          < 1-1.36\sigma <H^2 ,
  $$
  since the bracket exceeds $2\sqrt{.64}-.231$.

This proves uniqueness. Among all inactive pairs there is
therefore at most one $d$-pair, even at $d=H$.

## 4. The two end charges and the missing bonus

Each active vertex is visible at scale one in the sense of
[1899](../exposed-targets-pinned-distance-degree-1899/theorem.md):
take a point on its arc of $\mathcal K$. This witness is within
one of all active sites and within $H$ of every inactive site.
Moreover $D^2<1+H^2\le1+d^2$.

For an inactive $X$, scan active vertices on either side of a
unit support ray from $X$. Rays occur in polygon order since $X$
is interior. A $d$-contact lies strictly in the acute sector
relative to any support, by the preceding bound. By the scan
in 1899, after the first subunit active vertex in that sector
all later ones there are strictly closer, hence below $d$.
Thus the only candidate $d$-contacts are the two immediate
neighbors outside the one- or two-vertex support block.

At $J$ these candidates are obtained by rotating $E_+$ through
$2x$ and $U_+$ through $-2x$ about $O$. Their squared distances
to $J$, in that order, differ by
$$
               2c\left[(1+H)\sin2x+b(\cos2x-1)\right]>0 .
$$
Indeed $b\tan x<1+H$ by (3) and $b^2=p<.44$.
So $J$ has at most one such contact, and likewise $K$ by reflection.

For the $s$ singles, count one ordinary allowance per single and
one bonus for a tie at $d$ between both neighbors. At most one
bonus is possible per active support. The bisector of the two
neighbors is at distance at most $b$ from the support: their
midpoint is on it and both adjacent side lengths are at most $b$
by §3. Its intersections with the unit circle at the support are
therefore separated by at least $2\sqrt{1-b^2}>1$, and cannot
both belong to $\mathcal K$.

Finally the bonus cannot occur at **every** support. Each row
has an internal vertex, including when $k=3$. At such a support
of radius $q$, the bisector is the radial line through $O$,
and the only possible single on it lies at radius $1-q$ on the
opposite ray: the other intersection is outside the active
polygon. A bonus would give
$$
                  d^2=1-4q(1-q)\sin^2 x .
$$
These two values for $q=r,R$ are different since $1/2<r<R$.
Thus there are at most $a-1$ bonuses.

Combining §§2–4 gives
$$
            \mu(d)\le 0+1+2+s+(a-1)=a+2+s=n .
$$
This argument does not assume that $JK$ is itself the third
distance. $\square$
