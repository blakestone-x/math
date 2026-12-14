# A one-cycle starting circle when the usable two-class pool is small

Let \(S\) consist of \(n\) distinct points of the Euclidean plane. Write \(L\) for their number of distinct positive distances. Normalize the two largest to \(D>1\) and 1. Write \(A\) for the diameter endpoints, \(B\) for those other sites incident to a unit pair, and
\[
 U=A\cup B,\qquad u=|U|,\quad v=|B|,\quad x=u/n,\quad b=v/n,\quad
 H=\max_{\text{positive-radius circles }K}|U\cap K|.
\]

Define a retained pool as follows. In the full diameter fan of every site, list all its diameter mates in order on their short arc. Delete the sites in positions \(3\) through \(d-2\) if there are \(d\ge5\) mates. Also delete every member of \(B\) of unit degree one. These tests use **the original sites**, not iterative pruning. Let \(C\) be the number left in \(U\) divided by \(n\), before any center-specific removals or other trimming.

**Theorem 2758.** Suppose \(n\ge2\,000\,000\), \(L\le n/2\) and the second distance occurs on more than \(n\) unordered pairs. In every row of the table,
\[
               C\le c_0\qquad\Longrightarrow\qquad H/n>h .
\]
In fact it suffices that \(x\ge1-c_0/2\) and \(b\ge1-c_0-2/n\). All terminating decimals denote rationals. The final column gives a proof parameter.

| \(c_0\) | \(h\) | \(k\) |
|---:|---:|---:|
| .53 | .028 | 6 |
| .56 | .024 | 6 |
| .58 | .021 | 6 |
| .59 | .019 | 6 |
| .60 | .0175 | 7 |
| .61 | .016 | 7 |
| .62 | .0145 | 7 |
| .63 | .0125 | 7 |
| .64 | .0105 | 7 |
| .65 | .0085 | 8 |

