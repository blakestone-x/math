# Eliminate the shape variable from the five-mark global determinant test

Use \(t=2s\in[0,1]\) and the compact physical-basis constraints and 49 primitive direction representatives of batch 3920. A strict global counterexample means an admissible lattice with determinant \(<7/25\). The following leaves nine continuous variables, the entries of the physical basis matrix \(B\), and only degree-two shape-selection signs. It does not certify absence of a counterexample.

For a test index \(m\), set \(x=|(Bm)_X|,\ y=|(Bm)_Y|,\ z=|(Bm)_Z|\). Four times its gauge is the maximum of
\[
 2y+4x+4z,\quad 4x+(2+t)y,\quad 4z+(4-t)y,\quad 4y .
\]
When \(y=0\) this direction intrudes for all shapes if \(x+z<1\), and for none otherwise. When \(y>0\), if \(y\ge1\) or \(2y+4x+4z\ge4\), it never intrudes. In every remaining case its intrusion set is the **open** interval, before intersection with \([0,1]\),
\[
  (L_m,U_m),\qquad
  L_m=(4y+4z-4)/y,\quad U_m=(4-2y-4x)/y .
\]
An empty interval can be dropped. All endpoints are strict: touching intervals alone never exclude the shared shape.

If no direction intrudes universally, put edges between retained intervals that overlap strictly, i.e. \(L_i<U_j\) and \(L_j<U_i\). All shapes are excluded iff a component contains an interval strictly containing 0 and an interval strictly containing 1. The forward implication uses that a finite union of open intervals containing the connected segment has the segment in a single connected component. The reverse uses the same connectedness and the fact that each connected open subset of the line is an interval. Indices may include intervals extending outside \([0,1]\); this avoids truncation conventions. Here strict overlap is between nonempty intervals. Independently, one can test at most 51 shape candidates: \(0,1\), and the right endpoints \(U_i\in[0,1]\). If 0 is covered but some shape is not, the finite union's component containing 0 is a bounded open interval whose right endpoint in \((0,1]\) is one of the \(U_i\). It is not covered, since any open interval containing it would extend this component. If 0 is not covered, the candidate 0 already succeeds. This is an exact nine-variable Boolean sign formula on the same compact basis domain apart from the intentional strict determinant condition. Shape predicates after conditioning on absolute-value signs all have degree at most two: multiply any endpoint comparison by its positive denominators. The adjugate/determinant constraints from 3920 are unchanged and retain their degree-six bound.

## Strict counterexample must have a unique selected facet contact

By the exact endpoint result of 3936, a compact admissibility candidate with \(\det B<7/25\) cannot be admissible at \(t=0\). By 3920 the finite tests are sufficient, so 0 must already be in an intrusion interval (or a universal intrusion, which rules out the basis). If this basis is admissible at any shape, let \(t_*>0\) be the right endpoint of the component containing 0. In particular \(t_*\le1\), and for an index \(i\) with \(U_i=t_*\) and \(L_i<t_*\), the active inequality is \(4x_i+(2+t_*)y_i=4\), while all three other displayed forms are strictly below 4. Also \(x_i>0\): if \(x_i=0\), then \((2+t_*)y_i<3\) because \(y_i<1\). Thus \(x_i,y_i>0\) give a unique signed X-only facet with positive slope \(y_i/4\) in the gauge. It is an actual contact, and all lattice vectors pass the test at \(t_*\). Consequently one can restrict the counterexample search to at most 49 sectors with a selected positive-slope X-only contact and no separate parameter variable, without assuming that a critical lattice at a predetermined shape has that type of contact. No claim of this kind is made for equality at \(t=0\).

More explicitly, let \(d= y_i>0,\ u=4-2y_i-4x_i\) for the selected index. Require \(0<u\le d\), and require this index not to satisfy the inactive prerequisites \(y_i\ge1,2y_i+4x_i+4z_i\ge4\) or an empty interval. For each other index with absolute coordinates \(x,y,z\), test that at least one of the following holds:
\[
 2y+4x+4z\ge4,\quad 4y\ge4,\quad
 (4x+2y-4)d+uy\ge0,\quad (4z+4y-4)d-uy\ge0.
\]
The same formulas work when the other coordinate has \(y=0\); no division by it occurs. At the selected index the third inequality is equality by construction. These conjunctions of disjunctions are equivalent to admissibility at the selected rational function \(t_*=u/d\). This yields a monotone-contact prefilter for any exact solver. No connectedness or irreducibility of the surviving basis domain is assumed.

An exact replay compares endpoint candidates and strict interval-graph coverage against evaluation of the original four gauge forms at every breakpoint and at one rational midpoint per adjacent open cell, including equality and zero-coordinate cases. The checker uses only BigInt integer arithmetic (by testing integer gauge on bases scaled by ten). It is a finite consistency test of the symbolic reduction, not a determinant search or global certificate.

Run `node check-shape.cjs`. The selection lemma applies to the arbitrary compact counterexample basis of 3920. It does not automatically allow imposing the six-contact basis normal form at the same selected shape.
