# Independent internal review: low-deficit three-edge hinge, 2094

**Verdict: PASS** for theorem.md SHA-256
d3c781cdd38716324bb5ebd92e2abe20c033d5e165a2df38a7279c06136d6bac.
This is a nonauthor analytic review, not formal verification, external
peer review or a claim of priority. It concerns exactly the graph
$P-U-Q-V$ with $h-1\ge3$ separate diameter edges and arbitrary
isolates. The low-deficit estimate is conditional on $\mu(1)>n$.
I checked the following local imports against these exact bytes:

* 2054 theorem 6c735e6309f58a659c48feed894edfcba56507aecc223477c32e1879e7dd5d6e,
  geometry 9a5c63ef3403a0833bc7ff868fd5c660d63183d32065056a2936cfd8b7beec47;
* 2064 theorem d8d2599646590a9ba3a51973e7d89780b4ab3840fc5451b86f24d0f02ac73468,
  geometry 78cb587f6d2f356cf6be5a9f8369584db4d7998ffc71163aee8b8e6d0a43554d;
* 2040 theorem 73219753c1aacc4883e881174cff58de54dfe93aa7ea3aa30b2c3e6c292fff0c.

## Thresholds and legality of transport

The lifted order and matching-normal comparison of 2054 §1
need neither sign of $\delta-p$. The actual bound
$D\le\sec(\pi/8)$ gives $p\le3-2\sqrt2<.172$ (use the secant
rather than squaring the rounded $1.084$). Two-step comparison
and clipping occur at the original lengths. Thus
$d\ge\sqrt{1-p}>.909$, the pinned acute tests hold, and the
active unit possibilities are just the two legs per jump and
the one extra diagonal. No reduced set is asserted to inherit
richness or to retain all three rankings.

I checked the strict range for both seam angles:
$\theta_0\le(D-1)x/(2D\sqrt{1-x^2/4})<(D-1)/\sqrt3$.
At $\beta=2\theta_0$ the sine in $PV^2$ equals
$x\cos\theta_0-x/(2D)$. The resulting square is strictly above
one by $2(D-1)<p$, and decreases through the allowed range.
This gives the strict interior bisection; reflection proves
the other. The cotangent comparison uses
$(\cot(\alpha/2)+\cot(\alpha/2+\theta_0))/2=(H+A_0)/x$.
Together with $p\le2xy\cos\lambda$ it proves $VJ<y$, not
merely $VJ<1$. The reflected strict comparison and midpoint
height test therefore license the seam witnesses even against
the extra hinge points, including when both seams are selected.

The ordinary locality proof of 2064's geometry §1 uses a facing
pair of diameters, not simplicity of both entire mate lists.
The augmented-side tests use the original ordinary witnesses
and a common mate at each seam. The two endpoint test on
ordinary singles disallows a new cross-panel tie through $PV$.
The bisection identity of its §2 is an algebraic strict test on
the stated disk inequalities for either sign of $H-1$ when
$\delta\le p$; the clipped radial step need not be a site or
feasible in all unit disks. The outer $Q$-half thus has only
its assigned $V$ list, except that the common seam point $J'$
is treated using both halves separately. The interchanged
statements hold at $U$. Within the inner parts the angle
of $QZ(\phi)$ starts at $\beta/2$, has derivative of sign
$D\cos\phi-1$ and ends at $\omega>\beta/2$, so the distance
decreases strictly between distinct permitted $\theta$;
use the reflected argument for $\phi$. As every listed pair
is subunit, only the first-first pair can attain $d$.

## Roles and simultaneous debits

The slot scan splits the exceptional passing pairs explicitly:
$UN=d$ uses its sole outer slot through $V$ if $VN=1$;
$PM=d$ past $PV=1$ requires $QM=1$ and is charged just
inward. It is **not** an additional $V$-flank charge. The
right regular flank inventory after removing that possibility
has precisely the $V,Q,U,M,N$ roles of 2064 §§4–5, with the
seam $J'$, ordinary junction and outer side of the pivot arc
retained. The other panel is disjoint under reflection. The
four-charge obstruction uses just these local incidences and
angles. The extra mate of $U$ beyond this panel does not enter
the estimate. In the receipt test on $Q$, the $R'$ sender has
distance at most $d$ to $U$ by lack of that support, which is the
extra-mate input required there. Saturation uses the stipulated
facing $V,Q$ diameters and $UN\le d$, not a central reserve.

