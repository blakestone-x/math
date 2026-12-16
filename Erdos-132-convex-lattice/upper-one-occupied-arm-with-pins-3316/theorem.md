# One missing occupied arm with original pins and all vacant legs marked

**Theorem.** Adopt the original weak-minimum upper-band hypotheses of [3295][arm]: \(n=25\) or \(26\), \(D>1>d\) the three greatest attained distances, \(p=D^2-1,\ \delta=1-d^2,\ \sigma=D-1\), \(p-2\sigma^2\le\delta<p\), original minimum at least \(\sqrt{D^2-1/4}-\sqrt3/2\), original diameter forest with \(h\ge4\) nontrivial components and a true retained path of order \(R\ge8\). No original hidden leaves occur. All original switches and vacant crossed legs are marked. Exactly one actual occupied arm is missing; allow any original pins. Then at least two original distances each occur on at most \(n\) original pairs. This does not combine the missing arm with a missing vacant leg or switch.

Assume failure. The case without a pin is [3295][arm]. Retain its original notation, with \(i\ge1\) pins, \(F=E\sqcup I\) outside original active and cut ends, \(I\) the pins and \(E\) the true supported singles and ordinary doubles. Write \(B\) for the bare count, \(t=h-B-1\) for nonbare components other than the long path; \(q,g\) for occupied jumps and cut components; \(f,e,j\) for empty vacancies, singles and doubles respectively. The actual unit identity of [3295][arm]/[3291][fullpins] now gives
\[
 1\le B-(g-q)-f-i-1,\qquad j=h-q-f .
\]
Thus \(q\ge1,\ B\ge i+2,\ f\le h-t-i-3\). With \(a=|A|,c=|C|\), \(a\ge R+2(h-1)+t,\ c\ge2q\). Consequently
\[
 n=a+c+j+e+i\ge R+2h+2t+q+e+2i+1
 \ge R+4i+7+q+4t+e. \tag{1}
\]
In particular \(i\le2\).

## The original exterior costs

Use the original nonpin geometry of [3295][arm] locally, and the pin sharing cap of [3291][fullpins] (in particular the original \(D^2<2d^2\) and \(\delta\le p\)). Inserting pins affects no original active/cut polygon, diameter cell, actual unit witness, directed slot, cut list or original bracket. All visibility and strict inside-ray comparisons are on the original actives and cut sites and their original full unit lens. The use of the 3295 nonpin argument here does not delete pins from the point set or appeal to its pin-free global conclusion. There are at most \(c-q+q_2+1\) strip pairs. Standard outside columns cost at most \(a-\Lambda+k\), with \(\Lambda\ge R-4\); the sole global missing arm can add at most one noninternal exceptional mixed pair in addition. Write \(\chi\in\{0,1\}\) for its actual occurrence. The standard intact columns extra are actual true three-site star pivots with at least two singles, and there is at most one damaged terminal column (opposite the active endpoint of the missing arm in its true bounding diameter). It follows exactly as in 3295 that
\[
 k\le\min(e,t+1,\lfloor(e+1)/2\rfloor).
\]
Every actual single is at a true three-site star pivot or the uniquely damaged terminal column. Pay at most \(2i\) original pairs from pins into the combined active/cut set. If \(L\ge0\) pairs are saved below the original \(s=|F|\) internal bound, then
\[
 \mu(d)-n\le k+2i+1+\chi-\Lambda-(q-q_2)-L. \tag{2}
\]

## No pin can meet a supported site at \(d\)

Use the original exposed-insertion analysis of [3313][long], [3314][mixed] and the two-arm clause of [2678 §5][old]. The pin disk (radius \(d\)) contains all actives and cuts and exposes any tying supported site \(X\); it must insert on a true active side. The radial pivot forbids a seam insertion. At a vacant side a marked crossed leg suffices to forbid insertion, and here both are present. At an occupied side \(WN\) with opposite endpoints \(R,S\), orient the lists so that \(X\) has unit support \(R\). The original unit/cut crossing puts \(X\) before the actual first cut end \(G_1\) on its side; let \(G_1L'_1\) be that true first cut. (The reverse lists give the other support.) The opposite arm \(WL'_1\), if filled, forbids the insertion by the same radial step at \(L'_1\) across \(WG_1\) as in 3314, since \(XL'_1\le d\). A double cannot insert here, since opposite supports require opposite positions relative to the same cut.

