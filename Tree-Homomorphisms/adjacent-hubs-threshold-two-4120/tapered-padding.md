# Tapered padding for the adjacent-hub threshold obstruction

**Theorem.** For every sufficiently large odd \(m\), the universal tree-to-even-path threshold \(N(m)\) satisfies
\[
 N(m)\ge 2m-4\sqrt m-O(1).
\]
In particular this sharpens the quantitative remainder in [the adjacent-hub lower bound](theorem.md). It neither identifies the optimal second-order constant nor proves a linear upper bound.

Use the tree, edge count \(E=4n+1\), integer vertex/edge increments \(v_i,e_i\) in units \(1/D\) with \(D=8a-4\), and two-step minima from 4120. Their arm contributions cancel at adjacent hub images. The remaining unpadded increment from the hub vertices and their joining edge is \(2-4t\) in integer units on either interior edge \(i=2j\) with \(t=a-j\), or \(i=2j+1<2a-1\) with \(t=a-j-1\). It is zero on the final edge and outside the block.

Set \(p_i=2(a-\lceil i/2\rceil)\) for edge indices \(0\le i<2a\), with \(p_i=0\) beyond. Replace uniform padding by \(p_i/(Dn)\). The \(p_i\) are nonincreasing; if a hub maps to \(i\), its \(n\) arms have total first-step padding at least \(p_i/D\), also true outside the block by \(p_i=0\). On even edge \(2j\) the two hub minima \(p_i+p_{i+1}=4t-2\) cancel the exact decrement. For an interior odd edge they sum to \(4t\), which suffices. The boundary edges do not incur any deficit. Accordingly the end perturbation is nonnegative for every homomorphism. Each end adds padding of \(\sum_i p_i/(Dn)=2a^2/(Dn)\).

Reflect to the disjoint other end and scale by \(E/(E+1)\) as in 4120. The dual objective is strictly below \(m\) when
\[
 \frac{a}{2a-1}+\frac{4a^2}{Dn}<\frac mE .
\]
Put \(s=\sqrt m\), \(a=\lfloor s/2\rfloor=s/2+\delta\) with \(-1<\delta\le0\), and \(n=\lfloor(2m-4s-2)/4\rfloor\). The two terms on the left are
\[
 \frac12+\frac1{2s}+\frac{1/2-\delta}{s^2}+O(s^{-3}),\qquad
 \frac1{2s}+\frac{\delta+3/2}{s^2}+O(s^{-3}),
\]
respectively; the remainders are uniform in the bounded rounding errors. Since \(E\le 2m-4s-1\), the right side is at least
\[
 \frac m{2m-4s-1}=\frac12+\frac1s+\frac{9}{4s^2}+O(s^{-3}),
\]
which strictly exceeds the left side for large \(m\). Apply [Behague–Crudele–Noel–Simbaqueba, Lemma 2.12](https://arxiv.org/html/2305.16542v2) to this nonnegative dual certificate. The witnessed edge count is \(E=2m-4\sqrt m+O(1)\), proving the bound.

Both the raw hub decrement and the taper were independently checked. This continuation does not depend on numerical optimization or an asymptotic hypothesis about the rounding terms.
