# A saturated unit grid on a bare six-path with two or three pins (3171)

**Abstract.** Two ordered sets of sites share enough unit incidences to determine a closed boundary walk. Steps advance either a disk center or a supported isolate. In the resulting intersection of unit disks every corner is an original site, including when several supporting circles meet. The third-largest distance can occur between the two ordered sets only at a change of step type. At the two ends of the cut path, the second-shortest distance forces a strict saving in the count of these changes.

Let \(S\) consist of \(n\ge19\) distinct planar sites with largest two distances \(D>1\) and one after scaling. Write \(\mu(v)\) for the number of unordered pairs of length \(v\); a realized length is **rare** if \(\mu(v)\le n\). Assume the entire diameter graph apart from isolated vertices is the path \(P_0,\dots,P_5\) in path order, with no other active vertices. Put \(A=\{P_0,\dots,P_5\}\). The sites outside \(A\) are isolates.

A **cut** is a unit pair of isolates. Write \(C\) for all cut endpoints, \(B\) for the isolates having a unit partner anywhere, \(E=B\setminus C\), and \(I\) for the remaining isolates (pins). Put \(c=|C|,\ i=|I|\). A selection at \(P_j\), \(1\le j\le4\), is an isolate \(S_j\) unit from both \(P_{j-1}\) and \(P_{j+1}\).

**Theorem.** Suppose \(i=2\) or \(3\), and the following incidence conditions hold:

1. There is a cut and the cut graph on \(C\) is connected.
2. All four selections occur.
3. All four possible outer unit contacts between \(A\) and \(C\) occur (equivalently, there are four such unordered pairs).

Then two distinct distances are rare. No distance-count bound and no restriction on the number of cut endpoints are needed.

We call these the **saturated** cases. We do not treat the other two-pin cases here. All distances in the proof are those of the original set. We use \(m<\lambda\) for the two **shortest** distances and \(d\) for the **third largest**.

## 1. The two orders and their unit incidences

Assume a failure. The diameter is rare and each other distance occurs at least \(n+1\) times. By [3136, corollary][3136] we may take \(n\ge25\), so \(|B|=n-6-i\ge16\). We recall the following original incidence facts from [1960, §§1–2][1960], [2265, §§1–2][2265] and [3136, §2][3136]. We use only the geometry and unit ledger, not a palette assumption.

The set \(T=A\cup C\) is in strictly convex position, indeed every member is strictly exposed among all of \(S\) by a diameter or a cut partner. Up to reflection its counterclockwise order is
\[
 P_0,P_2,P_4,\ G_1,\ldots,G_r,\ P_1,P_3,P_5,\ H_1,\ldots,H_s,
                    \qquad r,s\ge1,\quad r+s=c .                 \tag{1}
\]
Each cut joins the two indicated lists \(G,H\). In the \(r\)-by-\(s\) array its cells form a monotone path from \((1,1)\) to \((r,s)\) with steps increasing one coordinate by one: the cuts cross if disjoint, every index occurs and the graph is connected. In particular there are \(c-1\) cuts. The four outer contacts in the hypothesis are
\[
               P_4H_1,\quad P_5G_1,\quad P_1H_s,\quad P_0G_r .
                                                                    \tag{2}
\]
Each selection belongs to \(E\), since it uses \(P_2\) or \(P_3\) and neither has any unit contact with \(C\). These are four distinct isolates with exactly the two named supports each. All other sites of \(E\) have precisely one unit partner in \(A\): any double off the cuts must be a selection in this occupied jump. In particular \(|E|\ge4\).

We count unit **incidences** \((U,Y)\in T\times B\), so a cut contributes twice. The count is
\[
                2(c-1)+4+|E|+4=|T|+|B| .                         \tag{3}
\]
Every site of \(T\) has a unit partner in \(B\), by the selections and cuts. Every \(B\)-site has a partner in \(T\), and its partner's disk strictly exposes it among the isolates, so \(B\) also has a strictly convex polygon.

