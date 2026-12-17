# An absolute area cutoff for exact rectangle strip-or-cap partitions

**Theorem.** In a free-wall rectangle of height one, prescribe \(k\ge3\) positive label areas. One area \(a>0\) is exceptional and each of the other areas is at least \(50\). Among all labeled finite-perimeter partitions, the minimum internal length, counted once, is
\[
 C=k-2+\min\{1,K\sqrt a\},\qquad K=\sqrt{4\pi/3-\sqrt3}.
\]
All minimizers, up to null sets, are exactly those of [3352][B]: strips above \(a=K^{-2}\); one wall cap at the cut between two ordinary neighbors below that value; and both types at equality. In particular one can use the smaller of \(50\) and [3354]'s sufficient threshold. Neither cutoff is asserted sharp.

This makes the sufficient area condition independent of the number of labels. We use the certified local charges of [1677][F], but **not** its assumption that every label passes its area threshold. The exceptional label may have arbitrarily small positive area.

## 1. Retain the surplus in the span projection

Write the rectangle as \((0,1)\times(0,W)\) in this proof, with \(x\) short and \(y\) long. Use the exact-area polygonal approximation of [1645, §5][A], with the wall and end conventions there. Consider an approximating polygonal partition of length \(L\le C+\epsilon\), where \(0<\epsilon\le1/20\); an additional restriction on \(\epsilon\) is imposed below. The strip and cap constructions of [3352][B] fit under the stated area assumption, so the minimum is at most \(C\), and a sequence of such approximants converges in \(L^1\) to any minimizing partition with convergence of perimeters.

A **span** is a connected polygonal face incident to both walls \(x=0,1\), with the positive-length incidence convention of [1645][A]. Let \(s\) be the count of spans, and \(g\) the count of full groups of nonspanning faces there. On a typical line of fixed \(x\), write \(S(x)\) for the number of intervals of spanning faces and \(G(x)\) for the number of full-group intervals. The slice walk of [1645, §2][A] gives \(S-s\ge G-g\ge0\). The span charge with the full-group correction from [1677][F] is the integral of \(2[S+(r-1)G]\). The pinned profile has \(r\ge7/8\) and \(\int_0^1r\ge1\). Moreover
\[
 (S-s)+(r-1)(G-g)\ \ge\ (7/8)(S-s)
\]
by using \(G-g\le S-s\) where \(r<1\) and \(G-g\ge0\) elsewhere. The integrated span and correction charge is therefore at least
\[
 2s+\frac74\int_0^1(S-s)\,dx.                     \tag{1}
\]

The nonspanning-face charges in [1677][F] earn at least \(f(v)=\min(v/4,2\sqrt v)\) for area \(v\). For a one-wall face this follows from its linear flux slope \(\lambda\ge1/4\) and nonnegative supplementary term. The local slope is \(1/w\) for projection width \(w\le1\), and the full-group slopes are convex combinations of the pinned nodes (or the smallest-width profile). For no-wall faces the full-group slope is \(69/20\) and the local isoperimetric charge is \(2(3/4)\sqrt{\pi v}\ge2\sqrt v\). The function \(f\) is increasing, concave and zero at zero, hence subadditive. Thus all nonspanning faces of total area \(u\) earn at least \(f(u)\), even when they belong to different labels.

The total available charge is \(2L+2\le2k+2\epsilon\) and the pointwise slacks are nonnegative [1677][F]. Every ordinary label accounts for at least \(2\), using one span if available, and otherwise \(f(50)=25/2\). This bookkeeping is done with (1) after aggregating its signed correction; it does not allocate a possibly negative wall correction to an individual label. A single ordinary label without a span would require at least \(2(k-2)+25/2>2k+2\epsilon\), impossible. Therefore \(s\ge k-1\), and (1) shows \(s\le k\). Choose \(2\epsilon<f(a)\). If \(s=k\) and the exceptional label had no span, its area would require the extra charge \(f(a)>2\epsilon\). Thus when \(s=k\) each label has one span, and when \(s=k-1\) each ordinary label has one span. In both cases there is exactly one span per ordinary label.

