# Sharp inradius bounds for curvilinear polygons with bounded corner turns

**Problem.** A smooth simple closed curve turning to the left with curvature at most $\kappa$ encloses a disk of radius $1/\kappa$. Positive corner turns invalidate that conclusion, even for convex curves. What radius is still forced if both the number and the sizes of those turns are limited?

## 1. Statement

Orient the boundary of a closed Jordan domain $K$ in the plane with its interior on the left. Its sides are positive-length regular $C^2$ arcs, $C^2$ up to their endpoints, and its corners turn to the left by angles in $(0,\beta]$. There are $n$ corners, $2\le n\le m$, and
$$
                   0<\beta<2\pi/m .
$$
Angles here are **exterior turns**; a turn $\beta_i$ means an interior angle $\pi-\beta_i$. The signed curvature on every open side is at most $\kappa>0$. We do not assume a lower curvature bound, convexity, circular sides or a combinatorially regular medial axis. Let $r$ be the inradius, i.e. the maximum radius of a closed disk contained in $K$.

**Theorem.** Put $k=\lfloor m/2\rfloor$, $a=\sin(k\beta/2)$, $b=\sin(\beta/2)$. Then
$$
 \boxed{\displaystyle \kappa r\ \ge\ 1-u_m,\qquad
 u_{2k}=a,\qquad
 u_{2k+1}=\frac{2a^2}{\sqrt{4a^2-b^2}} .}                         \tag{1}
$$
For $m=2,3$ the bound is attained. For every $m\ge4$ it is **strict**, with the displayed right side still the infimum. In all cases the infimum is the same if one requires **exactly $m$ corners, all of turn $\beta$**, convexity, and sides that are line segments or circular arcs of curvature $\kappa$.

For example, with interior angles $120^\circ$ the four sharp values of $\inf\kappa r$ are
$$
 \begin{array}{c|cccc}
 m&2&3&4&5\\ \hline
 \inf\kappa r&1/2&1-1/\sqrt3&1-\sqrt3/2&1-3/\sqrt{11}.
 \end{array}
$$
At six such corners even arbitrarily small regular straight hexagons are allowed. The proof uses a local estimate for arcs with **unequal** positive corner turns. Two or three groups of corners, not a regular $m$-gon, govern the sharp constructions.

[Sharp examples](examples.md) · [Sources, comparisons and diagnostics](sources.md)

## 2. Disks tangent to a side

Dilate lengths by $\kappa$ and write $r$ for the new inradius, so the curvature upper bound is one. We work with $r<1$, the only case needing proof. Write $\Gamma=\partial K$, $J$ for positive rotation by $\pi/2$, $N$ for the outer unit normal, and $T=JN$ for the positive unit tangent. In arclength $N'=cT,\ T'=-cN$ with $c\le1$ the signed curvature.

No positive inscribed disk touches a corner, since a tangent half-plane at a disk boundary point cannot fit in a sector of opening less than $\pi$. At a smooth point $P$, a tangent disk of radius $R$ inside $K$ must have center $P-RN(P)$. Such disks are nested, and the maximum possible radius $R(P)$ is positive and continuous along each open side. In fact
$$
  \frac1{R(P)}=\max_{Q\in\Gamma}
      \frac{2N(P)\cdot(P-Q)}{|P-Q|^2},                            \tag{2}
$$
with diagonal value $c(P)$. The quotient has this continuous extension locally on the side by Taylor's formula in arclength. The maximum exists and is positive (follow the inward ray to its next boundary point). The formula follows by requiring every boundary point to be outside or on the disk. This suffices for containment, since the open disk is connected and contains points just inward of $P$. Joint continuity on compact subarcs times $\Gamma$ gives continuity of the maximum. As $P$ tends to a corner, $R(P)\to0$, since a subsequential positive-radius limit would touch the corner.

Write $D(P)$ for this maximal tangent disk. As $1/R(P)\ge1/r>1\ge c(P)$, it has at least one further contact. Conversely every inscribed disk with two contacts is the maximal tangent disk at each of them: a strictly larger tangent disk there would have the other contact in its interior. Thus two distinct such disks share no contacts.

**No alternation.** Contact pairs of two distinct multiply tangent disks cannot alternate on $\Gamma$. The open segment joining two contacts lies in the interior of $K$. Chords with alternating endpoints would meet, by separation of the Jordan disk by the first chord. But the difference of the two squared distances to the centers minus the corresponding squared radii is affine. It has strictly opposite signs on the two contact sets and hence on the chords.