Here are details of the boundary walk implied by (3). All cross distances between \(T\) and \(B\) are at most one. Let
\[
                    K=\bigcap_{U\in T}\overline{B}(U,1)
\]
be the intersection of the closed unit disks. It contains \(B\) and has interior. On any one center's circle the contacts lie on a short arc: another distinct disk restricts that circle to an arc shorter than a semicircle. Between two contacts the open short arc is strictly inside all the other disks. This follows by intersecting the circle with each disk separately. The arc is on the boundary of \(K\), with its counterclockwise order on that circle. All \(B\)-sites are on this boundary in their cyclic polygon order, and every \(B\)-site on the arc is a contact of that center. Thus \(h\ge1\) contacts at a center give \(h-1\) consecutive sides of the \(B\)-polygon along its arc. No two centers can claim the same side: two intersections of their circles would be separated by at least \(\sqrt{4-D^2}>1\), whereas the diameter of \(B\) is at most one. Here \(D<1.172\) by [3160, structural conclusion][3160] under our failure hypothesis.

Summing gives exactly \(|B|\) sides by (3). Hence every consecutive pair of \(B\) has a unique common center and the corresponding short arcs cover the entire boundary of \(K\). In particular every nonsmooth junction is an actual \(B\)-site. No positive arc is required for a center with just one contact: it may be tight only at a junction. Interchanging \(T,B\) gives the analogous order on the centers, using the intersection of disks centered on \(B\): two such circles have intersections at separation at least \(\sqrt3>D\), and \(T\) lies on that intersection's boundary. Thus every consecutive pair of \(T\) has exactly one common unit partner in \(B\).

At a site \(Y\in B\), list its incident centers in counterclockwise order on their short arc about \(Y\). The outward normals \(Y-U\) turn in the same order. The first and last are the normals of the incoming and outgoing boundary arcs, since the normal cone at \(Y\) contains all these normals and is bounded by the two one-sided normals. At a smooth site the list has one center. At a multiple junction retain **all** intervening centers in the list. This proves the following description of the cyclic incidence walk, including possible consecutive changes of center at a single site:

* An \(\alpha\)-step advances the center to the next member of \(T\) with the \(B\)-site fixed. Its angle is \(2\arcsin(l/2)\) for the corresponding side length \(l\) of \(T\).
* A \(\beta\)-step advances the site to the next member of \(B\) with the center fixed. Its angle is \(2\arcsin(l/2)\) for the corresponding side length \(l\) of \(B\).

Every incidence occurs once, and every side in either polygon gives one step. The angles of all steps add to \(2\pi\), the total turn of the boundary normals along the arcs and through the junctions.

## 2. The seam and terminal angles

Put \(\sigma=D-1,\ p=D^2-1\). By [3145, six-path theorem][3145], all four selected displacements \(P_jS_j\) equal \(m>\sigma\). Thus all four turns of the alternating diameter vectors \((-1)^j(P_{j+1}-P_j)\) have the same angle \(t\in(0,\pi/3)\): their spans all equal \(z\) by strict increase of the expression
\[
 m=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4},\qquad z=2D\sin(t/2)<1 .
                                                                    \tag{4}
\]
See [2267, §2][2267] and [3160, §1][3160] for this cut geometry, which uses only one cut for the angular order. There are three switch candidates \(P_jP_{j+3}\), \(0\le j\le2\), and at least one is unit: the original ledger [3136, (2)][3136] allows at most \(4-i-1\le1\) missing. All have the same square \(D^2-2z^2\cos t\), by the alternating vector formula. They are therefore all unit. It follows that
\[
 p=2z^2\cos t,\qquad D(2\cos t-1)=1,\qquad z^2=D\sigma.
                                                                    \tag{5}
\]
Write \(\phi=2\arcsin(z/2)\) for the angle of each of the four \(\alpha\)-steps at the selections (the seam steps), and \(\beta_0=2\arcsin(m/2)\) for the angle of a minimum \(\beta\)-step.

