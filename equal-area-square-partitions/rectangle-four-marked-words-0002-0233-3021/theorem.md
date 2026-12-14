# The two remaining one-wall cap incidences 0002 and 0233 (3021)

In \((0,W)\times(0,1)\) prescribe four label areas summing to \(W\), each at least \(r=13/24\). Interfaces are counted once, walls not at all. This includes four equal areas at \(W_0=6-2\pi/3-\sqrt3\), since \(W_0/4>r\).

**Theorem.** No global BV minimizer with exactly two interior triples has a tree with connector \(UV\) and any of the following tip lists in counterclockwise order, or their reflections:

* **0002:** bottom \(U\), bottom \(U\), bottom \(V\), top \(V\), the three bottom tips in increasing horizontal order;
* **0233:** bottom \(U\), top \(U\), left \(V\), left \(V\), the two left tips in decreasing vertical order.

The theorem includes both possible auxiliary span counts and unrestricted label fragmentation. It concerns just these marked incidences.

## 1. Common geometry and accounting

The three-cut strip competitor gives \(L\le3\). Use [2673] for finite regularity, \(120^\circ\) interior triples, perpendicular wall tips off corners, and pressure \(p_i\) constant across all chambers of a label, with signed curvature \(p_i-p_j\) when \(i\) is on the left and \(j\) on the right. By [2693] every component meets distinct sides. All components apart from the stated tree are unbranched. A straight component is a perpendicular span; for a circular one, the center must be on both supporting walls, so it is a quarter-circle of radius less than one at their common corner.

The tree reaches both horizontal walls, so has length \(T>1\) by a spanning path and two positive arms. A horizontal span would cross it. Thus \(s=0\) or \(1\) additional vertical spans are possible. Such a span must be to one side of the whole tree. The designated tree alone has four Jordan faces, obtained by a bottom-to-top crosscut and two successive proper crosscuts. We name them below. Any span splits one of those faces into two.

At each corner the quarter disks nest. Maximal disks at different corners are disjoint in the interior: the wall routes cannot be nested or cover the whole boundary, and partial overlap would force alternating endpoints of disjoint proper crosscuts. A spanning component cannot be contained in such a disk, and partial entry would cross the arc. Thus, as in [2997] §1, each maximal disk cuts off a corner of one filled face by a proper crosscut and leaves the remainder connected. Outside the disks are \(4+s\) main geometric chambers, one per face of the tree plus any span, each with one actual label. On a split face the two chambers on opposite sides of the span have equal pressure by zero curvature. In particular the pressure assigned to any face at the tree is unambiguous even after filling all other components.

Write \(Q\) for the total area of maximal disks and \(P\) for all quarter-arc lengths, including nested arcs. Their outermost arcs alone give
\[
 L=s+T+P,\qquad P<2-s,\quad P\ge\sqrt{\pi Q},\quad Q<(2-s)^2/\pi.    \tag{1}
\]
A useful refinement is
\[
                       P\ge\sum_i\sqrt{\pi q_i},                   \tag{2}
\]
where \(q_i\) is the total area of label \(i\) inside the disks. Indeed in each maximal disk the only other arcs are concentric quarters. Assign each sector between consecutive radii, including the innermost sector, its own outer quarter arc. Its area is at most the full quarter-disk area at that radius, so the assigned length is at least the square root of \(\pi\) times the square root of the sector area. The assignments use disjoint arcs; grouping by label proves (2).

For any filled tree face with its boundary traversed with that face on the left, the smooth signed turn is \(2\pi\) minus the sum of its corner turns. A triple contributes \(\pi/3\) and a wall tip or rectangle corner \(\pi/2\). The smooth turn equals the sum over the face's arcs of pressure differences times lengths. Summing over faces above a strict pressure threshold cancels internal arcs, with every crossing contributing positively. Pressures in these identities are those of the actual main chambers abutting the tree.

A filled domain contacting only one wall has relative perimeter at least \(\sqrt{2\pi}\) times the square root of its area, by reflection across that wall and planar isoperimetry. Throughout, relative perimeters count tree arcs only in the tree-alone geometry.

## 2. Word 0002: three one-wall cuts

Let \(l,j\) be the arm lengths from \(U\) to its left and right bottom tips, \(k,w\) those from \(V\) to bottom and top, and \(e\) the connector length. In the tree alone the left face \(A\) and right face \(D\) contain the left and right sides, respectively; \(C\) is the cap between the two \(U\) tips and \(B\) the lower face between the second \(U\) tip and the bottom \(V\) tip. Thus \(A,B\) share the connector. A vertical span can split only \(A\) or \(D\); it cannot enter either lower face. Write \(b=|B|,\ c=|C|\), and \(m=b+c\).

