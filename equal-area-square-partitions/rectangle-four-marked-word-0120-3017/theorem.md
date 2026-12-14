# A two-arm calibration and connector bounds exclude the marked tree 0120 (3017)

In the rectangle \((0,W)\times(0,1)\) prescribe four areas summing to \(W\), each at least \(r=13/24\). Count each internal interface once and omit the walls. This includes the equal-area comparison width \(W_0=6-2\pi/3-\sqrt3\), since \(W_0/4>r\).

**Theorem.** No global BV minimizer with exactly two interior triples has the marked tree **0120**: a connector \(UV\), with tips in counterclockwise order bottom \(U\), right \(U\), top \(V\), bottom \(V\). Thus the bottom tip of \(V\) lies to the left of that of \(U\). Reflections give equivalent statements. Disconnected labels and arbitrary additional components are allowed. This is an exclusion of the specified incidence, not a classification of all minimizers.

## 1. Faces, lengths and a signed calibration

First consider the embedded tree alone, with all other components temporarily filled. The path from the bottom tip of \(V\) through \(V\) to its top tip cuts off a left face \(D\), containing the two left corners. The other branch at \(V\) leads to the right subdomain by the wall order. The path from the bottom tip of \(U\) through \(U\) to the right tip cuts off the lower-right corner face \(C\). The connector cuts the remaining domain into \(A\), whose only wall interval is between the bottom tips, and \(B\), at the upper right. These are Jordan faces by proper crosscuts, and their names need not represent distinct labels. Put
\[
 f=|A|,\quad c=|C|,\quad S=W-|D|,\quad
 h=y_U,\quad v=y_V,\quad b=W-x_U,\quad d=x_U-x_V.
\]
Write \(u,j\) for the bottom and right arm lengths at \(U\), \(z,w\) for the bottom and top arm lengths at \(V\), and \(e\) for the connector length. Put \(\delta=e-d\ge0\), with **signed** \(d\), and use the relative perimeters and tree length
\[
 P_A=u+e+z,\quad P_C=u+j,\quad P_D=z+w,\quad
 T=P_C+P_D+e=P_A+j+w.
\]
The following inequalities require no pressure or graph-monotonicity assertions:
\[
 \begin{split}
 P_A&\ge\sqrt{2\pi f},\qquad P_C\ge\sqrt{\pi c},\qquad P_D\ge1,\\
 P_C-b&\ge h,\qquad T\ge P_A+b+1-v,\\
 v-h-k\delta&\le(\sqrt{1+k^2}-k)e\qquad(k=1,2).
 \end{split}                                                       \tag{1}
\]
Reflect \(A\) across the bottom wall and \(C\) across the two walls of its corner, then use planar isoperimetry. The elementary length bounds use \(u\ge h,\ j\ge b,\ w\ge1-v\). For the last inequality, \(v-h+kd\) is at most \(\sqrt{1+k^2}\) times the connector chord length.

Define
\[
 I(t)=\int_0^t\sqrt{1-y^2}\,dy,\qquad G(v)=I(v)+I(1-v).
\]
Traverse the two arms of \(D\) from the lower tip to \(V\) and then to the upper tip. Green's theorem gives \(|D|=\int x\,dy\) on this path since the return along the left boundary route contributes zero. Integration by parts on the two successive arms gives
\[
 |D|=x_V-\int_{\rm lower} y\,dx+\int_{\rm upper}(1-y)\,dx.
\]
Bound the first arm's length below by the integral of \(y\,dx+\sqrt{1-y^2}\,dy\) and the second's by the integral of \(-(1-y)\,dx+\sqrt{1-(1-y)^2}\,dy\). These one-forms have pointwise norm one, and the \(dy\) parts integrate by endpoints even with backtracking. Hence
\[
 P_D\ge x_V-|D|+G(v),\qquad
 T\ge S+G(v)+(P_C-b)+\delta.                                      \tag{2}
\]
The second formula uses \(W=x_V+d+b\). This calibration is a path version of the wall-side estimate in [2992] §4. The function \(G\) is concave, symmetric about \(1/2\), and at least \(G(0)=\pi/4\).

## 2. Main chambers and area losses

Now suppose this is a global minimizer. Three vertical cuts at cumulative prescribed areas give \(L\le3\). Use [2673] for finite regularity and [2693] for the requirement that each component meet distinct walls. Since both triples are in the given tree, any remaining component is a straight perpendicular span or a circular quarter-arc: a circle's center must be on both supporting wall lines, hence at a corner, and the radius is less than one. A horizontal span must intersect the bottom-to-top path. Since \(T>1\), there is at most one extra vertical span. If present, it lies entirely to the left of the connected tree with its right tip, splitting \(D\) alone.

Write \(s=0\) or \(1\) for this span count. At a common corner quarter disks nest; maximal disks at different corners have disjoint interiors, since their wall routes cannot be nested or cover the entire boundary, and partial overlap would alternate the endpoints of disjoint crosscuts. A disk cannot contain a component reaching opposite sides, and partial entry would intersect the quarter arc. As in [2997] §1, each maximal disk therefore cuts off a corner of one filled face by a proper crosscut with connected remainder. Outside the disks there are \(4+s\) main chambers, one for each of \(A,B,C\) and \(1+s\) in \(D\), each carrying a single label.

