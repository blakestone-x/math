# Exactly two pins at a strictly wide retained seven-path, no cut, original order 22 (2996)

Normalize the two greatest realized distances of 22 distinct planar sites to \(D>1\) and one. A length is rare if it occurs on at most 22 original unordered pairs. Original diameter endpoints are active. A cut is an actual unit pair of diameter-isolates, and a pin is a diameter-isolate with no original unit partner. A selected seam is an original isolate unit from both original extreme diameter mates of its pivot; its span is the distance between those mates. Suppress only strictly intermediate original true leaf mates in describing a retained path.

**Theorem.** Suppose exactly two components of the original diameter graph contain edges, exactly one a nonstar; the original diameter graph is a forest. Suppose the nonstar retains a path on seven vertices, there are no cuts, and there are exactly two pins. If an actual selected seam has span \(x\) with
\[
                              x^2>D(D-1),
\]
then two distinct realized distances are rare.

The exterior may be an edge or a multiedge star. Neither equality of the span threshold, the smaller span range, a different original pin count, nor unrestricted order 22 is claimed. Some of the exact tests take measured windows, but never impose the pair quotas or support classifications of a smaller point set.

## 1. Original selectors, true switches and positive vacancies

Assume failure. By [2965] there are exactly ten actual positive lengths and every nondiameter length occurs at least 23 times. The only actual length at most \(w=\sqrt{D^2-1/4}-\sqrt3/2\) is the original minimum \(m\). Original selections have common shift \(m>\max(D-1,1/13)\), common span \(w<x<2-D\), and
\[
 m=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4},\qquad 16/15<D<11/10 .
\]
The tighter upper \(D\) follows from the retained-seven angle calculation of [2965, §2][2965], before degree or minimum restrictions. In particular \(m<w<.114\). The span of every other actual mate pair is strictly below \(2-D\) by the exterior-diameter crossing and strict diagonal-sum bound of that same source.

Let \(N=\mu(1)\), \(i=2\), \(u\) be the total original omitted leaves, \(s\) be zero or one according as the exterior is a single edge or a multiedge star, \(L_0\) be missing original switches, \(b\) be the actual home selectors, and \(j\le b+s\) all actual selectors. With no original cuts, the exact two-vacancy ledger and their local score bound from [2965, §1][2965] give
\[
 N-22=j+J-M-(1+s)-u-2-L_0,\qquad
 J-M\le2,\qquad J-M\ge4+u+L_0-b.                               \tag{1}
\]
Here \(J-M\) counts original ordinary doubles minus missing crossed legs and each vacancy contributes at most one. Its maximum one occurs at a real vacancy either with one ordinary double and both original cross-unit legs, or with two doubles and just one original cross-unit leg. In either case choose actual neighboring home/exterior endpoints \(H,T\) of an ordinary double \(O\) so the other home endpoint \(K\) of the same facing diameter satisfies
\[
                              KT=OH=OT=1.                      \tag{2}
\]
The same real role was previously isolated in [2913]. It does not assume another actual unit involving the unmeasured exterior endpoint. If both vacancies contribute one, we may prescribe the true left or right home endpoint of the geometry to be measured.

Write \(P_0,\ldots,P_6\) for the actual original retained home path. Its five pivot indices are \(1,\ldots,5\). At a split original fan, the proper bordering atomic angle, not the entire retained fan angle, is used at each original switch by the three-cell rule of [1964]. All original full and atomic turns lie in \((0,\pi/3)\) by the actual mate-span comparison above. Write
\[
 p=D^2-1,\qquad \alpha=2\arcsin(x/(2D)),\qquad
 \psi=\arccos(1/D),\quad \tau=\arccos((D+1)/(2D)).
\]
Then \(\alpha>\tau\). Each marked original switch with bordering turns \(A,B\) has
\[
 \mathcal H(A,B)=p,\qquad
 \mathcal H(A,B)=8D^2\sin(A/2)\sin(B/2)\cos((A+B)/2) .
\]
The squared true three-edge end chord is \(D^2-\mathcal H(A,B)\). Monotonicity in either angle follows from rewriting it using \(\sin(B+A/2)\), whose argument is below \(\pi/2\). Thus an actual turn linked by a real mark to \(\alpha\) is its unique companion \(v\), and \(0<v<\alpha\) by \(\mathcal H(\tau,\tau)=p\). We use the Ptolemy consequence \(AB\ge\tau^2\) also for any bordering actual three-edge path, by crossing of the outer diameters, the original nondiameter end edge at most one, and concavity of \(\log\sin(e^z)\) on this domain [2870, §1][2870]. This applies to true atomic angles when the opposite true leaf is omitted only from the retained description.

