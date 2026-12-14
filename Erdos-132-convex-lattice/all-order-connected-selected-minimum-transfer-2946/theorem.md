# Common minimum selected seams in connected exact-ten diameter trees beyond order 21 (2946)

Normalize the two greatest distinct realized distances of a finite set of \(n\) distinct planar sites to \(D>1\) and one. A realized length is **rare** if at most \(n\) unordered pairs realize it. Write \(m\) for the least positive length and put
\[
 \sigma=D-1,\qquad p=D^2-1,\qquad
 w=\sqrt{D^2-1/4}-\sqrt3/2,\qquad p=w^2+\sqrt3w .
\]
An active site has a diameter mate, and an isolate has none. A cut is a real unit pair of isolates. A selected seam consists of an original pivot \(U\), two distinct diameter mates \(L,R\), and an original diameter-isolate \(Y\) unit from both \(L,R\); the displacement is \(q=UY\). Suppressing original strictly intermediate true leaf mates only describes the retained path. Every original site and pair is still counted.

**Geometric theorem.** Suppose the original diameter graph, apart from isolates, is one tree whose retained path has at least six vertices. Suppose there is an actual selected seam, all such displacements exceed \(1/13\), and every original nondiameter length occurs at least \(n+1\) times. Then the retained path has at most eleven vertices, and for each actual displacement \(q\) one has \(q=m\) or \(q\ge\sqrt2m\). In particular, if \(m\ge w/\sqrt2\), every selected displacement equals \(m>\sigma\). This holds with or without actual cuts and with no palette or order hypothesis once the displacement guard is supplied.

**Exact-ten and order-22 transfer.** For \(n\ge21\), assume the original diameter graph has one nontrivial component, some actual selected seam is present, and there are at most ten realized lengths. In a failure to have two rare lengths, there are exactly ten; the retained order is from six through eleven, and the geometric theorem's assertions on \(q\) hold. In particular there is no such failure for \(w/\sqrt2\le m\le\sigma\). At \(n=22\) the ten-length upper bound is automatic in a failure **with the stated connected actual selected seam**, so the same conclusions apply there without a separate palette assumption. This does not close the seam-free branch, the smaller minimum, the common minimum above \(\sigma\), other diameter component counts, or unrestricted order 22.

**A further no-cut retained-seven transfer.** In the exact-ten transfer, if the original retained path has seven vertices and \(m\ge w/\sqrt2\) in a failure without a cut, then the number \(u\) of omitted original true leaves and the number \(i\) of original pins satisfy \(u+i\le2\). This also applies to the same order-22 branch. In this last assertion a pin is an original isolate with no unit partner anywhere in the set.

The transfer extends the connected short-rank criterion of [2793][2793] through an order-neutral original short-pair count. It does not reuse the 21-specific cap of 43, and it explicitly treats actual cuts.

## 1. Original unit surplus, including an occupied jump

Use the original positive disk arcs and rolling order of [2265 §§1–3][2265], before its separate minimum requirement or later saturation. The active graph is an induced retained path of order \(r\) with just the original intermediate true leaves suppressed; denote their number by \(u\). The first and last retained spokes still are the actual terminal original spokes. There are \(a=r+u\) active sites. The disk of an actual selecting isolate covers **all** the original mates of its pivot; its boundary cuts their diameter circle at the ends of the short covered arc. Thus the two unit supports of a selected seam are the actual extreme original mates. The positive arcs allow at most two active unit supports at any actual isolate, and a selected pivot has at most one such selecting point. Indeed for its two mates only the near circle intersection is within unit distance of the pivot. There are at most \(r-2\) selected pivots, and they correspond to distinct original isolates.

Let \(b\) count actual selected pivots and \(i\) count original pins, and put \(s=u+i\). Let \(N=\mu(1)\). Without a cut, let \(B=n-a-i\) count supported isolates, \(J\) count original two-support isolates, and \(e\) count active unit pairs. The original \(r-3\) switch seats and two ordinary legs give \(e\le r-1\); the two ordinary junctions and the \(b\) actual internal junctions give \(J\le b+2\). As \(N=e+B+J\), its strict excess gives \(b\ge s\).