**One contact per open side.** Otherwise take a pair of contacts on a compact subarc of a single side. At its arclength midpoint use the maximal tangent disk. If this midpoint is already a contact of the original disk, take it and one endpoint. Otherwise any second contact of the new disk must lie strictly within that subarc by no alternation. In both cases we have a new pair of contacts separated by at most half the arclength. Iterating gives pairs coalescing on that compact subarc. Their quotients in (2) are at least $1/r>1$, contradicting the diagonal limit. In particular all the contact sets used below are finite.

## 3. Turning bound across a disk contact gap

The next lemma only needs that the individual corner turns are in $(0,\pi)$. Use a disk of radius $R$ with two contacts $P,Q$, in that order along the positive boundary arc under consideration. Let $A$ be the **sum of corner turns** on this arc, not including any smooth turning. Let $\theta\in(0,2\pi)$ be the counterclockwise angle from $N(P)$ to $N(Q)$. Since the disk is tangent at both points, these normals are distinct.

**Contact lemma.** Suppose $0<A<\pi$ and $\sin(A/2)<1-r$. Then
$$
  \theta<\pi,\qquad
  \theta\le F_R(A):=
        2\arcsin\!\left(\frac{\sin(A/2)}{1-R}\right).             \tag{3}
$$
If the arc contains at least two corners, we may also allow $\sin(A/2)=1-r$, and the inequality $\theta\le F_R(A)$ is then and throughout the two-or-more-corner case **strict**. All inverse sines here have range $[-\pi/2,\pi/2]$.

**Proof.** For $0<R<1$, on its indicated domain $0\le A\le 2\arcsin(1-R)$, $F_R$ is continuous, strictly increasing and strictly convex. Its derivative in the interior is
$$
             \frac{\cos(A/2)}
              {\sqrt{(1-R)^2-\sin^2(A/2)}}.
$$
Its derivative is strictly increasing for $A>0$, by differentiation. In particular if positive $A_j$ sum to $A$ with at least two summands, then $\sum F_R(A_j)<F_R(A)$, by strict convexity and $F_R(0)=0$.

Induct on the number of corners in the arc. If the disk already touches the arc between $P$ and $Q$, split at all those contacts. Every subarc has a positive smaller number of corners by §2, and the hypotheses with strict sine bound apply to each. Adding the angle bounds by induction gives a sum strictly less than $F_R(A)\le\pi$. The sum is the desired oriented angle modulo $2\pi$, hence exactly that angle. This proves (3) with strict inequality in this case.

Now suppose there is no intervening contact. Move $P$ forward by arclength $t$ along the first side toward the first corner, using its maximal tangent disk. At any strictly intermediate point of this motion every other contact must lie in the original open arc $PQ$, by no alternation: the new disk is distinct from the original disk and cannot share either endpoint. No second contact can be on the first side. For $t>0$ small the other contact is unique and lies on the last side near $Q$. Indeed, any limit of other contacts must be an original contact in the closed arc $PQ$, and cannot be $P$ since they belong to other sides. Uniqueness on the last side follows from §2.

If there is just one corner, the last side is the only possible other side throughout the motion. Both contacts tend to that corner as $R(t)\to0$, so the terminal angle is $A$ by the one-sided normals. If there are at least two corners, the motion reaches a **first** disk with a contact on an intermediate side before the first corner. Such contacts occur near the corner because the radius tends to zero there and the last side is separated from that corner. The first time exists by continuity of the disks and compactness of the closed sides; a positive limiting disk cannot touch a corner. A contact on the last side persists to this time by the same argument. Before this time that contact is unique and continuous, and at the terminal time it is the unique contact on the last side. The first moving point and this last-side point enclose the original corner list between them. Split there at the new intervening contacts as in the preceding paragraph. At this terminal disk the angle is strictly smaller than $F_{R(t)}(A)\le\pi$.

For completeness we justify transport back to the initial disk. Before the terminal time let $P(t)$ and $Q(s(t))$ be the contacts, with $s$ positive arclength along the last side. Write $p,q$ as subscripts for the two contacts, $a_p=1-Rc_p$ and $a_q=1-Rc_q$; these are positive. Differentiating the common center gives
$$
        a_pT_p-R'N_p=a_qs'T_q-R'N_q .
$$
This differentiation is valid by the implicit function theorem applied to equality of the two center expressions: the two columns in $R,s$ have determinant of absolute value $a_q(1-\cos\theta)>0$. The continuous contact selection therefore follows a $C^1$ branch on the open time interval. No regularity of the full set of maximal disks is required. Taking scalar products with $N_q$ and $N_p$ yields
$$
 R'=-a_p\cot(\theta/2),\quad s'=-a_p/a_q,\quad
 \theta'=-a_p(c_p/a_p+c_q/a_q).                                    \tag{4}