For each adjacent selected-selected boundary, charge a missing switch if both fans are unsplit, because \(\mathcal H(\alpha,\alpha)>p\). Otherwise charge one omitted original leaf at a split selected endpoint. A split selected pivot belongs to no selected triple by [2917, Theorem A][2917] (using original \(m=q<.162,\ D<1.143\), original forest and ten-label palette); thus its omission cannot be charged to two adjacent-selector boundaries. The charges are disjoint. If \(e_A\) is their number and \(F_0=u+L_0\), then
\[
 F_0\ge e_A,\qquad 2\le b-F_0\le b-e_A=\#\{\text{selected runs}\}.
\]
Four consecutive actual selections are impossible by [2826, Theorem B][2826], at original common shift \(m>1/13\) and at most ten actual positive lengths. Thus \(2\le b\le4\).

## 2. Exhaustive original home roles

A binary mask is written in the order of the five original retained pivots, modulo reflection. Each shape below has a witness of (2) in a true measured end. The purely finite ledger/selector list is independently formed by `roster.py`; the arguments below impose the original geometry.

**Three runs.** The only mask is \(10101\), and \(F_0=0\) or 1. Without a defect the true end five-windows each have the marked \(\alpha,v,\alpha\) shape and the two actual terminal selectors. At least one original vacancy is positive. If \(F_0=1\), both vacancies are positive by (1). One missing switch damages at most one of those two end windows. A hidden selected fan is impossible here: one of its even neighbors has another selected unsplit neighbor, forcing that even turn to be \(v\); then the mark into the split would require a proper atom to be \(\alpha\), its entire angle. If the omitted leaf is at an even pivot, choose the opposite unmodified true end window. An exterior omission changes no home mark. In every instance the original compatible window and actual (2) are the **terminals** board of [2913, §3][2913], whose local test does not impose the order-21 population.

All other masks under consideration have two runs, so \(F_0=e_A=b-2\). Equation (1) forces both actual vacancies positive. Equality of the deficit charge means in particular that an omitted leaf charged at a split selected pair cannot also leave that same switch missing: that and a needed deficit at any other selected pair would exceed \(F_0=e_A\). Every uncharged original boundary is marked.

**Two selectors.** All home switches are marked and there are no omissions. The alternating word forces the selected pivots to share a parity since \(v<\alpha\). Up to reversal the pairs are \(\{1,3\},\{1,5\},\{2,4\}\). The pair \(\{1,3\}\) has the true left terminal-window board, so is excluded by [2913]. The other two are the new \(\mathrm{odd}\) and \(\mathrm{even}\) charts, with respective full words \(\alpha,v,\alpha,v,\alpha\) and \(v,\alpha,v,\alpha,v\).

**Three selectors, two runs.** Here \(F_0=1\). The masks up to reversal are \(11010,11001,10110\).