There are two terminal diameters, \(P_4P_5\) and \(P_0P_1\). At the first let \(a,b\) be the angles of the \(\alpha\)-steps across \(P_4G_1,P_5H_1\); at the other use \(G_rP_1,H_sP_0\). Each angle is at most \(\pi/3\) because the corresponding side meets an isolate. At each end
\[
           p=8\sin(a/2)\sin(b/2)\cos((a-b)/2).                  \tag{6}
\]
Indeed the two active endpoints are joined to the opposite cut endpoints by the unit arms (2). Put the cut endpoints at \(0,1\) in the complex plane. The active endpoints are \(e^{ia},1-e^{ib}\) up to reflection and interchange, since they are on opposite sides of the cut. For the first end these are the positions of \(P_4,P_5\) with \(H_1=0,G_1=1\), reflecting if necessary. Squaring their separation gives (6). This still holds when the same cut is first and last.

In particular \(a+b\ge4\arcsin(\sqrt{p/2}/2)\ge2\sqrt{p/2}\) by the sine product at fixed sum. The step sum gives
\[
          2\pi\ge 16m+4z+z^3/6+4\sqrt{p/2} .
\]
We used \(\arcsin v\ge v+v^3/6\). Also
\[
     m=\frac{p}{\sqrt{D^2-z^2/4}+\sqrt{1-z^2/4}}
       \ge \frac{\sigma}{1-\sigma/8}>\sigma(1+\sigma/8)
\]
by the tangent bounds for the square roots and (5). Hence
\[
                  D<1.17,\qquad z<.446,\qquad m<.174.           \tag{7}
\]
Indeed at \(D=1.17\), \(z>.4459,\ \sqrt{p/2}>.4294\), and the above lower bound with \(\sigma(1+\sigma/8)\) exceeds \(44/7\); it increases thereafter. For the last bound evaluate (4) at \(D=1.17,\ z^2=.1989\), where the two roots in the denominator sum to more than \(1.148+.974\).

## 3. Separating the second-shortest distance

Let \(H\) count sides longer than \(m\) in the \(B\)-polygon. By [3160, §1][3160] minimum pairs in \(B\) are sides and each active site has at most one isolate partner at \(m\). The active pairs below one have lengths
\[
               z,\qquad 2z\cos t,\qquad 1+1/D-D,              \tag{8}
\]
respectively the lag-two, lag-four and lag-five chords. Indeed the alternating sum for the last chord has magnitude \(D(1-2\cos t+2\cos(2t))=1+1/D-D>0\); the others follow from the two-span formula. All exceed \(5m/4\): \(z^2=D\sigma\) and \(m<2\sigma/\sqrt3\) by (4) as in [3160, (3)][3160], while \(2\cos t>1\) and the last length is above \(.68\) by (7). By (7) the three-pin lemma of [3145][3145] applies (\(D+2m<1.572\); there is no diameter triangle). It counts the minimum pairs between pins or from pins to \(B\), not those to actives. Thus
\[
        |B|+6+i+1=n+1\le\mu(m)\le |B|-H+6+3i,\qquad H\le2i-1\le5 .
                                                                    \tag{9}
\]

We claim
\[
                             \lambda>5m/4 .                     \tag{10}
\]
Suppose \(\lambda\le5m/4\). Apply [3160, §§2 and 4][3160] to this same configuration. There can be no nonside \(\lambda\)-pair in \(B\): the short-normal chain there has width \(\Omega\) with \(\cos\Omega>-.2\), and already two edges project to a length at least \(2m\cos(\Omega/2)>2m\sqrt{.4}>5m/4\). Each pin has at most **four** \(\lambda\)-neighbors in \(B\). In fact the lifted normals span less than \(130^\circ\); five targets on the circle of radius \(\lambda\) would have successive ray gaps at least \(2\arcsin(.4)>.8\) radians, so [3160, (6)][3160] would force a normal span exceeding \(3(.8)>130\pi/180\).

