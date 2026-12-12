# A coaxial double-rectangle diameter matching cannot be extended

**Proposition.** Suppose a planar set determines at most eight distances and its only diameter pairs are the four disjoint diagonals of two rectangles with distinct midpoint centers lying on their shared side-midpoint symmetry axis. Then the set consists of those eight vertices: there is no ninth point. In particular this is excluded in the 17-point [Erdős–Pach #132](https://www.erdosproblems.com/132) residual. Here the axis joins the midpoints of opposite sides in each of the two rectangles. This does not assume a square. If one midpoint-axis condition is replaced by a square-diagonal axis, see the separate [square-diagonal exclusion](../coaxial-square-rectangle-diameter-matching/README.md).

This continues the [finite angle projection](../coaxial-double-rectangle-finite/README.md), with the same endpoint coordinates \((\pm c,\pm d),(q\pm C,\pm D)\), positive shift \(q\), unit circumradius and tangent-half-angle parameters \(0<u<v<1\). Keep the notation \(N/T=q\), and let \(Z_i\) be the common-denominator scaled squared nondiameter radii on a chart. Diameter squared is 4 in this normalization. The first phase needs only at most eight endpoint distances. The last phase shows even one isolated extra point is impossible.

## 1. Domain and palette guards

A genuine parameter pair has \(q>0\) and \(q+c+C<2\), the latter because a cross pair's horizontal separation equals \(q+c+C\). Also
\[
q<c-\frac{dC}{D}.
\]
To see this, take the positive-slope diagonal in each rectangle. Their slopes are \(d/c<D/C\). They must cross properly, so the intersection has abscissa \(x=q(D/C)/(D/C-d/c)<c\), yielding the strict inequality. All scaled radii are positive and the cross values are strictly below four in the unscaled units.

Multiply these inequalities by positive squares of denominators. For inexpensive symbolic rejections, transform \(u=vx\), \(0<x,v<1\), and write each relevant polynomial in a bivariate Bernstein basis on the unit square. If its coefficients have a common weak sign and at least one strict sign, the sign is strict in the open square because the basis functions there are positive. Thus a necessary positive guard of strict negative sign rejects the whole chart; a strict-sign equality factor can be removed. This leaves eight nonzero charts. The checker uses exact rational conversion to the Bernstein basis.

On a chart select any eight among its generically distinct scaled radii. Any palette of size at most seven forces an equality between a pair of these, and hence one live irreducible factor \(f\) of their differences. After imposing \(f=0\), take one representative per forced equality class. The finite-angle audit shows at least eight classes unless \(f\) is a forbidden wall. Choose eight representatives again. Any physical low-palette specialization has another equality, requiring a different live factor \(g\). Choosing each family of eight to minimize the relevant factor count leaves 915 clauses \((f,g)\). Completeness only uses that both families have eight distinct representatives at the stated stage; the optimization is not an extra assumption.

## 2. Exact algebra with a modular prefilter

For every clause take the \(u\)-resultant over \(\mathbb Q[v]\), a nonzero polynomial since \(f,g\) have no common component. Factor it and discard any irreducible \(h(v)\) that has no root with \(0<v<1\), checking by exact real root counts. Thus each surviving pair uses a number field \(K=\mathbb Q[v]/(h)\), with a real embedding still to select.

The 915 clauses use 662 distinct resultants; there are 286 projected irreducible factors, 243 of which have a root in the physical interval. The prefilter below removes 803 of the 981 projection-factor occurrences having an allowed real projection root. It makes the exact replay faster. For a projected \(h\) choose a prime \(p\) not dividing the integer form's leading coefficient and a linear root \(v_0\) of \(h\) mod \(p\). Clear each clause polynomial's rational denominators, and require that at least one \(u\)-leading coefficient of the two clause factors remains nonzero at \(v_0\). In the local ring of \(\mathbb Z_{(p)}[v]/(h)\) at this residue, the corresponding \(u\)-equation can be made monic. Therefore any actual algebraic \(u\) solving the clause is integral over that local ring, and has some residue over \(v_0\) by lying-over. This residue is a root of the gcd of the two specialized clause equations, possibly in an extension of \(\mathbb F_p\).

All scaled radii are reduced with a **single common** coefficient normalization and denominator check, preserving all characteristic-zero equalities in the residue. If every irreducible factor of the specialized gcd still yields more than seven distinct radius residues, no physical palette of at most seven can have existed for that clause and \(h\). Any unresolved, unlucky or singular prime case simply falls back to the exact number-field check. The sieve does not assert that characteristic-zero inequalities are preserved by reduction.

In \(K[u]\), recover the gcd of the two clause factors. When their \(u\)-degrees are unchanged by specialization at \(h\), use the last nonzero specialized subresultant in their precomputed sequence; otherwise recompute the gcd directly. Take the squarefree union of the roots over contributing clauses. Remove factors on which any required nonzero guard vanishes identically. Split the resulting one-variable polynomial by gcd with all differences \(Z_i-Z_j\). For each cell, every such difference is either identically zero there or nonzero at all its roots, so the palette count is exact. Test every surviving low-palette cell against the strict physical guards over the real embeddings. The sign of a nonzero element of \(K\) is certified by rational refinement of the corresponding real root of \(h\). For a quadratic cell in \(u\), the quadratic formula reduces each guard to \(A\pm B\sqrt{\Delta}\); exact signs of \(\Delta,A,B,A^2-B^2\Delta\) suffice. This method uses no floating point.

## 3. Finite completions

There is exactly one physically admissible core after the strict guards. It is in chart 3 (\(q=C\)) and has \(v\) at real-root index 2 (ordered from zero) of \(5v^4-12v^3-18v^2+12v+5\). In that field,
\[
u=(5v^3-17v^2-v+9)/4.
\]
This actual eight-point geometry determines eight distances; the proof does not claim that low-palette endpoints never exist. Checking its possible isolated points by the full visible palette gives **zero**. The branch cannot reach seventeen points.

The extension check for the sole physical core uses one noncollinear triple and its seven known nondiameter lengths. Each extra point would be determined by three assigned old squared radii, solving two subtracted circle equations and checking the first circle equation. Validate that all eight anchor radii belong to the known nondiameter palette; an extra point cannot be at diameter distance because the four pairs were assumed to be all diameter pairs. Every assignment fails. The verifier also has a general extension subroutine for a palette missing a known label, but no such physical core survives the geometric filter; the exact residual assertion independently requires the sole core to use all eight distances. Hence the conclusion does not use a preceding endpoint-spectrum bound or the cardinality 17.

Run `python verify.py` with SymPy. The replay records projected, modularly eliminated, algebraically compatible and physically admissible counts separately.
