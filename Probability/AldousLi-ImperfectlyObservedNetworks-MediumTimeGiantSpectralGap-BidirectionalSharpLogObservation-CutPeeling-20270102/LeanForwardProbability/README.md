# Aldous–Li: forward probability bound (Theorem 2)

Immutable paper: https://github.com/blakestone-x/math/blob/ef9803718649be7035043254a79ee691f2c363d9/Probability/AldousLi-ImperfectlyObservedNetworks-MediumTimeGiantSpectralGap-BidirectionalSharpLogObservation-CutPeeling-20270102/proof.md.

This companion proves the actual finite-time probability theorem in the same independent Poisson unordered-edge model as LeanReverseProbability. The arbitrary finite vertex type may be the deterministically chosen true induced graph. For true Rayleigh gap at least g>0, maximum degree at most D, integer r>0 with 4r≤n, and t*g≥32 log(e*n/r), the probability of no observed induced set W with |W|≥n−r+1, expansion at least g/64, maximum degree at most 6D and Rayleigh gap at least g²/(49152D) is at most 3 exp(−t*g*r/256). The theorem is `AldousLi.forward_probability`. All constants are proved from exact real inequalities.

The degree excess union bound uses independent edge counts, not independent vertex degrees. All large cuts are controlled by actual binomial subset enumeration and a geometric tail. Both events feed the deterministic graph cut peeling and finite Cheeger lower bound. The sharp-leading threshold and necessity extensions are not asserted here.

Build with `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh`. Rebuilds exact sibling LeanDeterministicSpectralTransfer and LeanReverseProbability plus these modules in an isolated temporary directory, compares source and fresh-import axiom reports, and rejects nonstandard axioms and warning/error output.
