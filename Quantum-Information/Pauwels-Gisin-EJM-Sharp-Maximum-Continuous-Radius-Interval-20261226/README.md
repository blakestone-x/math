# Sharp maximum and continuous radius interval for regular tetrahedral Pauli-orbit measurements

**Status:** Odd, even and continuous interval proofs independently internally audited. Priority provisional; no external review or physical validation.

Sharp R_n=√3 binom(2⌊n/2⌋,⌊n/2⌋)/2^(2⌊n/2⌋) for every n≥4 (and n2 prior), together with even and continuous-range companions. For odd n≥5 majority-support extremizer attains polynomial-order √(6/(πn)) rather than the original explicit exponential-small radius. n3 exact maximum open. Fixed real-phase ansatz; no general measurement, finite-level or hardware resource claim.

[Proof](manuscript.md) · [PDF](paper.pdf) · [Director audit](director-audit.md) · [Independent audit](independent-audit.md) · [Even tie layers](even-tie-layer/README.md) · [Continuous interval](continuous-range/README.md) · [Source](https://arxiv.org/abs/2607.16020v2)

## Subsequent formal verification

[Actual CNOT/H physical circuit, cosine-family tetrahedral orbit, sharp odd local Pauli-component optimum and even upper bound](../../Verification/Pauwels-Gisin-EJM-Actual-Physical-Tetrahedra-Sharp-Odd-Optimum-Lean-20261226/README.md). Five exact Lean modules compiled from fresh pinned local objects; even attainment and complete interval still prose in that packet.

## Complete sharp optimum formalization

[Integrated actual all-n≥4 theorem](../../Verification/Pauwels-Gisin-EJM-All-n-Sharp-Global-Radius-Integrated-Lean-20261226/README.md) now proves sharp upper AND attainment for the even and odd cases in the source circuit ansatz, not just the odd case. Whole continuous interval remains separate.

## Complete continuous interval machine-checked

[Actual full continuous orthonormal measurement interval](../../Verification/Pauwels-Gisin-EJM-All-n-Actual-Continuous-Measurement-Exact-Radius-Interval-Lean-20261226/README.md) now formalizes the complete interval and orthonormal measurement family for every n≥4 in the source ansatz.
