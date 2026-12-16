# The one-good-mark interior exclusion and the single-switch case with intact vacant legs

**Local lemma.** Let the original top three distances be \(D>1>d\), with \(p=D^2-1,\ \delta=1-d^2,\ \sigma=D-1\). Suppose \(D<26/25\) and \(p-2\sigma^2\le\delta<p\). Let \(B,C\) be genuine diameter mates, each with another genuine diameter mate \(A',P\) respectively, with the two other diameter edges \(BA'\) and \(CP\) disjoint. An original diameter isolate \(X\) with unique unit support \(B\), and an original diameter isolate \(Y\) with unique unit support \(C\), satisfy \(XY<d\). No mark, pin, cut or location restriction beyond these local hypotheses is needed.

The two disjoint diameter segments cross properly. Thus \(P,A'\) lie in the same open half-plane of \(BC\). Choose this upper half-plane and take \(B=(0,0),C=(D,0)\); let \(X=(\cos e,\sin e),Y=(D-\cos h,\sin h)\). Since the opposite center sees either isolate at most one, \(\cos e,\cos h\ge D/2\). The actual site \(P\ne B\) has \(XP\le d\) by the unique unit support. Write \(y=BP>0\) and \(P=(y^2/(2D),y\sqrt{1-y^2/(4D^2)})\). As in the adjacent-pivot calculation of [2594 §4][contacts], squared distances give
\[
 2y\sqrt{1-y^2/(4D^2)}\sin e \ \ge\ \delta+y^2(1-\cos e/D)
 \ \ge\ \delta+\sigma y^2/D.
\]
Hence \(e>0\), and \(\sin e\ge\sqrt{\delta\sigma/D}\) by the arithmetic–geometric mean inequality. Reflect for \(h\) using \(A'\). Both angles lie in \([\arcsin(4\sigma/3),\,\arccos(D/2)]\): indeed \(\delta\ge2\sigma-\sigma^2\), so \(\delta/(D\sigma)\ge(2-\sigma)/(1+\sigma)>16/9\) for \(0<\sigma<1/25\).

For any angle \(v\) on this interval, \(\sin v+\cos v>D\). At the low endpoint the sum is at least \(1+4\sigma/3-16\sigma^2/9>1+\sigma\). At the high endpoint it is \(D/2+\sqrt{1-D^2/4}>D\) since \(D^2<2\). Concavity of the sum on the first quadrant gives the assertion throughout. Thus \(D-\cos e<\sin e,\ D-\cos h<\sin h\), with all factors positive. The exact identity
\[
 XY^2-(1-p)=2\big((D-\cos e)(D-\cos h)-\sin e\sin h\big)
\]
now gives \(XY^2<1-p<1-\delta=d^2\). This is a new high-angle-sign use of the displayed local formula, not an invocation of 2594's lower-band theorem.

## One genuine near mark already empties a strict interior

**Local proposition.** Let \(P,L,A,B,R'\) be five consecutive actual vertices of the original no-hidden diameter path, with \(A\) a truly strict interior center. Suppose the original minimum has the weak bound of 3306 and one of \(PB,LR'\) is genuinely unit. In the upper band above, no genuine original single can have support at \(A\).

By reversal take \(PB=1\). The two actual same-row flanks \(P,R'\) of \(A\) are the original neighboring active vertices along its strict convex hull wedge, and the true ray \(AB\) is strictly between them. Both flanks are original seams, so occupied gaps do not change this local wedge. Put \(A=(0,0), B=(D,0)\) with \(R'\) above \(AB\); then \(P\) is below the line. If \(X\) is a single at \(A\), the other genuine \(B\)-mate \(R'\) has \(XR'\le d\) and \(XB\le1\). The same squared-distance inequality from the preceding lemma forces the unit ray \(AX\) strictly above \(AB\), while its horizontal component is at least \(D/2>0\).

Write \(z=AP>0\). Since \(PB=1\), the angle \(BAP\) has cosine
\[
 b_1(z)=\frac{z^2+p}{2Dz}>0.
\]
The signed rays of \(AX\) and \(AP\) lie on opposite sides of \(AB\), and both angles to \(AB\) are acute. Therefore \(\angle XAP>\angle BAP\) and is less than \(\pi\). Since \(XP\le d\), that angle instead has cosine at least \(a(z)=(z^2+\delta)/(2z)\). But \(a(z)>b_1(z)\): \(D\delta-p\ge-\sigma^3\), and \(z\) is at least \(m_0=\sqrt{D^2-1/4}-\sqrt3/2>\sigma\), using
\[
 D^2-\tfrac14-(\sigma+\sqrt3/2)^2=(2-\sqrt3)\sigma>0.
\]
Indeed \(2Dz(a(z)-b_1(z))=\sigma z^2+D\delta-p>0\). This contradicts the angular ordering. In particular with only one genuine missing switch, **every** true strict interior is empty of singles, even if one of its two near marks is absent.

## Single missing switch, with pins and at most one missing occupied arm

**Theorem.** Suppose \(n=25\) or \(26\), original minimum \(m\ge\sqrt{D^2-1/4}-\sqrt3/2\), original diameter forest with \(h\ge4\) nontrivial components and genuine retained path of order \(R\ge8\), and no original hidden leaves. There is exactly one missing original switch, all original vacant crossed legs are marked, and at most one occupied arm is missing. Allow arbitrary original pins. Then \(S\) has at least two rare distances, each on at most \(n\) original pairs. Both actual cut statuses and every deficit are allowed. This does not assert simultaneous missing vacant legs, more than one missing occupied arm, or unrestricted Erdős #132.

For \(\delta\le2p/3\) apply the original weak long-path join [3281 coverage][low]; for \(2p/3<\delta<p-2\sigma^2\) use [3307][lower], with all the stated original pin and mark defects allowed; for \(\delta\ge p\) use [2081][high], including equality. Assume failure in the upper band. The old \(w=i=0\) case is [3306][switch], where \(w\) counts genuine missing occupied arms and \(i\) counts pins. We prove the remaining cases on the original set.

### Original charges

Use the weak-minimum and six-induced-edge bounds of [3306][switch]: no original selected seam and \(D<26/25\). Let \(B_0\) be bare components, \(T=h-B_0-1\) the nonbare components other than the chosen long path, \(q,g\) occupied jumps and cut components, \(e,j,f\) actual singles, ordinary doubles and empty vacancies. Write \(A,C\) for original actives/cut ends, \(a,c\) their sizes, and \(F=E\sqcup I\) for supported residual sites and original pins. The original unit ledger and populations give
\[
 1\le B_0-f-(g-q)-i-w-1,\qquad j=h-q-f,\qquad c\ge2q,\qquad a\ge R+2(h-1)+T .
\]
In particular \(q\ge w\), \(B_0\ge i+w+2,\ f\le h-T-i-w-3\). Therefore
\[
 n=a+c+j+e+i\ge R+2h+2T+q+e+2i+w+1
                   \ge R+4i+3w+7+4T+q+e . \tag{1}
\]
For \(w=0\) this gives \(i\le2\), and for \(w=1\) it gives \(i\le1\).

Combine only the local original charges of [3306][switch] and [3295][arm] with [3317][strip]'s singleton strip rebate. The original augmented scan's passed units stay genuine. The one missing switch can contribute the direct pair or the sole outer \(XYXY\) extension but not both; its exclusion test uses the actual two passed end switches on that same word, not arms. At an occupied \(XYZ\) passage, the actual switch is itself passed; if the complementary arm is also marked, use the usual occupied idle-leaf bill, and if absent it is the at most one genuine occupied exception of 3295, fixed by that actual missing arm. The two exceptions concern distinct literal words and are set aside from the standard columns; absent marks are not restored. The vacancy bills and local slot predicates depend on actual marked legs, original real units, active/cut bounds and genuine path/leaf ownership, not the absence of pins. With all arms intact the strip allowance is at most \(c\); with one arm missing it is still at most \(c\) by 3317 (one recovered pair for its singleton, or the original nonsingleton debit). The arm exception thus adds at most \(w\) beyond \(c\), separately from the switch exception.

The standard exterior bill is at most \(a-\Lambda+k\), with \(\Lambda\ge R-4\). In fact the local proposition excludes all truly strict-interior singles. There is no other standard exterior owner at such a center: its two flanks are seams so no ordinary double or exit owns it, \(XZ\) belongs to a real terminal leaf, and the intact-arm occupied \(XYZ\) debit belongs to the original idle terminal leaf. Exceptional words were already paid separately. This retains the entire strict-interior rebate even at a damaged middle center. At surviving terminal centers the old actual slot capacities of 3295/3306 give at most one base and one extra, with \(k\) extras requiring real nonempty full columns. Singles occur only at true \(P_3\) pivots or at genuine damaged centers: at most two middle centers of the missing switch (only non-strict ones can matter), and at most one opposite terminal mate of the missing occupied arm. A pin costs at most two actual pairs jointly into \(A\cup C\) by [3291][fullpin]. If \(L_0\) is a savings below the original \(|F|\) internal pair bound, the resulting excess is
\[
  \mu(d)-n\le k+1+w+2i-\Lambda-L_0 . \tag{2}
\]

### The original supported forest and rebates

There are no \(I\)–\(E\) pairs at \(d\). The original radial seam and real marked vacancy-leg obstructions of [3313][mixed] use no missing switch. At an occupied jump the actual first-cut (or last-cut) radial test and the upper good-arm ordering of [3316][pinarm] need **both** complementary arms out at that same first or last cut for any supported pin target; one missing arm anywhere cannot suffice. A double cannot insert there anyway. This placement proof is on the original exposed hull and unit lens with true occupied first/last members, not the one-switch or pin-free theorem on a deleted set.

The original supported graph is a forest. Use [3306][switch]'s local upper virtual ordinary and seam nominations, unaffected by the missing switch, and [3316][pinarm]'s individual true-arm rule: at an occupied jump any different-component bridge would require both opposite ordinary directions bad, impossible with at most one arm absent. Same-component ordinary contacts still have true matched centers, and old empty-vacancy crossing and bare double shortcuts apply on the unchanged true active lens. With strict interiors empty the long host opens. The alternating host coloring shows the supported-only contact graph has no odd cycle; it cannot have even cycles because every realized \(d\)-pair there is a diameter pair. Thus inside \(F\) save \(L_0\ge i+\mathbf1_{E\ne\varnothing}-\binom i2\), using this forest, no pin–\(E\) edges and the trivial bound on pin pairs. Here \(i\le2\).

### Final counts

If \(w=0\) and \(i=1\), (1) implies \(T\le1\). When \(T=0\) there is only the long nonbare path, and the missing switch has at most one terminal middle center (its two middle centers are adjacent and \(R\ge8\)); hence \(k\le1\). When \(T=1\), if the switch is on the long path there is at most one such terminal center and at most one true star pivot in the other component; if on that other component, there are at most two damaged terminal centers and no star pivot anywhere (a true \(P_3\) has no switch). Thus \(k\le2\). Equation (2) closes: if \(E\) is nonempty take \(L_0\ge2\); otherwise \(k=0,L_0\ge1\). If \(w=0,i=2\), (1) gives \(T=0\), so \(k\le1\); with \(L_0\ge2\) when \(E\) is nonempty, the right side of (2) is at most \(1+1+4-4-2=0\). If empty it is at most \(0+1+4-4-1=0\).

If \(w=1,i=1\), (1) forces \(T=0\), so the one possible damaged long terminal from the switch and one from the arm give \(k\le2\). When \(E\) is nonempty, use \(L_0\ge2\) in (2) to get at most \(2+1+1+2-4-2=0\), and if empty \(k=0,L_0\ge1\) also closes. If \(w=1,i=0\), (1) gives \(T\le1\). Combining the same terminal/star count as above with the one additional arm-damaged terminal gives \(k\le3\). If \(E\ne\varnothing\) use \(L_0\ge1\) and (2) is at most \(3+1+1-4-1=0\); if empty \(k=0\) and the original bound already suffices. Thus \(d\) is rare in every upper case and \(D\) is rare by the original diameter forest.

[contacts]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/many-multiedge-trees-arbitrary-cuts-no-seam-2594/theorem.md
[low]: https://github.com/blakestone-x/math/blob/0e483b3feb08a1130ec27a7c69f192849550c73b/Erdos-132-convex-lattice/pin-circle-empty-middle-low-deficit-long-3281/coverage.md
[lower]: https://github.com/blakestone-x/math/blob/9b2b326eef2e5c7ca51b4967256e438a108e6b13/Erdos-132-convex-lattice/strict-lower-middle-original-pins-3307/theorem.md
[high]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/high-deficit-arbitrary-diameter-forests-2081/theorem.md
[switch]: https://github.com/blakestone-x/math/blob/818113bb49443cb7db46a6206d34c7f66371a22e/Erdos-132-convex-lattice/upper-one-original-switch-3306/theorem.md
[fullpin]: https://github.com/blakestone-x/math/blob/b3b3fa494240c942db63b8c51f4299213f12e99b/Erdos-132-convex-lattice/fully-marked-pins-upper-rebate-3291/theorem.md
[mixed]: https://github.com/blakestone-x/math/blob/437d1222e0a74ae36d6d35e9b30e85bbc75893b7/Erdos-132-convex-lattice/upper-mixed-long-path-closure-3313/theorem.md
[arm]: https://github.com/blakestone-x/math/blob/e4671b9d047539ac043439ebb384dd815d5b528c/Erdos-132-convex-lattice/upper-middle-one-missing-occupied-arm-3295/theorem.md
[strip]: https://github.com/blakestone-x/math/blob/244ab3cef88274b73ac4fbb503b54a8cba881598/Erdos-132-convex-lattice/upper-one-arm-pins-vacant-defects-3317/theorem.md
[pinarm]: https://github.com/blakestone-x/math/blob/17ae30e4d19efffc674c670db298780c34858dce/Erdos-132-convex-lattice/upper-one-occupied-arm-with-pins-3316/theorem.md
