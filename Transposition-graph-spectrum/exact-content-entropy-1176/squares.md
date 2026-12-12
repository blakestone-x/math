# An arithmetic edge for a prescribed number of distinct squares

Let \(A_f(n)\) count partitions of \(n\) into exactly \(f\) distinct
positive squares, \(W_f=\sum_{i=1}^f i^2\), and \(\Delta=n-W_f\).
This is the all-one-cycle sector of [A217605](https://oeis.org/A217605):
each fixed label contributes its square. The count is not the unrestricted
number of partitions into distinct squares.

**Prior work.** [Bateman, Hildebrand and Purdy (1994), Theorem 1 and
(3.1)](https://matwbn.icm.edu.pl/ksiazki/aa/aa67/aa6745.pdf) already
established the leading threshold \(2\sqrt2 f^{3/2}\) for the largest
missed excess, with a sharper oscillatory correction, and used an
equivalent holes-and-additions description. See also
[OEIS A129210](https://oeis.org/A129210). The purpose here is the
logarithmic **number of representations at individual weights**,
not priority for the location of the last exception.

**Theorem.** If \(f\to\infty\), \(\Delta/f^{3/2}\to\infty\) and
\(\Delta/f^3\to0\), then at exact integer weights
\[
 \log A_f(n)\sim\frac{\pi}{\sqrt3}\sqrt{\Delta/f}. \tag{1}
\]
At the thinner scale \(\Delta/f^{3/2}\to\beta\in(0,\infty)\),
put \(D=2f+1\) and
\[
 d_f=\min_{s\in\mathbb Z,\ s\equiv\Delta\bmod 2}|\Delta-Ds|.
\]
Assume \(d_f/f\to\delta\in[0,2]\).
If \(\beta/2>\sqrt\delta\), then
\[
 \frac{\log A_f(n)}{f^{1/4}}\to
 \pi\sqrt{\tfrac23(\beta/2-\sqrt\delta)}. \tag{2}
\]
If \(\beta/2<\sqrt\delta\), there is eventually no representation.
No conclusion on the equality line is needed. Thus above
\(\beta=2\sqrt2\) all such weights eventually occur; below it
some sequences have holes. For example choose
\(\Delta=D\lfloor\beta\sqrt f/2\rfloor+1\), so \(d_f=D-1\).
This threshold concerns the stated scale, not all arbitrarily large weights.

## Exact displacement identity

Write the sorted square roots as \(i+\lambda_{f+1-i}\),
where \(\lambda\) is a partition with at most \(f\) rows, padded
with zeros. This is a bijection, and expansion gives
\[
 \Delta=(2f+1)s+2T(\lambda),\qquad s=|\lambda|,
\]
where \(T\) is total content. In particular \(s\equiv\Delta\pmod2\).
Also \(\Delta\ge(f+1)s\), by the nonnegative covariance of \(i\)
and the nondecreasing displacement, and
\(|2T|\le s(s-1)\).

In the regime of (1) take a nearest \(s\) to \(\Delta/D\)
of the required parity. Then \(s\sim\Delta/(2f)\),
\(t=(\Delta-Ds)/2=O(f)=o(s^2)\).
The [exact content theorem](theorem.md) gives the lower bound in (1):
at every fixed accuracy its diagrams use
\(O(\sqrt f+\sqrt s)=o(f)\) rows, so the restriction is respected.

For the matching upper bound put \(Q=\sqrt{\Delta/f}\),
\(a>0\), \(u=a/(Qf)\). The generating product for subsets gives
\[
 \log A_f(n)\le u\Delta+
   \sum_{j\ge1}\log(1+e^{-u|j^2-f^2|})
 =Q(a+\pi^2/(12a)+o(1)).
\]
Indeed give label \(j\) weight \(e^{u(f^2-j^2)}\) and factor out
the product on \(1,\ldots,f\). The remaining log sum is a Riemann
sum at \((j-f)/Q\), with exponential tails since
\(|j^2-f^2|\ge f|j-f|\) and \(Q=o(f)\). The integral is
\(2\int_0^\infty\log(1+e^{-2ax})\,dx=\pi^2/(12a)\).
Minimize in \(a\) for (1).

In the regime of (2), any representation satisfies
\(s=O(\sqrt f)\), so \(|\Delta-Ds|\le s(s-1)\) implies
\(s=\Delta/D+O(1)\). Hence only boundedly many support sums
can contribute and each satisfies \(s/\sqrt f\to\beta/2\).
If \(\beta/2<\sqrt\delta\), this is impossible since
\(s(s-1)\ge d_f\). Otherwise in the strict positive case the
nearest permitted \(s\) gives (2) from the exact content theorem;
all its diagrams fit since \(s<f\). No other \(s\) gives a larger
limiting coefficient: \(s-\sqrt{|\Delta-Ds|}\) is bounded above
by \((\beta/2-\sqrt\delta+o(1))\sqrt f\). If this difference
is \(o(\sqrt f)\), the largest-row estimate in that theorem's
upper bound still gives log count \(o(f^{1/4})\): after conjugation
if necessary, there are at most twice the difference in cells
outside the first row. Taking subsequences proves the upper bound.

## Consequence for Wilf fixed partitions

When \(\Delta=O(f^2)\) and \(\Delta/f^{3/2}\to\infty\),
the count of fixed partitions with exactly \(f\) one-cycles, allowing
arbitrary transpositions, is asymptotic to \(A_f(n)\) itself.
Indeed at least one transposition requires a weight cost of at least
\(f^2/2\) above \(W_f\): if a paired label is at most \(f/2\),
excluding it raises the minimum fixed sum by at least \(3f^2/4\);
otherwise any pair costs at least \(f^2/2\). Thus for
\(\Delta=o(f^2)\) no pair occurs, also covering (2).

For \(\Delta\asymp f^2\), the number of paired labels
\(\le f/2\) is bounded by the same exclusion argument applied to
all such labels (replace each by a different label above \(f\)).
The number of remaining pairs is bounded by their individual costs.
There are only polynomially many choices of the transpositions,
since all labels are at most \(n=O(f^3)\). If there is a pair
with both labels above \(f/2\), the preceding product estimate,
with \(a=\pi/\sqrt{12}\), saves at least \(uf^2/2\) in log count
by subtracting this pair's weight. If a small paired label is present,
omit its factor in the product instead, saving at least \(3uf^2/4\).
Both savings are \(\Omega(\sqrt f)\), more than the polynomial
overhead and the \(o(\sqrt f)\) error in (1). Subsequences with
\(\Delta/f^2\) tending to zero or to a positive limit suffice.