The one-wall domains \(C,B,B\cup C\), filling the shared arm in the union, have respective relative perimeters \(l+j,\ j+e+k,\ l+e+k\). Their sum is \(2(T-w)\). Hence
\[
       T\ge\sqrt{\pi/2}\,(\sqrt c+\sqrt b+\sqrt m),
       \qquad T\ge\max(1,\sqrt{2\pi m}).                            \tag{3}
\]

### 2.1. No span

First suppose \(Q\le r\). Outside either \(B\) or \(C\) and the disks at most three labels occur, and outside both and the disks at most two. Thus \(b,c\ge r-Q\), \(m\ge2r-Q\). For two nonnegative numbers each at least \(r-Q\) with sum at least \(2r-Q\), the square-root sum is at least \(\sqrt r+\sqrt{r-Q}\), by decreasing to that sum and applying concavity at its endpoints. By (1) and (3),
\[
 L\ge\sqrt{\pi/2}\,(\sqrt r+\sqrt{r-Q}+\sqrt{2r-Q})+\sqrt{\pi Q}.
\]
This concave bound equals \((1+\sqrt2)\sqrt{\pi r}>3\) at both endpoints \(0,r\).

Suppose now \(Q\ge r\). We claim
\[
                  P\ge\sqrt{\pi r}+\sqrt{\pi(r-m)_+},              \tag{4}
\]
where \(x_+=\max(x,0)\). For \(m\ge r\) this is (1). Otherwise take two labels absent from the main chambers of \(A,D\). Their masses \(t_1,t_2\) outside the disks satisfy \(t_1+t_2\le m<r\). By (2) the disk cost is at least \(\sqrt\pi(\sqrt{r-t_1}+\sqrt{r-t_2})\), minimized by using the full \(m\) in one coordinate by concavity. This proves (4).

Combining (3) and (4), for \(m\ge r\) we again obtain \(L\ge(1+\sqrt2)\sqrt{\pi r}>3\). For \(m\le1/(2\pi)\) use \(T\ge1\) to get
\[
                  L\ge 1+\sqrt{\pi r}+\sqrt{\pi r-1/2}>3.
\]
For \(1/(2\pi)\le m\le r\) the sum \(\sqrt{2\pi m}+\sqrt{\pi r}+\sqrt{\pi(r-m)}\) is concave and has precisely the two endpoint bounds just shown.

### 2.2. One span

The arms costing \(k+w\) join opposite walls, so \(k+w\ge1\). From \(T+P\le2\) we have \(l+j\le1-P\) and \(0\le P<1\). Therefore
\[
 c+Q\le \frac{(1-P)^2}{2\pi}+\frac{P^2}{\pi}\le 1/\pi<r.
\]
All four labels must occur among the five main chambers since \(Q<r\); there is exactly one repeated pair. It must involve \(C\), as that label cannot fit inside \(C\) and the disks. The main label of \(B\) is adjacent to \(C\) and therefore different. It is used only once outside the disks, so \(b\ge r-Q\). By the one-wall bound and (1),
\[
 j+e+k+P\ge\sqrt{2\pi(r-Q)}+\sqrt{\pi Q}>1.84
\]
by concavity and the endpoints \(0,1/\pi\). Consequently \(l+w<.16\). With \(h=y_U,\ v=y_V\) this implies
\[
                         h<.16,\qquad v>.84.                       \tag{5}
\]

The signed smooth turns of \(A,B,C,D\) are respectively \(-2\pi/3,\ \pi/3,\ 2\pi/3,\ -\pi/3\). A threshold including \(A\) but excluding \(B\) would have sum at most zero despite the positive crossing, so \(p_A\le p_B\). The positive defect of \(C\), whose only neighbors are \(A,B\), then gives \(p_C>p_A\). The repeated occurrence of the \(C\) label cannot be in \(A\) or \(B\) by adjacency, nor across an \(A\)-splitting span, whose far pressure is \(p_A\). It must be in \(D\) or across a \(D\)-splitting span, so \(p_C=p_D\). The negative defect of \(D\) with neighbors \(A,B\) forces \(p_B>p_C\).

Write \(\tau_l,\tau_j\) for the two arm turns taken with \(C\) on the left. A wall arm has absolute turn less than \(\pi\): simplicity gives absolute turn below \(2\pi\), and its positive normal rise is its length times \(\sin\tau/\tau\), with the straight limit. Its signed curvature with the indicated orientation is thus \(\sin\tau\) divided by the rise. Here \(\tau_j<0,\ \tau_l+\tau_j=2\pi/3\), and \(2\pi/3<\tau_l<\pi\). Hence for \(\lambda=p_B-p_A\),
\[
        \lambda h=\sin\tau_l-\sin\tau_j
                 =\sin(\tau_l-\pi/3)\ge\sqrt3/2.                   \tag{6}
\]
Orient the connector from \(U\) to \(V\) with \(A\) on the left. The outgoing left arm at \(U\) ends vertically down and starts at bearing \(3\pi/2-\tau_l\) from positive horizontal. In the cyclic order of the triple, the connector starts at bearing \(5\pi/6-\tau_l\), subtracting \(2\pi/3\). Its initial horizontal unit tangent component is therefore \(\sin(\tau_l-\pi/3)=\lambda h\). Along the connector the curvature is \(-\lambda\), so for the unit tangent \(X\), \(dX_x/d\ell=\lambda X_y=\lambda\,dy/d\ell\). At \(V\) it follows that \(X_x=\lambda v\). Equations (5) and (6) force \(\lambda v>1\), impossible. This argument does not assume a monotone connector or a symmetric bottom cap.

