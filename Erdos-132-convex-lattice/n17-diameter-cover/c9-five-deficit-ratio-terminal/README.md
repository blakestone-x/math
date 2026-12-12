# Exact N17 closure for diameter nine-cycles with five turn deficits

**Proposition.** An Erdős–Pach #132 counterexample of order 17 cannot contain a diameter nine-cycle with exactly five distinct turn deficits. The exact verifier rejects every one of the 1,392 necessary ranked words of the [five-deficit maximum-wing ledger](../c9-five-deficit-maximum-wing/README.md), including its twelve two-maximum words. It uses only bounded angular interval work and necessary distance-ratio and chord-order conditions. This is not an exclusion of those nine-cycle cores without the N17 distance-frequency hypotheses, or an exclusion of other deficit multiplicities.

Normalize the diameter to one. The five old levels are the boundary chord lengths \(\ell_a=2\sin(a/2)\) for the five strictly ranked deficits. By the strict convex offset-maxima theorem, the maximum offset-two chord and then the maximum offset-three chord give two distinct nonunit levels above all old levels. Thus the nine-core itself supplies the complete eight-distance palette. Write the seven nonunit virtual angles of this palette as \(a_0<a_1<a_2<a_3<a_4<U<V\), where a virtual angle \(t\) means squared distance \(S_t=2-2\cos t\). Here \(U,V\) are the virtual angles of the maximal offset-two and offset-three distances, respectively.

The [N17 palette ratio theorem](../n17-strict-distance-ratios.md) gives adjacent distance ratios at most two, because the seven nondiameters in an N17 counterexample each occur at least 18 times. Thus the level at index \(j=0,\ldots,6\) has distance at least \(2^{j-7}\), and consequently virtual angle \(t_j\ge2^{j-7}\) since \(2\sin(t_j/2)\le t_j\). When normalized by \(\pi\), \(\lfloor 7D/(22\cdot2^{7-j})\rfloor\) is a safe lower grid bound. The checker also removes a box if it certifies \(4\operatorname{upper}(S_{t_j})<\operatorname{lower}(S_{t_{j+1}})\) for any consecutive levels (taking the final diameter square to be one). The replay does **not** assume the earlier aperture bound \(a_4>\pi/5\).

## Two distinct chord functions

For each consecutive pair and triple of deficits in diameter-star order let the squared values of the three-edge and four-edge chords be
\[
\begin{aligned}
 F(a,b)&=3-2\cos a-2\cos b+2\cos(a+b),\\
 G(a,b,c)&=4-2(\cos a+\cos b+\cos c)
         +2\bigl(\cos(a+b)+\cos(b+c)-\cos(a+b+c)\bigr).
\end{aligned}
\]
The formula for \(G\) is the squared magnitude of the sum of four unit vectors with alternating directions and these three angular deficits. Equivalently,
\[
 G(a,b,c)=\ell_a^2+\ell_c^2+2\ell_a\ell_c\cos(b+(a+c)/2).
\]
Thus \(F\) gives convex offset three and \(G\) gives offset two. Do not replace \(G\) by \(F\).

On physical angles in \((0,\pi/3)\), \(F\) strictly decreases in each argument. The function \(G\) strictly increases in each endpoint and decreases in its middle. For example
\[
 \partial_a G=2\sin a+2\ell_c\cos(b+a+c/2)>2(1-\ell_c)\sin a>0,
\]
using \(b+c/2<\pi/2\); the same applies to \(c\). Also
\[
 G(a,b,c)-\ell_c^2
 =\ell_a\bigl(\ell_a+2\ell_c\cos(b+(a+c)/2)\bigr)
 >\ell_a^2(1-\ell_c)>0.
\]
By symmetry it exceeds the other endpoint square as well. These facts justify simultaneous monotone corner enclosures, by continuity also on closed box endpoints. They also require every \(G\) label to strictly exceed both endpoint ranks and be at most \(U\); in particular a maximum-deficit endpoint forces the label \(U\).

## Necessary finite label consistency

For each word the checker maintains a set of potential palette indices for every distinct unordered \(F\)-pair and each \(G\)-triple with its outer arguments sorted. Where the monotonicity directions give a strict coordinatewise dominance, the higher chord must have a strictly higher label. Each such inequality removes only unsupported indices. An \(F\)-pair strictly dominated as a value by another occurring pair cannot carry \(V\). The required maximal label \(V\) must occur on some \(F\), and \(U\) on some \(G\).

For any \(G\)-triple beginning at deficit index \(i\), at least one of its convex offset-three wings exceeds it by the offset extension theorem. The two wing pairs have indices \((i+4,i+5)\) and \((i+6,i+7)\) modulo nine, as in the ranked ledger. The checker retains a \(G\) label only if at least one wing could exceed it. If the other wing cannot even exceed the smallest possible \(G\) label, the remaining wing must exceed that lower label. These are necessary implications, including when a type repeats. No individual consistent assignment is assumed to exist just because its index survives this over-approximation.

## Exact enclosure and replay

Each box uses integer coordinates for normalized angles on denominator \(D=15\cdot2^{24}\), with \(0,1/3\) represented on the normalized grid. The exact multiplicity-weighted sum is \(\pi\). Bounds on this sum tighten each coordinate with outward rounding. The sine and cosine intervals use Machin's identity with rational arctangent brackets and Taylor arithmetic outward-rounded on scale \(2^{52}\), with remainder bounded by \(4^{42}/42!<2^{-52}\) for arguments in \([0,\pi]\). The functions' monotone corners are enclosed independently; even if two arguments have the same rank, treating occurrence endpoints independently only widens the bound.

Each chord label's square must intersect that chord's current interval. A singleton label allows inverse target tightening; an input coordinate can be tightened whenever beyond a trial threshold the chord lies entirely above all possible labels or below them. Approximations only propose some trial grid cuts, and an exact interval inequality certifies every accepted cut. The \(G\) coordinate trials use monotonicity directly. Closure is enclosed using all nine rotations of the alternating unit-vector sum; every angle prefix uses its complementary sum as well as its direct bounds.

Every split retains both closed halves. An inconclusive depth or work cap would make the verifier fail, not succeed. Replay with Python 3 and Node.js; the verifier regenerates the exact 651 ranked ledger and uses no ambient geometric census. The first five-deficit maximum-wing input is pinned at commit \(\texttt{e5e00dae3b6b2ff603c3e9a3dfeacaa6656c2c6d}\).

The native replay rejects all **1,392 words in 2,056 boxes**, at maximum depth 9 and at most 25 boxes for any word. The canonical word-list SHA-256 is `9273b549d74e992eeecc40c3f53987ae2ef38ba98849c930502e065408f71d20`. An optional corroborating run with the known high-aperture cap retained takes 1,924 boxes; the canonical result does not rely on that cap.
