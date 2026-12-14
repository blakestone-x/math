# A four-cut perimeter inequality excludes marked word 0112 for unequal areas (3013)

Consider a rectangle \((0,W)\times(0,1)\) with four prescribed positive label areas summing to \(W\), counting internal length once and not charging the walls. Number its walls bottom, right, top, left.

**Theorem.** If each area is at least \(1/2\), no global BV minimizer with exactly two interior triples has marked word **0112**. More generally the same holds if each area is at least
\[
                   r=\frac{9(3-2\sqrt2)}{\pi},\qquad
                   (1+\sqrt2)\sqrt{\pi r}=3.                       \tag{1}
\]
Here the specified component is a tree with connector \(UV\); the wall tips in counterclockwise order are bottom \(U\), right \(U\), right \(V\), top \(V\). Reflections give equivalent statements. No label connectedness or exclusion of auxiliary components is assumed. This covers the four-equal-area comparison width \(W_0=6-2\pi/3-\sqrt3\), since \(W_0/4>1/2>r\). The threshold in (1) is sufficient; no optimality of that threshold, other word exclusion, or full partition classification is asserted.

## 1. A perimeter inequality for the tree alone

Temporarily discard every other component. The path from the bottom tip via \(U,V\) to the top tip is a proper crosscut. Both right arms lie on its right and subdivide that side into three Jordan faces by the given wall order. Call the left face \(A\). On the right let \(C\) be the lower corner face, \(D\) the upper corner face, and \(B\) the middle face touching only the right wall, between the two right tips. These are geometric faces, not labels. Write \(c,d,b\) for their respective areas in the order \(C,D,B\), and \(S=b+c+d\).

Let the arm lengths be \(u\) (bottom), \(v\) (top), \(j\) (lower right), \(k\) (upper right), and \(e\) (connector), with sum \(T\). The following four cuts count each arc exactly twice:
\[
\begin{array}{c|c|c}
\text{filled domain}&\text{relative perimeter}&\text{area}\\ \hline
 C & u+j & c\\
 D & v+k & d\\
 B\cup C & u+e+k & b+c\\
 B\cup D & v+e+j & b+d .
\end{array}
\]
In each union fill the common arm, which is null in area and no longer on the boundary. The first and third domains meet only the bottom and right walls, the second and fourth only the top and right walls. Reflect each domain across its two perpendicular supporting walls. The resulting planar domain has four times its area and four times its relative perimeter: wall intervals become interior seams. Planar isoperimetry therefore gives
\[
 2T\ \ge\ \sqrt\pi\,\left(\sqrt c+\sqrt d+\sqrt{b+c}+\sqrt{b+d}\right)
       \ \ge\ 2\sqrt{\pi S}.                                      \tag{2}
\]
For the last step pair \(c\) with \(b+d\), and \(d\) with \(b+c\). The first inequality needs no stationarity, optimality or area prescription. It is **strict** for the regular triple tree: the reflected \(C\) still has a genuine \(120^\circ\) corner at \(U\) on its boundary, so is not a disk even up to null sets. Equivalently its density there is \(1/3\), unlike a disk.

## 2. What minimality adds

Three vertical cuts at cumulative prescribed areas give \(L\le3\). Use [2673] for finite regularity and genuine triple sectors and [2693] for the two-distinct-sides condition. All remaining components are unbranched. A straight one is a perpendicular span, and a circular one has its center on both supporting lines, hence is a quarter-circle at a rectangle corner with radius less than one. A horizontal span would cross the bottom-to-top tree. Since \(T>1\) by the crosscut plus the two right arms, there is at most one extra vertical span. By connectedness of the tree, disjointness and its right-wall contacts, this span must be to its left; thus it splits only \(A\). Let \(s=0\) or \(1\) be the number of such spans.

Quarter disks at the same corner nest. Maximal disks at different corners have disjoint interiors, since their wall routes cannot be nested or cover the entire boundary, and partial overlap would alternate endpoints of disjoint proper crosscuts. No disk can contain the entire tree or span (each reaches opposite walls); partial entry would intersect the quarter arc. As in [2997] §1, each maximal disk is thus cut from just one of the filled faces by a proper crosscut, leaving its remainder connected. For \(s=0\) there are four main geometric chambers outside the disks, one for each of \(A,B,C,D\); for \(s=1\) there are five, namely the two parts of \(A\) and one each for \(B,C,D\). Each such chamber carries a single actual label. In particular the two parts of \(A\) need not be assigned to any preselected labels. The estimates below use only the maximum number of labels these chambers could hold, and allow arbitrary repetitions and nested fragments.