This is a conditional concentration result motivated by [Erdős–Pach #132](https://www.erdosproblems.com/132), not a rarity conclusion at two million. No assumption on multiplicities below the second rank is needed. We keep all supported pins but only the single polygon of \(B\) anchors. A short retained pool forces that polygon to be large. The proof refines the congruent-frame calculation of [2728][b2728] by counting overlaps a second time, over different rotation angles. We use the list, conic and interval arguments of [2710][b2710], [2736][b2736] and [2752][b2752] at the structural level, not their numerical starting-circle thresholds.

## 1. Comparing the original and retained populations

Let \(i,\ell\) count the deleted diameter mates and deleted members of \(B\) respectively. The fan facts of [2728 §1][b2728] and [2736 §1][b2736] apply: each full diameter fan lies in an arc of width at most \(\pi/3\), by pairwise distances at most \(D\). Every intermediate mate is a diameter leaf, since the diameter disk of any other site contains the two extremes, hence strictly contains the intervening open arc. For any other site there is at most one shared diameter mate with the pivot: the two intersections of equal diameter circles are separated by at least \(\sqrt3D>D\). Thus for a deleted mate with two predecessors and two successors, the unit disk at any site other than the pivot contains a predecessor and a successor and strictly contains that mate. The pivot itself has distance \(D\), so the deleted site has no unit neighbor. Here a disk of radius at most \(D\) with different center cuts the diameter circle, when it contains two such points, in a short arc with strict containment away from the ends. The analogous unit-circle fact will be used below.

Consequently these deleted mates are disjoint across pivots. The pivot retains the two extremes, and all surviving members of \(A\) still have diameter mates. Each original fan has at most four retained members, including when some of them choose different witnesses. Deleting the indicated sites of \(U\) loses at most \(\ell\) unit pairs. By the subset unit bound of [2728 §1][b2728] (the diameter bound or [Vesztergombi's second-distance bound](https://doi.org/10.1016/0012-365X(87)90027-6)),
\[
       n<\ell+3Cn/2,\qquad x>1-C/2+i/n .                         \tag{1}
\]

Suppose \(C\le.65\). Then \(\ell>.025n\) by (1), so \(v\ge2\). If \(|A|=2\), no diameter mates are deleted and \(v=u-2\); the bound \(v\ge(1-C)n-2\) follows from (1). Otherwise the retained active set still has at least three sites: if any were deleted, the pivot and both its extremes survive. Restore \(r\le2\) deleted members of \(B\) if necessary so that at least two original members of \(B\) remain. The active set is unchanged by this restoration. The restored set has diameter \(D\) and has more than \(n-\ell+r\) unit pairs: compared directly to \(U\), only \(\ell-r\) original unit leaves and the unit-isolated mates are absent. Thus one is still its second distance.

By [1867, (1)–(2)][b1867], a set with \(a\ge3\) active sites and at least two inactive sites has at most its size plus its inactive count in unit pairs: the excess is at most \(j+p+q\), bounded by \(j+p+2q\) and hence by the inactive count. Here the inactive count is \(v-\ell+r\). Thus
\[
 n-\ell+r < Cn+r+(v-\ell+r),\qquad b>1-C-2/n.                    \tag{2}
\]
This proves the claimed reduction. In the rest of the proof assume only the two bounds on \(x,b\) of the chosen row. We use the **original** \(U,B,H\), not the retained pool.

## 2. Profiles of one polygon

Choose one witness \(P_X\) at distance \(D\) for each \(X\in A\), at distance one for each \(X\in B\). Either class is strictly convex: the corresponding witness disk contains the whole class, and its tangent strictly exposes the site. Classes of size one or two cause no difficulty in the intersection bounds below. The set \(B\) itself has \(v>.34n\) and forms a polygon. At pin \(X\in U\) discard anchor \(Y\in B\) when
\[
         X=Y,\quad |X-Y|\ge1,\quad |P_X-P_Y|=D,\quad
                     \text{or}\quad |X-P_Y|=D.                  \tag{3}
\]
These are exactly the relevant exclusions of [2710 §1][b2710], since \(Y\) is not a diameter endpoint. The usable anchors split into two linear lists in their induced counterclockwise cyclic order, one strictly increasing and one strictly decreasing in distance at the pin, either possibly empty. Any two anchors of a list in forward order have positive orientation about the pin. These are the angular lists of that proof, not lists separately reoriented to increasing distance.

Use the \(v\) directed counterclockwise consecutive edges of the full \(B\) polygon, including wrap. An occurrence at a pin requires both ends to appear in forward order in a single list. Write its profile as the ordered pair of its endpoint distance ranks among the original \(L\) lengths. Let \(E\) count ordered pairs of occurrences with equal profiles including self-pairs, and put
\[
                  \nu=E/(uv^2),\qquad
 \phi=1-\frac{76}{v}-\frac{2(H/n)}b(3-2/x).
\]
There are at least \(uv\phi\) occurrences. We give the details to specify the population and constants.

For assignments to \(T\) from the two classes write \(f_A(T),f_B(T)\) and let \(E_A=\sum_T(f_A(T)-4)_+\), \(E_B=\sum_T(f_B(T)-2)_+\). As in [2736 §§1–2][b2736], \(3E_A+E_B<3u-2n\), by deleting the assigned diameter fan interiors except the two end sites on each side, and the assigned unit fan interiors except the two extremes. The former have no unit neighbor, the latter only their witness. The assignments are single-valued, so this counts disjoint deletions. All assignments to a given witness from \(B\) form a cyclic block, by the short-arc and circular-segment argument there.

Among diameter neighbors of any \(T\), only the two extremes can receive assignments from \(B\), and intermediate neighbors can receive at most one assignment in total from \(A\), from \(T\) itself. Hence writing \(V\sim T\) for a diameter,
\[
 \sum_{V\sim T} f_A(V)\le9+\sum_{V\sim T}(f_A(V)-4)_+,\qquad
 \sum_{V\sim T} f_B(V)\le
 \min\left(2H,\ 4+\sum_{V\sim T}(f_B(V)-2)_+\right).
\]
The degree of \(T\) is at most \(f_A(T)+2\), since intermediate neighbors are leaves. The first two exclusions in (3) lose at most \(12u\) edge occurrences by the diameter and unit bounds. The third excludes at most \(13u+2H(E_A+E_B)\) pin-anchor pairs: multiply the two displayed bounds by \(f_B(T)\), sum, and interchange in the excess terms. The last excludes at most \(6u+H E_A\), summing \(f_B(T)\) times the diameter degree of \(T\). At each pin the latter two exclusions each use at most two cyclic blocks, each costing at most one extra start beyond its cardinality. List ends lose at most two more starts per pin. This is within \(76u+2H(3u-2n)\), as asserted.

Absolute rank gaps \(j\) of the profiles sum to at most \(2L\) at each pin. Weight by \((k-j)_+\). Total weight is at least \(kuv\phi-2Lu\); the sum of squared weights over possible profiles is at most \(2L S_k\), where \(S_k=\sum_{j=1}^{k-1}j^2\). By Cauchy–Schwarz and \(2L\le n\),
\[
                    \nu/x\ \ge\ (k\phi-1/b)^2/S_k              \tag{4}
\]
when the parenthesis is positive, as checked below.

## 3. Congruent frames: counting across rotation angles

Group the \(B\)-edges by length with class sizes \(t\). Put
\[
          W=\sum_t(t/v)^2,\qquad q=H/v.
\]
All sums over sizes include each length class separately. We write \(\nu_c\) for the contribution from equal-length edge pairs and prove
\[
\begin{split}
 \nu_c^2 &\le \frac1v+q\bigl(q+\min(q,d_W)\bigr)
       +\frac{3W^{5/4}}{\sqrt v}
       +\sqrt{\frac{W^{5/2}}{v}+\frac{8W^3}{u}},\\
 d_W&=\sqrt{\frac{W^{3/2}}{\sqrt v}+\sqrt{2/u}\,W^2}.          \tag{5}
\end{split}
\]

Fix one length class of size \(t\). Let \(g_j\) be the direct isometry taking its \(j\)-th edge to a fixed ordered template of that length. As in [2728 §3][b2728], if the profile on edge \(j\) at \(z\in U\) matches one on edge \(k\), the latter pin must be \(g_k^{-1}g_jz\), since it is on the specified side. For each \(z,k\) let \(N_{zk}\) count \(j\) in the class of \(k\) with \(g_k^{-1}g_jz\in U\). By Cauchy–Schwarz over all \(uv\) choices,
\[
                   \nu_c^2\le\sum_{z,k}N_{zk}^2/(uv^3).
\]
In one class the diagonal terms cost at most \(ut^2\). The rotation angles of the frames are distinct by strict convexity of one polygon. Thus \(g_i g_j^{-1}\) for \(i\ne j\) is rotation by a nonzero angle about a point \(w\). Angles here are taken modulo \(2\pi\).

For a fixed such \(w\), set
\[
 r_y=\#\{k:g_k^{-1}w=y\},\quad f_w=\max_y r_y,\quad
 E_w=\sum_y r_y(r_y-1),\quad J_w=\sum_y(r_y-\sqrt t)_+ .
\]
Then \(E_w\) counts all the ordered \(i\ne j\) with this rotation center. Let \(m_\theta\) count these pairs at each angle \(\theta\). **Repeated relative angles are allowed**: \(m_\theta\le t\), since \(j,w,\theta\) determine \(g_i\), and \(\sum_\theta m_\theta=E_w\).

With \(R_{y,\theta}\) denoting rotation about \(y\), put
\[
 D_{y,\theta}=\{a\in U:R_{y,\theta}(a)\in U\},\qquad
 A_w=\sum_\theta m_\theta\sum_y r_y |D_{y,\theta}|.
\]
This bounds the contribution for \(w\): for fixed \(i,j,k\), the input \(a=g_k^{-1}g_j z\) is injective in \(z\), and \(g_k^{-1}g_i z=R_{g_k^{-1}w,\theta}(a)\).

**First bound.** A nonzero translation takes at most two sites of one strictly convex class to sites of that same class. Indeed membership of both endpoints forces them to be endpoints of a section of the convex hull in the translation direction. Three such parallel equal sections would force the middle section's endpoints to be convex combinations of the corresponding outer endpoints, by containment and equal lengths. This contradicts strict exposure.

In general, for subsets \(D_j\subset U\) with pairwise intersections of size at most two and weights \(a_j\ge0\), putting \(M=\sum a_j|D_j|\) gives
\[
             M^2/u\le (\max a_j) M+2(\textstyle\sum a_j)^2     \tag{6}
\]
by Cauchy–Schwarz on site loads. For fixed \(\theta\), restrict the outputs of \(D_{y,\theta}\) to one of \(A,B\). At distinct centers they differ by a fixed nonzero translation on common inputs, giving the required intersection property. Use (6) with weights \(r_y\), sum the two positive-root bounds over output classes, and average with \(m_\theta\). We obtain
\[
 \frac{A_w}{u E_w}\le G(f_w),\qquad
               G(a)=a+\sqrt{a^2+8t^2/u}.                        \tag{7}
\]

**Second bound.** Fix instead distinct centers \(y,y'\). For an input in \(D_{y,\theta}\cap D_{y',\theta}\), its two outputs differ by translation vector
\[
                     (I-R_{0,\theta})(y'-y).
\]
These vectors for distinct angles are distinct, since \(y'\ne y\). The first output is an injective function of the input at fixed angle. For each angle take all first outputs in \(U\) whose translate belongs to a fixed one of \(A,B\). These sets have pairwise intersections of size at most two by the translation property. Use (6) with weights \(m_\theta\), maximum at most \(t\), total \(E_w\). Summing over the two classes for the second output and using the upper bound \(ut+\sqrt{2u}E_w\) on each positive root gives
\[
 \sum_\theta m_\theta |D_{y,\theta}\cap D_{y',\theta}|
                       \le 2ut+2\sqrt{2u}E_w .
\]
Now Cauchy–Schwarz on the loads \(\sum_y r_y\mathbf1_{D_{y,\theta}}(a)\) over \(a\in U\) and angles of weight \(m_\theta\) gives
\[
       A_w^2/(u E_w)\le f_w A_w+t^2(2ut+2\sqrt{2u}E_w).
\]
The first term bounds the diagonal in centers and the second uses the last intersection estimate. Hence
\[
 \frac{A_w}{u E_w}\le\frac{f_w}{2}
       +\sqrt{f_w^2/4+t^2(2t/E_w+2\sqrt{2/u})}.                 \tag{8}
\]

**Aggregating.** We have \(f_w\le H\) by considering the distinct inverse images of a template endpoint different from \(w\), on a positive-radius circle at \(y\). Also
\[
    \sum_w E_w\le t^2,\qquad E_w\le t^{3/2}+H J_w,\qquad
                           \sum_w J_w\le t .                  \tag{9}
\]
For the middle estimate use \(r_y^2\le\sqrt t\, r_y+H(r_y-\sqrt t)_+\). For the last, any two distinct fibers indexed by \(w,y\) share at most one frame, since two direct isometries agreeing at two points coincide. Over all fibers larger than \(\sqrt t\), let \(M\) be their total size and \(k'\) their number. Cauchy–Schwarz on the \(t\) frame degrees gives \(M^2/t\le M+(k')^2\), hence \(M\le t+k'\sqrt t\).

Put \(F(s)=\sqrt{s^{3/2}+\sqrt{2/u}\,s^2}\) for \(s\ge0\). Write \(D_w=A_w/(u E_w)\), using only \(w\) with \(E_w>0\). From (7), since \(G\) is increasing with slope at most two,
\[
             D_w-G(\sqrt t)\le 2(f_w-\sqrt t)_+\le 2J_w .
\]
It is also at most \(2H\). When \(E_w>t^{3/2}\), (8) bounds \(D_w\) by \(H/2+\sqrt{H^2/4+2F(t)^2}\). For \(F(t)\le H\) this is at most \(H+F(t)\) by squaring. Therefore on that range of \(E_w\),
\[
            D_w-G(\sqrt t)\le H+\min(H,F(t)).
\]
Apply the first difference bound on \(\min(E_w,t^{3/2})\) and the latter on the excess. By (9),
\[
 \begin{aligned}
 \sum_w A_w/u
 &\le G(\sqrt t)t^2+2t^{5/2}+H t\bigl(H+\min(H,F(t))\bigr)\\
 &=3t^{5/2}+\sqrt{t^5+8t^6/u}+H t\bigl(H+\min(H,F(t))\bigr).
 \end{aligned}
\]
The function \(F\) is concave. For \(f=s^{3/2}+a s^2,\ a=\sqrt{2/u}\), we have \(2ff''-(f')^2=-3s/4-a s^{3/2}/2\) for \(s>0\), and continuity handles zero. Apply Jensen with weights \(t/v\) to get \(\sum_t(t/v)\min(H,F(t))\le\min(H,F(vW))\); here \(F(vW)/v=d_W\). Finally \(t\le v\sqrt W\). Bounding \(t^{5/2}\) and \(\sqrt{t^5+8t^6/u}\) after factoring out \(t^2\), summing, dividing by \(v^3\) and allowing \(1/v\) for the diagonal proves (5).

## 4. Unequal edges on one polygon

Set
\[
 \alpha=12/5,\quad T=450,\qquad b_p=\frac{\alpha}{\alpha^2-p}
 \quad(p=2,4),\qquad
 c=\frac{x}{b}\left(\frac1T+\frac1v\right),\qquad
 \beta=\frac{1+T/v}{b}\left(\alpha\sqrt{x/n}+\frac{4T}{3n}\right).
\]
We claim
\[
\begin{aligned}
 \nu-\nu_c\le{}& c+\sqrt{c^2+\beta(1-W)}+(1-W)\frac H u \\
 &+\alpha b_2^2\sqrt{x/n}\left(\frac2b+\frac{b_2^2x}{b^2}\right)
         +\frac{4\alpha^2 b_4^2 x}{n b^2}.                    \tag{10}
\end{aligned}
\]

Here are the precise adjustments to [2752 §§2–4][b2752]. Fix two ordered pins and pair their two lists by monotonicity. Equal profiles on unequal-length edges form an increasing partial matching within each paired list by strict first-rank monotonicity. A transition is any two such matches in forward order in that same matching. Specify the initial ordered edge pair and the two positive full-cycle start gaps \(j,k'\), fixing also the two later edges. Population counts realizing ordered pin pairs. The initial edges and pins specify the paired lists uniquely.

For each initial edge pair, gaps of population at least three form a partial bijection by [2752 §2][b2752]. That argument applies verbatim to the one polygon: a shared endpoint forces both gaps one. For disjoint edges, three collinear source pins would force one endpoint on each edge to be reflected after a direct isometry identifying the pin lines, reversing the positive orientation of those two endpoint rays. Three noncollinear pins instead give an affine anchor map. The second supporting line through the exterior intersection with a given supporting edge, or the other parallel supporting line, is unique as required. We use only full-cycle polygon edges, not chords across filtered-out sites.

Call a transition popular when its population exceeds \(\alpha\sqrt u>8\). Discard all matches that start any popular transition. The conic argument in [2752 §3][b2752] applies unchanged with both pin and anchor populations bounded on **all of \(U\)**: a line contains at most four such sites, and each source starting anchor determines its outgoing edge. Specifically:

* For nonscalar maps, the pin and anchor conic packages have at most two realizations per ordered pair of heavy pin conics, and the same bound by the inverse transpose on heavy anchor conics. The two estimates (thin anchor or both heavy) in [2752 (8)][b2752] bound deleted starts by \(4\alpha^2 b_4^2 u^2\) before normalization. Dividing by \(uv^2\) gives the last term in (10).
* For scalar maps the centers are on the two initial edge bisectors; the centers and initial edges determine the similarity and thus at most the smaller of the two maximal circle populations worth of starts. For each center of a circle of population greater than \(\alpha\sqrt u\), retain its maximum circle population \(h_i\) on \(U\). If there are \(N_2\) centers with sum \(J_2\) of these populations then \(N_2\le b_2\sqrt u,\ J_2\le \alpha b_2u\) by [2752 (6)][b2752] with intersection bound two. For each edge take a primary bisector center of greatest population, if present. Two centers share at most **two** edge bisectors counted with multiplicity, since a single convex polygon has at most two edges of one unoriented direction. Thus there are at most \(v+N_2^2\) edge-center incidences, and the sum of populations over secondary incidences is at most \(2\sum_{i<j}\min(h_i,h_j)\le N_2 J_2\), pairing each secondary with its primary. Both-primary choices cost at most \(H(1-W)v^2\); secondary-primary and arbitrary-secondary choices together cost at most \(N_2J_2(2v+N_2^2)\). This gives the two circle terms in (10).

Let \(M\) count surviving matches, and \(J\) be the sum of \((1-(j+k')/T)_+\) over all forward pairs of surviving matches within a paired list. Every such transition has original population at most \(\alpha\sqrt u\). For each of the \((1-W)v^2\) possible unequal initial pairs, population at most two contributes at most \(2T^2/6\) by integrating the tent over the nonnegative quadrant. Population at least three contributes at most \(\alpha\sqrt u\,T/4\) by the partial bijection: average the two one-coordinate tents \((1-2j/T)_+\), \((1-2k'/T)_+\) using convexity. Thus
\[
                J\le(1-W)v^2(T^2/3+\alpha\sqrt u\,T/4).
\]

On a separate real line per matching, place an interval of length \(T\) at the sum of the two unwrapped full-cycle starting indices of each survivor. Within each matching the starts increase strictly, so the integral of total multiplicity is \(TM\) and the integral of squared multiplicity is \(T(M+2J)\). For fixed pins each list is paired **once**, so the spans on each side sum to at most \(v\); the two lists on a side traverse disjoint linear pieces in cyclic order. The end costs at most \(2T\) per pin pair. Consequently
\[
                  T M^2\le (2v+2T)u^2(M+2J).
\]
For \(m=M/(uv^2)\) this gives
\[
    m^2\le 2cm+\beta(1-W),
\]
since \(c=(v+T)u/(Tv^2)\) and
\(\beta=(v+T)(4T/3+\alpha\sqrt u)/v^2\). Taking the positive root and including the discarded starts proves (10).

## 5. Exact comparisons

Fix a row, put \(N=2\,000\,000\), \(b_0=1-c_0-2/N\), \(x_0=1-c_0/2\), and suppose \(H/n\le h\). Use (4) on the left and (5), (10) on the right, comparing both sides after division of the upper bounds for \(\nu\) by \(x\). In these expressions replace
\[
 n\ \text{by }N,\qquad b\ \text{by }b_0,\qquad H/n\ \text{by }h,\qquad
             u=nx,\quad v=nb,\quad q=(H/n)/b .
\]
These replacements only decrease the lower parenthesis \(k\phi-1/b\) and enlarge the upper bounds: use \(3-2/x>0\) and the displayed positive powers of reciprocals. The lower parenthesis remains positive in every check.

On \(x\in[x_0,1]\) the lower parenthesis decreases. The upper expressions divided by \(x\) are also nonincreasing: (5) uses \(u=nx\), \(c/x\) is constant, \(\beta/x^2\) decreases, and the secondary circle term divided by \(x\) has \(x\)-dependence
\[
                \frac2{b\sqrt x}+\frac{b_2^2\sqrt x}{b^2}.
\]
This decreases since \(b_2^2 x<2b\) throughout. The nonscalar term divided by \(x\) is constant.

The checker splits \([x_0,1]\) into 64 equal closed intervals, using the right endpoint for (4) and the left for the upper bound. It bisects \(w=W^{1/4}\) on \([0,1]\) as needed. In (5) use the upper endpoint for all powers of \(w\), and in (10) the lower for \(1-w^4\). All square roots in upper estimates are rounded upward to the next multiple of \(10^{-12}\) by integer square root. The 4,713 terminal rectangles cover the ten rows and each gives
\[
         (k\phi-1/b)^2/S_k >
    \bigl(\text{upper bound from (5) and (10) on }\nu\bigr)/x+1/1000 .
\]
This contradicts (4) and proves the theorem.

**Reproduction.** Run `python3 -IB verify.py` with standard Python and compare [replay.txt](replay.txt). Every subdivision branch is required to certify its inequality; an unresolved box raises an assertion. [Antecedent hashes](antecedents.sha256) refer to the five pinned theorem files below.

[b1867]: https://github.com/blakestone-x/math/blob/942dc8b7a88d8e7e6da3ccef5cfda04c6da6c70f/Erdos-132-convex-lattice/second-distance-occupancy-defect-1867/theorem.md
[b2710]: https://github.com/blakestone-x/math/blob/942dc8b7a88d8e7e6da3ccef5cfda04c6da6c70f/Erdos-132-convex-lattice/successive-matches-cutoff-2710/theorem.md
[b2728]: https://github.com/blakestone-x/math/blob/942dc8b7a88d8e7e6da3ccef5cfda04c6da6c70f/Erdos-132-convex-lattice/weighted-bisector-seed-2728/theorem.md
[b2736]: https://github.com/blakestone-x/math/blob/942dc8b7a88d8e7e6da3ccef5cfda04c6da6c70f/Erdos-132-convex-lattice/support-sensitive-seed-2736/theorem.md
[b2752]: https://github.com/blakestone-x/math/blob/942dc8b7a88d8e7e6da3ccef5cfda04c6da6c70f/Erdos-132-convex-lattice/all-pairs-lag-seed-2752/theorem.md