For a single \(X\) supported by \(R\), the short subarc of the \(R\)-unit boundary that lies strictly outside the pin disk from \(X\) has its geometric endpoint at \(J(RS)\), by [2678 §5][old]'s support-order argument: outside the disk it stays beyond the same unique active side, so any second supporting endpoint must be the other of \(R,S\). If the distinct arm \(RG_1\) is filled, \(G_1\) lies strictly beyond \(X\) along that very arc (possibly at \(J(RS)\)). This is the original good-arm order proved by [3298][host] in the upper band: \(G_1L'_1=1\), \(XL'_1\le d\), with rays compared in the original strict wedge from the cut side, giving \(G_1\) in the ordinary direction beyond every \(R\)-single; its distance to the other active center is at most one, so it is no farther in that direction than the inward junction. Thus \(G_1\) would be outside the pin disk, impossible for an actual cut end. Both distinct arms would have to be missing in that first (or last) cell, whereas only one original arm is missing. This transfer uses existing arms only and no lower-band strip count.

## The supported forest survives one missing arm

Use the original upper [3298][host] bracket and double nominations on \(E\), not its global vacancy-defect theorem. At any occupied jump each individually filled genuine arm gives its good bracket: the directed comparison with its actual first or last cut mate is local, as in the preceding paragraph. A cross-component edge would require both opposite ordinary brackets to be bad, hence two missing arms at that occupied jump. Thus the sole original missing arm introduces no bridge at an occupied jump. Any new same-component contact still requires actual mate centers in the true path, by the original seam/ordinary opposite-shore nominations. There are no doubles at occupied jumps, and the old vacant-jump and bare-component double rules are unchanged. Empty vacancies allow at most one bridge each by the crossing test of 3298. The intact original switches still leave all truly strict-interior columns of the long path empty, by 3295; no double shortcut jumps that component. The original 3298 line host still colors \(E\) bipartitely after occupying the bare-gap shortcuts by their dummy length-three paths. The \(d\)-edges in \(E\) are diameter edges if any such edge exists; by no even diameter cycle, the \(E\) graph is a forest. Again there is no claim that \(F\) is a forest.

## Finishing the count

If \(i=1\), (1) implies \(4t+e\le6\) even with \(R=8,q=1\), and in fact \(4t+e\le6\) is sufficient: \(k\ge2\) would require \(t\ge1,e\ge3\), contrary to it. So \(k\le1\). No pin–\(E\) pair gives \(L\ge1\) by the diameter bound within \(E\), including if \(E=\varnothing\). Bound (2) now gives \(\mu(d)-n\le1+2+1+1-4-1=0\).

If \(i=2\), (1) implies \(4t+e\le2\), hence \(t=0,e\le2,k\le1\). The earlier lower bound \(n\ge R+2h+q+e+5\) forces \(h=5\) (as \(h\ge B+1\ge5\)), \(B=4,f=0,g=q\), and \(q\le3\). Thus \(j=5-q\ge2\) and \(E\) is nonempty. Its forest and at most one pin–pin pair give \(L\ge2\). Formula (2) closes unless \(k=\chi=1\); all remaining singles must then be at the unique damaged terminal column.

If \(\chi=1\), the literal 3295 exceptional word, up to reflection or transpose, is \((P,U),(Q,U),(Q,V),(E_0,F_0)\) with missing arm \(VE_0\); here \(PF_0=d\) is the credited exceptional pair, and the first pair of ordered actual cells is the true marked turn involving \(P,U,Q,V\). The damaged terminal is \(Q\), opposite \(V\) in their real bounding diameter. It is a nonstar terminal pivot, since \(U\) has both genuine diameter mates \(P,Q\), and \(V\) is a true leaf. The original positive supporting arc at \(Q\) has the occupied jump on the ordinary side and the true seam with common mate \(U\) on its other side. For any \(Q\)-single a seam-bracket \(d\)-neighbor in \(E\) would need actual support at \(U\), an interior vertex of the long path, which has neither an original single nor an ordinary double. An ordinary-bracket single neighbor would need an actual opposite-shore support at the occupied jump; all singles instead lie at \(Q\). For a double anywhere, use the reciprocal 3298 test: its partner needs support on the opposite shore of that double's own jump. The unique support \(Q\) belongs to just one ordinary jump, the occupied jump here, which has no double. Hence no actual double is an ordinary-bracket neighbor either. This also excludes a contact between two \(Q\)-singles. These are the original 3298 seam/ordinary nominations. Therefore the nonempty single list at \(Q\) contains isolated vertices in the supported graph. With the actual ordinary doubles still present, that forest has at least two components. Its \(d\)-pairs are at most \(|E|-2\), giving \(L\ge3\) even with the one allowed pin–pin pair. Formula (2) closes the last case. The diameter is rare by assumption on its original graph, so \(d,D\) are two rare distances.

[arm]: https://github.com/blakestone-x/math/blob/e4671b9d047539ac043439ebb384dd815d5b528c/Erdos-132-convex-lattice/upper-middle-one-missing-occupied-arm-3295/theorem.md
[fullpins]: https://github.com/blakestone-x/math/blob/b3b3fa494240c942db63b8c51f4299213f12e99b/Erdos-132-convex-lattice/fully-marked-pins-upper-rebate-3291/theorem.md
[long]: https://github.com/blakestone-x/math/blob/437d1222e0a74ae36d6d35e9b30e85bbc75893b7/Erdos-132-convex-lattice/upper-mixed-long-path-closure-3313/theorem.md
[mixed]: https://github.com/blakestone-x/math/blob/b87a42ebd57f64957a04a311a697cf009227e466/Erdos-132-convex-lattice/upper-mixed-order-eight-closure-3314/theorem.md
[old]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/arbitrary-cuts-pins-bare-hidden-seam-transfer-2678/theorem.md
[host]: https://github.com/blakestone-x/math/blob/82f9d6ea60ab37ab9ccfc06b0d4643fc46c19bbc/Erdos-132-convex-lattice/upper-vacant-leg-forest-rebate-3298/theorem.md
