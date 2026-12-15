# Missing flags and the sole remaining empty-middle insertion type (3280)

Let \(S\) be 25 or 26 original distinct planar sites with three greatest original distances \(D>1>d\), respectively, after normalizing the second greatest to one. Write \(\delta=1-d^2,\ p=D^2-1\). Suppose the original diameter graph is a forest with four edge-bearing components, exactly one multiedge component, and a retained path of order \(R\ge8\) in it. Retention only describes suppression of original strictly intermediate true fan leaves. Suppose there is no original unit pair of diameter isolates (no cut), no original selected seam, and \(\delta\le2p/3\). An original distance is rare if it occurs on at most \(|S|\) original unordered pairs.

**Theorem.** Under these hypotheses there are two distinct rare distances unless there is a vacant jump **between two genuine bare diameter components**, at which neither ordinary double is present, and an original pin has an original \(d\)-neighbor inserting beyond an ordinary side of this jump in the sense of [2678 §5][transfer]. Thus the no-pin-insertion case, the case in which all actual insertion jumps are nonempty, and the case with a sole empty insertion adjoining the long component are excluded. An insertion is a geometric condition on actual sites, not on a nominated but unrealized corner of an arc.

The same assertion applies in the corresponding weak original-minimum scope since [3200 §1][population] supplies the forest/no-selected-seam assumptions in a failure. The stated empty middle insertion is a necessity only; it is not asserted to occur or to be the full conjecture residue.

## 1. Original flags and pair accounting

Assume failure. The forest diameter is rare. By [3277][large], the original unit surplus is \(\rho=\mu(1)-n=1\). Write \(u\) for original omitted leaves, \(i\) for original pins, \(j\) for actual ordinary doubles, and \(b=b_{\rm sw}+b_{\rm leg}\) for the missing original switch and vacant crossed-leg flags. Let \(F=E\sqcup I\) be all original diameter isolates, split into original unit-supported sites \(E\) and pins \(I\). Let \(\gamma\) count original vacant jumps with a real pin-to-\(E\) insertion in [2678 §5][transfer]. Each insertion consumes both true crossed legs of that jump, hence \(2\gamma\le b_{\rm leg}\). [2678 (1)][transfer] in this original row gives \(\mu(d)-n\le3-(b-\gamma)\) after dropping the other nonnegative savings, so in failure \(b-\gamma\le2\). In particular \(b\le4\) and \(\gamma\le2\).

The original unit count [3202 (5)][count] gives \(j=2+u+i+b\). Each of the four original jumps has fill \(0,1,2\) according to its actual ordinary doubles. Every \(F\)-pair is at most \(d\), since \(F\) contains no active and there is no cut. Hence for any actual \(Q\subset E\) containing the original pin targets, the \(d\)-pairs on \(I\cup Q\) number at most \(i+|Q|\): if \(d\) occurs there it is the diameter of that actual subset and the planar diameter bound in [3202 §1 item 3][count] applies, otherwise the count is zero. This does not delete any original pair elsewhere.

Let \(B_F\) count all original \(d\)-pairs inside \(F\). The exact disjoint partition [3202 (4)–(5)][count], using \(B_F\) only instead of its item-3 charge, gives
\[
                 \mu(d)-n\le B_F-10+u-L-\Delta.
\]
Here \(L,\Delta\ge0\) are the original savings in that result. We will prove \(B_F\le 12-j+b+i+L=10-u+L\) in the stated closed branches. The proof never assumes that a spare original switch flag is a marked crossed leg.

## 2. The bare debit with missing flags

