# Aldous–Li: reverse probability bound

Parent proof (immutable): https://github.com/blakestone-x/math/blob/ef9803718649be7035043254a79ee691f2c363d9/Probability/AldousLi-ImperfectlyObservedNetworks-MediumTimeGiantSpectralGap-BidirectionalSharpLogObservation-CutPeeling-20270102/proof.md.

The actual finite unordered edge-count model has independent Poisson counts with specified pushforward laws. The edge lift represents every symmetric zero-diagonal finite weight matrix. The exponential moment and Markov inequalities are proved from Mathlib's actual Poisson measure. Theorem `AldousLi.reverse_probability` proves the paper's cut-based false-positive upper tail; `AldousLi.reverse_probability_spectral` combines it with the deterministic finite Cheeger proof for the true graph. Forward probability and sharp-leading threshold are not asserted here.

Build with `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh`. The script validates and rebuilds exact sibling LeanDeterministicSpectralTransfer and these modules in a fresh temporary directory, compares source and fresh-import axiom reports, and permits only standard Lean axioms.
