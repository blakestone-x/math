# All-marked bare P9 and P10 with five actual selectors: an order-free obstruction (3014)

Normalize the two largest realized distances of a finite planar set to \(D>1\) and one. Let its original diameter graph, apart from isolates, be a bare path \(P_0,\ldots,P_{r-1}\), for \(r=9\) or \(10\). The active unit candidates are the \(r-3\) switches \((P_j,P_{j+3})\) together with the two genuine closing legs: at \(r=9\), \((P_0,P_8),(P_1,P_7)\); at \(r=10\), \((P_0,P_8),(P_1,P_9)\). An actual selected internal pivot \(P_j\) has an original isolate \(Y_j\) unit from both its diameter mates \(P_{j-1},P_{j+1}\).

**Theorem.** If all these active unit candidates are marked and at least five internal pivots are actually selected with one common displacement \(q=|Y_j-P_j|\), then the original set has at least eleven distinct positive distances. For \(r=9\) the stipulated actual marks and selections are geometrically impossible. No lower population, pin-count, no-cut or common-minimum premise is needed for this conditional local theorem.

**All-order application.** For \(n\ge21\), let the original diameter graph instead be a connected nontrivial tree retained on \(r=9,10\) positions by forgetting \(u\) strictly intermediate original true leaves, let \(i\) be the original pins, and assume no actual unit cut, at most ten distances, and normal minimum \(m\ge D-1\). If fewer than two distances are rare in the original population, \(u+i\le6\); equality forces all original active marks, both ordinary doubles and one of the stated maximal selector masks below. In the bare subcase this improves to \(i\le5\); moreover all-marked original bare failures with \(i=5\) are impossible. **No decorated row is eliminated by the bare theorem.**

## Actual orientation and swaps

Use the rolling order of [2265 §§1–2], before its minimum hypothesis. Orient the true diameters by \(V_j=(-1)^j(P_{j+1}-P_j)/D\), take \(V_0=1\), and reflect to make all consecutive turns \(2a_k\) positive. Their total is less than \(\pi\) by the two closing-leg wrap debit [2849 §1][2849]; every individual half-turn is strictly below \(\pi/6\) from its true mate span below one. Since the two unit disks at the actual mates cut the pivot-bisector line, the selected displacement is the near root of the two-circle formula as in [2265 §2][2265]; equivalently, as a function of the mate span \(l\) it is \(\sqrt{D^2-l^2/4}-\sqrt{1-l^2/4}\), strictly increasing for \(0<l<1\). Thus the selected actual full turns agree.

A marked switch gives \(8\sin a_k\sin a_{k+1}\cos(a_k+a_{k+1})=1-D^{-2}\), by writing the actual three-edge sum \(D(V_{k-1}-V_k+V_{k+1})\) up to sign. The expression increases strictly in either angle on the physical band, since the derivative in the first coordinate is \(8\sin a_{k+1}\cos(2a_k+a_{k+1})>0\), and similarly in the second coordinate. Therefore throughout an all-marked bare path the half-turns alternate between two values \(a,b\). At least five selected pivots among seven or eight include both parities, so common displacement makes \(a=b\).

Once the turns are uniform, consecutive path increments have complex ratio \(-e^{2\mathrm i a}\). The chord of lag \(k\) therefore has length \(D|\sin(ka)|/\cos a\) if \(k\) is even and \(D|\cos(ka)|/\cos a\) if \(k\) is odd, by the geometric sum. For \(r=9\) the two marked closing lengths of lags six and eight are equal. But \(0<7a<\pi/2\) by the original wrap debit; the identity \(\sin 8a-\sin 6a=2\cos 7a\sin a>0\) is a contradiction.

## Bare retained ten: an extra original inner chord

At \(r=10\), compare the actual lag-eight closing leg and a lag-three switch. Since \(0<8a<\pi/2\), equality gives \(8a=\pi/2-3a\), hence \(a=\pi/22\) and \(D=(2\cos(2a)-1)^{-1}\). This agrees with the all-marked geometric contractor of [2888 §2][2888]. The increment ratio is \(e^{2\pi\mathrm i\,6/11}\), so the ten actual active sites are ten of the eleven vertices of a regular eleven-gon, of radius \(R=D/(2\cos a)\); its path positions have ordinary cyclic indices \(6j\pmod{11}\). Each genuine selected site is at cyclic index of its pivot and on the inner ring of radius \(R-q\), where
\[
q=D\cos a-\sqrt{1-D^2\sin^2 a}.
\]
Indeed the two mate sites determine the radial bisector and lie at angular offsets of five cyclic steps from the pivot. The near root is strictly inside the outer radius; the far root exceeds \(D\), as the checker certifies. This argument introduces no unselected inner site.

Write \(A_k=2R\sin(2ka)\) for the five active chords \(1\le k\le5\), and \(B_k=\sqrt{q^2+4R(R-q)\sin^2(2ka)}\) for \(0\le k\le5\). Every \(A_k\) occurs because removing a single vertex from the eleven-cycle leaves pairs at every cyclic separation. For a single actual selected pivot, both active candidates at distance \(k\) in cyclic index cannot be absent, so every \(B_k\) occurs, including \(B_0=q\) to the pivot. The marked switch gives \(A_4=1\), and the genuine unit supports give \(B_5=1\); these are the only duplication, by the strict ordering certified below.

