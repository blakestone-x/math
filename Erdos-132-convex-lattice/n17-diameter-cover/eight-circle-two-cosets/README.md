# Eight cocircular points: the two-square and two-pentagon coset cases

**Proposition.** Let a planar set determine at most eight distinct positive distances, and let B be eight points on one circle. Suppose the normalized angle set A of B occupies exactly two cosets of the stabilizer H of \(A-A\). If \(|H|=4\), there are at most six additional points off the circle. If \(|H|=5\), only the center can be off the circle.

In particular neither eight-circle case occurs in a seventeen-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/132). The standard diameter and pair count restrict such a counterexample to at most eight distances. The [prior nine-circle obstruction](../nine-circle-bound.md) means that eight anchors would then need nine additional off-circle points. This proposition is independent of the diameter-cover condition; it does not address the other eight-circle stabilizers.

## 1. Gauges, old squares, and the minimum number of old incidences

Work on the unit circle. Put \(h=|H|\) and \(\gamma=2\pi/h\). Complete each occupied coset to a full regular h-gon. After rotation and, if necessary, reflection, the full angular lists are
\[
             j\gamma,\quad \theta+j\gamma \quad(0\le j<h),\qquad 0<\theta<\pi/h.
\]
The endpoint \(\theta=0\) would coincide the cosets. At \(\theta=\pi/h\) their difference cosets instead form the entire subgroup of order \(2h\): the subgroup differences and all mixed differences occur among the actual anchors by the pigeonhole arguments below. This would contradict \(|H|=h\).

- For \(h=4\) both cosets are full squares. Their difference set is the union of H and its shifts by \(\pm\theta\), with twelve distinct differences including both zero and the antipodal element. The eleven nonzero differences therefore give six distinct physical squared chord lengths.
- For \(h=5\) the occupation sizes are \(5+3\) or \(4+4\). Within the larger occupation (at least four), every difference of the pentagon occurs: it intersects every translate because it occupies more than half the coset. Every mixed difference likewise occurs: the two occupied subsets in coset coordinates have total size eight, so every translate of one meets the other. The three distinct difference cosets give fifteen differences including zero but not the antipodal difference when \(0<\theta<\pi/5\). Thus there are seven physical old squared lengths, all present among the actual eight anchors.

A noncentral point P off the circle sees each distance to at most two of the circle anchors (two distinct circles meet at most twice). The maximum number of new values is two for the squares and one for the pentagons. P therefore has at least four or six old incidences among the eight anchors, respectively. In the pentagon case we use only the weaker necessary condition of six old incidences among the **full ten vertices**, regardless of which two vertices are absent. It is legitimate to give up this extra information because the one-point exclusion still closes the case.

## 2. One-point reconstruction with an exact variable phase

Let \(e=\exp(2\pi i/h)\) and \(Y=\exp(i\theta)\). Write an anchor's complex coordinate and its conjugate as \(a_i/Y,b_i/Y\). These scaled polynomials are \((a_i,b_i)=(Ye^j,Ye^{-j})\) or \((Y^2e^j,e^{-j})\). Write the old squared lengths as \(W_u/Y\). In order their scaled polynomials are
\[
  Y(2-e^j-e^{-j})\quad(1\le j\le\lfloor h/2\rfloor),
  \qquad
  2Y-e^jY^2-e^{-j}\quad(0\le j<h).
\]
These lists are exactly the chord formulas from Section 1.

Choose the first three of four or six purported old incidences in the sorted list of the full anchors, and write their indices \(i<j<k\) and their respective old squares \(W_u/Y,W_v/Y,W_w/Y\), allowing repeats. For candidate complex coordinates \(x,y=\overline{x}\), subtracting the squared distance at j from that at i gives
\[
        (b_j-b_i)x+(a_j-a_i)y=W_u-W_v
\]
and likewise for k. These equations reconstruct a unique point by Cramer numerators \(P,Q\) and common denominator \(\Delta\), with \(x=P/\Delta,\ y=Q/\Delta\). The determinant is nonzero at any admissible phase because three distinct points on a circle are noncollinear. Check also the absolute condition at i, namely
\[
 (YP-a_i\Delta)(YQ-b_i\Delta)-YW_u\Delta^2=0 .
\]
An additional old incidence \(\ell\mapsto W_s/Y\) gives
\[
     (b_\ell-b_i)P+(a_\ell-a_i)Q-(W_u-W_s)\Delta=0.
\]
For a fixed initial triple the check branches over positions and old values for enough further old incidences, in increasing anchor order. All possible true rows occur: if there are at least m old incidences (\(m=4\) or 6), take any m in order, and there are enough anchors after k for the three chosen first. The \(\binom73=35\) possible initial triples give 7,560 and 12,005 initial assignments, respectively.

All equations are exact polynomials in \(\mathbb Q(e)[Y]\), with integer coordinates in a cyclotomic power basis and fraction-free gcd operations. At each assignment a constant gcd is impossible. In a nonzero gcd remove factors in common with \(Y^d-1\) for \(1\le d\le2h\), which have no roots on the open angular arc \(0<\arg Y<\pi/h\). Powers of Y are immaterial, since \(Y\ne0\). Also remove common factors with \(\Delta\), \(PQ-\Delta^2\), and \(\gcd(P,Q)\): these correspond to a singular reconstruction, a point on the unit circle, or the center, respectively. An assignment whose reconstruction is identically singular, on the circle, or at the center is discarded outright. We are proving a restriction on additional **noncentral off-circle** points; the center is allowed separately in every bound.

