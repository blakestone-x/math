# A uniform threshold for the regular even strict lens

Let the exact set of diameter endpoints of a finite set of $n$ distinct
planar sites be a regular even $k$-gon $A$. Normalize the second-largest
distance to one. With origin the polygon center and circumradius $R$,
set
\[
     D=2R>1,\quad \theta=\pi/k,\quad h=k/2,\quad
     r=\sqrt{1-R^2\sin^2\theta}-R\cos\theta.
\]
Assume $r>1/2$. Let $B$ comprise the sites outside $A$ incident to
unit pairs, and $q$ be the maximum number of sites of $B$ in a
half-open angular gap between consecutive active rays (include the
first counterclockwise ray).

**Theorem.** If $k\ge100\,000$, then at least two distinct distances
occur on at most $n$ unordered pairs each. This holds with arbitrary
additional sites subject to the stated hypotheses. In fact the argument
below proves the sparse-gap case already for
\[
                         k\ge 316,\qquad k>44q+16 .             \tag{1}
\]
The other case for $k\ge100\,000$ follows from the
[dense-gap theorem](../regular-even-dense-gap-1938/theorem.md):
either $q\ge2000$, or $44q+16\le87\,972<100\,000$.

We prove (1). The contact count and small-angle facts we use from
§§1–2 of the dense-gap proof require only $\theta<0.01$ and not the
density hypothesis; indeed $\pi/316<0.01$.

## 1. Profiles

Suppose every distance other than $D$ occurs more than $n$ times.
Write $L$ for the number of distinct distances, $b=|B|$,
$i=n-k-b$. By the contact count and the pair bound in §1 cited above,
\[
  L<n/2,\quad i<h,\quad
  \text{there exists a member of $B$ of radius different from $R$.}    \tag{2}
\]
For the last assertion each opposite gap pair with at least three
active contacts of cut endpoints supplies one; there are more
than $k/4$ such pairs. Here a cut is a unit pair entirely outside $A$.
Let $K$ be the intersection of the closed unit disks centered at $A$.
Put $t=\max(R,r)$, $c=\cos\theta$. Radii in $A,B,\partial K$ lie in
$[1-t,t]$ with $t<1/2+0.13\theta^2$. Also
\[
                             1-t>tc.                            \tag{3}
\]
Indeed the larger of $R,r$ is below the positive root of
$z^2+cz=3/4$ since the smaller is above $1/2$ and
$R^2+2Rrc+r^2=1$. At $z=1/(1+c)$ the left side exceeds $3/4$
by $(1-c)^2/(4(1+c)^2)$.

Identify the plane with $\mathbb C$, choosing active vertices
$A_j=R e^{2ij\theta}$, where the imaginary unit in exponentials is
denoted by $i$ independently of the count in (2).
For any site in $B$ rotate its direction by an integer multiple of
$2\theta$ into $[0,2\theta)$, obtaining a representative
$P=\rho e^{i z}$ with $0\le z<2\theta$. Two sites represent the
same profile exactly when these representatives agree. No reflection
is needed. Each profile supplies $h$ actual distinct distances
\[
       f_P(j)=|R-e^{2ij\theta}P|\qquad(0\le j<h):
\]
rotate back to the original site and an actual active vertex.
The angles $2j\theta+z$ strictly increase in $[0,\pi)$.
We will also use the $h$ active chords
$u(j)=2R\sin(j\theta)$, $1\le j\le h$.

## 2. Disjoint mixed bins in one gap

Take a gap containing $q$ sites of $B$. Apply the same rotation to
the entire gap to obtain its $q$ representatives. Let
\[
             v(j)=|R-(1-R)e^{2ij\theta}|.
\]
For $3\le j\le h-4$ all $q$ values $f_P(j)$ lie in
$[v(j),v(j+1))$ and are distinct.

To check this, compare the rotated gap at angles
$[2j\theta,2(j+1)\theta)$ to the fixed pin $A_0$. Along any of
the three ordered lists of §2 of the dense-gap proof (all $B$ sites
of a gap; cut endpoints with the nearer active corner added; or
the boundary arc of $K$), distances to that pin increase strictly
with angle in this range. Indeed the tangent argument there gives
absolute logarithmic radial slope for the two-point interpolant
at most $\tan(2.8\theta)<2.81\theta$; the angular separation
$\Delta$ lies in $[6\theta,\pi-6\theta]$, so
\[
       \sin\Delta\ge\sin(6\theta)>5.99\theta
                       >2.81\theta\,(t/(1-t)+1).
\]
These estimates follow already from
$\sin x\ge x-x^3/6,\ \cos x\ge1-x^2/2$ and
$t/(1-t)+1<2.1$. The squared-distance derivative along the
interpolant is therefore positive as in §2 there.

