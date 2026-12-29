# Products of chains need not admit nested comparable-closure minimizers

**Status:** complete negative answer to Couch–Kalinowski–Leck–Mammoliti–Montgomery–Roberts arXiv:2612.41817v1 Question6.5, via two infinite families and exact analytic formulas; two independent hard mathematical audits. Priority provisional, not externally peer-reviewed or fully formalized.

[PDF](manuscript.pdf) · [Source](manuscript.tex) · [Audit](AUDIT.md)

For [3]×[n], n≥6, and [2]×[2]×[n], n≥5, determine the exact minimum size of the comparable closure of a t-set for 1≤t≤n, respectively min{n+2t,2n+ceil(t/2)} and min{n+3t,2n+t}. At the phase crossing, every optimal smaller extreme-block choice cannot extend to an optimal next size (including the even-size tie). Therefore no nested sequence of minimizers, hence no ordering realizing all optimal initial segments, exists even for a product of only two chains. Source related comparable closure and known Boolean/Hasse graph compression prior credited; this is not a classification of all product posets or a smallest-global-witness claim.

Four pages visually checked. SHA-256 source4873270f582b7978b5d1b9040764967ab74cd81602c9f785d6de3fcef9159c7e; PDF7c39615e076fea1c875175a986f91c57dcf3c934b86768b2db1bbc066b8cb326.

**Formalization:** [actual complete [3]×[n] closure and no-nested-minimizers theorem in Lean](Lean/ChainClosure/README.md), 24 declarations; three-chain family prose.
