# N17 exclusion of the nonpalindromic C9 multiplicity pattern (4,2,2,1)

**Proposition.** An Erdős–Pach #132 counterexample of order 17 cannot contain a diameter nine-cycle with four distinct turn deficits of multiplicities \((4,2,2,1)\) for which the eight-letter internal word cut at the singleton is not a palindrome. This closes the nonpalindromic scope of the [earlier finite-phase theorem](../c9-four-deficit-four-two-two-nonpalindromic-finite/README.md). None of its finite algebraic systems need to be solved. The six palindromic forms are **not** treated by this verifier.

## Complete ranked palette charts

Write the eight-letter word after the singleton using \(A^4B^2C^2\). Reversal and interchange of \(B,C\) give 108 nonpalindromic canonical forms. For each form append the singleton \(D\), enumerate every bijection from \(A,B,C,D\) to the four increasing ranks, and then take the least cyclic rotation or reversal of the ranked nine-word. This is a complete change of conventions: every physical word, after cutting at the singleton, appears in one of the first orbits, and all possible orderings of its distinct angles are enumerated even if the chosen representative interchanges \(B,C\). Dihedral normalization then gives exactly 2,448 distinct ranked words.

Normalize diameter one. The four old virtual angles are the strictly ordered turn deficits \(a_0<a_1<a_2<a_3\), with squared length \(S_t=2-2\cos t\) at virtual angle \(t\). The odd-star offset-maxima theorem gives two additional levels in order, \(a_3<U<V<\pi/3\): \(U\) is the maximal convex offset-two level, and \(V\) the maximal offset-three level. In the N17 problem there are exactly eight ambient levels, because the seven nondiameters are common and the known 17-point lower bound is eight distances. The third novel virtual angle \(X\) therefore has exactly seven possible insertion gaps in the ordered list \((a_0,a_1,a_2,a_3,U,V)\), below the fixed diameter. **It is not required that \(X\) occur on the nine-cycle.** The chart putting \(X\) above \(V\), for example, describes a level attained only outside the cycle. This gives 17,136 complete ordered charts.

For each chart use the [universal N17 distance ratios](../n17-strict-distance-ratios.md). Consecutive lengths have ratio at most 2; a certified gap \(4\operatorname{upper}(S_t)<\operatorname{lower}(S_{t'})\) for consecutive levels discards a box. Each virtual angle at zero-based level index \(j\) is at least \(2^{j-7}\) radians since it is at least its length. A rational normalized grid lower bound uses \(\pi<22/7\). The aperture input is only that the deficits lie in \((0,\pi/3)\) with multiplicity-weighted sum \(\pi\). No stronger aperture assumption is used.

## Chord and wing bounds

With star consecutive pair or triple incidences, the squared three- and four-edge chord values are
\[
\begin{aligned}
F(a,b)&=3-2\cos a-2\cos b+2\cos(a+b),\\
G(a,b,c)&=4-2(\cos a+\cos b+\cos c)
   +2(\cos(a+b)+\cos(b+c)-\cos(a+b+c)).
\end{aligned}
\]
They are the convex offset-three and offset-two chords respectively. The [maximum-wing argument](../c9-five-deficit-maximum-wing/README.md) proves that \(F\) strictly decreases with both arguments, while \(G\) increases with both outer arguments and decreases in its middle. It also gives \(G>S_a,S_c\) and, for the triple beginning at index \(i\), at least one strictly larger \(F\) wing at \((i+4,i+5)\) or \((i+6,i+7)\), with indices modulo nine.

For each word and chart the code keeps a finite superset of possible palette indices for each distinct pair and triple value. Initially \(F\) is bounded above by \(V\), and \(G\) is strictly above both endpoint ranks and bounded above by \(U\). Strict coordinatewise comparisons give strict chord-order constraints. Wing comparisons remove indices that cannot be exceeded on either wing; if one wing cannot exceed even the triple's smallest possible index, the other must do so. There must be at least one \(F\) type assigned \(V\) and at least one \(G\) type assigned \(U\). These tests are only necessary constraints and so can be propagated without enumerating exact label assignments.

The chart then uses the exact integer angle-box method of the [five-deficit C9 verifier](../c9-five-deficit-ratio-terminal/README.md). It encloses chord values at simultaneous monotone corners. If the same rank appears in both slots, treating those occurrences independently can only widen the bound. It intersects every possible label with the corresponding squared-value interval, propagates the exact weighted angle sum with outward rounding, and encloses star closure at all nine rotations using each angle prefix and its complement. The angular grid is \(D=15\cdot2^{24}\). Trigonometric values are outward-rounded integers at scale \(2^{52}\) using a Machin bracket for \(\pi\) and Taylor remainder \(4^{42}/42!<2^{-52}\). Any approximate inverse value is only a candidate cut; every accepted cut is justified by an exact interval inequality.

Both closed halves of each split are retained. If the 90-box or depth-16 cap were to leave a chart unresolved, the script would fail the terminal assertion. The complete native replay instead rejects **all 17,136 charts in 17,700 boxes**, with no unresolved chart. Run the companion file with standard-library Python 3 and compare with the receipt.

The maximum on any chart was 19 boxes and depth six. The named and ranked word digests are respectively `2f73d71483a92fdde358355b797d861464a6900392f39cf04694f2b8a5d95099` and `3b12b80c024d231bd551eb0fb07c07a9c14115d0baa3ce4909885631a1ef6297`.