At a pivot mark the two extremes would both be farther than $d$
from both mates. Besides the pivot, only the other leaf and the
opposite seam junction qualify, and the latter is strict at any
pin. Nonhinge components retain both incident jumps in one
restriction (the two neighbors still differ at $h=4$).
A marked ordinary junction has its regular extreme, which
suffices with the one-sided lens comparison in the **amended**
2064 §3; no second specified extreme was imported. Breaking at
a jump with no marked junction gives at most one such charge per
regular account and none to the hinge. If there were no break
then $j\le h$, all jumps would be empty and the unit identity
would give $\mu(1)<n$. Thus the regular routing and opposite
demand and double receipt checks apply. A marked sender on a
panel has the unique mate of its leaf. The two panel transfers
go across different jumps; the panel saving below does not
require a spare from one of those receiving regular vertices.
Reciprocal pins still cross every disjoint diameter, hence
cannot use a seam, and the strip credits stay at their own ends.

## Last unit in the center

The only overload after the inward and first-first charges needs
$PV\in\{1,d\}$, $J,J'$ selected with $JJ'=d$, both inward slots
used and no central single.

* For $PV=d$ the $Q$-use $X$ has $\theta_0<\theta<\beta$:
  passing needs $PV=1$ and the radial step toward $V$ is
  strictly inside the $P$-disk at $d$. In the sine difference
  the numerator is $(D-1)(D+1-x^2-\delta)$, and
  $D+1>2x^2+\delta$ follows from $x<d$. Thus
  $\beta-\theta>\theta_0$. In the only outstanding case
  $\theta>\beta/2$, so $XJ'<d$ by the bisector and the strict
  distance order. A later outer $Q$-position would make $X$
  inessential in this panel: not the extreme toward this
  jump, not marked on the radial interval, and not eligible
  for its flanks, ties or transfers. The inward debit stays
  in the center regardless. Otherwise $X$ is the sole outer
  $Q$-position by strict decrease of $PX$. For $VY=1$ on the
  competing list or $Y=N$ with $VN=1$, $PY\le d$. The rays
  following $VQ$ on the side opposite $VP$ satisfy
  $\cos\angle PVY\ge1/(2d)>VX/(2d)=\cos\angle PVX$.
  Thus $VY$ lies between $VJ'$ and $VX$, so $XY\le XJ'<d$.
  A subunit $VN$ gives $NX<d$ by the two radial steps instead.
  Hence $L_2=r=0$. The baseline without the extra unit now
  fits even in the four-charge exception. On a saturated strip
  the $MJ'=d$ exclusion leaves room for the half. On an
  unsaturated strip at most one ordinary mark and an end
  reciprocal fit their arm credits. On an empty vacancy
  $QM\le d$ excludes the exception; one mark or one receipt
  fits, not both, since receipt at $V$ precludes its mark
  and receipt at $Q$ needs the wing beyond $QV$.
* For $PV=1$, the reflection gives
  $UL^2=1+2p y^2H/(D^2(H+A_0))<D^2$: indeed
  $D^4A_0^2-H^2=p(D^2-(D^2+1)y^2/4)>0$.
  The equal $V$ radii and the sidedness relative to $VQ$
  force $\angle QVP>\angle QVL=\angle QVJ'$.
  Therefore $PX(\beta)>J'X(\beta)>J'J$. Any inward use
  at distance $d$ from $P$ must be beyond $QV$, including
  the passing polygon alternative, and hence farther than
  $d$ from $J'$. But $J'$ is inactive with just $U,V$ at
  one. This is impossible.

Finally the sum of the accounts is
$c-o+a+2i+g+2e+2(h-1)+4+3-(u+\chi)+\chi+s$,
exactly $2n+1-\ell-\mu(1)$. Integer richness gives
$\mu(d)\le n-\ell$. Equality $\delta=p$ is included;
the complementary range uses the separate theorem 2054,
not its high-deficit seam signs in this proof.
