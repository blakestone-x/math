# When the second and third distances are both rich on a regular odd diameter polygon

Let the exact diameter endpoints of n distinct planar points form
a regular odd k-gon, k≥5. If the second- and third-largest distinct
distances both occur on more than n unordered pairs, then the
**minimum** occurs at most 3t times, where t is the number of
sites strictly inside every closed disk of second-largest radius
centered at a diameter endpoint. In particular the minimum occurs
fewer than n times.

This strengthens the conclusion in one case of the
[regular odd polygon theorem](../regular-odd-diameter-endpoints-rare-distance-1887/theorem.md):
we specify the minimum in place of an intermediate chord. We
impose no number-of-distances or saturation assumption.

## The coincident rays

Use the notation and preliminary results of §§1–4 of that proof.
Normalize the second-largest length to one. Write θ=π/k,
c=cos θ, A for the regular polygon vertices and K for the
intersection of their closed unit disks. The two hypotheses
give k≥7, no nonjunction boundary sites, and t<j≤k where j
counts the occupied junctions. In fact §3 excludes nonjunction
sites and §4 excludes k=5 under these hypotheses. Write

    R=1/(2 cos(3θ/2)),    r²+2cRr+R²=1,     0<r<1/2<R,
    L²=R²+r²+2Rr cos(3θ).

The k junctions of K lie at radius r on the rays of the k
vertices (odd k); each contributes two pairs of length L with
A. Section 2 gives

    L>R,       L>diam(K),       L>every subunit length in A.

A junction's largest subunit distance to A is L. The third
length must be L: if larger, the only contributions are between
the t interior sites and A, at most 2t<n pairs by circle
intersection since the length exceeds R. Thus every interior
site lies in the intersection of the closed radius-L disks at A.

Let b of those t sites have two active contacts at L. Counting
pairs at this length gives

    n=k+j+t < 2j+t+b,      hence j+b>k.

Those b sites are the occupied junctions of the new disk
intersection. Indeed, the two angularly farthest vertices must
tie, which can happen for a noncentral site only on the same
k rays as before. On each ray the new junction is at the
unique radius z satisfying

    z²+2cRz+R²=L²,      0<z<r.

All t sites have radius at most z by the same angular argument.
The strict inequality j+b>k therefore forces an occupied pair
of junctions on the same ray, at distance d=r−z.

## Separation

We claim

    d < R−r < 2r sin θ.

For the first inequality put x=r/R. Since
1+2cx+x²=1/R²=2+2 cos(3θ),

    L²/R²−[(2x−1)²+2c(2x−1)+1]=(x−1)²(x+2c−1)>0.

So z/R>2x−1 by monotonicity at nonnegative arguments (automatic
if 2x−1<0). For the second inequality write S=sin θ<1/2 and
Q=1+2 cos(3θ)=1+8c³−6c. Since c>9/10 by §2 of the cited proof,
Q>7/5. For H(v)=v²+2cv−Q we have H(x)=0 and

    (1+2S)² H(1/(1+2S)) = 4S[(2c−Q)S+c−Q] < 0,

using c≤1 and Q>7/5. Thus x>1/(1+2S), proving the claim.

## Counting the minimum

Let m be the global minimum distance. Then m≤d. All pairs
involving A have length at least R−r (within A the shortest side
has length 2R sin θ). Distinct occupied outer junctions have
distance at least 2r sin θ. Hence a minimum pair is either
internal to the t interior sites or joins an interior site to
an outer junction. The latter is possible only at m=d, on a
common ray, with the interior endpoint at radius z. Each such
endpoint is a strict hull vertex of the t sites by the radial
support line of their enclosing disk. It can be incident to
only one such pair because the outer junction on its ray is
unique.

If the t sites are noncollinear with v hull vertices, their
internal m-pairs form a straight-line plane graph. No edge can
pass through another site; crossing edges would have two
opposite sides of their quadrilateral of total length strictly
less than 2m. Thus there are at most 3t−v−3 internal pairs
by completing to a triangulation, and at most v additional
radial pairs. In the collinear or singleton case the internal
count is at most t−1 and the radial count at most t (here t≥1
by j+b>k). This proves the claimed bound; 3t<n follows from
t<j≤k and n=k+j+t.
