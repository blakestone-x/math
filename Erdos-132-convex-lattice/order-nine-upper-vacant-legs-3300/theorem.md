# Complete upper missing-vacant-leg closure for retained paths of order at least nine

**Theorem.** Let \(n=25\) or \(26\), and let \(D>1>d\) be the three largest distances. Put \(p=D^2-1,\ \delta=1-d^2,\ \sigma=D-1\). Assume the original minimum is at least \(\sqrt{D^2-1/4}-\sqrt3/2\), the original diameter graph has \(h\ge4\) nontrivial forest components, and a retained path has order \(R\ge9\). In the original upper band \(p-2\sigma^2\le\delta<p\), keep all actual original switch marks and occupied arms, and suppose there are no pins or hidden leaves. Then two original distances occur on at most \(n\) unordered pairs each, allowing arbitrary missing vacant crossed legs and both actual cut statuses. This is not a theorem about arbitrary order-25/26 point sets or the full Erdős #132 conjecture.

The fully marked case is 3289. Batch 3297 treats one missing vacant leg or \(R\ge10\). Batch 3298 leaves only the possible \(R=9\) budget \(n=26,\ h=5,\ B=4,\ b=3,\ q=f=0,\ e=k=4\): four bare components, the genuine long \(P_9\) (no hidden vertex), no cut, every vacancy filled by one ordinary double, and four singles at four distinct damaged centers, each paying both original active flank slots. Indeed \(e=k=4\) and there is one actual single at every represented center; the exterior bound needs both of its slots. Moreover the original \(F\) graph on the five doubles and four singles must be connected, since the remaining ledger bound is \(1\) after the forest saving; a second component saves the remaining pair. All \(F\) distances are at most \(d\). The original six-edge bound of 3297 gives \(D<26/25,\ p<51/625\) and the band gives \(\delta>2p/3\).

## Necessary marked-flank size at a saturated single

Consider a single \(X\) at a bare endpoint \(U\), or at a long terminal pivot, paying both original \(d\)-flanks \(P,Q\). Let \(V\) be its actual terminal diameter mate. Both rays \(UX,UV\) lie strictly inside the true wedge at \(U\) by the original visibility in 3297. On an ordinary side whose mate-to-flank crossed leg is missing, the actual mate distance to that neighbor is at most \(d\) (it joins distinct components and is not unit). For a flank span \(s=|UP|\le d\), the single-ray cosine is \(a(s)=(s+\delta/s)/2\). On the damaged flank the mate cosine is at least \(b_d(s)=(s+(p+\delta)/s)/(2D)\), with
\[
 b_d(s)-a(s)=[p-\sigma(s^2+\delta)]/(2Ds)\ge \sigma/(2s)>0.
\]
Here \(s^2+\delta\le1\) and \(p-\sigma=\sigma D\). Thus if both flanks are damaged, both mate-ray angles would be smaller than the single-ray angles, incompatible with both partitions of the same wedge. At a singly damaged bare endpoint the other flank has a true marked mate unit. At the long terminal pivot the inward flank likewise has a true switch unit to that same terminal mate (3289). Write \(z\) for this other flank span and \(b_1(z)=(z+p/z)/(2D)\) for its mate cosine.

The angular loss on the damaged side is at least \(\sigma/\sqrt{4d^2-1}\). Indeed, integrate the derivative of arcsine starting at \(a(s)\) over a rise at least \(\sigma/(2s)\). The factor \(s\sqrt{1-a(s)^2}=\sqrt{4s^2-(s^2+\delta)^2}/2\) is increasing for \(0<s\le d\), since \(s^2+\delta\le1\); evaluate at \(s=d\). If the actual mate cosine is larger than \(b_d(s)\) the loss is only larger. On the marked side a positive compensating angular gain is at most \(\sigma b_1(z)/\sqrt{1-a(z)^2}\), from \(a(z)-b_1(z)\le\sigma b_1(z)\) and the arcsine derivative bound. If \(6p/5\le z\le d\), convexity of \(z+\delta/z\) and \(z+p/z\) on this interval gives
\[
 a(z)\le1/(2d),\qquad b_1(z)<1/(2d).
\]
At the lower endpoint \(6p/5+5/6<1\); at the upper endpoint \(a(d)=1/(2d)\) and \(b_1(d)=(1+p-\delta)/(2Dd)<1/(2d)\) because \(p-\delta\le2\sigma^2<\sigma\). The gain would be strictly smaller than the loss. Hence \(z<6p/5\).

