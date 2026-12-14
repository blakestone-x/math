# Independent turns and a four-row contact budget for two nonstar components at order 22 (2990)

A positive distance in a finite planar set of \(n\) distinct sites is **rare** if at most \(n\) unordered pairs realize it. Normalize the largest two distinct lengths to \(D>1\) and one. Write \(m\) for the shortest length and \(\mu\) for multiplicity. A pair at distance \(m\) is a contact. A diameter endpoint is active. An isolate of the diameter graph is **supported** if it has a unit partner anywhere and a **pin** otherwise. A unit pair of isolates is a cut.

**Theorem.** Suppose \(n=22\) and the original diameter graph has exactly two components containing edges, both nonstars. There are two distinct rare distances.

There is no assumption on the number of lengths, pins, cuts or hidden leaves, nor on a strict side of any selected-span comparison. The new sector is **two or more pins**. The zero- and one-pin cases follow from [2963, §5][2963]. The argument does not address either a star component or other numbers of edge-bearing components. It is not an unrestricted order-22 result.

We prove a component contact lemma with active contacts included, then use a restriction on adjacent selected turns to force long gaps on each of four rows of the supported boundary. Sections 2–5 give necessary bounds also for \(n\ge22\) under an explicit ten-length hypothesis.

## 1. A three-charge bound including active contacts

Here is an order-independent lemma. Write \(B\) for the supported isolates, \(i\) for the pin count and \(C\) for the number of contacts incident to a pin, counting pin–pin once. Assume each pin has at most one active contact. For each component of the contact graph on the pins **alone**, let \(h\) be its graph diameter in edges, zero for a singleton.

**Lemma.** Suppose
\[
 (D-m)^2+m^2>1,\qquad
 D+(h+2)m<\sqrt3,\qquad
 D+(h+1)m<\sqrt{1+(D-m)^2}                                \tag{1}
\]
for every such component. Then \(C\le3i\).

This extends the scope of the charge in [2948 A][2948] to a mixed layer under (1); an active contact is not simply added as a fourth charge. The coefficient is attained already by the one-pin, three-supported-contact control in [2948, §2][2948]: \(m=1/20,\ D=6/5-\sqrt3m>1+m,\ h=0\), with no active contact and all of (1).

**Proof.** Fix a pin component. If it has no contacts to \(B\), take the contacted actives instead as the exposed sites of [2948 A][2948], with unit normals pointing from an actual diameter mate to that site. These strictly expose the sites among all sites by the diameter disks. The normals differ by at most \(1+(h+2)m/D<\sqrt3\), since the contacted sites have mutual distances at most \((h+2)m\). Thus all these normals lie in an arc of width less than \(120^\circ\): lift about one into \((-120^\circ,120^\circ)\); any spread of at least \(120^\circ\) would have to exceed \(240^\circ\). The same conclusion is trivial for no normals. The cited lemma bounds all pin charges in this component.

Otherwise, for every \(Y\in B\) contacting a pin of this component, take a unit partner \(R\) and let \(N_Y=Y-R\). This strictly exposes \(Y\) among all isolates, since all are in the unit disk at \(R\). The normals have pairwise differences in norm at most \(D+(h+2)m<\sqrt3\). Choose the midpoint direction \(v\) of their shortest enclosing arc, of width less than \(120^\circ\), using the direction itself for a singleton. Orient each pin–pin contact toward the lexicographically larger coordinates in the oriented orthonormal frame starting with \(v\). Charge it to its tail. At a pin without an active contact the pointwise proof of [2948 A][2948] gives at most three outgoing and supported contacts together, using exactly this orientation.