If there is a cut, use the **original**, unpruned [1960 §2][1960] identity. The one connected nonstar supplies exactly one ordinary jump, which must be occupied, and has multiedge count one. Let \(g\ge1\) be the number of cut-graph components, \(k\ge0\) the total missing-slot count there, and \(j_E\) count the original double-supported \(E\)-sites in that paper, namely isolates with unit partners but with no incident actual cut. Then its identity is
\[
 N-n=j_E+2-g-i-1-u-k\le j_E-s.
\]
A putative \(E\)-double on an ordinary side is impossible. Choose one actual cut in this unique occupied jump. Its endpoints are in the two open facing gaps of the strict cyclic order on active sites and cut endpoints, so the line of the cut strictly separates the two active ends \(H,K\) of each of these gaps. If an \(E\)-isolate \(X\) were unit from both \(H,K\), each unit pair, being disjoint from the cut, must cross that same cut properly by [1960 §1][1960]. Then \(H,K\) would both be on the opposite side of its line from \(X\), a contradiction. Every \(E\)-double therefore occupies an actual internal selected seam by the original positive arc description. Thus \(b\ge j_E\ge s+1\), even if a selected isolate elsewhere is itself incident to a cut. In both cases the estimates we shall need are
\[
                      s\le b\le r-2.                           \tag{1}
\]
There is no assumption of one cut edge, one cut component, or a single cut matching.

## 2. Exact scale and two angular budgets

Let \(x=LR\) be the span at any actual selected seam. The retained original spans satisfy \(0<x<1\) by [2265 §1][2265]. The near intersection gives
\[
 q=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}\in(\sigma,w),
 \qquad D^2=1+q^2+2q\sqrt{1-x^2/4}.                         \tag{2}
\]
The monotonicity in \(x\) follows by rationalizing the difference; strictness holds for \(x>0\). In particular the displacement guard implies \(D>106731/100000>10673/10000\). The elementary rational comparison uses \(1+1/169+(173205/100000)/13>(106731/100000)^2\) and \((173205/100000)^2<3\).

Write the true positive **full** retained turns \(\theta_1,\dots,\theta_{r-2}\) in their original order; each includes any actual intermediate fan subturns. They lie below \(\pi/3\). Put
\[
                 \tau=\arccos((D+1)/(2D)),\qquad
                 \psi=\arccos(1/D).
\]
In the forward half-period the sum of the turns plus \(2\psi\) is at most \(\pi\): exchanging the heads of the first and last oriented diameter vectors gives the two ordinary same-row closing chords, each a nondiameter and at most one. Equivalently if the half sum is \(T<\pi/2\), then \(2D\sin T\le2\). This argument is unaffected by a cut and does not use either closing chord being unit.

For every consecutive turn pair the two outside diameter edges of the corresponding actual three-edge path cross properly. Ptolemy, with the middle diameter times the end nondiameter chord at most \(D\), gives
\[
       \sin(\theta_j/2)\sin(\theta_{j+1}/2)
                    \ge (1-D^{-1})/4 = \sin^2(\tau/2).
\]
The increasing function \(s\mapsto \log\sin(e^s/2)\) is strictly concave on the stated physical band, because its derivative \(x\cot x\) strictly decreases for \(0<x<\pi/6\). Thus
\[
                    \theta_j\theta_{j+1}\ge\tau^2 .           \tag{3}
\]
If \(r\ge12\), the first ten true turns contain five disjoint adjacent pairs. They spend at least \(10\tau\), disjointly from the \(2\psi\) wrap. At \(D=10673/10000\), exact rational cosine lower sums give \(\tau>.2517,\ \psi>.3570\), and \(10(.2517)+2(.3570)>22/7\). Both angles increase with \(D\), so this is impossible.

