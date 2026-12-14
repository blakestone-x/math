# Original one-omission retained P9 and P10 cannot reach unit-ledger saturation (3019)

Let \(S\) have \(n\ge21\) distinct planar sites, at most ten positive distances, and largest two distances normalized to \(D>1\) and one. A distance is rare if it occurs on at most \(n\) original unordered pairs. Suppose the original diameter graph, apart from isolates, is one tree with retained extreme-mate path \(P_0,\ldots,P_{r-1}\), \(r=9\) or \(10\), and **exactly one** strictly intermediate true leaf omitted in describing the path. Let \(m\) be the original minimum, a cut be a true unit pair of isolates, and a pin be an original isolate with no original unit partner.

**Theorem.** If there is no cut, \(m\ge D-1\), and there are at least five original pins, then \(S\) has two distinct rare distances. No smaller pin count, second omission, strict short-minimum band, cut case or unrestricted order is addressed.

The local step below excludes an all-marked, six-internal-selection geometry with a single split group. It does not assume the bare-path obstruction, does not transfer a chart on fewer sites, and never moves the omitted leaf.

## 1. Original saturated marks

Suppose failure. The original tree has fewer than \(n\) diameter pairs, and every nondiameter label, including unit, is rich. The actual seam-presence theorems [2689] at \(n=21\) and [2949] at \(n\ge22\) apply to this original single tree. By [2946], each genuine selected internal pivot has the same original displacement \(q=m>1/13\): its large-minimum condition holds because \(w^2+\sqrt3 w=D^2-1\) gives \(w<2(D-1)/\sqrt3\), and hence \(m\ge D-1>w/\sqrt2\).

Use [2265 §§1–2] for the original unit count, before its separate minimum hypothesis. There are \(B=n-r-1-i\) original supported isolates, \(J\) actual doubles, and \(e\le r-1\) original active units (true switches and two actual closing legs). With no cut, \(\mu(1)=e+B+J\). Every double is an actual selected internal junction or one of two ordinary doubles. By [2835] four consecutive internal selections at common \(q>1/13\) are impossible. Seven or eight internal pivots therefore permit at most six internal selections, whence \(J\le8\). Richness implies \(r+2+i\le e+J\le r+7\); thus \(i\le5\), and at \(i=5\) all original active marks, both ordinary doubles, and exactly six original internal selections occur.

At \(r=9\) the only unselected internal pivot is 4, since any other hole leaves four consecutive selections. At \(r=10\) the two holes \(h_1<h_2\) must satisfy \(h_1\le4\), \(h_2\ge5\), \(h_2-h_1\le4\): these say the initial, final and intermediate runs each have size at most three. Conversely these conditions suffice for the mask count. This exhausts the needed order of true incidences, not merely candidate presence.

## 2. One split and anchored original half-turns

Let \(j\) be the one split pivot. All other full positive half-turns consist of one original raw half-turn; the split full turn is the sum of its two positive raw half-turns. These come from the original diameter word of [2265]; the marked switches beside a split join the raw turns on the two sides of their own adjacent three diameter cells, not the whole split angle. If two such raw angles \(s,t\) are joined by a marked switch, the true opposite chord is unit, giving \(8\sin s\sin t\cos(s+t)=1-D^{-2}\). This equation defines a decreasing complementary involution on its physical branch: the derivative in \(s\) is \(8\sin t\cos(2s+t)>0\), since the true mate spans bound both angles by \(\pi/6\); likewise for \(t\).

The actual selected full half-turns have the same value \(a\), because the radius \(q=\sqrt{D^2-l^2/4}-\sqrt{1-l^2/4}\) strictly increases with the true extreme mate span \(l\), which equals \(2D\sin(\text{full half-turn})\). Removing the one split from the selector list leaves at least five selected singleton pivots in the two consecutive singleton blocks of total size \(r-3\). The independence number of these two blocks is at most four: if \(r=9\) their combined size is six and \(\lceil L/2\rceil+\lceil R/2\rceil\le4\); if \(r=10\) combined size seven gives exactly four. Thus an adjacent pair of selected singleton pivots occurs, and its true mark shows \(a\) is the complement's fixed point. In every nonempty block with a selected singleton, all angles are \(a\) by propagation across its actual marks; the bordering raw angle at the split is then also \(a\).

If the split were selected, one block has a selected singleton, so the split full turn would exceed \(a\), impossible. Thus \(j\) is an actual hole. For P9 this gives \(j=4\), both blocks anchored. For P10 at an internal hole \(j=2,\ldots,7\) both nonempty blocks contain a selected singleton: the lower hole is at most four and everything before it is selected, with selected pivots also after it; the upper hole is at least five and everything after it is selected, with selected pivots also before it. For a terminal hole the single nonempty block is anchored. Consequently an internal split has exactly full half-turn \(2a\); a terminal split has \(a+b\) for some \(b>0\).