The eight eligible original internal pivot indices are exactly \(\{1,2,3,4,6,7,8,9\}\), two chains of four consecutive cyclic vertices. A five-element subset contains a pair of cyclic neighbors, because a chain of four permits at most two independent vertices. Thus the original inner pair of those two actual selections contributes \(L_{\mathrm{in}}=2(R-q)\sin(2a)\). Exact rational monotone trigonometric enclosures verify
\[
 B_0<L_{\mathrm{in}}<B_1<A_1<B_2<A_2<B_3<A_3<B_4<1<A_5.
\]
All eleven entries are different distances between original sites. The arithmetic checker uses Machin's identity, alternating Taylor bounds, and positive squares; it never counts a fictitious point or uses a search for configurations.

## Original-population saturation application

Under failure the original tree makes \(D\) rare, so in particular \(\mu(1)\ge n+1\). At \(n=21\) use actual seam presence [2689], and at \(n\ge22\) use [2949]. Then [2946 §5][2946] gives exact ten and \(q=m>1/13\) for every actual selected seam in the stated normal band: \(w<2(D-1)/\sqrt3\) via \(w^2+\sqrt3 w=D^2-1\), so \(m>w/\sqrt2\). The no-cut census [2265 §§1–2] gives \(\mu(1)=e+B+J\), where \(e\le r-1\) counts actual original active units, \(B=n-r-u-i\) original supported isolates, and \(J\) actual doubles. A double is either an actual internal selected junction or one of at most two ordinary junctions. By [2835] no four consecutive actual internal selectors are possible in this population. At either \(r=9\) or \(10\) there are therefore at most six internal selectors and \(J\le8\). Consequently
\[
r+1+u+i\le e+J\le r+7.
\]
Equality at \(u+i=6\) forces \(e=r-1\), both ordinary doubles and six internal selectors. On P9 the six internal selectors leave precisely pivot 4 unselected. On P10 the two holes \((a_0,b_0)\) obey \(1\le a_0\le4\), \(5\le b_0\le8\), \(b_0-a_0\le4\), ten possibilities. In the bare case our theorem already rules this out; if \(i=5\) and \(e=r-1\), the same inequality gives \(J\ge7\) and hence at least five actual internal selectors, also ruled out. In decorated rosters the original marks join boundary raw half-turns and common displacement fixes the sum of a selected split group. The bare alternation proof cannot replace such groups by single variables.

[2857] and [2888] prove broad bare rarity at order 21; this argument is not an extension of those whole classifications to arbitrary populations. Only their original geometry is relevant; in particular the P10 regular geometry is already public in [2888]. The additional order-free step is the spacing certificate from five actual radial inner sites, not a replay of their order-21 pair multiplicities.

Reproduce arithmetic with python3 -IB verify.py and compare replay.txt. Exact public source pins are in sources.tsv.

[2265 §§1–2]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2689 §§1–2]: https://github.com/blakestone-x/math/blob/9734c335a79aefbf5816e050a2e60e42f6da9ca7/Erdos-132-convex-lattice/twentyone-one-two-components-no-seam-2689/theorem.md
[2689]: https://github.com/blakestone-x/math/blob/9734c335a79aefbf5816e050a2e60e42f6da9ca7/Erdos-132-convex-lattice/twentyone-one-two-components-no-seam-2689/theorem.md
[2835 §§1–2]: https://github.com/blakestone-x/math/blob/7d9ad96abf334997b3dcfe7ca163d3053887ac63/Erdos-132-convex-lattice/four-seam-run-sharp-fourteen-synthesis-2835/theorem.md
[2835]: https://github.com/blakestone-x/math/blob/7d9ad96abf334997b3dcfe7ca163d3053887ac63/Erdos-132-convex-lattice/four-seam-run-sharp-fourteen-synthesis-2835/theorem.md
[2849 §§1–2]: https://github.com/blakestone-x/math/blob/21566dda63a1ea2a9e77cf4dfeb414da819c5d4a/Erdos-132-convex-lattice/connected-long-mixed-matching-2849/theorem.md
[2849]: https://github.com/blakestone-x/math/blob/21566dda63a1ea2a9e77cf4dfeb414da819c5d4a/Erdos-132-convex-lattice/connected-long-mixed-matching-2849/theorem.md
[2857 §§1–2]: https://github.com/blakestone-x/math/blob/36b3bf74c6cf6a7d0ed7acefbc8697d9f886809b/Erdos-132-convex-lattice/twentyone-bare-p9-no-cut-2857/theorem.md
[2857]: https://github.com/blakestone-x/math/blob/36b3bf74c6cf6a7d0ed7acefbc8697d9f886809b/Erdos-132-convex-lattice/twentyone-bare-p9-no-cut-2857/theorem.md
[2888 §§1–2]: https://github.com/blakestone-x/math/blob/57cf5cec71556689aa54c1ff9b96a9a2fbb7778c/Erdos-132-convex-lattice/n21-bare-p10-no-cut-all-pin-counts-2888/theorem.md
[2888]: https://github.com/blakestone-x/math/blob/57cf5cec71556689aa54c1ff9b96a9a2fbb7778c/Erdos-132-convex-lattice/n21-bare-p10-no-cut-all-pin-counts-2888/theorem.md
[2946 §§1–2]: https://github.com/blakestone-x/math/blob/4542eb9ce520bd9e2eaee64645f421f5c3096495/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/4542eb9ce520bd9e2eaee64645f421f5c3096495/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[2949 §§1–2]: https://github.com/blakestone-x/math/blob/585a942ac7d5a92ca35e6b0deb41fb8307b18a1c/Erdos-132-convex-lattice/beyond-order-21-original-seam-presence-2949/theorem.md
[2949]: https://github.com/blakestone-x/math/blob/585a942ac7d5a92ca35e6b0deb41fb8307b18a1c/Erdos-132-convex-lattice/beyond-order-21-original-seam-presence-2949/theorem.md
