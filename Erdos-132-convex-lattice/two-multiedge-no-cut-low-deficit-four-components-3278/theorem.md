# The two-multiedge no-cut low-deficit four-component branch (3278)

**Theorem.** Let \(S\) consist of 25 or 26 original distinct planar sites, with its three greatest distinct realized distances \(D>1>d\). Assume its diameter graph is a forest with exactly four edge-bearing components and exactly two multiedge components, one with original retained path order at least eight. Retention describes only suppression of original strictly intermediate true fan leaves. Assume no original unit pair of diameter isolates, no original selected seam (no isolate unit to both original extreme diameter mates of a pivot), and \(1-d^2\le 2(D^2-1)/3\). Then two distinct distances each occur on at most \(|S|\) original unordered pairs.

In particular the same finite-order result holds for the weak original minimum in the stated four-component, two-multiedge, no-cut, retained-long-path low-deficit setting: [3200 §1][population] supplies the forest and no-seam conditions in a putative failure. This result does not exclude the original one-multiedge four-component row, no-cut high deficit, or all disconnected configurations.

## 1. Original equality after the four-component reduction

Assume a failure and put \(n=|S|\), \(\rho=\mu(1)-n\). The forest diameter is rare, so \(1,d\) are rich. By [3277][comp], the only original row in this scope has
\[
 n=26,\quad R=8,\quad t=15,\quad \rho=1,\quad b=L=\Delta=0 .
\]
Here \(R\) is the long retained path order, \(t\) the whole retained active count, \(b\) the missing original switch and vacant crossed-leg count, and \(L,\Delta\) the original contact savings there. The two multiedge components are the long original nonstar and a genuine original multiedge star with retained order three. Its original order might be larger. The two other nontrivial components are genuine bare diameter edges. Every original vacant crossed leg and every original switch is marked; we do not mark any invented edge.

Write \(u\) for original omitted leaves, \(i\) for original pins, and \(j\) for genuine ordinary doubles outside the diameter endpoints. Full original unit identity [3202 (5)][count] gives \(j=3+u+i\). All four jumps are vacant. Let \(F=E\sqcup I\) be all original diameter isolates, split into the supported sites and the pins. There is no \(d\)-pair from a pin to \(E\): the actual vacant insertion case in [2678 §5][transfer] requires both crossed legs missing, whereas all original crossed legs are present. All lengths within \(I\) are at most \(d\), and the planar diameter bound recalled in [3202 §1 item 3][count] gives at most \(i\) pairs there at \(d\) (zero if \(d\) is not realized). Thus we need only show \(E\) has at most \(13-j\) original pairs at \(d\). Indeed if this holds, \(B_F\le13-j+i=10-u\); inserting \(B_F\) only in the disjoint internal term of [3202 (4)–(5)][count] gives
\[
 \mu(d)-n\le B_F+u-\beta-\rho-2h+a_\star-L-\Delta=B_F-10+u\le0
\]
with \(h=4,\beta=2,a_\star=1,\rho=1,L=\Delta=0\), as required. The strip/column and pin-to-active budgets are unchanged.

## 2. Actual local support roles, including the original star

A fill at a vacant jump is the number \(0,1,2\) of its **actual** ordinary doubles at the two original sides. The necessary contacts in \(E\) are those of [2678 §§1,4][transfer], applied to the full original weak or nonweak set in the required low-deficit band. All original hidden leaf constraints are strict on its actual active unit lens, so no hidden site is a unit support of any genuine single or double in \(E\). On the original star, the two retained extreme mates of the fork are original true leaves; the original leaf's retained seam neighbor is the other true extreme mate. Neither is replaced by an interior omitted leaf. The two ordinary directions at the real fork extend into different neighboring components, whether one neighbor is bare or both are bare. For a potential local jump contact, the other ordinary bracket of that fork cannot offer the same partner: the opposite-support test faces the other true leaf and its different neighboring component. The cutoff by the actual extreme of the single list is precisely the fork clause of [2678 §4][transfer] and its [2594 §4][base] source. A pivot involved in two jumps is not treated as two sites; allowing each jump's nominal charge separately is only an upper bound.

Before same-bare mate and cross-vacancy double charges, the respective local vacancy payments by fill \(0,1,2\) are
\[
                    Z=(3,2,1),\quad P=(2,1,1),\quad G=(1,0,1),
\]
for two multiedge neighbors, one bare neighbor, and two bare neighbors. Here is the disjoint reading of the [2678 §4][transfer] table. At fill zero, charge one matched path-single pair for each incident multiedge side and at most one different-component pair of singles (the two different-component readings use disjoint noncrossing chords and cannot coexist). At fill one, no different-component single pair is possible; each actual unselected path support pays at most one using its pivot extreme/common-support or its opposite selected double, with at most one eligible unselected support per incident multiedge component. The bare mate pools carry the bare-nominated terms, not these vectors.