Suppose a pin \(P\) has an active contact \(X\). Set \(P=0\) and place a diameter mate \(T\) of \(X\) at \((s,0)\), so \(s\ge D-m>0\). Every contact of \(P\) to another isolate \(Z=m(\cos\phi,\sin\phi)\) has \(TZ\le1\), hence
\[
                     \cos\phi\ge(s^2+m^2-1)/(2sm)>0.
\]
In contrast **all** the chosen normals in the component have negative first coordinate, since
\[
           |T+N_Y|=|T-R+Y|\le D+(h+1)m<\sqrt{1+s^2}.
\]
The bound on \(PY\) uses a pin path from \(P\) and one last contact. Lift the normals into \((90^\circ,270^\circ)\); the spread is less than \(120^\circ\) and \(v\) is their ordinary extreme midpoint. Reflect the view of this fixed orientation if necessary so \(90^\circ<v\le180^\circ\); every outgoing ray still has nonnegative dot product with \(v\).

If three outgoing or supported contact rays existed, order them as
\[
          -90^\circ<\phi_1<\phi_2<\phi_3<90^\circ .
\]
Their gaps are at least \(60^\circ\) by separation, so \(|\phi_2|<30^\circ\) and \(\phi_1<-30^\circ\). The middle ray cannot be supported: its strictly exposing normal would be strictly between the two adjacent angular bisectors, hence have positive first coordinate. Indeed the normal lifts within \(90^\circ\) of \(\phi_2\) by exposure against \(P\), and strict preference for its own ray over the others gives both inequalities by the cosine difference formula. Thus the middle ray is outgoing, forcing \(v<120^\circ\). Then \(120^\circ<v-\phi_1<210^\circ\), so the first ray must be supported. Its normal is within \(90^\circ\) of \(\phi_1\) modulo \(360^\circ\); in the component lift it must be above \(180^\circ\). This forces \(v>(90^\circ+180^\circ)/2\), a contradiction. Hence at most two outgoing or supported contacts accompany the one active contact. Summing proves the lemma.

## 2. Original occupancy and an independent set of selectors

For the remainder take \(n\ge22\), with at most ten distinct positive lengths and exactly two original edge-bearing components, both nonstars. Suppose there are fewer than two rare lengths. At \(n=22\) the palette condition is automatic in a failure: the diameter graph is a forest by [2199][2199], so the diameter is rare. Each other length occurs at least 23 times, and there are at least six diameter pairs, giving \(6+10\cdot23>231\) if there were eleven lengths. In fact at \(n=22\) the automatic bound is explicitly part of [2948 C][2948].

Use [2948 C][2948] with the original rolling order of [1964, §1][1964]. Suppressing only the strictly intermediate true leaf mates of each pivot retains two paths of orders \(t_1,t_2\ge4\). A pivot is an active of diameter degree at least two. Let \(A=t_1+t_2\) and \(u\) count all suppressed sites, so there are \(A+u\) original actives. Write \(b=|B|=n-A-u-i\). Denote by \(r\) the number of ordinary jumps occupied by actual cuts, not the number of cuts.

A selection consists of a pivot and an actual isolate unit from its two extreme diameter mates. In a failure the original diameter graph is a forest, the palette has exactly ten lengths, and there are \(j\) distinct selected pivots, with
\[
\begin{gathered}
    1+i+u\le j\le A-4,\qquad
    D>1.06731,\qquad
    D-1=\sigma<m<w=\sqrt{D^2-1/4}-\sqrt3/2,\\
    w<x<2-D,\qquad
    m=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}>1/13 .
\end{gathered}                                                     \tag{2}
\]
Here \(x\) is the original common span of the two extreme mates at a selection. In particular the selecting isolate is a contact of its pivot. By [2870][2870] the possible unordered path orders are \(44,45,46,55\), where e.g. \(45\) denotes \((4,5)\); if \(r=1\) only \(44,45\) are possible, and if \(r=2\) only \(44\).