If the narrow marked flank is in an ordinary jump containing any missing leg, the actual Ptolemy inequality on its opposing diameters gives \(z\,w\ge D^2-d\) for the other ordinary span \(w\); the two crossed legs have product at most \(d\). But \(D^2-d=p+(1-d)\ge p+\delta/2>4p/3\), while \(z\,w<6p/5\). Therefore a saturated bare single has exactly one damaged direction and its other flank is a narrow shore of a fully marked jump. The same Ptolemy inequality without missing legs gives \(zw\ge p\), so both shores cannot be required narrow (\((6p/5)^2<p\)).

### No saturated long terminal pivot

A damaged long terminal pivot has its inward same-row flank to the vertex two steps inward. By the preceding argument its inward chord has length \(A<6p/5<1/10\). In the actual \(P_9\) the projective diameter gaps alternate \(\alpha,\beta\), since all unit switch marks are present: the symmetric turn expression \(8D^2\sin(\alpha/2)\sin(\beta/2)\cos((\alpha+\beta)/2)=p\) is strictly increasing in either gap for \(0<\alpha,\beta<\pi/3\) (3285). Thus starting on the row with the small chord, \(A=2D\sin(\alpha/2)\) and the other row step is \(B=2D\sin(\beta/2)\). With \(\theta=\alpha+\beta\) the same identity is \(p=2AB\cos(\theta/2)\), so \(B>5/12\).

Treat each actual successive diameter vector as \((-1)^i D e^{\mathrm i\phi_i}\) after a common rotation, with positive projective increments \(\phi_{i+1}-\phi_i\) in the actual lifted order. A same-row step is the sum of two successive vectors, of constant size on its row and rotating by \(\theta\) between such steps. Consequently a four-edge same-row chord on the \(B\) row is \(2B\cos(\theta/2)\), and a six-edge chord on that row is \(B(1+2\cos\theta)\) in the range below. Both chords exist even on the four-vertex row and both are not diameters. Since \(A<1/10\), \(\alpha<1/9\) by \(\sin(1/18)>1/20\); \(\beta<\pi/3\) since the real low same-row step is below one. Thus \(\theta<7/6\), giving \(\cos(\theta/2)>239/288\). The four-edge chord is at most one, so \(B<144/239\), and \(\beta<5/8\) since \(\sin(5/16)>72/239\). These sine comparisons follow from \(\sin x\ge x-x^3/6\) at the displayed rational angles. Now \(\theta<53/72\). The actual six-edge chord exceeds \((5/12)(3-(53/72)^2)>1\), contradiction. This forbids saturated singles at the two long terminal pivots, not at the true leaves.

## Long-shore double cannot contact the narrow-shore single at \(d\)

