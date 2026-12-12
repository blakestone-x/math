# Short middle symmetric arc: the balanced one-contact full-palette sector has at most fifteen points

**Theorem.** Let a planar set \(S\) have diameter one and at most eight distances. Suppose a degree-four diameter vertex \(O\) has four unit neighbors on a strict short arc of successive angular gaps \((a,b,a)\), \(0<b<a,\ \delta=2a+b<\pi/3\). If a true crossing has exactly one extreme contact and each endpoint reveals two novel length labels, with exactly one of them shared, then \(|S|\le15\). In particular none of the 293 angular profiles in this sector can occur at seventeen points. No diameter-cover assumption is needed once the specified crossing exists.

A true crossing is a diameter edge between two points off the star. A novel label is outside the four anchor chords and the diameter. The union of the endpoint lists in this balanced sector contains three novel labels, so the full eight-distance palette is observed. The [contactless balanced theorem](../d4-symmetric-short-middle-shared-one-two-plus-two-zero/README.md) and [double-contact balanced theorem](../d4-symmetric-short-middle-shared-one-two-plus-two-double/README.md) are distinct results.

## 1. Exact angular rows and directed support reconstruction

Use the [primary short-middle ledger](../d4-symmetric-short-middle/README.md#1-straight-angle-profiles) and its old labels \(b,a,g=a+b,\delta,1\), where \(1\) means the unit distance. Both endpoint lists are near-to-far. The balanced three-reveal profiles with one shared label split into **297, 293, 56** at contact counts zero, one, and two. This verifier checks that partition and covers the 293 one-contact rows.

In arc-midpoint coordinates put
\[
 A_0=(C,-T),\ A_1=(c,-s),\ A_2=(c,s),\ A_3=(C,T),\quad
 A=a+b/2,\ B=b/2,
\]
with \(C=\cos A,\ T=\sin A,\ c=\cos B,\ s=\sin B\) and \(u=\tan(A/2),v=\tan(B/2)\). The [directed phase cover](../d4-symmetric-short-middle-disjoint-two/README.md#2-covering-the-phase-domain-without-singular-omissions) applies on the closed rectangle \(1/12\le u\le9/32,\ 0\le v\le1/8\), with the strict angular and projected ratio conditions. The contact endpoint has two measured old radii, one the diameter and one nonunit. Their contraction gives \(\pi/3<2\delta\), so even \(u>1/8\) holds physically; the looser certified domain is harmless.

Both endpoints have exactly two old measured radii, and are reconstructed **independently** by the negative-projection two-circle formula, with the upper list reflected. A circle denominator not yet certifiably positive is retained for subdivision. If the two known slots are the inner ones with labels \((a,g)\), use the exact cancellation of the [shared-two one-contact geometry](../d4-symmetric-short-middle-shared-two-two-plus-three-one/README.md#1-angular-rows-and-transferred-radius-phase-reconstruction). In the lower endpoint frame, \(S_g-S_a=4Ts>0\) and the inner anchors have ordinates \(\mp s\), so the endpoint ordinate is exactly \(-T\) and its abscissa is \(c-\sqrt{S_a-(T-s)^2}\). This covers that singular limit without dividing by the small middle gap.

Check the two reconstructions' shared novel square, outside sectors, \(PQ=1\), and complete observed palette order. The radial signs are tested exactly as required by the projected angular row. Neither radial square can be unit and both are observed labels. When a proposed radial label is also a tag of that endpoint at anchor \(A_j\), impose the exact identity \(2X\cdot A_j=1\), since \(|X|^2=|X-A_j|^2\). Also impose the [opposite-contact rotor inequality](../diameter-degree-four-d6-one-contact-near-reveal.md#1-exact-rotor-pruning): if the endpoint opposite an extreme contact has an incidence at offset \(\sigma\) that is **at most** the chord at that offset, its near tag's angularized length must exceed \(\delta-\sigma\). The same positive cross term in the cited proof proves the condition for a tag below the chord as for equality. The two nontrivial offsets \(a,g\) give lower bounds \(g,a\) respectively.

The directed check leaves 287 rows geometrically empty. One row reaches an aperture-collapse bound, and five are enclosed in small phase rectangles and checked for possible extra points.

## 2. Row 649: aperture-collapse bound

At the sole boundary row, original near-to-far lists are
\[
 P:(n_1,g,n_3,\delta),\qquad Q:(b,n_2,n_3,1).
\]
The terminal cells certify \(\ell_b<10^{-4}\), \(\ell_{n_1}<10^{-3}\), \(S_a,S_g,S_{n_2},S_{n_3}\) in \(0.267949\pm0.005\), and \(S_\delta\) in \(1\pm0.005\). Here \(\ell_t=2\sin(t/2)\) and \(S_t=\ell_t^2\). The unit is also in the second band. All eight labels are already measured, so these are the only long bands and the only two short labels.

The row is covered by the [two-short tangent argument](../d4-symmetric-short-middle-shared-two-two-plus-three-one/README.md#2-the-unique-small-gap-boundary-row), which does not require that the endpoints share their near tag. Specifically, put \(D=P-A_0,\ W=Q-A_0,\ U=A_1-A_0,\ \ell=|D|=\ell_{n_1}\). Unit \(Q A_0\) and \(PQ\) imply \(|W|=1\) and \(D\cdot W=\ell^2/2\). The perpendicular component of \(D\) relative to \(W\) has magnitude at most \(\ell\), so \(|U|\le1\) gives
\[
 S_g-S_a=|D|^2-2D\cdot U\le 2\ell^2+2\ell|\det(W,U)|.
\]
The interval certificate verifies \(|\det(W,U)|<4/25\) and \(\sin a>1/3\). The displayed left side is \(>2b/3\) by \(S_t'=2\sin t\); the right side is \(<0.322\ell\). Hence \(\ell>2b>2\ell_b\).

Short adjacency defines equivalence classes because a two-step short path is below the smallest long distance. The two short labels have ratio greater than two, so each class contains at most three points by the [two-short-length class proof](../d4-symmetric-short-middle-requires-three/README.md#nearly-saturated-aperture-and-tiny-middle-gap). Representatives have only the two indicated long squared bands. The independent two-band Gram replay allows 28 local four-point labelings and prefix counts \(4,13,1,0\) at orders 3, 4, 5, 6. Thus there are at most five classes and at most fifteen points. There are exactly six directed terminal cells for this bound.

## 3. Five compact phase rectangles

The centers and caps on their complete-palette extensions are:

|Original row|Center of \((u,v)\), divided by \(10^8\)|Generated circle-intersection assignments|Upper bound on total points|
|---:|---:|---:|---:|
|1543|(17923907,4707842)|488|7|
|1630|(15838444,4613320)|428|8|
|1634|(19664199,5478229)|500|8|
|1640|(14608049,2412339)|368|7|
|1644|(15838444,1896272)|404|8|

Each half-width is \(5/10^8\). Reconstruct both endpoints over each whole rectangle, retain all eight squares, and generate all intersections of the measured-radius circles at every pair of unit anchors. Each new point is in this generation since every label is measured. Filter by the seven reference distances. In the upper-bound-seven rows every generator is excluded. In each upper-bound-eight row, the only assignments still needing a bound (six in each) lie in one certified coordinate box. Its squared diameter is below \(1/1000\), which is below all eight measured squares, so it permits at most one point. No exact coincident-generator identity or uniqueness of an exact phase solution is needed. The five rectangles take 23 terminal cells altogether.

## Replay

Place this directory beside `d4-symmetric-short-middle` and run `node verify.js | diff -u replay.txt -`. The primary verifier at commit `52f35278303633fb0e8fd339b1848404e2673ec0` is digest checked and replayed before importing its ledger and exact arithmetic. Its full three-reveal partition is also checked (see the closure synthesis), together with this sector's two-band integer Gram check, all 293 directed phase rows, and the five compact completions. There are **71,261** directed cells at maximum depth 49. A still unresolved rectangle or point generator hard-fails. All bounds are outward integers; no floating-point sampling or diameter-multiplicity cap is used.
