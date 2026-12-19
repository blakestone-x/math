# Six-mark distinct sums: a finite global search with contact-defined shapes

The limiting optimal six-mark diameter constant \(C_6\) is the minimum of the critical determinants over \(0\le s\le t\le1\), as established in [3975](../six-mark-volume-gap-and-diameter-bounds-3975/theorem.md). Here every shape and every candidate lattice up to the established cutoff can be tested using a fixed list of 2,900 primitive integer labels, and at a given lattice it suffices to test two-contact shape vertices. This is an exact reduction; it does not compute \(C_6\), prove the balanced shape optimal, or estimate the runtime of a full computation.

Write \(v=(0,s,t,1)\), \(S=\sum_i x_i\), and
\[
 N(x)=\tfrac12(\|x\|_1+|v\cdot x|+|(\mathbf1-v)\cdot x|).
\]
Admissibility is \(N(x)\ge1\) for every nonzero lattice vector. In a vector formed by adjoining \(-v\cdot x\) and \(-(\mathbf1-v)\cdot x\) to \(x\), positive and negative parts each sum in magnitude to \(N(x)\). Thus \(\|x\|_2\le\sqrt2 N(x)\). Also \(N(x)\le\|x\|_1\le2\|x\|_2\), since the weights lie in \([0,1]\).

## A uniform finite exterior guard

Use a size-reduced [LLL basis](https://pub.math.leidenuniv.nl/~lenstrahw/PUBLICATIONS/1982f/art.pdf) with parameter \(99/100\), written \(B=QR\) with \(R\) upper triangular and diagonal \(r_i>0\). This is the ordinary geometric reduced-basis existence theorem, with bitsize and efficiency not needed. We have \(|R_{ij}|\le r_i/2\) for \(j>i\) and \(r_{i+1}^2\ge(37/50)r_i^2\). Admissibility gives \(r_1\ge1/2\), so each \(r_i\) is at least the corresponding entry in
\(\ell=(500,430,370,318)/1000\). Orient the basis positively by a column sign change if necessary, which preserves these conditions. Existence of this chart suffices: its guard only needs the listed rational lower and size bounds. This is an extension of the exterior-guard approach in dimension three used in [3971](../five-mark-effective-onset-and-finite-validity-3971/theorem.md).

If \(N(Bz)\le1\), then \(\|Rz\|_2\le\sqrt2\), and backward substitution gives \(|z_i|\le\sqrt2/\ell_i+\frac12\sum_{j>i}|z_j|\). Using \(\sqrt2<283/200\), integer rounding gives limits \((10,7,5,4)\). More strongly, \(|(Rz)_i|\ge r_i\max(2|z_i|-\sum_{j>i}|z_j|,0)/2\), so such a vector must satisfy
\[
 \sum_i (1000\ell_i)^2\,\max(2|z_i|-\textstyle\sum_{j>i}|z_j|,0)^2
    \le 8{,}000{,}000.
\]
It suffices to keep primitive \(z\) up to sign: every nonprimitive vector is a multiple of one, homogeneity gives safety once the primitive label is safe, and a nonprimitive label cannot be a contact in an admissible lattice. The box contains 15,592 pairs up to sign, reduced to 3,138 by the integer inequality and then to 2,900 by primitivity. The accompanying exact integer checker reproduces all counts. Labels discarded as nonprimitive do not yield additional constraints even when testing a candidate not known admissible.

The determinant upper bound \(3/25\) contains the known witness [4002](../six-mark-contact-shear-balanced-upper-bound-4002/theorem.md). Together with the rational positive lower bounds on the \(r_i\), it bounds each \(r_i\) above and hence bounds every entry of \(R\). Keep the lower bounds, size bounds, determinant cutoff and \(Q\in SO(4)\); this region is compact and covers an allowed basis of every admissible lattice below the cutoff. Within it the finite label tests are equivalent to full admissibility.

## Two active lines suffice

Since \(|p|+|S-p|=2\max(|S|/2,|p-S/2|)\), put \(T=1-\|x\|_1/2\). If \(|S|/2\ge T\) there is no constraint from \(x\). Otherwise the forbidden weights are precisely the open strip
\[
 |x_2s+x_3t+x_4-S/2|<T.
\]
A zero normal imposes either no restriction or forbids the whole triangle, without creating an active line of a nonempty component. The strip signs cannot change on a connected feasible set since \(T>0\). Conversely the intersection of the shape triangle with any chosen collection of strip-complement halfplanes is convex. The nonempty connected components are consequently compact convex polygons, allowing segments and points. At a vertex, two independent constraint normals must be active: if the active normals did not span the plane, a sufficiently short motion in both directions perpendicular to them would remain feasible, contradicting extremality. Thus for any admissible candidate lattice, some shape of the same determinant is a triangle vertex, an edge/contact intersection, or an intersection of two contact lines with independent normals. This does not mean that all optimal shapes are isolated.

In a chosen chart, two independent rational expressions in \(B\) fix the two weights by Cramer's rule (split on the sign of the nonzero denominator). The absolute values are finite polynomial cases; the gauge can also be represented using at most 64 signed expressions. The admissibility and determinant constraints are therefore finite rational polynomial sign conditions, with or without eliminating the two shape coordinates first. By real quantifier elimination one can return the least feasible determinant as a real algebraic number and an optimizing sample. A separate run can retain the two weights and project the optimum set to determine all optimizing shapes. The minimum exists by the original compact, nonempty closed chart; individual Cramer charts need not be closed. This gives a certificate route, not a completed quantifier-elimination run. Compare [Betke and Henk](https://arxiv.org/abs/math/9909172) for a different fixed-body algorithm in dimension three; no analogous efficiency is asserted here.

Independent cold audit checked the global chart, the integer pruning including primitive representatives, and the active-line argument. Run `node check.cjs` for the finite arithmetic.
