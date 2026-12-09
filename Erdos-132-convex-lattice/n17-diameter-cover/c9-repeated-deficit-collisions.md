# The palette-collision phases of the repeated-deficit nine-cycle

**Proposition.** A seventeen-point Erdős–Pach counterexample cannot have a nine-cycle with repeated turn-deficit word \((\alpha,\beta,\beta)^3\), \(\alpha+2\beta=\pi/3\), whose cycle vertices determine fewer than seven distinct distances. At the two nonregular phases the stronger condition of at most eight distances alone allows at most one and three extra points, respectively. The regular phase is excluded by the prior exact nonagon proof. The continuum of phases with all seven core distances distinct is outside this packet.

Normalize the diameter to one. Put \(q=-e^{-i\beta}\) and \(\omega=e^{2\pi i/3}\). Starting from zero, take the ordered directed unit edge list
\[
 (1,q,q^2,\omega,\omega q,\omega q^2,\omega^2,\omega^2q,\omega^2q^2).
\]
It gives the canonical nine-cycle with the stated deficits. Write \(t=\tan(\beta/2)\in(0,2-\sqrt3)\), and \(\sigma=\sqrt3\). The seven polynomial numerators of the squared core distances, with common denominator \((1+t^2)^2\), are
\[
\begin{aligned}
 \ell_0&=(1+t^2)^2,&\ell_1&=4t^2(1+t^2),&
 \ell_2&=(3t^2-1)^2,\\
 \ell_3&=7t^4+6\sigma t^3-2\sigma t+1,&
 \ell_4&=3t^4+6\sigma t^3+12t^2-2\sigma t+1,\\
 \ell_5&=4t^2(t^2+2\sigma t+3),&
 \ell_6&=t^4+4\sigma t^3+10t^2-4\sigma t+1.
\end{aligned}
\]
These are obtained by summing the directed edge list and comparing every pair. The diameter level is \(\ell_0\).

For each pairwise difference take its norm over \(\mathbb Q(\sqrt3)\) and factor the resulting rational polynomial. In the overinclusive interval \(0<t<27/100\), the checker confirms exactly the following irreducible factors with roots, each having a single positive root there:
\[
 t^2-4t+1,\quad 3t^6-27t^4+33t^2-1,\quad
 9t^4-54t^2+1,\quad 25t^4-22t^2+1.
\]
The first is the excluded endpoint \(t=2-\sqrt3\) (\(\alpha=0\)). The second is the regular phase \(t=\tan(\pi/18)\), by the triple-angle tangent formula, and gives nine cocircular points, excluded by the [previous exact regular-nonagon proof, §3](https://github.com/blakestone-x/math/blob/403bc8f52d59e109fe4f2253490e0fa8fb961672/Erdos-132-convex-lattice/n17-diameter-cover/nine-circle-regular/README.md). The other two roots are
\[
 t_A=\frac{\sqrt{15}-2\sqrt3}{3},
 \qquad
 t_B=\frac{2\sqrt2-\sqrt3}{5}.
\]
There is exactly one collision at each nonregular phase. Direct coefficient factorization gives \(\ell_5=\ell_6\) at \(t_A\) via \(3t^2+4\sqrt3 t-1=0\), and \(\ell_2=\ell_5\) at \(t_B\) via \(5t^2+2\sqrt3 t-1=0\). The enclosing intervals certify that all other six classes are distinct. This also confirms these are actual label coincidences, not just roots of the conjugate field branch.

## Fixed-phase extensions with two possible new labels

The nine vertices in traversal order are \(A_0,\ldots,A_8\). The points with indices \(1,2,4,5,7,8\) lie on a common circle centered at the threefold rotation center, as checked exactly by the edge-list formulas. An additional point away from that center sees any one squared value on this circle at most twice. With six known core labels, there are at most two unknown labels globally, so at least two of the six circle incidences of an extra point are known. Therefore generate all intersections of two circles centered at these six anchors with squared radii from the six known values, allowing both signs. Include the threefold center separately.

The checker discards reconstructed copies of the core vertices using exact core distance classes and the sign of the oriented two-circle intersection. The known labels are exact classes, because the one algebraic coincidence at each phase was verified and all other classes are separated. The convex order of the core is the canonical odd star, with traversal index \(j\) at circular position \(4j\bmod9\); this gives the side of a chord for any other core vertex without a floating-point equality test.

Test reconstructed candidate boxes against all nine core references. Disjoint interval groups require distinct squared labels. Combining the candidate distances with the known core values, discard any box requiring more than eight groups or a distance above one. Merge the intervals from all remaining candidates with the known values. Choose the two possible novel palette slots from these intervals with repetition, retaining the six original known intervals. Repetition permits two actual values in one interval. An unknown label not used against the core can be replaced by an arbitrary pad slot for this necessary test.

For each proposed palette, select every assignment to a fixed three noncollinear core anchors and reconstruct its point by linear subtraction of squared-distance equations. Test all nine core distances. Merge overlapping point boxes; each merged cluster's squared width plus squared height is strictly below the smallest positive squared-label lower bound. Hence no such cluster can contain two distinct actual points of the same set, even when two palette slots were allowed to use the same interval. All interval arithmetic is outward on the \(2^{-190}\) grid.

| Exceptional phase | Candidate paths passing first checks | Disjoint label groups | Cap on extra points |
|---|---:|---:|---:|
| \(t_A\) | 19 | 7 | 1 |
| \(t_B\) | 43 | 11 | 3 |

Thus the exceptional nonregular shapes give at most ten or twelve points, respectively, not seventeen. No assertion about the generic seven-label phases is made here.

**Replay.** `python c9-repeated-deficit-collisions.py | diff -u c9-repeated-deficit-collisions-replay.txt -`, Python 3 with SymPy 1.14.
