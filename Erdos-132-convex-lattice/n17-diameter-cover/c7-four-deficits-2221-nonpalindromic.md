# Nonpalindromic seven-cycle trunks with deficit multiplicities 2,2,2,1

**Proposition.** In a planar set with at most eight distances, a seven-cycle of diameter edges with turn-deficit multiplicities \(2,2,2,1\) must have the reflected word \(\mathrm{ABCCBAD}\). In particular the three nonpalindromic candidates are excluded already at the level of their seven trunk vertices. This does not exclude the reflected word.

Use the [exact structural reduction](c7-four-deficits-2221-structure.md), which leaves the three nonpalindromic words \(\mathrm{AABBCCD}\), \(\mathrm{ABACBCD}\), \(\mathrm{ABACCBD}\), with respectively 11, 9 and 11 formal squared labels. For each, \(H(u,v)=0\) is its retained irreducible two-phase closure factor, and \(z=M/L\) gives the third repeated turn step. All possible physical zeros of \(L\) were excluded in the structural proof; no discarded singular fiber is assumed away here.

## Necessary collision projections

In \(\mathbb Q(u)[v]/(H)\), reconstruct the seven directed edge prefixes and their reciprocal prefixes as the two complex coordinates and compute every formal squared length. For each distinct pair of formal labels, take the nonzero rational numerator of its resultant with \(H\), and intersect with its reciprocal polynomial because \(u\) must have modulus one. For each irreducible \(u\)-factor, group every possible equality by the label pair that produced it. If the resulting potential equality graph cannot merge enough labels to leave at most eight connected components, the root is impossible; this is valid even when different possible equality edges require different \(v\)-roots. Include all roots of possible Laurent-reduction denominators and the leading coefficient of \(H\) independently of the graph test.

Substitute \(u=(-1+it)/(1+it)\) and use real-imaginary gcds and rational root isolation in \(0\le t\le29/50\), containing the open physical range. This leaves 5, 12 and 4 exact \(A\)-phase rows, respectively. For each irreducible \(t\)-factor, obtain all possible \(y\)-phases with \(v=(-1+iy)/(1+iy)\), using a resultant of the \(t\)-factor with a nonzero reduced real or imaginary component of the cleared \(H\). Such a component always exists because \(H\) is primitive and the half-angle substitution is invertible. Isolate every real \(y\) in the same rational window. Discard exact \(A,B\) boundary factors and use outward intervals to test the original closure polynomial, the unit modulus condition for \(M/L\), the four turn sectors and the squared-distance palette. The case \(L=0\) does not arise in these interval-compatible, nonboundary rows.

## Exact residual recognition

Four angle pairs are left after the interval tests. For each, form \(\mathbb Q(t)\) from the isolated \(t\)-factor, factor the retained \(y\)-polynomial there, and keep every factor consistent with its outward \(y\)-interval. In the corresponding exact number field, compute \(u,v,z=M/L\) and \((uvz)^{-2}\). Two rows have repeated deficits, and two have a zero or other forbidden boundary deficit. No point-extension search is needed. This completes all nonpalindromic words.

**Replay.** `python c7-four-deficits-2221-nonpalindromic.py | diff -u c7-four-deficits-2221-nonpalindromic-replay.txt -` with Python 3 and SymPy 1.14. The printed decimal tangents label exact isolating intervals and are not used in decisions.