The total charge available beyond \(2s\) is at most \(2+2\epsilon\le21/10\). In particular this bounds the sum of nonnegative edge slacks and also bounds the total nonspanning-face charge. By strict monotonicity of \(f\) and \(f(42/5)=21/10\), the total nonspanning area is at most \(42/5\). Formula (1) also gives \(\int_0^1(S-s)\le(21/10)/(7/4)\). For an individual span \(E\), its counted longitudinal normal integral (including end portions) is twice the integral of its fiber interval count. Each other span accounts for at least one interval almost everywhere. Hence the counted integral of \(|\nu_y|\) on the boundary of \(E\) is at most
\[
 2+2\int_0^1(S-s)\le22/5.                         \tag{2}
\]

## 2. A single large span must have pure fibers

On an **internal** edge incident to a span the combined charge, including any group correction, is at most
\[
 (69/40)|\nu_x|+2|\nu_y|.                         \tag{3}
\]
For a neighboring span the charge is \(2|\nu_y|\). A local one-wall face contributes a transverse coefficient at most one; a local no-wall face contributes \(3/4\) isotropically, which fits (3) since \(1\le|\nu_x|+|\nu_y|\). For a full-group no-wall face the transverse absolute coefficient is at most \(69/40\); for a full-group one-wall face it is \(p=\lambda_w x\). The profile nodes give \(\lambda_i(i/40)\le1.324<69/40\); the convex continuum interpolation in [1677, §2][F] preserves this bound. The longitudinal coefficient is at most two in each case by the same original budget tests. See the pinned [profiles][Data] and the arithmetic check supplied here.

The interior-edge budget is two, so from \(2\ge2|\nu_x|\) and (3),
\[
 (11/40)|\nu_x|\le \text{edge slack}+2|\nu_y|.
\]
Integrating just along the internal boundary of the fixed span \(E\), and using the global nonnegative slack bound and (2), proves
\[
 |D_x1_E|(\Omega)\le (40/11)(21/10+44/5)=436/11 .
\]
The one span of an ordinary label contains at least \(50-42/5\) area. On each transverse fiber (fixed \(y\)) where this span has length strictly between zero and one, its indicator has at least one internal jump. Thus the measure of those partially occupied fibers is at most \(|D_x1_E|(\Omega)\). The measure of its pure full fibers is at least
\[
 50-42/5-436/11=108/55>0 .
\]
This is also a lower bound on the measure of pure fibers of its ordinary label.

Take an exact-area polygonal sequence as above with \(\epsilon\to0\), keeping \(2\epsilon<f(a)\). For each ordinary label and each \(\delta>0\), \(L^1\)-convergence implies convergence of transverse fiber masses in \(L^1(dy)\). The limit's set of fiber masses at least \(1-\delta\) has measure at least \(108/55\): outside that set every pure approximating fiber incurs an error of at least \(\delta\). Letting \(\delta\downarrow0\) by continuity from above shows the limit has a positive-measure set of pure fibers for every ordinary label.

Now apply the trace-good cuts, collar lower bounds and equality argument of [3352, §§2–3][B] to the BV minimizer. Those steps need just such pure sets, not the original area assumption. They give the claimed value and all minimizers, which completes the proof.

The geometry and underlying calibrations are credited to the pinned papers and research packets. The new use is the single-span bound from global surplus and slack. The argument has received independent internal review, not formal verification or external peer review.

[B]: https://github.com/blakestone-x/math/blob/792753e62ab24002eac681a80ea67d4bf3603ffd/Square-Partitions/rectangle-one-exceptional-area-3352/theorem.md
[3354]: https://github.com/blakestone-x/math/blob/8d587825ee438b30d30ea22fa9c4b64a975742e4/Square-Partitions/rectangle-strip-or-cap-missing-projection-3354/theorem.md
[F]: https://github.com/blakestone-x/math/blob/8d587825ee438b30d30ea22fa9c4b64a975742e4/Square-Partitions/sharp-universal-cylinder-strip-threshold-1677/flux.md
[Data]: https://github.com/blakestone-x/math/blob/8d587825ee438b30d30ea22fa9c4b64a975742e4/Square-Partitions/sharp-universal-cylinder-strip-threshold-1677/profiles.txt
[A]: https://github.com/blakestone-x/math/blob/8d587825ee438b30d30ea22fa9c4b64a975742e4/Square-Partitions/weighted-projection-rectangle-strips-1645/theorem.md
