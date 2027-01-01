# Verification

Two independent analytical reconstructions (one root reviewer and one separate cold reviewer) checked the binary and ternary gap, phase-product partition equality, local Hermitian spectral bound, and one-entry classification. Full mathematical PASS. Source-level review included the classical maximal odd-rectangle count and the exact codimension-one projector in the recent Hexagon-hosted rectangular Butson manuscript. No external peer review or formal proof claim.

## Actual exact integer diagnostics

Run the two supplied JavaScript checkers with Node.js. Both ran in an independent V8 runtime with the recorded output.

- Binary, all 65,536 order-four matrices: 768 exact Hadamards, 12,288 threshold-equality matrices; every equality case tested against all one-entry corrections. 2,048 matrices with both parities uniform. Larger Sylvester matrices at n=8,16: all single and double changes, counts 64/2,016 and 256/32,640; n=32,64: all single changes and doubles involving the fixed first entry, counts 1,024/1,023 and 4,096/4,095.
- Ternary, all 19,683 order-three matrices: 486 exact Butson matrices, 8,748 threshold-equality matrices; every equality case tested against all possible one-entry corrections. 729 matrices with both products uniform. Larger Tao/Fourier matrices at n=6,9: all single and double changes, counts 72/2,520 and 162/12,960; tensor examples n=18,27,36: all single changes and doubles involving the fixed first entry, counts 648/1,292, 1,458/2,912 and 2,592/5,180.
- All tested matrices checked for matching row/column Gram defects and the nonzero lower bound. Higher orders are diagnostic families only, not exhaustive arbitrary matrices.

## Scope

The exact analytical argument, not these computations, establishes all orders. Marks–Norwood–Poole 2003 and Pinelis 1994 give the prior maximal rectangle objective; de Launey–Levin and Brent–Osborn give maximal sums of squared minors. General codimension-one completion is credited to earlier work and the recent Hexagon-hosted manuscript, whose identifier is not an arXiv ID. No unsupported priority, arbitrary-root, Hadamard existence or second determinant claim.


A second independent command-line execution of both checkers reproduced both recorded outputs exactly apart from trailing blank lines.
