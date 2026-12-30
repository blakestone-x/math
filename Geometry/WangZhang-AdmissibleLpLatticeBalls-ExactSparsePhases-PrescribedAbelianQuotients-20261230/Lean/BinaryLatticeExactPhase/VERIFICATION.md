# Verification record

On 2026-12-30, a fresh named-module build and independent importer compiled the entire packet from pinned sources, including its separately published Griesmer and HongZhao dependencies. 39 new declarations and 78 matching source/import reports passed, using only propext, Classical.choice and Quot.sound; no warnings, admissions or native oracle. Earlier dependencies are not counted again.

| Source | SHA-256 |
|---|---|
| BinaryLattice.lean | 95070f7b6e6e28305e5cdd27e58f768f4875bee4e13146cf8e98b85d1540b1ef |
| Check.lean | d3b990c70a0b280108154b8024c5cc9d27d428496876540d7d8ff4b8f55dc166 |
| build.sh | e7e12a5c0d5f54c72701df194f25402dced82236000ac3a00320b8eeb4af16ec |

The module constructs the actual integer lattice, codeword residues and quotient equivalence, proves arbitrary exponent-two subgroup classification, exact power norm minimum, closed-ball boundary handling, and the final feasibility theorem. It does not certify exclusion of nonbinary finite quotients.