* \(11010\): the unique defect belongs at \(1|2\). A split at pivot 2 is impossible: mark \(3|4\) gives the full turn \(v\) at 3 from the unsplit selected 4, so mark \(2|3\) would demand an atom \(\alpha\) at pivot 2. Thus either \(1|2\) is missing with no omission, or pivot 1 has the only hidden leaf and that boundary is marked. The five full turns are \(\alpha,\alpha,v,\alpha,v\). In the latter case the right bordering atom at pivot 1 is \(v\) by its actual mark to unsplit pivot 2, and the preceding atom is \(\alpha-v\). These are \(\mathrm{triple}\) and \(\mathrm{triple1}\).
* \(11001\): if \(1|2\) is missing or if only pivot 1 is split, the marked block from pivots 2 to 5 makes those two selected pivots have opposite parity in the same alternating block, impossible. A split at 2 would make the actual bordering atoms both \(v\): marks from the unsplit selector 5 give \(v\) at 4 and \(\alpha\) at 3; actual marks to those and to the unsplit selector 1 force the two atoms at pivot 2. Hence \(\alpha=2v\) and the full home angle sum is \(4\alpha+v=(9/2)\alpha\). From the actual three-edge mark involving \(\alpha,v\), get \(\alpha\ge\sqrt2\,\tau\). If \(D\ge1.073\), the two real original component jumps cost at least \(4\psi\), and \(4\psi+(9/\sqrt2)\tau>\pi\) by the exact rational check. For \(D<1.073\), the real equation \(\mathcal H(\alpha,\alpha/2)=p\) forces \(\alpha<.38\) by monotonicity and \(\mathcal H(.38,.19)>1.073^2-1\) at the lower diameter \(16/15\). Thus \(x<.41\) and \(q(D,x)<1/13\) by monotonicity in \(D,x\) and the exact seam identity. This contradiction excludes the whole split shape, without a floating-point chart there.
* \(10110\): the defect is at \(3|4\). If pivot 3 were split, mark \(1|2\) gives \(v\) at 2 and the bordering mark \(2|3\) requests \(\alpha\) from a proper atom at 3, impossible. The true left window therefore has real unsplit turns \(\alpha,v,\alpha\) with its selected pivots 1 and 3, and a positive original left vacancy. Use [2913].

**Four selectors.** The masks are \(11101\) and \(11011\) up to reversal, with \(F_0=2\). In \(11101\), no hidden leaf can belong to the selected triple, by [2917]; both selected-pair switches are missing. The true right window has unsplit marked \(\alpha,v,\alpha\) and the two terminal selectors, so [2913] applies.

For \(11011\) the two defects belong one each to \(1|2\) and \(4|5\). If neither inner selected pivot (2 or 4) splits, the center turn is \(v\) by its real marks to 2 and 4. There may be no hidden leaf, one terminal hidden at 1 or 5, or both. A terminal hidden at 1 has bordering atom \(v\) after an atom \(\alpha-v\), and at 5 has bordering atom \(v\) before the following \(\alpha-v\). These are the four \(\mathrm{doubles}\) boards, with full turns \(\alpha,\alpha,v,\alpha,\alpha\). If exactly one of the inner selected pivots splits, the other still forces full \(v\) at the center and the split pivot would require a proper atom \(\alpha\) toward it, impossible. If both inner pivots split, both outer-facing atoms are \(v\) by marks to the unsplit terminal selectors; both inner-facing atoms are \(\alpha-v\). For the actual center turn \(\gamma\), the two real marks give via Ptolemy \(\alpha v\ge\tau^2\) and \((\alpha-v)\gamma\ge\tau^2\). Hence, setting \(a=\alpha/\tau>1\),
\[
                   \frac{4\alpha+\gamma}{\tau}
                      \ge 4a+\frac{a}{a^2-1}>7 .
\]
For \(1<a\le3/2\), use \(a/(a^2-1)=\tfrac1{2(a-1)}+\tfrac1{2(a+1)}\) and AM–GM to get at least \(4+2\sqrt2+1/5>7\). For \(a\ge3/2\) the right-hand function is increasing and already exceeds seven at \(3/2\); differentiate \((a^2+1)/(a^2-1)^2\) to check the derivative sign. Even at \(D=16/15\), \(4\psi+7\tau>4(.355)+7(.25)>\pi\), violating the two genuine exterior jumps and home angles. Tight equality of a proper atom or an endpoint does not evade either inequality.

This leaves precisely the eight new directed boards, counting both orientations of the singly hidden terminal doublets separately. Every board has both true vacancies positive; use (2) at its true left terminal diameter.

## 3. Original coordinate certificates

