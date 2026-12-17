# Ordinary-area saturation with several exceptional areas in a rectangle

Normalize the short side of a free-wall rectangle to one. Fix integers \(r\ge1\), \(m\ge0\), and prescribe \(m\) exceptional areas \(a_1,\ldots,a_m>0\). Define
\[
B_m=(m+2)^2+50(m+1).
\]
For any \(r\) ordinary areas \(b_1,\ldots,b_r\ge B_m\), the **minimum internal perimeter, counted once, is independent of the vector \(b\)** as the long side varies to preserve total area. In particular, it equals the minimum for the same exceptional vector with all \(b_i=B_m\). This is over all labeled finite-perimeter partitions, with disconnected pieces allowed. Every minimizing partition has a positive-measure set of pure transverse fibers in each ordinary label. This theorem reduces the continuous dependence on the large areas to one fixed reference problem; it does not evaluate the remaining profile in \(a\) or assert a sharp threshold.

## 1. A positive amount of pure fibers

Write \(k=r+m\), \(\Omega=(0,1)\times(0,W)\), with \(x\) short and \(y\) long. Full transverse strips provide a competitor of length \(k-1\). Use the exact-area polygonal approximation and wall/end convention of [3355][J] for a minimizing sequence converging to any BV minimizer. For \(0<\epsilon\le1/200\), take approximants within \(\epsilon\) of the minimum, hence with \(L\le k-1+\epsilon\). Existence is also the usual compactness and lower semicontinuity for finite partitions (a strip competitor gives finite energy).

Apply the certified budgets and notation of [3355, §§1–2][J] and [3356, §1][N]. Let \(s\) be the number of spanning polygonal faces, \(S(x)\) their interval count, \(H=\int_0^1(S-s)\,dx\), \(Q\) the integrated nonnegative edge slack, and \(u\) total nonspan area. The signed full-group correction is included in the span charge, which is at least \(2s+7H/4\). Nonspans earn at least \(f(u)\), where \(f(v)=\min(v/4,2\sqrt v)\); the same lower bound holds for the aggregate nonspan charge of any chosen label using subadditivity. These are parts of the same budget \(2L+2\le2k+2\epsilon\).

Each ordinary label contributes at least 2 after aggregating the span and correction charge: count a span when present, otherwise charge at least \(f(B_m)>2(m+1)+2\epsilon\). The latter inequality follows separately for \(B_m/4\) and \(2\sqrt{B_m}\). If any ordinary label had no span, its charge plus the other ordinary labels would exceed \(2(r-1)+2(m+1)+2\epsilon=2k+2\epsilon\). Hence \(s\ge r\), while \(2s\le2k+2\epsilon\) gives \(s\le k\). In particular
\[
Q+\tfrac74H+f(u)\le 2(m+\epsilon),\qquad
u\le \max\{8(m+\epsilon),(m+\epsilon)^2\}\le (m+1)^2+8(m+1).
\]

Fix an ordinary label and let \(E\) be the union of all of its spanning faces. Their total long-slice interval count is at most \(m+1+S(x)-s\), since each other ordinary label has at least one span and each such span contributes at least one interval at almost every \(x\). On the internal edges of these faces, the integrated \(|\nu_y|\) is therefore at most \(2(m+1)+2H\), as in [3355, eq. (2)][J]; the count including end portions gives an upper bound for the internal count. Distinct maximal faces of the same label do not share a positive-length interface, so the edge slacks for this collection are counted at most once. With the constants \(P=2007/7880,\ R=338/197\) from [3356, §2][N], the pointwise bound \(P|\nu_x|\le\mathrm{slack}+R|\nu_y|\) gives
\[
P|D_x1_E|(\Omega)\le Q+R[2(m+1)+2H].
\]
Since \(8R/7>1\) and \(R/P<7\),
\[
|D_x1_E|(\Omega)\le
\tfrac RP\big[2(m+1)+\tfrac{16}{7}(m+\epsilon)\big]<30(m+1).
\]
The missing area of the ordinary label outside \(E\) is at most \(u\). Each partially occupied transverse fiber of \(E\) has an internal jump, and each fiber has length at most one. Thus the ordinary label has full transverse fibers on a set of \(y\)'s of measure at least
\[
b_i-u-|D_x1_E|(\Omega)
>
B_m-(m+1)^2-38(m+1)>1.
\]
This uniform bound passes to the minimizing partition: the fiber mass functions converge in \(L^1(dy)\), the measure bound passes to each limiting superlevel just below mass one, and continuity from above passes it to the mass-one set, as in [3356, §3][N]. The bound before the limit exceeds the constant \(B_m-(m+1)^2-38(m+1)\), so the limit has measure at least that constant.

## 2. Changing the area of one ordinary label

Fix an ordinary label \(i\) and change \(b_i\) by a number of absolute value \(h\) with \(0<h<1\), keeping old and new areas at least \(B_m\). In each polygonal approximant the pure-fiber set of this label consists, modulo finitely many critical coordinates, of a finite union of open intervals. Indeed, off the \(y\)-coordinates of vertices, the cross-section runs through a fixed list of polygonal faces in a fixed order, and any intervals present in it have positive lengths there. A closed subinterval strictly inside a pure open interval is a homogeneous full-width slab, up to null sets.

To decrease the area, remove finitely many disjoint such slabs of total length \(h\) and translate the remaining components in \(y\) to close the gaps. Such slabs exist since the pure-fiber measure exceeds 1. The two traces at each new seam are the same homogeneous label, so no interface is lost inside the removed slabs or added along a seam. The rectangle width falls by \(h\) and exactly that amount of label \(i\) is removed. To increase the area, cut at any interior point of one pure interval and insert a slab of thickness \(h\) of label \(i\); the identical-trace argument again preserves interface length. These operations need only the polygonal approximants, not surgery on arbitrary BV minimizers.

Taking the approximating perimeter to the original minimum proves that the minimum of the changed problem is at most the old minimum. Make the reverse change, now applying the same argument independently to the changed problem, to prove equality. A finite sequence of changes of size less than one, keeping each intermediate ordinary area at least \(B_m\), joins any two allowed vectors. This completes the proof.

The flux profiles and polygonal approximation machinery are inherited from the pinned results. The new conclusion is exact invariance under changing the ordinary areas, not an optimal topology assertion for several exceptional labels. No external review or priority claim is made.

[J]: https://github.com/blakestone-x/math/blob/ed4073a1bd3b7263440c5c6d1ef8bb8e4cfe039e/Square-Partitions/rectangle-strip-or-cap-absolute-cutoff-3355/theorem.md
[N]: https://github.com/blakestone-x/math/blob/a12ee78736f52791a39ce72a920230c78e7ed8cf/Square-Partitions/rectangle-strip-or-cap-joint-budget-3356/theorem.md