Write \(J\) for the number of original noncut doubles at ordinary sides, that is, noncut isolates unit from the two retained centers at such a side. These occur only at vacant jumps. Let \(E\) count the missing crossed legs of vacant jumps and \(L\) the missing original internal switches. A switch is the transition between two neighboring pivot fans: its candidate active pair is across the last raw turn of the first and first raw turn of the second. Suppressed leaves count here. The original unit comparison [2948, §3.1][2948], keeping the \(L\) misses as well as \(E\), gives
\[
   1\le\mu(1)-n\le j+J-E+r-2-u-i-L,\qquad J-E\le2-r.          \tag{3}
\]
Indeed at least \(E+L\) distinct formal active slots are unused in [1960, (1) and §2][1960], with at least \(r\) cut components. Without cuts all unit pairs are active or mixed and the same slot calculation is the no-cut count of [2948, §3.1][2948]. The second inequality is the vacant-jump comparison there, using both nonstars and the original rank guards.

Delete from the selected pivots every pivot with a hidden mate; then for every missing original switch still joining two selected pivots delete one endpoint. This is **only a choice of indices**, with all original sites and multiplicities unchanged. At least \(j-u-L\ge i+1\) selections survive.

Two survivors cannot be adjacent pivots. If they were, each has precisely its two original mates and their common transition is marked. The actual three-edge path has both angles \(\alpha=2\arcsin(x/(2D))\). Its closing chord is \(D(2\cos\alpha-1)=D-x^2/D\) by the alternating vector sum, positive since \(x<D\). A mark requires this to be one, hence \(x^2=D(D-1)\). But [2982, §6][2982] then supplies at least eleven lengths: the two consecutive actual selections give the two required unit intersections, the other original component is a nonstar, and \(D>21/20\). This is the critical equality case, not a strict-span approximation.

Let
\[
 \chi=\left\lceil\frac{t_1-2}{2}\right\rceil+
       \left\lceil\frac{t_2-2}{2}\right\rceil .
\]
This is the independence number on the two pivot paths. Thus
\[
              i+1\le j-u-L\le\chi,\qquad
              J+2r\ge 3+i-\chi+r.                          \tag{4}
\]
The second bound follows directly from (3) by \(E\ge0\).

For \(i=0,1\) refer to [2963, §5][2963]; at \(n=22\) both are already impossible. From now on assume \(i\ge2\). Number the internal pivots from 1 along each path. Select just \(i+1\) surviving indices, called required. Up to exchanging components the possibilities are:

| Orders | Pins | Required pivot indices |
|---|---:|---|
| \(45\) | 2 | one in \(P_4\), both 1 and 3 in \(P_5\) |
| \(46\) | 2 | one in \(P_4\), either 13, 14 or 24 in \(P_6\) |
| \(55\) | 2 | 13 in one path, any single pivot in the other |
| \(55\) | 3 | 13 in each |

Here \(13\) means the pair of indices 1 and 3. This is the full list by independence. There is no \(44\) row and no case of four or more pins.

## 3. Core paths and uniform turn bounds

Use the original matched groups and perimeter estimates in [2963, §§2–3][2963], whose hypotheses follow from (2), and in particular \(b\ge n-10-5\ge7\). Write
\[
 c=\sqrt{1-1/D},\qquad \psi=\arccos(1/D),\qquad
 S=\pi-4\psi,\qquad U=S-2c .
\]
The table there gives \(D<1.098\), sharpened to \(D<1.083\) for \(55\). All active–isolate contacts form a matching, even including pins. A **match** below means only a contact to \(B\).

The groups of [2963][2963] are individual pivots and the runs of true leaves connected by consecutive sibling contacts in their own fan (singletons included). Let \(d\) count groups without a match. Let \(z\) count the matched leaves after the first in each matched run, summed over runs, and let \(\delta_B\) be the number of sides of the supported convex polygon longer than \(m\). Set \(f=\delta_B-z\). We have \(0\le z\le u,\ f\ge0\), and
\[
 \mu(m)=n-i+C-d-f,\qquad P_B\le f+(n-A-i-f)m,                \tag{5}
\]
where \(P_B\) denotes the supported polygon perimeter. In particular every selection is matched. These are original counts.