Use the nominal ordered four-jump budget of [3279 §3][marked], with long–bare vector \(P=(2,1,1)\), bare–bare vector \(G=(1,0,1)\), and
\[
 S'=\begin{pmatrix}2&2&1\\2&2&1\\1&1&0\end{pmatrix}
\]
for each actual bare mate/cross pool, plus the separate correction below. The numerical sum is at most \(12-j\) by that source's exact 81-row table. The local \(P,G\) classifications come from [2678 §4][transfer] and allow missing original marks: a filled ordinary bracket requires an actual double, not a marked leg; the real two-junction exclusion at a full vacancy uses crossed lengths at most one, not their marking. All \(S'\) entries other than \((2,2)\) are exactly [3274 §2][three]'s original local table. Those entries too use actually selected and absent brackets, original supports, common-support caps and winding, not marked crossed legs. Virtual lens brackets are not assigned as original unit pairs. These budgets permit multiple appearances of a true site as possible nominees but each pair needs just one actual qualifying charge.

At \((2,2)\) there are no bare mate single payments. The only possible correction is an actual cross-vacancy \(d\)-pair, at most one per shared bare by [2678 §4][transfer]. Its two relevant crossed legs are specified by [3279 local theorem][marked]: at either participating vacancy the relevant leg joins the other bare endpoint to the other actual active support of its double. If both were marked, the pair would be strictly below \(d\) by that theorem with \(D\le 2/\sqrt3\) and the original deficit band. Therefore debit one missing relevant leg.

A missing leg can in principle be charged **twice**, and this requires its actual own vacancy to be bare–bare and full. The duplicate has an exact within-pair rebate. To see it, use actual cyclic ends \(W,N,R,S\) of this vacancy and the missing leg \(RN\). Its first reading is for double \(J(WN)\) at common bare \(WR\). The external double partner of this cross pair has actual unit support \(R\). Its second reading is for double \(K(RS)\) at common bare \(NS\); its external partner has true unit support \(N\). But \(K\) is also unit to \(R\), so if the first cross pair occurs the common-support cap of [2678 §4][transfer] prohibits \(JK=d\). Thus whenever a leg is used twice, remove the one original within-vacancy allowance \(JK\). The argument with missing \(WS\) is the reflected labeling. We do not assert these external cross pairs are noncrossing or impossible. Each adjacent bare allows at most one cross payment, so at most one duplicated leg can need this refund at any original vacancy; each leg is used at most twice. The refund is legitimate against the \(P(2)\) or \(G(2)\) allowance, since a full jump's sole local charge apart from bare pools is the actual within pair. Consequently the net cross surcharge is at most the number of distinct charged missing relevant legs, all belonging to **full** vacancies. None is on an insertion jump (an original insertion jump can have at most one double by [2678 §5][transfer]).

## 3. No empty insertion

When all insertion jumps have fill one (including the case of no insertion), each actual such jump supplies at most its one actual opposite double as pin target, by [2678 §5][transfer]. Let \(Q\) consist of just these actual target doubles. Thus \(|Q|\le\gamma\). The original full-vacancy missing-leg surcharge, net of its rebates in §2, is at most \(b_{\rm leg}-2\gamma\): the two actual missing legs at each insertion are excluded from all those charges by their jump and their fill. The \(E\)-only budget can be kept in full and the planar diameter bound for \(I\cup Q\) added (overcounting a possible \(Q\)-internal contact is harmless). It yields
\[
 B_F\le 12-j+b_{\rm leg}-2\gamma+i+\gamma
          \le12-j+b+i.
\]
This is enough by §1.

## 4. Empty insertion at a true end jump

First suppose one empty insertion occurs. There is a real pin, so \(i\ge1\). If \(\gamma\ge2\), then \(b\ge4\), giving \(j\ge7\), impossible with one empty vacancy among four (which gives \(j\le6\)). Hence \(\gamma=1\) and \(b\in\{2,3\}\). It follows that \(j=5\) or \(6\), and all other jumps are nonempty. If \(b=2,j=5\), then \(u=0,i=1\); if \(b=2,j=6\), then \(u+i=2\) with \(i\ge1\); if \(b=3\) then \(j=6,u=0,i=1\). These are original possibilities, not geometric existence assertions.

