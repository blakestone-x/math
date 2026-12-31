# Exact spectral splitting classification of single mixed Turán coefficients

Wang–Hou's December 30, 2026 manuscript left the low spectral bands for single mixed graph coefficients open. We give an exact finite orientation-and-splitting criterion in **every band**. It replaces unbounded search over forbidden graphs with complete mixed orientation tests on bounded candidate supports and ordinary adjacency spectral comparisons.

For λ>2 noninteger, put c=floor(λ)+2. The coefficient 1+1/λ occurs exactly when either an order-c graph has spectral radius λ (prior high-band theorem), or an order-(c+1) support has an orientation for which every one-sided split support has radius at most λ. The proof constructs a connected universal collapsible witness and proves one-trash color rigidity in unequal complete graph products.

The first open band λ∈(2,3) is completely classified: twelve spectral candidates, six attainable (two known, four additional) and six absent for a single forbidden graph but attainable by a finite family. The exact BigInt checker includes all four explicit positive orientation certificates; no numerical decision.

Credit: Mani–Yu fixed-forbidden variational theorem, Wang–Hou prior spectral high band and three-copy construction, Greenwell–Lovász minimum product coloring, Brakensiek–Guruswami partial-dictatorship/trash-color mechanism. The result is an effective all-band criterion, not a closed numerical count in every band or a hypergraph Turán spectrum claim.

- `paper.tex`: complete analytical proof.
- `checker.js`: exact first-gap enumeration.
- `checker-output.json`: observed exact output including explicit witnesses.
- `VERIFICATION.md`: independent proof reviews and replays.

Run `node checker.js` and compare output to `checker-output.json`. Compile twice with `pdflatex paper.tex`.


[Standalone manuscript (PDF)](paper.pdf) · [LaTeX source](paper.tex) · [Verification](VERIFICATION.md).

## Further verified companions

- [Complete six-vertex gap](Six-Vertex-Gap/README.md)
- [Dispersed-complement attainment](Dispersed-Complement-Attainment/README.md)
- [General eventual attainment for all large supports](All-Sufficiently-Large-Supports-Attained/README.md) (stronger asymptotic theorem).
- [Explicit conservative eventual threshold](Explicit-Eventual-Attainment-Threshold/README.md).

- [Deterministic polynomial-time orientation algorithm](Deterministic-Orientation-Fourth-Moment/README.md).