## 3. Word 0233: a reflected wall-side bound

Now \(C\) is the right face between the two arms at \(U\) reaching opposite horizontal walls, and \(D\) the one-wall cap between the two left tips at \(V\). The two faces \(A,B\) beside the connector contain the lower-left and upper-left corners. Write \(P_C,P_D\) for the two arm-pair lengths and \(e\) for the connector length, so \(T=P_C+P_D+e\). Put \(d=|D|\). A vertical span can lie only on the right of the tree (which has left-wall tips), splitting \(C\).

With one span, \(P_C\ge1\) and \(P_D\le1-P\), giving \(d+Q\le(1-P)^2/(2\pi)+P^2/\pi\le1/\pi<r\) as before. But \(D\) has signed smooth turn \(2\pi/3\), \(C\) has \(-\pi/3\), and \(A,B\) each have \(-\pi/6\). Every face of maximum pressure must have nonnegative smooth turn, so \(D\) is the unique maximum. Its label cannot occur in any of the other main chambers, including the far side of the span with pressure \(p_C\). This contradicts \(d+Q<r\).

Without a span, \(d\ge(r-Q)_+\) since at most three main labels occur elsewhere. Also \(W-|C|\ge3r-Q\) since at most one label occurs in \(C\) outside the disks. We prove
\[
                     P_C\ge W-x_U-|C|+\pi/4.                       \tag{7}
\]
Use coordinates \(X=W-x,\ y\) and traverse the \(C\)-arms from their bottom tip through \(U\) to the top. The face is now on the left, so \(|C|=\int X\,dy\) by Green's theorem, with no contribution on the remaining wall route. Integration by parts gives
\[
 |C|=W-x_U-\int_{\rm lower} y\,dX+\int_{\rm upper}(1-y)\,dX .
\]
Integrate the norm-one forms \(y\,dX+\sqrt{1-y^2}\,dy\) and \(-(1-y)\,dX+\sqrt{1-(1-y)^2}\,dy\) on the two respective arms to bound their lengths below. The vertical terms sum to \(I(y_U)+I(1-y_U)\) for \(I(u)=\int_0^u\sqrt{1-y^2}\,dy\), at least \(\pi/4\) by concavity. This proves (7) even for backtracking paths.

Since \(e\ge x_U-x_V,\ P_D\ge2x_V\), (7) yields
\[
 T\ge W-|C|+\pi/4+P_D/2,\qquad
 L\ge3r+\pi/4+\sqrt{(\pi/2)(r-Q)_+}+\sqrt{\pi Q}-Q.
\]
This bound is concave separately on \([0,r]\) and \([r,4/\pi]\); its values at \(0,r,4/\pi\) are respectively
\[
 3r+\pi/4+\sqrt{\pi r/2},\qquad
 2r+\pi/4+\sqrt{\pi r},\qquad
 3r+\pi/4+2-4/\pi,
\]
each strictly above three. This completes the two incidences.

## Replay and scope

Run **python3 -IB verify.py** and compare [replay.txt](replay.txt). The rational checker covers the strict numerical comparisons; the geometry, pressure argument and concavity reductions are analytic. [2997] provides the surrounding equal-area setting and maximal disk argument. The calibration and tangent integral are related to [2992] §4 and [3003] respectively, but are proved here. See [sources.tsv](sources.tsv) for public pins. No exclusion of other words or identification of a global transition is claimed.

[2673]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[2693]: https://github.com/blakestone-x/math/blob/664b3fbefc0f47755ebf591cf1e520d9d1c17d3c/Square-Partitions/rectangle-single-wall-component-sliding-2693/theorem.md
[2992]: https://github.com/blakestone-x/math/blob/bb499f663a9d0bd87c958f971b76b2e153ec0399/Square-Partitions/four-label-H-W0-corner-fragment-closure-2992/theorem.md
[2997]: https://github.com/blakestone-x/math/blob/42e33be43d52490e02663c878acc71ba22ba9fc5/Square-Partitions/four-label-W0-two-junction-spanning-tree-2997/theorem.md
[3003]: https://github.com/blakestone-x/math/blob/af2f12d9071940db9da2973678d6885c293f9dc9/Square-Partitions/four-label-W0-marked-word-0022-3003/theorem.md