Suppose now the sole insertion empty jump is a long–bare end jump, and let \(B_*\) be its unique incident bare component. Apply the **local** pooled empty-vacancy enrollment of [2678 §5][transfer], without using that source's coarse global final count. Enroll actual path participants and pin target nominees of this jump, and actual bare nominees at its empty-facing directions. There are at most \(4+L_g\) enrolled sites here, with \(L_g\le L\) the actual extra leaf-extreme allowance as in that source. Swapping the original winding does not change the count. Every path or different-component contact paid locally at the insertion jump is now wholly in \(Q\): for a path pivot the contact and pin-target directions coincide, on an eligible leaf the two extrema are exactly those allowed by its list, and any bare single in an intercomponent pair uses this jump's own extreme. All real pin targets are enrolled. There is no selected ordinary double at the empty jump.

At \(B_*\), further enroll the actual bare nominees of its other **nonempty** jump and all its actual doubles, so that every same-bare mate-pool pair is in \(Q\). This adds at most two sites. If that other fill is one, they are its one actual double and at most one own missing-side bare extreme. The cost two replaces \(S'(0,1)=2\). If it is full, just its two actual doubles are added; the one within-vacancy allowance can be removed from the outside charge because both endpoints are enrolled. Hence the net cost is one, replacing \(S'(0,2)=1\). No cross pair exists across \(B_*\) because the insertion jump is empty. This list of enrolled actual sites can have overlaps; counting each of its prescribed roles gives an upper bound on the number of distinct sites. No separate refund for the same possible within pair is taken at any other touched bare, since \(B_*\) is the sole touched bare. A duplicate relevant-leg rebate from §2 cannot be taken at this purchased full vacancy: such a rebate requires cross pairs through **both** its incident neighbor directions, but on the touched side its neighbor is the empty vacancy. Thus the one removed outside within-pair budget is not refunded doubly.

Replacing the empty end jump's nominal cost \(P(0)=2\) by its \(4+L_g\) enrollment costs \(2+L_g\) extra; all further pooling costs at \(B_*\) were neutral as above. Outside this pool use the original \(E\)-only bounds, excluding only pairs actually charged wholly in \(Q\). Pay \(i+|Q|\) for \(I\cup Q\). Missing relevant legs in full vacancies have net extra surcharge at most \(b_{\rm leg}-2\), by the same disjoint two-leg reserve for the one empty insertion. Therefore
\[
 B_F\le 12-j+2+L_g+(b_{\rm leg}-2)+i
           \le12-j+b+i+L.
\]
Together with §1 this excludes the empty end insertion.

## 5. Verified limitation

If the sole empty insertion is **middle** bare–bare, the preceding proof does not close it. It still forces the exact original \((b,i,u,j)\) cases of §4 and the other fill multiset \(\{1,2,2\}\) at \(j=5\) or \(\{2,2,2\}\) at \(j=6\). The middle neutral enrollment cost starts at four versus \(G(0)=1\), not versus two. Thus the end-pool argument by itself has a remaining possible one-pair deficit even after the exact within-pair rebate. No bound eliminating that empty middle is claimed.

**Replay:** run `node verify.js | diff -u replay.txt -` to check the original fill-bound and integer empty-insertion profiles. No geometric search is part of this proof.

[population]: https://github.com/blakestone-x/math/blob/41d24f55552971f4358527d16a55f9ca24ae2e69/Erdos-132-convex-lattice/weak-long-retained-path-population-3200/theorem.md
[large]: https://github.com/blakestone-x/math/blob/beb0e860d4b6c6ed28cc04b53e9dc2b04b199d40/Erdos-132-convex-lattice/four-or-more-components-no-cut-low-deficit-surplus-two-3277/theorem.md
[transfer]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/arbitrary-cuts-pins-bare-hidden-seam-transfer-2678/theorem.md
[count]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[three]: https://github.com/blakestone-x/math/blob/34c039ab608964a2a18fda6d483e95be811ecd0a/Erdos-132-convex-lattice/low-deficit-no-cut-three-components-all-population-3274/theorem.md
[marked]: https://github.com/blakestone-x/math/blob/756a4c8a8231a2fafd6bf0e5b740831dff75612e/Erdos-132-convex-lattice/marked-bare-no-cross-four-components-3279/theorem.md