Let \(Q\) be the total area of the maximal disks and \(P\) the total length of all quarter arcs, nested ones included. The outer arcs alone give \(P\ge\sqrt{\pi Q}\), by summing the individual square-root costs. Thus
\[
               L=s+T+P,\qquad P<2-s,\qquad Q<(2-s)^2/\pi.          \tag{3}
\]
We also have \(Q<.9<2r\). Indeed a quarter disk of radius \(\rho\) has area \(\rho/2\) times its arc length. If all maximal radii are at most \(.9\), then \(Q\le .45P<.9\). If one is larger than \(.9\), it uses more than \(.45\pi\) length and has area less than \(\pi/4\). The other maximal disks together use less than \(2-.45\pi\) length, hence
\[
                  Q<\pi/4+(2-.45\pi)^2/\pi<.9.
\]
Here \(.49<r<.5\). The decimal comparisons are strict rational estimates checked in the companion.

For any \(k_0\) of the faces \(B,C,D\), the sum of their filled areas is at least
\[
                         (k_0-s)r-Q.                              \tag{4}
\]
In fact outside them and the disks there are at most \(4+s-k_0\) main chambers. Each label absent from those chambers must fit entirely in the chosen faces and the disks. In particular \(S\ge(3-s)r-Q\).

An elementary inequality used below is
\[
 x,y\ge m\ge0,\quad x+y\ge m+n,\quad n\ge m
 \quad\Longrightarrow\quad \sqrt x+\sqrt y\ge \sqrt m+\sqrt n.     \tag{5}
\]
Decrease the variables to total \(m+n\) while retaining the lower bounds and apply concavity at the two endpoints.

## 3. No extra span

For \(0\le Q\le r\), (4) gives \(c,d\ge r-Q\), \(c+d\ge2r-Q\), and \(b+c,b+d\ge2r-Q\). By (5) the first two square roots in (2) sum to at least \(\sqrt{r-Q}+\sqrt r\). Consequently
\[
 L>\sqrt\pi\,\left(\tfrac12\sqrt{r-Q}+\tfrac12\sqrt r+
                         \sqrt{2r-Q}+\sqrt Q\right).
\]
The right-hand side is concave in \(Q\); at \(0,r\) it equals \((1+\sqrt2)\sqrt{\pi r}=3\) and \((5/2)\sqrt{\pi r}>3\), respectively.

For \(r\le Q<2r\), (2) and (4) give
\[
                L>\sqrt\pi\,(\sqrt{3r-Q}+\sqrt Q)\ge3
\]
by concavity with equal endpoint values at \(r,2r\). Both ranges contradict minimality.

## 4. One extra span

Now \(Q<1/\pi<r\). Let \(m=r-Q>0\). At least two labels are absent from the main chambers in the two parts of \(A\). Each must occur in at least one main chamber of \(B,C,D\) since its area exceeds \(Q\). With only three such chambers for at least two labels, at least one of these absent labels occurs in exactly one of the three. That single chamber, together with all disks, must accommodate area at least \(r\); hence at least one of \(b,c,d\) is at least \(m\). Moreover every pair sums to at least \(m\), and \(S\ge2r-Q\ge2m\), by (4).

If \(c\ge m\), then \(\sqrt c+\sqrt{b+d}\ge2\sqrt m\) and \(\sqrt d+\sqrt{b+c}\ge\sqrt S\ge\sqrt{2m}\); the same argument works for \(d\ge m\) with \(C,D\) exchanged. If \(b\ge m\), then \(\sqrt c+\sqrt d\ge\sqrt m\), while \(b+c,b+d\ge m\) have sum \(2b+c+d\ge3m\), giving \(\sqrt{b+c}+\sqrt{b+d}\ge\sqrt m+\sqrt{2m}\) by (5). In all cases (2) gives
\[
 L>1+\sqrt\pi\,\left((1+1/\sqrt2)\sqrt{r-Q}+\sqrt Q\right).
\]
This concave expression at \(Q=0\) is \(1+3/\sqrt2>3\), and at \(Q=1/\pi\) it is \(2+\sqrt{3-\sqrt2}>3\), using (1). The last possible auxiliary-span case is excluded.

## Replay

The geometric inequality (2), chamber counts and concavity arguments are analytic. The standard-library arithmetic checker verifies the endpoint comparisons, including the identities in \(\mathbb Q(\sqrt2)\). Run **python3 -IB verify.py** and compare [replay.txt](replay.txt). See [sources.tsv](sources.tsv) for the public source pins. [2997] provides the related equal-area two-triple setting and disk argument, not an unequal-area minimizer classification.

[2673]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[2693]: https://github.com/blakestone-x/math/blob/664b3fbefc0f47755ebf591cf1e520d9d1c17d3c/Square-Partitions/rectangle-single-wall-component-sliding-2693/theorem.md
[2997]: https://github.com/blakestone-x/math/blob/42e33be43d52490e02663c878acc71ba22ba9fc5/Square-Partitions/four-label-W0-two-junction-spanning-tree-2997/theorem.md