For the pentagons no noncentral off-circle profiles survive the requirement of six old incidences, proving that part of the proposition. The squares have finite exceptional phases left, all covered in Sections 3–4.

| Full anchor configuration | Initial rows | Identically forbidden profile | Constant first constraint | Excluded by initial phase/position factors | To extra-old-hit test | Residual equations after extra hits | Generic (identically zero) residue |
|---|---:|---:|---:|---:|---:|---:|---:|
| Two squares | 7,560 | 430 | 20 | 1,055 | 6,055 | 1,528 | 0 |
| Two pentagons | 12,005 | 585 | 20 | 1,225 | 10,175 | 0 | 0 |

Residual equations count an initial triple assignment paired with one of its distinct surviving phase polynomials; they are not counts of distinct geometric points.

## 3. Real phases and palette in the square case

Here \(e=i\), and write \(Y=(1+iT)/(1-iT)\) with \(T=\tan(\theta/2)\). Then
\[
                 0<T<\tan(\pi/8)=\sqrt2-1<5/12.
\]
For every candidate phase polynomial in Y, substitute the displayed rational expression, clear its nonzero denominator, and take the gcd of the real and imaginary integer polynomials in T. A real phase must be a root of this rational polynomial. For a further safe arc prefilter, use \(T=5U/(12(1+U))\), \(U>0\). After clearing denominators, if all nonzero real coefficients have the same sign, there is no root on the enlarged arc. This is only a necessary test; cases that are not excluded remain even if there is no real phase. There are 292 residual equations after this prefilter.

Next verify the two-new-value budget to the eight square anchors. For each of the five anchors not assigned in the initial triple, a genuine extension either has an old value there, repeats the value of a previously chosen new representative, or starts a new representative if fewer than two have been chosen. Equality of the squared distances to anchors j and \(\ell\) is the polynomial equation
\[
       (b_j-b_\ell)P+(a_j-a_\ell)Q=0.
\]
Thus all three branches are checked by the same gcd and real-phase test, with no equation when starting a new representative. Allowing a representative that happens to equal an old value is harmless; the enumeration is exhaustive for actual assignments. This gives 172 surviving initial-assignment/phase rows and still no generic phase.

## 4. Exact simultaneous packing at each exceptional phase

The real phase polynomials from the remaining rows are made squarefree and split by overlapping gcds until their root sets form pairwise-coprime **phase atoms**. This is elementary greatest-common-divisor refinement, not an assumption of irreducibility or a numerical root enumeration. At each possible real phase the unique containing atom lists every rational-function profile whose real phase polynomial is divisible by that atom. An atom may still list complex roots or roots outside the required arc; leaving them in is an overcount. Two coordinate profiles are identified only if their cross-multiplied equalities for both coordinates, after Cayley substitution, hold modulo the **whole** atom. This identifies exact duplicates at every actual phase in the atom, never just at an arbitrary conjugate. The resulting list has 24 atoms.

Always add the center as a possible point. In eighteen atoms this gives at most five candidates, sufficient without any packing test. The six larger pools are handled by exact squared-distance packing:

For every anchor incidence and pair of candidate points compute the squared distance as a ratio of Gaussian coefficient polynomials in Y. Include the six old values separately. For any two length representatives cross-multiply their denominators, apply the Cayley substitution, and take the gcd of the two real/imaginary polynomials with the atom. If the gcd is constant, the lengths differ at all real roots of the atom. If it equals the atom up to a scalar, the lengths agree on all of them. An intermediate gcd would split the atom into its two coprime factors and restart. This prevents assuming that a nonzero remainder implies inequality at every root of an arbitrary reducible polynomial. No such further split was needed in this audit.

Finally branch over subsets of each pool, rejecting equal-position pairs and any subset using more than two distinct new squared lengths across both its distances to the eight anchors and its mutual distances. For every real phase, all selected points in any actual extension occur in one pool, and all its equalities are classified correctly there. The six larger pools give:

| Phase atom polynomial | Pool including center | Largest subset admitted |
|---|---:|---:|
| \(3T-1\) | 13 | 6 |
| \(T^2-4T+1\) | 13 | 3 |
| \(T^4+2T^3-6T^2-2T+1\) | 17 | 2 |
| \(3T^4+6T^3+2T^2+2T-1\) | 9 | 1 |
| \(T^4-10T^2+1\) | 9 | 2 |
| \(T^4-4T^3-6T^2-4T+1\) | 9 | 1 |

The largest possible off-circle set is therefore at most six; phases outside the finite list allow at most the center. The conclusion does not assert that any phase realizes a seventeen-point extension.

## Replay

Run erdos132-n17-eight-cocircular-two-square.js and erdos132-n17-eight-cocircular-two-pentagon.js using Node.js 16 or later, without dependencies. The corresponding replay text files are exact outputs. Root counts, phase membership, coordinate equality, and packing comparisons use exact BigInt arithmetic; no residue-field inference, sampling over real angles, or approximate phase root detection is used.