$$
At $\theta=\pi$ the second equation follows directly from the vector equality ($T_p=-T_q$). On the branch where $\theta\le\pi$,
$$
 \frac{d}{dt}\big[(1-R)\sin(\theta/2)\big]
   =a_p\cos(\theta/2)
      \left[1-\frac{1-R}{2}
                   \left(\frac{c_p}{a_p}+\frac{c_q}{a_q}\right)\right]
   \ge0.                                                           \tag{5}
$$
Indeed $c/(1-Rc)\le1/(1-R)$ for every $c\le1$; arbitrarily large negative curvature causes no change of sign.

The angle is continuous in $(0,2\pi)$ with the limits just described at both ends of the motion. At the terminal end it is less than $\pi$, and the quantity on the left inside the derivative in (5) is at most $\sin(A/2)$, strictly less for two or more corners. If the angle ever reached $\pi$, take its last such time. The quantity there would be at least $1-r$, contradicting (5) up to the terminal end, also when $\sin(A/2)=1-r$ in the strict case. Thus $\theta<\pi$ throughout. Apply (5) back to the initial disk to obtain (3), with the claimed strictness. This completes the induction.

## 4. Optimizing the corner counts

Choose a largest inscribed disk of radius $r$. Its contact normals are not contained in any open semicircle. Otherwise a small translation of its center away from those normals increases the distances to every contact and to boundary points near the contact set, while the remaining compact part of the boundary has positive slack. This contradicts maximality.

List the contacts in positive order on $\Gamma$, cyclically, and let $j_i\ge1$ count the corners in the intervening arcs. Then $\sum j_i=n\le m$. Let $d_i\in(0,\pi]$ be the **shorter** angular distances between the corresponding successive normals. We need only
$$
                            \sum_i d_i\ge2\pi.                      \tag{6}
$$
Indeed join successive normals on the unit circle by shorter arcs, choosing either for ties. A nonzero winding gives (6). Otherwise lift to a closed real angle path. Its range has width at least $\pi$ by the semicircle obstruction, and its variation is at least twice its width.

Put $u=1-r$. For $1\le j\le k$ use the functions
$$
              f_u(j)=2\arcsin\left(\frac{\sin(j\beta/2)}u\right)
$$
when $u\ge a$. For gaps with $j_i\le k$, (3) gives $d_i\le f_u(j_i)$ by monotonicity, since their total corner turns are at most $j_i\beta\le k\beta<\pi$. This applies when $u>a$, and also for $u=a$ if $k\ge2$ (the only possibly critical gaps then have $k$ corners). The comparison is strict whenever $j_i\ge2$. On $[0,k]$, $f_u$ is strictly convex and increasing with $f_u(0)=0$.

**Even case, $m=2k$.** If $u>a$, every gap of size $j_i\le k$ has
$$
         d_i\le f_u(j_i)\le (j_i/k) f_u(k)< j_i\pi/k .
$$
For $j_i>k$ the last strict comparison is automatic. Summing contradicts (6). If $u=a$ and $k\ge2$, the last strict bound still holds after comparing $d_i$ to $j_i\pi/k$: at $j_i=k$ use strictness in (3), and at $j_i<k$ use strict convexity. Thus equality in (1) is impossible then.

**Odd case, $m=2k+1$.** There is a unique $u_*\in(a,1)$ satisfying
$$
                      2 f_{u_*}(k)+ f_{u_*}(1)=2\pi .              \tag{7}
$$
The left side is strictly decreasing, greater than $2\pi$ at $a$, and $m\beta<2\pi$ at one. At $u_*$, putting $v=\arcsin(a/u_*)$, (7) gives $\sin(2v)=b/u_*$. Thus $b=2a\sqrt{1-a^2/u_*^2}$ and $u_*=u_{2k+1}$ as in (1).

Suppose $u\ge u_*$. If some $j_i>k$, the others sum to at most $k$, giving total angle at most $\pi+f_u(k)<2\pi$. If all $j_i\le k$, then
$$
             \sum_i d_i\le\sum_i f_u(j_i)
                       \le 2f_u(k)+f_u(1)\le2\pi.                 \tag{8}
$$
For the middle inequality, pad by zeros and if necessary add unit parts to make total $2k+1$. Transfer units from a smaller positive part to a larger or equal one until one empties or the other reaches $k$. Each such transfer strictly increases the sum by strict convexity. The final positive parts are $k,k,1$. Thus $u>u_*$ contradicts (6); at $u=u_*$ with $k\ge2$, equality would require those three parts, but the $k$ gaps give strict comparison by (3).

This proves the bound and the asserted nonattainment. The [lens, three-disk and bevel constructions](examples.md) complete sharpness. Because the proof used only the upper bound on individual positive corner turns, it also applies if those turns vary from corner to corner.
