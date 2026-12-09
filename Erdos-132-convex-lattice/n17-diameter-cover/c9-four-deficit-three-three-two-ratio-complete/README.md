# No diameter nine-cycle of turn type (3,3,2,1) in the seventeen-point residual

**Theorem.** In the seventeen-point Erdős–Pach #132 residual, no diameter nine-cycle has four distinct positive turn deficits with multiplicities \((3,3,2,1)\). The hypotheses are the residual's eight-distance palette and its frequency-based ratio bound. This is not a size-independent exclusion. It discharges this entire multiplicity class, without solving the algebraic systems of the [size-independent finite reduction](../c9-four-deficit-three-three-two-finite/README.md).

## All words and palette positions

Normalize the diameter to one. A diameter nine-cycle has the odd star order: its unit edges turn by \(\pi-a_i\), where the positive deficits \(a_i<\pi/3\) sum to \(\pi\). The deficit \(a\) gives the convex boundary chord of squared length \(S(a)=2-2\cos a\); writing the four distinct deficits in increasing order gives four increasing nonunit palette levels.

Cut at the singleton to enumerate the eight internal letters \(\texttt{AAABBBCC}\). There are \(8!/(3!3!2!)=560\) words. Reversal and exchanging the tripled letters generate a group of order four. Neither acts alone with a fixed word; their product fixes 32 words, since the two \(\texttt{C}\)'s occupy one of four mirrored pairs and the other three pairs each have two orientations. Hence there are 148 representatives. Append the singleton, realize every assignment of the four numeric ranks, then reduce up to dihedral symmetry. This gives 3,360 words. Independently, the singleton and doubled ranks have \(4\cdot3\) placements, and after cutting a ranked word at its unique singleton there are \(560/2\) reversal orbits. This explains the same count and why no palindromic exception exists.

By the [strict convex offset maxima](../diameter-odd-trunk-offset-maxima.md), the largest convex offset-two and offset-three chords give two more distinct levels above every boundary chord and below the diameter. Write their virtual angles as \(U<V\), so lengths are again measured by \(\sqrt{S(t)}\). The six known nonunit levels have fixed ordering
\[
a_0<a_1<a_2<a_3<U<V.
\]
There are exactly seven nonunit ambient levels; insert the one additional virtual angle \(X\) into each of the seven gaps of this ordered list. In particular \(X\) need not occur on the nine-cycle. Enumerating all gaps, not just those spanned by known cycle chords, gives \(3,360\cdot7=23,520\) charts and covers every eight-distance candidate.

The [universal seventeen-point distance-ratio theorem](../c7-five-deficit-ratio-complete/README.md#a-universal-distance-ratio-obstruction-at-seventeen-points) bounds the ratio of consecutive lengths by two and so bounds that of consecutive squared lengths by four. It implies the zero-based \(j\)-th nonunit length is at least \(2^{j-7}\), by stepping backwards from the diameter; its virtual angle is at least this large because \(2\sin(t/2)\le t\). No claim about this ratio for smaller point sets is used.

## Exact constraints inside a chart

Let \(F(a,b)\) and \(G(a,b,c)\) be squares of the three- and four-edge star chords, respectively. They are the convex offset-three and offset-two chords. The explicit equations are
\[
\begin{aligned}
F(a,b)&=3-2\cos a-2\cos b+2\cos(a+b),\\
G(a,b,c)&=4-2\cos a-2\cos b-2\cos c+
2\cos(a+b)+2\cos(b+c)-2\cos(a+b+c).
\end{aligned}
\]
The [maximum-wing lemma](../c9-five-deficit-maximum-wing/README.md) gives strict monotonicity of \(F\) decreasing in both variables and \(G\) increasing in its endpoints and decreasing in its middle, as well as \(G(a,b,c)>S(a),S(c)\). Its geometric wing proof additionally says that for a triple beginning at index \(i\), at least one three-edge chord with deficits \((i+4,i+5)\), \((i+6,i+7)\), with indices modulo nine, is strictly longer. These monotonicities and wing comparisons hold for the chord formulas independently of the five-deficit label count discussed in that prior note.

For every occurring pair or triple type the verifier maintains possible indices for the square in the seven-level palette. An \(F\)-index is at most \(V\)'s index; a \(G\)-index is at most \(U\)'s and exceeds both endpoint indices. A coordinatewise strict monotonicity comparison cannot assign equal labels. A wing comparison must have at least one viable strictly larger \(F\)-index; if one wing cannot exceed the smallest viable \(G\)-index then the other must exceed it. At least one \(F\)-type attains \(V\) and at least one \(G\)-type attains \(U\). Every filter only removes impossible choices; tying two occurrences of a single rank is not needed to establish enclosing monotone corners.

Angles are scaled by \(\pi/D\), \(D=15\cdot2^{24}\). A box encloses the seven palette angles. Initial lower bounds use the preceding \(2^{j-7}\) bound and \(\pi<22/7\), rounded outward; all upper bounds are \(D/3\). The code propagates increasing palette order, the sum of turn deficits with multiplicities, the consecutive squared ratio, and intersections of chord enclosures with allowed levels. Signed coordinates of each unit edge are enclosed by the sine and cosine of its deficit prefix; the complementary prefix further bounds it using the exact total \(\pi\). The horizontal and vertical closure sums must each contain zero in every cycle rotation. Interval trigonometry uses Machin's identity and rational alternating arctangent sums to bracket \(\pi\), then Taylor sums through degree 41 with scaled outward rounding and a remainder \(4^{42}/42!<2^{-52}\). Any floating-point inverse evaluation merely suggests a cut, and the cut is accepted only after an outward-certified comparison. A branch retains both closed halves; a timeout in box count, depth or grid width asserts rather than authorizing exclusion.

## Replay

Run the standalone standard-library checker in this directory:

    python3 verify.py | diff -u replay.txt -

It excludes all 23,520 charts. The seven gap totals are \(3,364,\ 3,364,\ 3,384,\ 3,468,\ 4,130,\ 3,516,\ 3,364\), totaling 24,590 exact boxes. The maximum chart visits 35 boxes and reaches depth nine. The two independent word counts are checked in the program and the ordering digests are in the receipt. No other multiplicity class, no other residual size, and no full #132 result is asserted.