If \(r=11\), assign weights \((4,1,3,2,2,3,1,4)/20\) to (3) along the eight pairs. Each odd turn receives exponent \(1/5\), and each even turn \(1/4\), so their geometric means \(G_o,G_e\) satisfy \(G_oG_e\ge\tau^2\). Summing their arithmetic means gives total full turn at least \(5G_o+4G_e\ge\sqrt{80}\tau\). Consequently \(\sqrt{80}\tau+2\psi\le\pi\). At \(D=5381/5000=1.0762\) exact rational cosine lower sums give \(\tau>.26688,\ \psi>.37856\), and \(\sqrt{80}>8.9442\); this would exceed \(22/7\). Hence
\[
                    r\le11,\qquad r=11\ \Longrightarrow\ D<1.0762 .       \tag{4}
\]

## 3. Clipping the original short mixed contacts

Fix one actual displacement \(q<\sqrt2m\). For an active \(X\) and any actual diameter mate \(T_0\), an isolate \(Y\) with \(z=XY\in[m,q]\) satisfies \(T_0Y\le1\). By (2) \(q<w<\sqrt p\). The cosine formula bounds its direction within angular radius
\[
  \rho=\arcsin(1/(2D)),\qquad
  \cos\angle T_0XY \ \ge\ \frac{p+z^2}{2Dz}
                 \ \ge\ \frac{p+w^2}{2Dw}=\sqrt{1-1/(4D^2)} .
\]
Two distinct such directions are separated by more than .719 radians: their mutual distance is at least \(m\), so, for \(z,z'\in[m,q]\), their cosine is at most
\[
 \frac{z^2+z'^2-m^2}{2zz'}\le 1-\frac{m^2}{2q^2}<3/4 .
\]
Both radial partial derivatives are nonnegative on this domain since \(q<\sqrt2m\), and \(\cos(.719)>3/4\) by its rational Taylor lower bound. A cone of width \(2\rho<\pi/3\) therefore admits at most two short mixed partners. If two actual mate rays of an active make angle \(\theta\), their candidate arcs intersect in an arc of width at most \(2\rho-\theta\), or give no candidate if \(\theta>2\rho\). Whenever the width is \(<.719\) the active can pay at most one such partner.

Let \(R\) be the number of distinct actives for which we claim that latter debit. There are two ways to pay it, and we use just one way in each regime.

* If \(D\ge1.07\) and \(r\le10\), use \(\lfloor(r-2)/2\rfloor\) disjoint retained adjacent-turn pairs. Each supplies at least one pivot whose full turn is at least \(\tau\ge\sqrt{1-1/D}\ge\sqrt{7/107}>.255\); here \(\sin(\tau/2)\le\tau/2\) suffices. Also \(\rho<.487\) from \(\sin(.487)>1/(2\cdot1.07)\). Thus the claimed pivot's width is \(<.974-.255=.719\). The full turns belong to different original pivots, so these decrements are not repeated. By (1), \(s-R\le(r-2)-\lfloor(r-2)/2\rfloor\le4\).
* In every remaining case \(D<1.0762\) by (4) if needed. **Every actual selected pivot**, not just the one chosen to define the short pair threshold, has a full turn \(>.26\). Indeed for its own actual \(q_0>1/13\), using (2),
\[
 \cos(\theta/2)=\frac{D^2-1+q_0^2}{2Dq_0}
     <\frac{(1.0762)^2-1+1/169}{2(1.0762)/13}
     <1-\frac{(.13)^2}{2}\le\cos(.13).
\]
The fraction increases in \(D\) and decreases in \(q_0\) on \(q_0^2<p\), checked either by differentiation or (2) and \(q_0<w\). Throughout \(D>1.0673\), so \(\rho<.488\) follows from \(\sin(.488)>1/(2\cdot1.0673)\); the intersection width is \(<.976-.26<.719\). Each selected pivot is counted once; \(R\ge b\ge s\) by (1). No common-displacement assumption is used to count these pivots.

The rational sine/cosine endpoints and the nine-turn weight ledger are reproducible with the companion diagnostic. Only directed lower Taylor polynomial evaluations at rational arguments are used for these constants.

## 4. The short-pair count is original, even with cuts

The short active-active edges, of lengths at most \(q<w\), join original true sibling leaves by [2787 A][2787]. None skips another true leaf on its short fan arc: the two original angular gaps each have half-angle at least \(\arcsin(m/(2D))\), so the skipped chord is at least \(2m\sqrt{1-m^2/(4D^2)}\ge\sqrt3m>q\). At most one retained true leaf has any particular pivot as its diameter mate, since two retained true leaves there would make the entire connected component a star. Thus the original total of these pairs is at most \(u\). Only the local sibling classification from [2787] was used; its separate uniform \(w<\sqrt2m\) hypothesis is not needed to count short pairs up to \(q\).

Write \(I=n-a\). The straight graph of short edges among these original isolates is planar. A proper crossing of two short edges would make the diagonal opposite an interior corner of at least \(\pi/2\) at least \(\sqrt2m>q\); collinear overlap or a vertex strictly inside an edge would imply length at least \(2m\). Each of the \(I-i\) supported isolates is strictly exposed among all original isolates by the tangent to a support unit disk. This is true whether the support is active or itself an isolate: all isolates lie within that disk since none is a diameter endpoint. So for a noncollinear isolate set the planar graph has at most \(3I-3-(I-i)=2I-3+i\) edges. If collinear, at most \(I-1\) suffices and \(I\ge2\). In fact with a cut this is immediate, and without cuts \(N-n\ge1\) forces \(J\ge u+i+2\) and hence \(I\ge2\).

The mixed pairs contribute at most \(2a-R\) by §3, including those at pins or cut endpoints. Therefore all pairs of length at most \(q\) number at most
\[
                        u+(2I-3+i)+(2a-R)=2n-3+s-R\le2n+1.
\]
If \(q>m\), the two actual nondiameter labels \(q,m\) each supply at least \(n+1\) different pairs, a contradiction. This proves \(q=m\) whenever \(q<\sqrt2m\). If \(m\ge w/\sqrt2\), then all actual displacements satisfy the strict comparison because \(q<w\). At least one exists, so \(m=q>\sigma\) by (2). This proves the geometric theorem.

## 5. Authenticate the radial transfer and the stated applications

In the stated failure with \(n\ge21\), [2199][2199] supplies the original forest and the third-rank inequality \(d^2>1-(D^2-1)\); the diameter is rare. Thus every nondiameter length is rich. If there are at most nine actual labels, [1319][1319] gives successive ratios at most two through one, and [2541][2541] gives at most eighteen sites by its original nine-allowed-slot local theorem applied to the actual four seam sites (pad only the comparison palette, not the points or multiplicities). Hence there are exactly ten labels.

The \(q>1/18\) part of [2695 §§1–2][2695] transfers without applying its order-21 statement. Here is the population check. Its radial identities with the actual marked \(U,L,R,Y\) and all other original sites use only the unchanged ten ordered labels, the third-rank deficit, and the rich-rank ratio bounds (the first ratio is at most \(1.932\)). For \(q\le1/18\), each other original point yields one ordered radial record \((i,j)\) with \(e_i\le j<i\), each with at most two actual realizations. At least nineteen points other than \(U,Y\) imply \(\sum_i(i-e_i)\ge10\), which is **the only population filter** in the exact word capacity check; it is valid, not weaker than necessary, at every \(n\ge21\). All other prefix counts are upper bounds, uniform in the size of the actual point set, and the [original public verifier][2695verify] has final capacity at most eighteen on the words satisfying that filter. Thus the low-displacement alternative is impossible here. No angular or component-count conclusion of its §3 is used. The original published count can be replayed without modifying a threshold or pretending the length multiplicities hold on a 21-point subset.

To exclude \(1/18<q\le1/13\), [2715][2715] explicitly has a local theorem for at least 21 distinct sites. Its actual ten ordered slots are the original ten labels; the top third squared lower bound follows from 2199, and every next-rank inequality follows from [1319][1319] at the preceding original rich length (including the original minimum for the first ratio). This proves the radial guard for **each** actual selector. By [2244, case 2][2244] a connected failure at any \(n\ge21\) has original graph diameter at least five edges. The original graph diameter equals the retained path's number of edges: its endpoints attain that length, and an omitted true leaf is at an internal pivot, so replacing an endpoint of a path by such a leaf cannot exceed it. The geometric theorem now applies.

At \(n=22\), the actual selector has two distinct diameter mates, so the rare diameter contributes at least two pairs. Eleven or more labels would require at least \(2+10\cdot23=232>\binom{22}{2}=231\) pairs. This is why the ten-label assumption can be omitted **in that specific original connected branch with an actual selected seam**. No statement about realizability of these remaining hypotheses is implied.

For the original no-cut retained-seven corollary, assume the transferred normal range \(m\ge w/\sqrt2\) and a failure. Then all true selectors have common \(q=m>1/13\); a contiguous four-run is forbidden by [2835][2835], because there are at least 21 actual sites. Thus \(b\le4\). The no-cut ledger is \(\mu(1)=e+(n-7-u-i)+J\) with \(e\le6,J\le b+2\), so if \(u+i\ge3\) then \(e+J\ge11\). With \(b=4\), \(e\ge5\) forces at least one of the two real closing marks, and the all-order local [2934 Theorem A][2934] contradicts ten labels. With \(b=3\), all six real marks and both ordinary doubles are present, so [2934 Theorem B][2934] applies. Smaller \(b\) contradicts the ledger. This transfers only the two local marked geometric statements of 2934, not its own order-21 count or its small-minimum corollary.

## Reproduction

    sha256sum -c 2946.sha256
    python3 -IB verify.py | diff -u replay.txt -

The population proof at the authenticated [2695 source][2695verify] is a public antecedent, not new code or a changed enumeration here. A separate cold run of that exact source reproduced the [published transcript][2695replay], with 11,934 words, 10,283 filter-surviving words, 43 interval-feasible words, and maximum capacity 18. This packet supplies an analytic transfer plus a rational endpoint check. It makes no priority, external peer-review, formal verification, or unrestricted conjecture claim.

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1960]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2244]: https://github.com/blakestone-x/math/blob/db6e8d6f3027dc252ebacf2e9470ff2fcb60a1dc/Erdos-132-convex-lattice/at-most-five-diameter-endpoints-rarity-2244/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2541]: https://github.com/blakestone-x/math/blob/192c9978dc09d680ff20a3c86fa8ec128251d29b/Erdos-132-convex-lattice/nine-slot-diameter-seam-obstruction-2541/theorem.md
[2695]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/theorem.md
[2715]: https://github.com/blakestone-x/math/blob/5f822ce6167d29e8d96cd1a877b37a3464a95868/Erdos-132-convex-lattice/generic-signed-radial-band-2715/theorem.md
[2787]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[2793]: https://github.com/blakestone-x/math/blob/b1fb7a55243b636c58522271b1115691ac9feabb/Erdos-132-convex-lattice/connected-short-rank-band-2793/theorem.md
[2835]: https://github.com/blakestone-x/math/blob/7d9ad96abf334997b3dcfe7ca163d3053887ac63/Erdos-132-convex-lattice/four-seam-run-sharp-fourteen-synthesis-2835/theorem.md
[2934]: https://github.com/blakestone-x/math/blob/bbbe264e8916577351585a0ba95b418d83cd8f40/Erdos-132-convex-lattice/retained-p7-three-omission-and-selector-rosters-2934/theorem.md
[2695verify]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/verify.py
[2695replay]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/replay.txt