Choose an actual home path in each component as follows. Retain the pivots. At either terminal use a matched member of the **same run** as the retained terminal leaf whenever available; otherwise keep the retained leaf. These two core paths have \(A\) real vertices belonging to \(A\) distinct groups. Write
\[
                             M\ge A-d                          \tag{6}
\]
for the actual number of matches among these \(A\) vertices. Every required pivot has exactly its two original mates, so its full angle \(\alpha\) stays unchanged. By [2870, §1][2870] or [2963, §2.1][2963], all turns are positive in rolling order. A terminal replacement uses a subangle of its original fan. The total turn sum of the two paths is at most \(S\); each block costs at least \(2c\), so each separate sum is at most \(U\). Indeed neighboring turns \(a,b'\) have \(ab'\ge c^2\): the first and third edges of an actual three-edge path cross and Ptolemy gives span product at least \(D(D-1)\), even with the replacement.

Pick three required turns, taking both 1 and 3 together in one path in the \(55\) case. In each row these three turns have at least two distinct other neighboring turns. Consequently
\[
                       3\alpha+2c^2/\alpha\le S.            \tag{7}
\]
Every turn not one of these three and not adjacent to one is an end turn in the \(55\) case, opposite a sole chosen end turn of its path. That turn and the middle one then have sum at most
\[
                          V=S-3\alpha-c^2/\alpha             \tag{8}
\]
by the other path's required pair and their common neighbor.

### 3.1. Short rational bounds

All decimal constants represent rationals. The [checker](verify.py) gives the elementary comparisons, using \(\pi<3.1416\), the alternating cosine lower bound through degree six and positive squarings.

First \(x\le D\alpha<1.93/3<.644\), using \(3\alpha\le S\) and [2963, §2.1][2963]. Write \(F=\sqrt{1-x^2/4}\). Then
\[
 D^2=1+2mF+m^2>1+2F/13+1/169,\qquad m\le\sigma/F
\]
by rationalization. With \(F>.946\) we get \(D>1.073\), \(c^2>.068\), \(\psi>.3709\), \(S<1.659\). Therefore (7) forces \(\alpha<.46\), since \(3a+2(.068)/a\) is increasing from .46 and already too large there. Now \(x<.506\) gives \(F>.967\). Repeating with \(D>1.074,\ c^2>.0689,\ \psi>.373,\ S<1.65\) gives \(\alpha<.45\). Thus
\[
 \begin{gathered}
  .0689<c^2<.09,\quad c>.262,\quad U<1.13,\quad
  x<.495,\quad F>.968,\quad m<.102,\quad D-m\ge1-.032m>.996 .
 \end{gathered}                                                \tag{9}
\]
In the \(55\) case \(m<.086\). Since \(m>1/13>.064\), (9) gives \((D-m)^2+m^2>1\). Also \(h\le i-1\le2\) in (1), and \(D+4m<1.51<\sqrt3,\ D+3m<1.404<\sqrt{1+.996^2}\). The pin lemma and (5) now yield
\[
                          d+f\le2i-1.                       \tag{10}
\]

### 3.2. All core spans, not only selected spans

If \(\alpha\le1/4\) put \(T=1.48\); if \(\alpha>1/4\) put \(T=1.8\). Every turn \(a\) in either core path satisfies
\[
                             a>Tc^2 .
\]
For the required \(\alpha\), (7) excludes \(\alpha\le1.48c^2\): the left side decreases up to this threshold and at the threshold it is at least \(3(1.48)(.0689)+2/1.48>1.65\). The larger regime follows directly from \(.25>1.8c^2\). Any neighboring turn is at least \(c^2/\alpha>1.8c^2\).

For the extra end turn allowed in (8), we have \(V\le S-2\sqrt3 c<.743\); if \(\alpha>1/4\), then \(V<.625\) by increasing \(3a+.0689/a\) from \(a=1/4\). If one turn of this adjacent pair were at most \(Tc^2<c\), its sum with its partner would be at least \(Tc^2+1/T\) by the product bound and monotonicity of \(a+c^2/a\) up to \(c\). This exceeds the respective bounds .743 and .625.

