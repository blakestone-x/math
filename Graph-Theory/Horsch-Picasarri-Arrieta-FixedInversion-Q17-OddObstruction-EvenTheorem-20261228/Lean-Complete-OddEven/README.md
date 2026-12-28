# Full mathematical odd/even Q17 theorem in Lean

The actual odd obstruction, GF(2) clique spans, directed graph inversion action and even-case tournament construction are formalized together. `FixedInversion.odd_obstruction` unconditional; `FixedInversion.even_tournament` unconditional for even p≥2, n≥p+2, k≥1 and n≥2k+1; `FixedInversion.even_mixed_given_jackson` states the even mixed-digraph theorem with an explicit `JacksonFor D k` classical premise. This is not a formal proof of Jackson's orientation theorem. No new axiom has been added; the premise is in the actual theorem type.

- Tournament/Odd: actual finite cyclic regular tournament, source extension, cut counts, outdegree parity and execution list.
- Span/Action: actual unordered-pair edge vectors over ZMod2, four-clique and paired-star cancellation, spanning even total vectors, realization by actual inversion lists, inactive-coordinate padding.
- Strong/Targets/Even: exact cyclic regular core cut strength, attachment preservation, two literal strong target tournaments obtained via directed triangle parity adjustment.
- Mixed: literal digon/single-edge cut identity and Jackson condition equivalence, full graph theorem under explicit source premise.
- CheckOdd/CheckEven: standalone importers.

Independent fresh pinned replay of all eight modules and both standalone importers EXIT0. 144 declarations/projections and 288 axiom reports: 200 standard three, 30 propext+Quot.sound, 24 propext, 4 Quot.sound, 30 none. No warnings/admissions. [Director log](director-build.log) · [SHA256SUMS](SHA256SUMS). Run `bash build-complete.sh` with the exact pinned toolchain and deps verified by script.

This package formalizes the mathematical Q17 yes answer and even branch to the stated scope. It does not formalize the later full odd tournament classification, APX-hardness or abstract complexity inference, nor proves historical priority or external acceptance. [Original proofs](../README.md).