For an active site the angle of any isolate target at \(\lambda\) to any fixed diameter mate ray has cosine at least
\[
 \frac{p+\lambda^2}{2D\lambda}
 \ \ge\ \frac{\sqrt{1-z^2/4}+m}{(5/4)D}>.77 ,
\]
using (4), (7), \(p=m^2+2m\sqrt{1-z^2/4}\) and \(D<1+m\). At a pivot this also bounds the angle to the bisector ray to its selector, since it holds for both mate rays. The target would be closer than \(m\) to the selector by the cosine law, since \(.77>\lambda/(2m)\). At either terminal leaf there are at most two targets, including pins: the rays fit in an interval of width below \(\pi/2\), while two successive gaps would exceed \(1.6\) radians. Now (8), (9) give
\[
            \mu(\lambda)\le H+4i+4+\binom i2\le24
\]
from supported sides, pin–supported pairs, all active–isolate pairs, and pin pairs. This contradicts richness and proves (10), including the strict endpoint.

## 4. Which pairs can attain the third-largest distance?

First
\[
                             d>2-D>.83 .                        \tag{11}
\]
Use \(P_1P_4=1\) and the selector \(S_1\), which is not unit from \(P_4\). In the active polygon (1), the ray \(P_1P_4\) lies outside the open sector between \(P_1P_0\) and \(P_1P_2\), so its angle to \(P_1S_1\) is at least \(t/2\). Since \(2Dm\cos(t/2)=p+m^2\),
\[
 d^2-(2-D)^2\ge1+m^2-2m\cos(t/2)-(2-D)^2
                   =\sigma(m^2-\sigma^2)/D>0 .
\]
No active pair has length \(d\). In (8) the last length is below \(2-D\), while the squared lag-four chord \((D+1)^2\sigma/D\) is increasing and less than \(.83^2\) at \(D=1.17\).

**The disk intersection.** We have \(\operatorname{diam}K=1\). A cut gives the lower bound. If a maximizing pair had length greater than one, its endpoints could not both be junctions of \(K\), since all junctions are in \(B\). On the interior of a unit arc a maximizing endpoint requires the arc center to lie strictly between the two endpoints: the radius is parallel to the joining chord at a stationary value, and the other endpoint belongs to the disk. This is impossible for an active center since its diameter mate belongs to \(T\), so it is not in \(K\). It is also impossible for a cut center: that center is strictly exposed in \(K\) by a unit partner in \(C\), whose disk is among the defining disks. This proves the claim. Points with a unique supporting circle are interior to a boundary arc by finiteness of the disk list.

For every pin \(Q\) the closed ball of radius \(1-d\) about \(Q\) lies in \(K\), since all distances from the pin to \(T\) are at most \(d\). Thus two pins are at most \(1-2(1-d)<d\) apart. If \(Y\in K\) has \(QY=d\), extend from \(Y\) through \(Q\) to \(Q'\) with \(QQ'=1-d\). Then \(Q'\in K,\ Q'Y=1\), and \(Q'\) is on the boundary. Any defining disk tight at \(Q'\), with center \(U\), satisfies
\[
              1=UQ'\le UQ+QQ'\le d+(1-d)=1 .
\]
Equality forces \(U=Y\). In particular no pin has a \(d\)-partner in \(E\). For each pin there are at most two partners at \(d\) in \(T\), by [1908][1908]: \(D/d<1.17/.83<3/2\), and a middle target among three would have a unit partner in \(B\) by (3) and the incidences above. Such a partner has no diameter mate, contrary to that theorem.

**Pairs within \(E\).** Every \(E\)-site is at distance at most \(d\) from all of \(B\), because it has no cut. If two \(E\)-sites are at \(d\), neither can lie strictly between consecutive junctions on a unit arc: the closed radius-\(d\) disk of the other site contains both junctions, hence strictly contains the open arc between them. This follows by clipping a unit circle by a smaller disk, which cuts out at most a short arc; the endpoints are actual \(B\)-sites by §1. Both sites must therefore be selectors.