As \(Tc^2<.17\), every actual core span \(l=2D\sin(a/2)\) therefore satisfies
\[
 \frac{l}{m}> T F(1-.17^2/24)>
 \max\left\{\frac{D}{D-m}+x,\ \frac{1+U+\alpha}{2(1-U^2/8)}\right\}.        \tag{11}
\]
For the first inequality use \(Dc^2=\sigma\) and the cubic sine bound at \(Tc^2/2\). For the second, in the smaller regime \(x<.275,\ F>.99\), so \(1.45\) strictly separates the two sides. In the larger regime (9) gives separation by \(1.71\).

## 4. Matched partners from one row cannot be in contact

A row is the set of vertices of a given parity on one of the two core paths. Equivalently its vertices are endpoints of the same orientation class of that original component's diameter block. There are four rows altogether. Matched core vertices in the same row have path separation two or four. We prove that their partners in \(B\) are farther apart than \(m\).

For separation two write \(X,T_0,Z\) for the three sites, with \(Y,W\) the partners of \(X,Z\). The radii \(T_0Y,T_0W\) lie in \([D-m,1]\). Hence
\[
 \angle XT_0Y,\ \angle ZT_0W \le\theta,\qquad
                \sin\theta=xm/(2D),\quad 0<\theta<.03 .
\]
Indeed the cosine \((D^2+s^2-m^2)/(2Ds)\) decreases on this interval, since \(D^2-m^2>1\). At \(s=1\) the sine identity is [2963, §2.2][2963]. If \(YW=m\), then \(\sin(\angle YT_0W/2)\le m/(2(D-m))\) by the cosine law. Thus
\[
            XZ\le2D\left(\frac{m}{2(D-m)}+\sin\theta\right)
                  = m\left(\frac D{D-m}+x\right),
\]
contrary to (11). Here the half-angle upper bound is less than \(\pi/2\), and sine of a sum is at most the sum of the sines.

For separation four let the core subpath be \(X_0,\ldots,X_4\), with partners \(Y,W\) of its ends. The two forward vectors \(X_2-X_0\) and \(X_4-X_2\) have bearings separated by at most \(U\). Indeed the alternating four directed diameters
\[
 X_1-X_0,\quad X_1-X_2,\quad X_3-X_2,\quad X_3-X_4
\]
follow the rolling order, or its reverse, inside a block of width at most \(U\) between the first and last chosen directions. Subtracting the second from the first and the fourth from the third gives the two vectors, whose bearings are the two successive pair midpoints shifted by the same right angle. Thus, with their respective spans \(l_1,l_3\),
\[
                |X_4-X_0|\ge(l_1+l_3)(1-U^2/8).
\]
On the other hand \(Y-X_0\) and \(W-X_4\), each of length \(m\), have angular separation at most \(U+\alpha\): each is within \(\alpha/2\) of the corresponding inward diameter direction. This follows by the unit bound to the mate and \((D^2+m^2-1)/(2Dm)=\cos(\alpha/2)\). If \(YW=m\), the triangle inequality and \(2\sin(t/2)\le t\) therefore give \(|X_4-X_0|\le m(1+U+\alpha)\), again contradicting (11).

## 5. Four rows and the original gaps on the supported boundary

Mark the \(M\) distinct matched partners of core vertices on the strictly convex polygon of \(B\). A mark \(Y\) for \(X\) has a true unit partner \(T_0\) which, by [2797, part 1][2797], must be a diameter mate of \(X\). Every other unit partner of \(Y\) has the same property. Thus \(Y\) is neither a cut endpoint nor one of the \(J\) ordinary doubles: the latter require two centers in different components. We need the following cyclic fact.

**Row intervals.** In the list restricted to the marks, each row gives a single block, possibly empty. The positive intervals between consecutive marks **within** a block contain neither an ordinary double counted in \(J\) nor either endpoint of a chosen cut at each occupied jump.