The exact `verify.js` is a directed local atlas, using \(D,x,\xi\) on the closed box \([16/15,11/10]\times[1/4,14/15]\times[-1,1]\). Its span bracket contains the actual one since \(x^2>D(D-1)\) and \(x<2-D\). Write \(a_0=x/(2D)\), \(c_0=\sqrt{1-a_0^2}\), and \(L=2D\sin(v/2)\). On an actual marked pair \((\alpha,v)\),
\[
    V=\sin(v+\alpha/2)=a_0+\frac{D^2-1}{2Dx},\qquad W=\sqrt{1-V^2},
    \quad \sin v=Vc_0-Wa_0,\quad \cos v=Wc_0+Va_0 .
\]
The physical branch uses \(v+\alpha/2<\pi/2\). Intersect both sine-half derivations and the genuine range \(D(D-1)/x\le L<x\) by original Ptolemy and \(v<\alpha\). Let positive bearings accumulate the actual full-word turns, starting at zero with \(P_0=0\). Then \(P_{j+1}-P_j=(-1)^jD e^{\mathrm i\phi_j}\). Selected partners use the half-angle rays of the original displayed full fans and shift \(m\); omitted terminal leaves use the actual bordering atom of §2, not the retained bisector. The home total angle is at most \(\pi-4\psi\) by the two original ordinary exterior jumps [2870], regardless of the exterior star size. Its cosine therefore lies above \(-\cos(4\psi)\) and its sine is nonnegative. The code uses only these necessary directional inequalities.

To each home shape add the actual (2) witnesses from the true left facing home diameter:
\[
 T=K+(\xi,\pm\sqrt{1-\xi^2}),\qquad
 O=\frac{H+T}{2}\ \pm \sqrt{|HT|^{-2}-\tfrac14}\,R(T-H)
\]
with \(R(u,v)=(-v,u)\). Both assignments of \(H,K\) and both signs in both formulas are kept. \(HT>w\) by true-sibling classification across components, and \(HT\le1\), so the circle centers are distinct. All measured original active–active pairs except known diameters have lengths at most one; only the true omitted terminal leaf and its original retained sibling endpoint in its fan might have length \(m\). The other measured active pairs exceed \(w\) by [2787]. The only possible short active–seam pairs are the actual named matches: another active would share both unit supports as diameter mates by [2797], making a cycle. \(T\) is exterior, so it is beyond \(w\) from all home actives and all their measured selectors. \(O\) likewise is beyond \(w\) from an active, since its two unit partners are in different components. Other isolate pairs obey the original \(m\) lower bound and one upper bound. All lower and upper endpoints are relaxed to closed interval tests.

A disjoint family of length-square enclosures gives a lower bound on actual distinct ranks: eleven total, or nine strictly above \(37321m^2/10000\), reject. The second bound uses [1319] on the rich original minimum \(m\), not on the measured list. All arithmetic is directed integer grid \(2^{-24}\) with exact product/division/square-root corrections and BigInt where required. Boxes that pass down a sign bit keep both signs of \(O\) eligible in every descendant. The complete replay closes 105,970 boxes across eight boards, maximum depth 24, zero unresolved. Depth, node or width exhaustion would raise an error, not act as a geometric rejection.

## Reproduction

Run `sha256sum -c 2996.sha256` and `python3 -IB roster.py | diff -u roster-replay.txt -`. To reproduce the new boards:
~~~sh
set -o pipefail
for c in odd even triple triple1 doubles doubles1 doubles5 doubles15; do
  env -u NODE_OPTIONS -u NODE_PATH node verify.js "$c" || exit
done | diff -u replay.txt -
~~~
The old local [2913] terminals board uses the separately pinned exact public verifier and replay; its original published command remains valid. The new original source delta is measured against that exact verifier. No unpublished theorem, including any pending proof at a different retained order, is an antecedent.

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1964]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[2787]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[2797]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[2826]: https://github.com/blakestone-x/math/blob/868b99e5f580e9d6e53f61c77550a2640707d94d/Erdos-132-convex-lattice/two-component-selected-run-cap-2826/theorem.md
[2870]: https://github.com/blakestone-x/math/blob/7e180dc7081df9d7015630e2a62d7f4369d04b6b/Erdos-132-convex-lattice/two-component-retained-order-ceiling-2870/theorem.md
[2913]: https://github.com/blakestone-x/math/blob/8fad863a0fd92c067d9275ff6c6de06f3711a7ee/Erdos-132-convex-lattice/n21-no-cut-p5-positive-vacancy-2913/theorem.md
[2917]: https://github.com/blakestone-x/math/blob/7698ab69c2aa3db29bdb7e067fa8a8b9bfdb634f/Erdos-132-convex-lattice/hidden-mate-selected-triple-plateau-2917/theorem.md
[2965]: https://github.com/blakestone-x/math/blob/94c0745c2ba1ae9232c6998b49ca1d3962dcf921/Erdos-132-convex-lattice/n22-one-nonstar-normal-form-2965/theorem.md