For any \(Z\in K\) we have \(S_j Z<P_j Z\). Indeed in the two unit disks at the extreme mates, height toward \(P_j\) above the mate chord is at most the height of \(S_j\), strictly below the pivot height, with \(S_j,P_j\) on the same perpendicular bisector. Thus a selector pair \(S_j,S_k\) could attain \(d\) only for consecutive pivots: otherwise \(P_jS_k\) is not unit, hence at most \(d\). For these, the distance is \(D-2m\cos(t/2)=(1-m^2)/D<2-D\). To see the first equality, the two inward bisectors tilt from the common diameter by the same angle \(t/2\) to the same side, by crossing of the two adjacent outer diameters. Their equal displacements have equal transverse components. This rules out all \(E\)-pairs at \(d\).

It remains to count \(d\)-incidences from \(T\) to \(B\). They include active–isolate pairs into \(B\), cut-endpoint pairs into \(E\), and cut-endpoint pairs with each other (the latter counted just once in unordered totals). No pin, active–active or \(E\)–\(E\) pair is counted here.

## 5. A corner rule for the third-largest distance

Fix \(U\in T\). We prove that \(|Y-U|\) on \(\partial K\) has no local maximum below one. On the interior of an arc with center \(W\ne U\), its square is
\[
           1+|U-W|^2-2|U-W|\cos\theta ,
\]
where \(\theta\) is the angle from \(WU\) to \(WY\). The disk at \(U\) requires \(\cos\theta>0\), so there is no such maximum. The arc at \(U\) itself has value one.

At a nonsmooth junction \(Y\), a local maximum with \(0<UY<1\) requires \(Y-U\) in the outward normal cone. Indeed the one-sided derivatives along the two incident arcs give the two bounding tangent inequalities. Equivalently the ray \(YU\) is in the angle between the rays to the first and last incident centers of §1. If the ray agrees with one of the incident rays, \(U\) is on the open segment to that center, contrary to its strict exposure in \(S\). Otherwise choose **consecutive incident centers** \(V,W\) bracketing the ray. They are consecutive in (1). In their counterclockwise order on the short arc about \(Y\), the point \(Y\) lies to the left of the directed edge \(VW\); all other \(T\)-sites are on that same side by (1). Thus \(U\), in the wedge and on the \(Y\)-side of \(VW\), belongs to the triangle \(YVW\), impossible again by strict exposure. We used that \(Y\) itself is an original site. This also handles junctions of three or more circles. Value zero cannot be a local maximum on a boundary arc.

If \(V\in B\) has \(UV=d\), at least one of its neighbors in the \(B\)-polygon is therefore unit from \(U\). Otherwise the closed boundary interval between those neighbors through \(V\) has endpoint values at most \(d\), giving an interior local maximum at least \(d\). A value one anywhere on the interval would put a contact at one of its three sites: the open arcs between successive sites are strictly inside all disks except the common disk of that side. Thus the maximum would be below one, a contradiction.

Suppose in the forward order \(Y,V\) are consecutive with \(UY=1\), and let \(W\) be their common center. The reverse case is identical with the traversal reversed. In the incident list at \(Y\), \(W\) is last and \(U\) precedes it. Put \(a=\angle UYW,\ b=\angle YWV\). The incidence \((U,V)\) has
\[
          1-UV^2=F(a,b),\qquad
          F(a,b)=8\sin(a/2)\sin(b/2)\cos((a+b)/2).             \tag{12}
\]
For example take \(Y=0,\ W=1,\ U=e^{-ia},\ V=1-e^{ib}\). Here \(0<a<72^\circ,\ 0<b\le60^\circ\) by (7) and the diameter of \(B\).

For a \(d\)-incidence we must have \(a+b/2<90^\circ\). Otherwise \(a\ge60^\circ,\ b>36^\circ\), giving \(F(a,b)>8(.5)(.30)(.4)=.48>1-.83^2\), impossible by (11). We used \(2\sin36^\circ>1.17,\ \sin18^\circ>.30,\ \cos66^\circ>.4\). Therefore \(F(x,b)\) is strictly increasing for \(0<x\le a\) by the derivative with sign \(\cos(x+b/2)\). An intervening center between \(U\) and \(W\) at \(Y\) would give the same formula with a strictly smaller positive first angle. Its distance to \(V\) would be strictly above \(d\) but strictly below one by (12). This is impossible.