To prove this, first use normals. In the full original oriented rolling order, the two unoriented blocks lift to four directed blocks. In each, the heads are precisely one side of the original tree bipartition and the tails the other. Indeed across a shared spoke endpoint the coordinate of that endpoint stays the same, and the other coordinate advances, propagating the bipartition throughout the connected block. Reversing all orientations exchanges the sides. Also the distinct heads in each block occupy a consecutive interval of the active cyclic order: the two coordinates advance monotonically with unit steps, including at the two ordinary jumps and the half-period exchange [1964, §1][1964]. This holds as well after removing hidden centers. A true leaf replacing a terminal always belongs to the same bipartition side as that terminal.

The strict outward normal \(Y-T_0\) of a mark is within \(\theta<.03\) of the direction \(X-T_0\), one of the original bearings in its row block. The original gaps between blocks are at least \(2\psi\) by [2870, §1][2870], so these four enlarged intervals remain disjoint, including across the wrap. Strict normal order on the polygon of \(B\) gives the asserted blocks. For each occupied jump choose one actual cut. Its endpoints are distinct from all endpoints so chosen for different jumps, because each such endpoint is in a unique open active gap [1960, §1][1960]. Use the two opposite normals supplied by the cut itself. By the insertion argument of [2870, §1][2870], in each lift of this occupied jump the corresponding cut normal is at least \(\gamma=\arccos((3-D^2)/(2D))\ge\psi\) away from the facing ends of the blocks. These endpoints cannot interrupt any of the asserted within-row intervals.

To handle \(J\), restrict instead to marks and noncut ordinary doubles. All of them are on the boundary of the intersection of active unit disks. By [2255, §2][2255] and [2948, §3.1][2948] its positive arcs are precisely those of the retained centers, in their cyclic order, with no triple corner. It has interior since \(D<\sqrt2\), using the bounding-box center. The induced order of the named boundary sites is their order on the supported convex polygon: both are convex boundaries, strictly convex at the named sites. A mark is on the arc of a center \(T_0\) in its opposite row. If it is on two arcs, both centers are in that same opposite row. Thus a mark lies on the consecutive arc block of its opposite row and not at its junction with another block. Each ordinary double counted by \(J\) occurs exactly at such a junction, outside all four open blocks.

These two restricted orders specify the **same** within-row intervals on the polygon of \(B\). Indeed \(M\ge A-d\ge5\) by (10) and the table of §2, while each core row has at most three sites. At least two rows are nonempty, so for each nonempty row the gap containing marks from other rows unambiguously determines its exterior gap. The other gaps between consecutive marks of that row are its within-row intervals in both restrictions. This proves the cyclic fact.

There are at least \(M-4\) such intervals with disjoint interiors. By §4, each either is a side longer than \(m\) or contains an intervening supported vertex. The latter must be outside the \(M\) marks, the \(J\) ordinary doubles and the \(2r\) chosen cut endpoints. Therefore
\[
 \begin{aligned}
 \delta_B &\ge M-4-(b-M-J-2r),\\
 f=\delta_B-z &\ge 3A-n-4+i-2d+J+2r,\\
 d&\ge3A-n-3-i+J+2r\\
  &\ge3A-n-\chi+r .                                         \tag{12}
 \end{aligned}
\]
The second line uses \(b=n-A-u-i,\ z\le u,\ M\ge A-d\); the last two use (10) and (4). We do not count endpoints of additional cuts even if there are several at one jump. In particular an order-neutral necessary condition in the stated multipin ten-rank regime is \(n\ge3A+1-\chi-2i+r\).

## 6. Closing order 22

Set \(n=22\). Recall (5), (10), and that each matched diameter supplies two supported sites at separation at least \(D-2m\), hence \(P_B\ge2(D-2m)\). A matched diameter here has **both** ends matched to supported isolates.

