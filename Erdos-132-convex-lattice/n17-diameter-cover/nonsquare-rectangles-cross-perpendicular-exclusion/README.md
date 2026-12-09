# The cross-perpendicular nonsquare midpoint branch already forces nine distances

**Theorem.** Suppose a planar set determines at most eight distances and has exactly four disjoint diameter edges, grouped two apiece at two distinct midpoint centers, with noncongruent nonsquare endpoint rectangles. If a diameter direction from one cluster is perpendicular to a diameter direction from the other, then the eight diameter endpoints already determine at least nine distances.

The proof uses the exact 10,500-clause finite phase reduction, which the standalone checker repeats. It places the distinguished directions at the coordinate axes and uses arbitrary real half-angle parameters for the remaining directions. No condition on the direction of center displacement is needed. The as-run checker `verify.py` uses Python 3 and SymPy. Its projection stage uses Python multiprocessing with the Linux fork start method. This is an eight-point endpoint theorem: it does not use the 17-point lower bound on endpoint labels, or any extension argument.

## Angular reduction and exact projection

The negative displacement is a circumcenter of a mixed triple from the 16 distinct centered cross vectors. Sign relabelings and optional interchange of the clusters yield 32 representatives. In the 31 active charts, the 16 cross nondiameter squares and four distinct old side squares are represented over a common positive denominator. No more than seven labels occur. The code branches on one irreducible factor of a collision between eight representatives, reclassifies by **exact factor divisibility**, and branches on another irreducible factor using eight remaining distinct classes. All chart walls and strictly forbidden factors in this ledger are necessary conditions, not additional geometric assumptions.

For each coprime pair \(f,g\in\mathbb Q[u,v]\), project by the nonzero resultant \(\operatorname{Res}_u(f,g)\), and retain the eligible real factors \(h\) over \(\mathbb Q[v]\). An optional finite-field test can only reject. Choose a prime and a residue root of a primitive integer representative of \(h\) at which its leading coefficient remains a unit. At this place require one of \(f,g\) to retain its leading degree in \(u\). Then \(u\) is integral over the chosen local ring, so any characteristic-zero solution has a residue in a finite extension satisfying both reduced equations. Use a single common scaling for the numerator labels. Their exact equality classes may merge but cannot split upon reduction. Thus a constant gcd for the reduced equations, or more than seven distinct label forms modulo every irreducible factor of that gcd, certifies impossibility. Every inconclusive or unavailable modular test passes forward.

## Characteristic-zero fibers and final test

Work over the explicit projected field \(K=\mathbb Q[v]/(h)\), with the normalized irreducible \(h\) as coefficient modulus. For each chart and projected factor take the squarefree union of all exact gcd fibers. Strip factors forcing forbidden denominator, displacement, angle, coincidence or extra diameter cases. Split each remaining piece by every pairwise label-difference gcd so each equality is uniform on each piece. Exact **univariate** remainders over \(K\) now count the labels; no multivariate remainder keys or floating-point decisions are used. If any label-feasible factor remains, the code is prepared to check strict metrics and extension; those routines are not reached in this proof.

| Exact stage | Count |
| --- | ---: |
| Coprime bivariate clauses | 10,500 |
| Projected irreducible-factor incidences | 37,933 |
| Eligible incidences with a real projected root | 12,043 |
| Modular impossibility certificates | 10,487 |
| Incidences sent to characteristic zero | 1,556 |
| Total degree in \(u\) in squarefree quotient fibers | 217 |
| Total degree still present after exact guards | 16 |
| Fibers with at most seven nondiameter labels | **0** |

Projection incidences, quotient degrees, and chart counts need not count distinct geometric points. In the exact quotient the 16 degrees remaining after the guards split into pieces with more than seven nondiameter labels. This contradicts the endpoint palette budget before any final sign or isolated-point test. The native replay exits successfully, with an empty physical summary and no unresolved nonlinear fiber. Thus even eight endpoints require nine distances in this subsection; in particular the cross-perpendicular branch of the 17-point residual is excluded.