Hence every actual \(d\)-incidence from \(T\) to \(B\) is the missing diagonal at an \(\alpha\beta\) or \(\beta\alpha\) corner: the other three cells of that two-step rectangle are unit incidences. Each slot gives at most one incidence. Conversely, **every** such slot satisfies
\[
                            F(a,b)\ge1-d^2,                     \tag{13}
\]
since (12) is positive for these step angles, and the opposite pair has distance at most \(d\). Equality is required to count that slot. We never infer an occurrence from the existence of a slot alone.

## 6. Exact slots and the strict angular saving

Here is the walk of §1 in original labels. The runs at the active centers have the following first and last \(B\)-sites. Their successive interior sites, if any, are singles in \(E\).
\[
\begin{array}{c|cc}
 \text{center}&\text{first}&\text{last}\\ \hline
 P_0&G_r&S_1\\
 P_2&S_1&S_3\\
 P_4&S_3&H_1\\
 P_1&H_s&S_2\\
 P_3&S_2&S_4\\
 P_5&S_4&G_1
\end{array}
\]
Indeed these are the common contacts of the preceding and following centers in (1), by (2), the first and last cuts, and the selections. Each run has at least one \(\beta\)-step. Between the \(P_4\) and \(P_1\) runs there is an \(\alpha\)-step to \((G_1,H_1)\), then the \(c-2\) internal steps of the cut path to \((G_r,H_s)\), then an \(\alpha\)-step to \((P_1,H_s)\). Between the \(P_5\) and \(P_0\) runs the same cut path occurs with coordinates exchanged. This is exhaustive since the contacts at cut centers in \(B\) are exactly the cuts. The singleton path \(c=2\) has zero internal steps.

Classify a corner by the position of its \(\alpha\)-step, distinguishing the two sides of the four exterior steps in (6).

* A **seam** step has two neighboring \(\beta\)-steps, giving at most eight active-to-\(B\) slots. The target may be a cut endpoint.
* An **exterior** step has on its active-run side one \(\beta\)-step, giving at most four \(C\)-to-\(E\) slots in all. On its cut-path side there are in total at most two active-to-\(C\) slots: at a given end of a nonempty path, the internal step is a \(\beta\) in only one of the two coordinate orders. With no internal step there are none.
* The remaining corners are internal to the cut path and give \(C\)-to-\(C\) slots. The two copies under coordinate exchange represent the same unordered slots, so it suffices to use the first path alone. There are at most \((c-3)_+=\max(c-3,0)\) such slots.

Corner slots may overcount; every actual non-pin pair at \(d\) has an accounting above, and actual pin pairs at \(d\) contribute at most \(2i\) by §4. If **no seam slot** attains \(d\), then
\[
                        \mu(d)\le6+(c-3)_++2i\le n              \tag{14}
\]
since \(n=6+c+|E|+i,\ |E|\ge4,\ i\le3\). Thus suppose some seam slot does attain \(d\).

Among the eight \(\beta\)-steps next to the seams counted with incidence, there are at least six distinct steps. Only the \(P_2,P_3\) runs can contribute the same step at both ends. By (9) at least one has angle \(\beta_0\). All seam angles are \(\phi\), and \(F\) is strictly increasing in each argument on \(0<a,b\le\pi/3\) (the derivative is positive in the interior). Using (13) at the minimum step and equality at the actual seam occurrence gives
\[
                           1-d^2=F(\phi,\beta_0).               \tag{15}
\]

At each terminal diameter, at least one of the two exterior angles \(a,b\) of (6) is **strictly below** \(\phi\). Indeed the right side of (6) is strictly increasing in each angle up to \(\pi/3\), by the derivative with sign \(\cos(a-b/2)\) and its symmetric counterpart. If both were at least \(\phi\), we would have \(p\ge2z^2\), contrary to (5). Say \(a<\phi\). The \(\beta\)-step on its active-run side must be nonminimum by (13), (15). The two terminal diameters therefore use at least two distinct nonminimum \(B\)-sides **outside** the internal cut path: they are on distinct active runs, each between an arm endpoint and an \(E\)-site.