Let \(Q\) be the union area of maximal disks and \(P\) the length of all quarter arcs including any nested ones. The outer arcs alone give \(P\ge\sqrt{\pi Q}\), by the sum of individual square-root costs. Thus
\[
       L=s+T+P,\quad P<2-s,\quad Q<(2-s)^2/\pi,\quad P-Q\ge0.        \tag{3}
\]
Only \(1+s\) labels at most occur in \(D\) outside the disks. The others must fit into the three remaining faces and the disks, so \(S\ge(3-s)r-Q\). Using (2) gives
\[
 h+\delta\le P_C-b+\delta
 \le M_s(v)-P+Q,\qquad M_s(v)=3-s-(3-s)r-G(v).                    \tag{4}
\]

## 3. No extra span

Write \(M=M_0(v)=11/8-G(v)<.590\). By (4), \(P-Q\le M\), so \(Q<.2\). Indeed for \(.2\le Q\le4/\pi\) the concave function \(\sqrt{\pi Q}-Q\) exceeds \(.590\) at both endpoints. Outside either one of \(A,C\) and the disks at most three main labels occur, hence \(f,c\ge r-Q\). From (1) and (3),
\[
 \begin{aligned}
 e&\le 2-P-P_C\le2-\sqrt{\pi r}<.696,\\
 P_C+P_A+2P-Q&\ge (1+\sqrt2)\sqrt{\pi(r-Q)}+2\sqrt{\pi Q}-Q>3.145 .
 \end{aligned}                                                       \tag{5}
\]
For the first line use \(\sqrt{r-Q}+\sqrt Q\ge\sqrt r\); for the second the concave lower bound exceeds \(3.145\) at \(Q=0,.2\).

From \(T\ge P_A+b+1-v\) and (4) we get
\[
 b\le2+v-P-P_A,\qquad
 v\ge P_C+P_A+2P-Q-2-M+\delta>1.145-M+\delta.                     \tag{6}
\]
In particular \(v>.555\). By (1) with \(k=1\) and (4),
\[
             v+G(v)\le11/8+(\sqrt2-1)e<1.664.
\]
The function \(v+G(v)\) is increasing: its derivative is \(1+\sqrt{1-v^2}-\sqrt{1-(1-v)^2}\), positive for \(0<v<1\). Moreover
\[
 G(.8)=.24+\arctan(1/2)+I(.2)
       >.24+\tfrac12-\tfrac1{24}+.2(.97)>.89.
\]
Here \(\arcsin(4/5)=2\arctan(1/2)\), and the last two bounds use the alternating arctangent series and \(\sqrt{1-.2^2}>.97\). Thus \(v<.8\). Since \(v>1/2\) and \(G\) is decreasing there, \(G(v)>.89\) and \(M<.485\).

Finally (6) and \(h+\delta\le M\) yield
\[
 v-h-2\delta>1.145-2M>.175,
\]
whereas (1) with \(k=2\) makes the left side at most \((\sqrt5-2)e<.237(.696)<.175\). This rules out the no-span case.

## 4. One extra span

Now \(T+P\le2\), so \(P_C\le1-P\) by \(P_D\ge1\), and \(0\le P<1\). Thus
\[
               c+Q\le\frac{(1-P)^2+P^2}{\pi}\le 1/\pi<r.
\]
Because \(Q<r\), all four labels occur among the five main chambers. There is precisely one repeated pair. The label of the main chamber in \(C\) must be the repeated one: its full area cannot fit in \(C\) and the disks. The main chamber in \(A\) is adjacent to \(C\) across the \(U\)-bottom arm, hence has a different label, so its label occurs only once outside the disks. This proves \(f\ge r-Q\) without fixing which part of \(D\) might share \(C\)'s label.

By (1), \(P_A+P\ge\sqrt{2\pi(r-Q)}+\sqrt{\pi Q}>1.84\), by concavity and the endpoints \(0,1/\pi\). Thus
\[
                 b+1-v\le2-P-P_A<.16,\qquad v>.84 .
\]
But (4) gives \(h+\delta\le2-2r-\pi/4<.132\). Since \(e\le1\) by \(P_D\ge1\), (1) with \(k=1\) implies \(v<.132+.415=.547\), a contradiction. This exhausts both span statuses.

## Replay

Run **python3 -IB verify.py** and compare [replay.txt](replay.txt) for the numerical comparisons by exact rational arithmetic. The calibration, area bookkeeping and continuous inequalities are analytic. [2992] is methodological context only; [2997] gives the surrounding equal-area two-triple setting and corner-disk argument, not the present unequal-area theorem. See [sources.tsv](sources.tsv) for the public pins.

[2673]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[2693]: https://github.com/blakestone-x/math/blob/664b3fbefc0f47755ebf591cf1e520d9d1c17d3c/Square-Partitions/rectangle-single-wall-component-sliding-2693/theorem.md
[2992]: https://github.com/blakestone-x/math/blob/bb499f663a9d0bd87c958f971b76b2e153ec0399/Square-Partitions/four-label-H-W0-corner-fragment-closure-2992/theorem.md
[2997]: https://github.com/blakestone-x/math/blob/42e33be43d52490e02663c878acc71ba22ba9fc5/Square-Partitions/four-label-W0-two-junction-spanning-tree-2997/theorem.md