Distance increases also with the target radius at fixed such angle,
because $1-t>tc$. Hence lifting to $\partial K$ gives the strict
upper bound from the farther ray, excluded from the gap. On that
ray the boundary radius is $1-R$, as it is on every active ray.
For the lower bound a boundary site is no closer than the nearer
boundary endpoint. An interior site of $K$ in $B$ is necessarily a
cut endpoint, hence strictly farther than the nearer active corner,
which itself is farther than the boundary endpoint at the same angle.

The $v(j)$ increase strictly. The only active chord which can lie
in this bin is $u(j)$: indeed
\[
  u(j-1)< 2(1-R)\sin(j\theta)\le v(j),\qquad
  v(j+1)<u(j+1).
\]
The first strict inequality uses
$\sin((j-1)\theta)\le c\sin(j\theta)$ and (3), and the last uses
radial increase. Furthermore $f_P(j)=u(j)$ happens at most once
per profile. The difference
\[
                  |R-e^{i\phi}P|^2-|R-e^{i\phi}R|^2
\]
is a first harmonic plus a constant, positive at $\phi=0$ (the
site is not active) and negative at $\phi=\pi$ (the representative
belongs to $K$ and $-R$ is active). It thus has one root in
$(0,\pi)$: there is another in $(\pi,2\pi)$ and at most two per
period. Consequently we have at least
\[
                      (h-6)q+h-q                                \tag{4}
\]
different mixed and active lengths.

## 3. Bounded overlap with an extra list

Two chords with endpoint radii in $[1-t,t]$ and minor angles in
$[0,\pi]$ that differ by at least $2\theta$ cannot have the same
length. In fact, let $\alpha<\beta$ be their angles. The longer-angle
chord has length at least $2(1-t)\sin(\beta/2)$ by the cosine law.
For $\alpha\ge\theta$, radial monotonicity from (3) bounds the other
by
\[
     2t\sin(\alpha/2)\le 2tc\sin(\beta/2)
                         <2(1-t)\sin(\beta/2).
\]
For $\alpha<\theta$ the shorter-angle chord is at most
$2t-1+t\theta<0.51\theta$ by changing the radius along one ray
and then using a circular arc. The other chord has length at least
$2(1-t)\sin\theta>0.99\theta$.

Now consider an extra list of either type:

* a new profile $f_Q$ with representative different from every
  one in the chosen gap;
* chords $2\rho\sin(j\theta)$, $1\le j\le h$, on a circle of radius
  $\rho\in[1-t,t]$ with $\rho\ne R$, taking only indices actually
  realized by a pair of sites of that radius at angle $2j\theta$.

It overlaps any **one** profile used in (4), or the active chord
list, in at most four values. Indeed each angle list is in a translate
of the grid of step $2\theta$, and the difference has to lie strictly in
$(-2\theta,2\theta)$, giving at most two possible integer index
shifts. At a fixed shift the difference of squared lengths is a
constant plus a first harmonic of the varying angle, giving at most
two roots unless identically zero. For two mixed profiles, identity
requires equal radii and equal offsets modulo $2\theta$, hence
identical representatives. The active chord list is the same
formula with representative $R$, unavailable for a site in $B$.
For the second type compared to a mixed profile of radius $\sigma$
(or $\sigma=R$ for the active list), identity would require
$2\rho^2=R^2+\sigma^2$ and $\rho^2=R\sigma$ by comparing constants
and harmonic amplitudes. This forces $\rho=R$, excluded.

## 4. The count, including missing rotations

Put $M=kq-b\ge0$. If a new profile exists it contributes $h$ lengths
before overlaps. Otherwise every member of $B$ is among the $k$
possible rotations of one of the $q$ representatives in the gap.
Exactly $M$ of these $kq$ positions are missing. By (2) one of the
profiles has radius $\rho\ne R$, and it has at least $k-M$ actual
occupants. Fixing one such occupant gives at least $(k-M-1)/2$
distinct same-radius chords, since each positive distance can be
taken at most twice to the circle from this point on it. These are
realized lengths of the second type above. The estimate remains true
if its right side is negative. No simultaneous occupancy of formal
rotations is assumed.

Thus in both cases we may add at least
$h-(M+1)/2-4(q+1)$ to (4). As
$n/2=(q+1)h-M/2+i/2$, this yields
\[
 L-n/2\ge h-i/2-11q-9/2 \ \ge\ k/4-11q-4>0
\]
by $i\le h-1$ and (1). This contradicts (2) and proves the theorem.

The cutoff is only a sufficient condition. This argument does not
settle smaller regular diameter layers in general or the unrestricted
planar conjecture.