At fill two, the only local charge *outside those separate bare pools* is one for the genuine pair of this jump's two actual doubles. More precisely, neither pivot nor different-component single readings can survive the protected brackets. A real terminal leaf single cannot tie the opposite junction: the local two-junction calculation of [2594 §4][base] invoked expressly in [2678 §4][transfer] uses its own true diameter and actual retained seam neighbor, the four ordered true terminal ends, the two genuine junctions mutually within \(d\), and the true crossed lengths at most one (indeed both marked here). It uses neither a path degree at the opposite component nor the absence of hidden original leaves. For the star endpoint the real opposite extreme is the required seam neighbor and the fork is the true diameter mate, so all hypotheses remain literal. A bare single from another direction can still be a potential mate-pool contact to a double here; it is **not** removed by this local fill-two statement.

At the two original bare components apply the local combined mate-pool/cross table of [3274 §2][three]:
\[
 S(a,b)=\begin{pmatrix}2&2&1\\2&2&1\\1&1&1\end{pmatrix}_{a,b\in\{0,1,2\}},
\]
where \(a,b\) count actual neighboring fills. This is the original two-neighbor transfer already used in [3277][comp], independent of the number of components. Its local proof uses separate original opposite support centers, reciprocal nominations, marked bracket protection and actual winding with disjoint noncrossing exclusions. A shared actual fork center cannot create additional cross-vacancy doubles: in [2678 §4][transfer] the reciprocal opposite supports require two different shared actual terminal centers, possible only at a common bare component. Thus each eligible cross term has exactly one true common bare; no term goes into another pool or into a within-vacancy term. The two true edges of the retained fork share only the pivot, even with original omitted leaves.

## 3. Two cyclic arrangements and the only two debits

If the two multiedge components are adjacent in the true original rolling order, let \(w,x,y,z\) read the vacancies multiedge–multiedge, multiedge–bare, bare–bare, bare–multiedge. The nominal budget is
\[
                  Z(w)+P(x)+G(y)+P(z)+S(x,y)+S(y,z).
\]
If separated, the four vacancies are multiedge–bare, bare–multiedge, multiedge–bare, bare–multiedge, with nominal budget
\[
                  P(w)+P(x)+P(y)+P(z)+S(w,x)+S(y,z).
\]
These are the two actual cyclic component placements up to reversal and the chosen start. Reversal does not assume any metric symmetry.

For each true fill-two vacancy whose two actual doubles are **not** a \(d\)-pair, subtract one from its own local payment: §2 shows there was literally no other local pair in that charge. For each actual bare component flanked by two true fill-two vacancies whose two within-vacancy pairs **both are** at \(d\), subtract one from its separate \(S(2,2)\) payment: [3274 §3][three] uses the two actual marked vacant quadrilaterals, their four real inward doubles, and their true shared bare to rule out either reciprocal cross candidate. The two case patterns (identical/swapped bare angles) are handled there. There are no bare single mate-pool payments when both ordinary sides on both incident jumps are doubled; hence this second subtraction removes the entire possible cross term, and does not remove any local within-vacancy pair. These debits are always disjoint physical charges.

The exact integer checker considers every \(3^4=81\) ordered fill vector per arrangement and every subset of its fill-two entries that can be designated as really attaining \(d\). The \(4^4=256\) combined fill/status cases per arrangement may include geometrically impossible settings; allowing them can only increase the bound. For \(j=3,4,5,6,7,8\), the refined maxima in the adjacent arrangement are \(9,8,7,7,6,5\), and in the separated arrangement \(9,8,7,6,5,4\). Every entry is at most \(13-j\), giving the required original supported-contact estimate and contradiction. \(\square\)

**Replay:** run verify.js using Node.js and compare stdout with replay.txt. This checks only the stated analytical integer ledger and uses no Euclidean layout enumeration.

[population]: https://github.com/blakestone-x/math/blob/41d24f55552971f4358527d16a55f9ca24ae2e69/Erdos-132-convex-lattice/weak-long-retained-path-population-3200/theorem.md
[comp]: https://github.com/blakestone-x/math/blob/beb0e860d4b6c6ed28cc04b53e9dc2b04b199d40/Erdos-132-convex-lattice/four-or-more-components-no-cut-low-deficit-surplus-two-3277/theorem.md
[count]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[transfer]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/arbitrary-cuts-pins-bare-hidden-seam-transfer-2678/theorem.md
[base]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/many-multiedge-trees-arbitrary-cuts-no-seam-2594/theorem.md
[three]: https://github.com/blakestone-x/math/blob/34c039ab608964a2a18fda6d483e95be811ecd0a/Erdos-132-convex-lattice/low-deficit-no-cut-three-components-all-population-3274/theorem.md
