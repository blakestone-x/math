# AP4: no noncontact (one, two) old-hit crossing at seventeen points

**Proposition.** In a seventeen-point AP4 degree-four candidate, a true crossing with both endpoints noncontacting the anchors cannot have one old nonunit anchor hit at one endpoint and two at the other. This is an exact exclusion of its seven-reference crossing geometry, using no extension-point check.

Normalize the diameter to one and the anchor angles to \(-3u,-u,u,3u\), \(0<u<\pi/18\). Use the old nonunit squared labels \(S_j=4\sin^2(ju)\). Let \(P\) have one old arc hit, and \(Q\) have two. The remaining incidences give three novel values for \(P\) and two for \(Q\), all distinct within their increasing near-to-far lists. There are at most four novel values globally, so at least one novel value is shared by the two lists.

For the two old \(Q\) hits use the [five eligible profiles](five-old-hit-profiles.md). For the single old \(P\) hit use any \(S_1,S_2,S_3\) at slot zero or one, either \(S_2,S_3\) at slot two, or only \(S_3\) at slot three. The same old-hit lemma proves those single-slot restrictions. Choose one of the other three slots of \(P\) and one of the two novel slots of \(Q\) to carry the shared novel value. If the old \(P\) label is also old at \(Q\), then the old label and this novel value must have the same order in the two lists. In that case any equal-gap placement for those two shared labels is already forbidden by [the reflection proofs](../ap4-reflected/ap4-double-shift.md). Do not assume that the selected novel value is the only shared novel value.

These necessary choices leave \(35,31,26,26,24\) rows for the five \(Q\) profiles, respectively; the total is 142. Every possible crossing in this scope is covered even if it is represented more than once.

## Double norm

Reflect \(Q\) to \(Q'\) through the central anchor bisector so both endpoint lists have the same near-to-far anchor order. Use \(t=\tan(u/2)\in(0,9/100)\). For two assigned squared incidences \(L_1,L_2\) at slots \(i<j\), rotate to midpoint angle \(m=(i+j-3)u\), write \(\delta=(j-i)u\), and recover
\[
 Y=(L_1-L_2)/(4\sin\delta),\qquad
 X=\cos\delta-\sqrt{L_1-(Y+\sin\delta)^2}.
\]
The negative-root branch is necessary for an endpoint beyond its near ray and of radius less than one. Rotate back by \(m\). Apply this to \(Q'\)'s two old hits, then compute its designated shared novel squared value in the resulting first quadratic phase algebra over \(\mathbb Q(t)\). Apply the same distance-to-two-anchors calculation to \(P\), whose two assigned squared incidences are its one old label and this chosen shared novel value.

Use the [same double norm as the zero-two proof](ap4-noncontact-zero-two.md#double-norm-in-one-phase-variable). In brief, with first radical \(z^2=H(t)\) encoding \(Q'\), write \(P=p+vw\), where \(p\) is in the first algebra, the vector \(v\) is the negative midpoint unit axis, and \(w^2=G\) lies in the first algebra. The necessary equation \(|P-Q|^2=1\), with \(Q\) reflected back, becomes \(a+bw=0\); the first norm is \(a^2-Gb^2=e+fz\), and the second norm is \(e^2-Hf^2=0\). The rational phase denominators come from \(1+t^2\) and the strictly nonzero midpoint sines. The checker forms all 142 nonzero eliminants, removes only harmless factors \(t,1\pm t,1+t^2\), and isolates every real phase row in the overinclusive interval. The largest eliminant degree is 88.

## Exact physical-root test

For each root, use its rational isolating interval of width at most \(10^{-35}\) and outward rounding on the binary grid \(2^{-150}\mathbb Z\). Recompute both physical circle branches by the negative-root formula, without using either sign selected by the eliminant. The checker uses only necessary tests of the original geometry. In particular the chosen \(P\) squared assignments must occur in strictly increasing order, and the physical \(P\) radicand must be nonnegative. No radius palette equality or extension-point condition is used to discard any row.

| Certified rejection | Phase rows |
|---|---:|
| Short-arc bound | 3 |
| Not both noncontacting | 8 |
| Selected old/novel order not increasing | 24 |
| Negative \(P\) radicand | 11 |
| Incorrect outer rays | 86 |
| Physical square-root branches do not give a unit crossing | 67 |
| **Total, with no survivor** | **199** |

Together with the prior counts, any remaining both-noncontact AP4 true crossing in the seventeen-point problem must have old-hit counts \((1,1)\). This does not exclude contacts, the full AP4 regime, or the full seventeen-point problem.

**Replay.** `python ap4-noncontact-one-two.py | diff -u ap4-noncontact-one-two-replay.txt -`, Python 3 with SymPy 1.14. An optional profile index \(0,\dots,4\) runs that \(Q\) profile alone; option `-1` runs profiles 1 through 4.