**Two pins.** For orders \(46\) or \(55\), (12) gives respectively \(d\ge5+r\) or \(d\ge4+r\), contradicting \(d\le3\). For orders \(45\), (12) gives \(d\ge2+r\). Thus \(d=2\) or \(3\); in particular the one-occupied-jump case requires \(d=3\).

If \(d=3\), then \(f=0\). The two core paths contain in total four vertex-disjoint edges, so at least one edge is a matched diameter. This gives
\[
                  2D-4m\le P_B\le11m,
\]
impossible by (9).

If \(d=2\), then \(f\le1\) and \(P_B\le1+10m\). At most two core vertices lack matches. If they are both in one component, the other supplies three consecutive matched diameters with internal angular gaps \(a_1,a_2\) of product at least \(c^2\), so
\[
 P_B\ge 2D(\sin c+\cos c)-2\pi m .
\]
This is exactly the three-direction proof in [2963, §3][2963], applied to the actual matched triple, not an assumption \(d\le1\): in (5) of that proof the three gaps are \(a_1,a_2,\pi-a_1-a_2\) with \(2c\le a_1+a_2\le\pi-2c\).

Otherwise each path has at most one unmatched vertex and supplies a matched diameter, since each has two disjoint edges. Their two gaps modulo \(\pi\) are each at least \(2\psi\). The same directional inequality now yields
\[
               P_B\ge 2D(\sin\psi+\cos\psi)-2\pi m
                   =2+2\sqrt{D^2-1}-2\pi m.
\]
Indeed the sum of sines of the half-gaps is minimized at an endpoint of the allowed interval. Both lower bounds exceed \(2.44D-2\pi m\): use \(c>.262,\ c<.3\) and \(D>1.074\). But throughout \(1.074\le D\le1.098\),
\[
               2.44D>1+(10+2\pi)(D-1)/.968 ,
\]
by the linear endpoint tests. This contradicts \(P_B\le1+10m\) since \(m\le(D-1)/.968\).

**Three pins.** Only \(55\) survives §2, and (12) gives \(d\ge4+r\). Thus \(f\le1\), \(d\le5\). In each \(P_5\), with vertices indexed \(0,\ldots,4\), pivots 1 and 3 are selected and hence matched. To avoid a matched diameter one would have to leave all six even-indexed vertices across the two paths unmatched, impossible. Therefore
\[
                2D-4m\le P_B\le1+8m .
\]
This contradicts \(m<.086\) in the \(55\) case and \(D>1.074\).

**Coverage.** Four or more pins were excluded by (4). For multipin configurations without cuts the preceding inequalities used \(r=0\); with one occupied jump only \(45\) and two pins could reach this section, and two occupied jumps require \(44\), already impossible. The no-pin and one-pin cases, with or without cuts, follow from [2963, §5][2963]. This completes the theorem.

## Reproduction

The [source notes](sources.md) give literal antecedents and their scopes. The checker uses only rational operations and verifies the numerical inequalities and the small selector list, not the geometry by sampling.

~~~sh
sha256sum -c 2990.sha256
python3 -IB verify.py | diff -u replay.txt -
~~~

[1960]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[1964]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2255]: https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[2797]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[2870]: https://github.com/blakestone-x/math/blob/7e180dc7081df9d7015630e2a62d7f4369d04b6b/Erdos-132-convex-lattice/two-component-retained-order-ceiling-2870/theorem.md
[2948]: https://github.com/blakestone-x/math/blob/e613c212c5d0cda4c2af345c7e331d8106933d95/Erdos-132-convex-lattice/component-oriented-pin-contacts-2948/theorem.md
[2963]: https://github.com/blakestone-x/math/blob/b5e4de3d6f1fb2986feb7c7f49ea7b35b4e72ebb/Erdos-132-convex-lattice/matched-diameter-perimeter-2963/theorem.md
[2982]: https://github.com/blakestone-x/math/blob/703bdb5f71aedacc4c0822095cbd1dee4281b7ef/Erdos-132-convex-lattice/critical-turns-eight-point-classification-2982/theorem.md