Take a saturated bare single \(X\) whose fully marked other jump has the short shore \(z<6p/5\). Suppose the selected double \(J\) is on the opposite shore of span \(w\). The two exact crossed lengths \(1\) and diameters \(D\) force the two ordinary spans into an isosceles trapezoid with \(zw=p\): place one shore horizontally, and compare the two sums and differences of the squared distances \(1,D^2\) to its endpoints. The opposite endpoints have reflected horizontal coordinates and equal squared heights, hence equal heights since they lie on the same side in the strict cyclic quadrilateral. In coordinates take short endpoints \((\pm z/2,0)\), long endpoints \((\pm w/2,s)\), and set
\[
 s=\sqrt{1-(w-z)^2/4},\quad t=\sqrt{1-w^2/4},\quad H=s-t>0 .
\]
The actual inward long-side double is \(J=(0,H)\). Suppose \(X\) is supported by the left short endpoint. It pays its opposite short active neighbor at \(d\), so
\[
 X=(\delta/(2z),y),\quad y=\sqrt{1-a(z)^2}.
\]
The sign is the inward one because the original support ray lies in the true active wedge. Set \(u=p-\delta\) and \(x=z^2\). Direct substitution using \(H^2+2tH=p/2-x/4\) gives
\[
 |X-J|^2-d^2=2H(s-y)-u/2,\qquad
 s^2-y^2=(2x-u)(2p-u)/(4x).
\]
Suppose \(XJ=d\). Since \(w\le d\), \(z\ge p/d>p\) and \(u\le2\sigma^2<p^2/2<x\). Then \(a(z)>w/2,\ y<t,\ s>y\); the forced equality gives
\[
 u=\frac{(p/2-x/4)(2p-u)(2-u/x)}{(s+t)(s+y)}.
\]
Here \(2-u/x\ge(4-w^2)/2\), \(x<(36/25)p^2\), \(2p-u\ge2p(1-p/4)\), and \(H\le p/(4t)\) with \(t\ge\sqrt3/2\). Therefore \((s+t)(s+y)\le(2t+p/(4t))^2\le4-w^2+p+p^2/12\) and
\[
 \begin{split}
 u&\ge(p^2/2)(1-18p/25)(1-p/4)(1-(p+p^2/12)/3)\\
  &\ge(p^2/2)(1-4p/3)\ge 2\sigma^2(1-3\sigma).
 \end{split}
\]
For the middle inequality, subtract the sum of the three nonnegative deficits and use \(p<51/625\); for the last use \(p=(2+\sigma)\sigma\), \(0<\sigma<1/25\). All displayed factors are positive.

But on this actual marked flank,
\[
 a(z)-b_1(z)=\frac{\sigma(z^2+p)-Du}{2Dz}
 \le \frac{\sigma z^2-\sigma^3+6D\sigma^3}{2Dz}<3\sigma^2 .
\]
The last inequality uses \(z^2<(6p/5)^2<6\sigma^2\), \(z\ge p\), and \(D<26/25\). If this difference is positive, \(a(z)<(1+1/10)/2<3/5\), so the arcsine derivative is less than \(5/4\) over the interval and the compensating angle is less than \((15/4)\sigma^2\). This is smaller than the loss \(\sigma/\sqrt{4d^2-1}>\sigma/2\) from the damaged flank. If nonpositive there is no compensating angle. Both contradict the common wedge sum. Thus the only candidate edge removed here, the short-shore saturated bare single to the actual selected long-shore double of its narrow jump, cannot be an original \(d\)-contact.

## Finite chart of the remaining ledger

Use the literal 1964 row order as in 3299: long path vertices \(0,\ldots,8\) with rows \((0,2,4,6,8),(1,3,5,7)\), then bare pairs \((9,10),(11,12),(13,14),(15,16)\). At the last jump the row swaps. Choose any three of the ten original vacant crossed flags to be absent, using the bijection between each flag and its opposite damaged pair in 3297. Choose four distinct damaged actual centers for the four actual singles. Centers 1 and 7 cannot be chosen, by the long terminal pivot exclusion. Both must therefore be on the selected shore at their distinct jumps (otherwise there is a separate idle pivot exterior rebate by 3298/3299). For each represented bare center require only one incident missing direction, its other jump fully marked, and no two required short shores opposite at the same jump. Choose one actual selected shore per jump. These checks enumerate 608 layouts.

Build the possible \(F\)-contact graph on the four singles and the five actual doubles. At a genuine seam the other endpoint must have a true support at the actual diameter pivot. At a genuine ordinary bracket the other endpoint must have real support on its opposite shore; an actual selected bracket is good and cannot sponsor the single's tie. A double can tie only a point with support on the opposite shore of its own jump. These are the two directed necessary tests justified in 3298; no cut comparison is needed in this precise residual. Every actual \(F\)-edge is present in the relaxed chart graph. Before the new short-to-long double contact rule, 104 charts have connected graphs. After removing those forbidden contacts **none** is connected. This is the output of the exact integer enumeration, relying neither on coordinates or floating point nor on any asserted realizability for a graph that passes the earlier tests. Thus actual \(F\) cannot be connected and the final ledger pair is saved. Together with the original diameter this proves the result.

See [antecedents.tsv](antecedents.tsv) and reproduce with `node verify.js` (compare [replay.txt](replay.txt)).