In all cases the strict angular wrap \(\sum_k2a_k<\pi\) follows from the true two closing-leg debit [2849 §1], independent of population or pin count. Each such leg is a true nondiameter segment of length at most one, and inserting their prescribed positive debit \(2\arccos(1/D)>0\) gives the strict inequality. No bare geometric normalization is imposed on a split shape.

## 3. Exact internal split elimination

Orient \(V_k=(-1)^k(P_{k+1}-P_k)/D\), \(V_0=1\), with positive turns. For an internal split at \(j\), put \(x=e^{2\mathrm i a}\); then \(V_k=x^{k+\boldsymbol1_{k\ge j}}\). Let \(F=\sum_{k=0}^7(-1)^k V_k\). The second closing leg divided by \(D\), up to sign, is \(G=\sum_{k=1}^6(-1)^k V_k\) at \(r=9\), or \(G=\sum_{k=1}^8(-1)^k V_k\) at \(r=10\); the first is \(F\). Their actual unit marks imply \(F(x)F(x^{-1})=G(x)G(x^{-1})\).

At P9 (necessarily \(j=4\)), multiply this Laurent difference by \(x^8\). The result is
\[
 -(x-1)^4(x+1)^2(x^2+1)^3(x^4+1).
\]
It has no root with \(0<\arg x<\pi/8\), as required by the strict wrap \(16a<\pi\).

At P10 multiply the Laurent difference by \(x^9\). For \(j=2,3,4\) the resulting factors, up to nonzero signed monomial, are
\[
(x-1)^2(1+x+x^2)(1+x^3+x^6)\times
\begin{cases}
1-x+x^2-x^3+x^4,&j=2,\\
1-x+x^2,&j=3,\\
1,&j=4.
\end{cases}
\]
For \(j=5,6,7\) reverse the path (or use the same factors in reverse order, checked literally). The smallest possible positive arguments of the nontrivial unit roots are respectively \(2\pi/3,\,2\pi/9,\,\pi/5,\,\pi/3\) for the four cyclotomic factors. The strict wrap \(18a<\pi\) gives \(0<\arg x<\pi/9\), a contradiction. The exact replay multiplies integer Laurent coefficients and verifies all displayed factorizations, including reflections.

## 4. Terminal P10 split

Reverse if necessary to put the split at \(j=1\), with full half-turn \(a+b\), \(b>0\). Then \(V_k=t x^{k-1}\) for \(k\ge1\), with \(t=e^{2\mathrm i(a+b)}\), \(x=e^{2\mathrm i a}\). Summing the two actual closing legs gives normalized magnitudes \(|1-t A|\) and \(|B|\), where
\[
 A=\frac{1+x^7}{1+x}=e^{6\mathrm i a}\frac{\cos(7a)}{\cos a},\qquad
 B=\frac{1-x^8}{1+x}.
\]
The algebraic uniform-turn comparator (not an asserted configuration) has \(t=x\) and its two lag-eight chords have equal modulus: explicitly \(1-xA=B\). Thus equal actual closing legs would give \(\Re(tA)=\Re(xA)\). The strict wrap \(16a+2b<\pi\) ensures \(\cos(7a)/\cos a>0\) and \(0<8a<8a+2b<\pi\). This is incompatible with strict monotonicity of cosine. This exhausts the one-omission saturation.

## Scope, comparison and replay

The original decorated switch convention and split sum are used already in public [2874] for fixed order 21; no order-21 multiplicity, contact table, or interval witness from that work is used here. The new narrow bridge is the all-order actual saturation with one omission only, where positivity, fixed-point propagation and the two true closing equations suffice. It is not the bare-path result, and does not settle any shape with two or more omissions. Run python3 -IB verify.py and compare replay.txt. Exact public source pins are in sources.tsv.

[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2689]: https://github.com/blakestone-x/math/blob/9734c335a79aefbf5816e050a2e60e42f6da9ca7/Erdos-132-convex-lattice/twentyone-one-two-components-no-seam-2689/theorem.md
[2835]: https://github.com/blakestone-x/math/blob/7d9ad96abf334997b3dcfe7ca163d3053887ac63/Erdos-132-convex-lattice/four-seam-run-sharp-fourteen-synthesis-2835/theorem.md
[2849]: https://github.com/blakestone-x/math/blob/21566dda63a1ea2a9e77cf4dfeb414da819c5d4a/Erdos-132-convex-lattice/connected-long-mixed-matching-2849/theorem.md
[2874]: https://github.com/blakestone-x/math/blob/aeaced1ecfee711b3c2d0d98acbb6df1d4566733/Erdos-132-convex-lattice/n21-retained-p9-max-pin-one-two-omissions-2874/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/4542eb9ce520bd9e2eaee64645f421f5c3096495/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[2949]: https://github.com/blakestone-x/math/blob/585a942ac7d5a92ca35e6b0deb41fb8307b18a1c/Erdos-132-convex-lattice/beyond-order-21-original-seam-presence-2949/theorem.md
