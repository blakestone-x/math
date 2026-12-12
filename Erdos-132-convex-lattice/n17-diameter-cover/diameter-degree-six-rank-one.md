# A narrowing of the degree-six diameter-star case

In a 17-point counterexample to the first question of Erdős–Pach #132, suppose a point has six diameter neighbors. As in [the degree-seven argument](diameter-degree-seven.md), after rescaling the neighbors lie in a strict unit-circle arc of width less than \(\pi/3\). Unwrap their angles to six ordered real numbers \(\alpha_0=0<\cdots<\alpha_5\). The only remaining arc shapes are:

* a full six-term arithmetic progression, giving five positive angle differences and leaving two common metric lengths unknown;
* a rank-two six-angle configuration, giving seven positive angle differences. It is the union of two translates of the same three-term progression, with the two step directions independent in the universal real collision quotient.

This packet handles the rank-one shapes with six or seven positive differences. The [combined degree-six proof](diameter-degree-six.md) links the exclusions of both listed residual types.

## Real collision rank and the rank-one ledger

Form the universal difference quotient from all collisions \(\alpha_i-\alpha_j=\alpha_k-\alpha_\ell\), over the integers with \(e_0=0\). Project to the quotient by torsion: evaluation in the reals kills torsion, so this projection cannot merge distinct genuine differences, and the resulting affine dimension is its free rank. The positive difference count is at most seven because the short-arc chord map is injective and the unit diameter is a separate length. The [Freiman–Heppes–Uhrin lower bound and Stanchescu's planar equality statement, Theorems 12 and 14](https://www.fieldsinstitute.ca/programs/scientific/07-08/harmonic_analysis/combinatorics/Stanchescu.pdf#page=31), imply rank at most two. At rank two there are exactly seven positive differences, so planar equality forces two parallel progressions with a common step and equal sizes, which evaluate to the displayed two translates. At five positive differences the usual \(|B-B|=2|B|-1\) equality in the real line forces the full six-term progression: the elements from the least point exhaust all positive differences, so subtraction of the least positive element gives downward closure.

At rank one the collision matrix has rank four. Each row has squared norm at most six: the only larger root difference would equate a nonzero real difference with its negative. Take any four independent collision rows; the primitive ordered free coefficient vector is proportional to their signed four-column minors. Hadamard bounds each coefficient by 36. The verifier enumerates the primitive integer shapes \(0=b_0<b_1<\cdots<b_5\le36\) with six or seven positive differences, up to reflection, and checks rank four. Pruning backtracks only when an accumulated positive difference count already exceeds seven. Rank modulo 1009 is exact here since the nonzero four-column minors have magnitude at most 36; rank above four is impossible with the nonzero coordinate vector in the kernel. This gives fourteen cases, four with six differences and ten with seven.

## Geometry

Apply the [known radial argument and exact norm/modular certificate from degree seven](diameter-degree-seven.md) to these fourteen shapes. Here there are ten points outside the six neighbors and their center. If six differences occur, only one nonunit length is unknown, and the ten points cannot all have this radius about the center by the eight-circle obstruction. Thus some point has a known nonunit radial squared length. With seven differences, every radial length is known. A noncentral point encounters any given unknown length at most twice among the unit-circle neighbors. Consequently among the first four neighbors two known assignments suffice in the one-unknown case, and when none is unknown we use the first two.

The code additionally strips exact factors
\[
             z^6-z^4-z^3-z^2+1,\qquad
             z^8-z^5-z^4-z^3+1.
\]
After dividing by \(z^3\) or \(z^4\) on the allowed arc these become \(2\cos(3\theta)-2\cos\theta-1\) and \(2\cos(4\theta)-2\cos\theta-1\), which are strictly negative because \(0<4\theta<\pi\). Thus these removals are exact and safe. The verifier checks that both the leading and constant coefficients of the cleaned exact norm remain nonzero modulo 1009. By Gauss's lemma, a minimal-polynomial divisor keeps its degree and its residue is not divisible by $z$. This ensures that removing powers of $z$ from a reduced Laurent incidence cannot erase the required modular common factor.

All fourteen shapes have zero surviving known radial points, excluding the entire rank-one case with six or seven positive differences. The two residual arc types at the top are therefore necessary, not conjectural.

**Replay.** Python 3 and SymPy: `python diameter-degree-six-rank-one.py | diff -u diameter-degree-six-rank-one-replay.txt -`. Each row lists the shape, initial assignments, nonconstant exact norm rows after stripping, and modular survivors. The check enumerates angular coefficient profiles and bounded incidence assignments, not seventeen-point sets.
