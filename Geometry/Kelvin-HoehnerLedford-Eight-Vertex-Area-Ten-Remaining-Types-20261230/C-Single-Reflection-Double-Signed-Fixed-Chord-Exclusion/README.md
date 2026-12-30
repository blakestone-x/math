# A fixed-chord exclusion in the single-reflection eight-vertex family

For triangulation type C, assume there is one reflection through an origin plane implementing the vertex involution (47)(56). This result excludes the regime in which both module outer midpoint heights have the adverse signs specified in the theorem. Neither module need have four equal cross lengths, and the theorem does not require stationarity. The unrestricted eight-vertex problem remains open.

The proof reduces the signed regime to the exact bare score of an edge of fixed squared half-chord. A unimodality argument turns a two-angle bridge estimate into a single-angle boundary estimate. Three one-dimensional directed interval checks exclude all parameters in the stated regime.

- [Standalone proof](manuscript.tex)
- [Exact interval checker](checker.js)
- [Verification](VERIFICATION.md)

Run `node checker.js 0`, `node checker.js 1`, and `node checker.js 2`. All three author jobs completed on Node v24.24.0, and independent mathematical reviews and exact replays passed. The scope is supporting C configurations with the graph reflection, the explicit pair-separation floor, and genuine edges; these last conditions hold at a full global maximizer by the prior seven-vertex and non-C flip exclusions. No claim is made that a global maximizer must have a reflection.