Also, at most one of the two active-run-side exterior slots at a given terminal diameter can attain \(d\). Otherwise both \(a,b\le\phi\) by (15) and the lower bound \(\beta_0\) on their respective neighboring angles. Put \(l=2\sin(a/2)\), with \(a<\phi\) as above. From (5), (6) and \(2\sin(b/2)\le z\) we get
\[
                      l\ge z\cos t>.92z .
\]
The nonminimum \(\beta\)-step at \(a\) has chord greater than \(5m/4\) by (10). For \(v=2\arcsin(5m/8)\), we have \(\phi<.46,\ v<.22\) radians by (7). Thus for the actual neighboring angle \(v'>v\),
\[
 \begin{aligned}
    F(a,v')&> F(a,v)=2l(5m/4)\cos((a+v)/2)\\
            &>2zm(.92)(5/4)(.94)>2zm\ge F(\phi,\beta_0),
 \end{aligned}
\]
a contradiction. This saves one slot at **each** end, even when (6) has equal angles.

Finally consider the internal cut path in its first coordinate order. Each step, whether \(\alpha\) or \(\beta\), advances a distinct consecutive pair in the \(G\)- or \(H\)-list. Each such pair is a side of \(B\): the \(\alpha\)-steps appear as \(\beta\)-steps in the exchanged copy of the path. At most \(H-2\) of these sides are nonminimum, by the two separate exterior charges above. A corner of two minimum steps is impossible by (13), (15), since \(m<z\) and hence \(F(\beta_0,\beta_0)<F(\phi,\beta_0)\). Each nonminimum step is incident to at most two internal corners. Therefore at most \(2(H-2)\) unordered cut-endpoint pairs can be counted here.

In the seam-occurrence case we have the following exhaustive upper bounds:
\[
\begin{array}{l|r}
 \text{source of the count}&\text{bound}\\\hline
 \text{active--active, }E\text{--}E,\ I\text{--}I,\ I\text{--}E&0\\
 \text{pins to }T&2i\\
 \text{active to }B\text{ via seam steps}&8\\
 \text{active to }C\text{ at cut-path ends}&2\\
 C\text{ to }E\text{ via exterior steps}&2\\
 C\text{ to }C\text{ via one internal path}&2(H-2)
\end{array}
\]
If an active-to-\(C\) occurrence has more than one allowable slot, assign it to just one, for example to a seam slot first. Thus the counts are upper bounds on disjoint groups of actual unordered pairs. By (9),
\[
                \mu(d)\le 2i+8+2+2+2(H-2)\le24<n+1 .
\]
Together with (14) this contradicts richness in all cases and proves the theorem. \(\square\)

**Verification and scope.** The proof is analytic. Terminating decimals denote exact rationals. The elementary angle comparisons may be checked by \(\sin x\ge x-x^3/6,\ \cos x\ge1-x^2/2\) at the small positive arguments used above, \(333/106<\pi<22/7\), and the half-angle identities at \(18^\circ,36^\circ\). The [source ledger](sources.tsv) pins the cited local inputs. In particular [3160][3160] is used for the universal structural estimates on a retained six-path with a cut under failure, not for its separate one-pin theorem. No transfer of a distance count from a smaller configuration, or inference of a new cut from an allowable corner, is involved.

[1908]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/golden-ratio-middle-contact-1908/theorem.md
[1960]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2267]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/n20-bare-six-vertex-diameter-path-all-cuts-2267/theorem.md
[3136]: https://github.com/blakestone-x/math/blob/3607729f1e6d57afb2cc3a8403487da30f3e1146/Erdos-132-convex-lattice/connected-six-full-rarity-3136/theorem.md
[3145]: https://github.com/blakestone-x/math/blob/fbaca48d6d2ee5d8c589f61be3e9009dd8c17238/Erdos-132-convex-lattice/three-pins-short-six-3145/theorem.md
[3160]: https://github.com/blakestone-x/math/blob/3354ae1621b9fe7cb14187eb230886da39352daf/Erdos-132-convex-lattice/second-shortest-cut-six-3160/theorem.md
