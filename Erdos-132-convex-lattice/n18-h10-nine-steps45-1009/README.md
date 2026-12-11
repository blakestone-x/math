# Exact ten-hull step4/5 packet

Run from this directory with Python3 and SymPy:

    python verify.py

This checks all frozen search receipts; independently regenerates the complete mask census; verifies integer angle and Cayley-Menger certificates; checks every residual-family crosswalk; derives the six normal forms by exact angle row reduction and rational Groebner elimination; and performs exact finite extension enumeration. It needs neither floating-point optimization nor numerical geometry. The full check takes several minutes.

Optional fresh search replays:

    python verify.py --search
    python verify.py --pure

The native search option additionally needs g++ and Node.js. The pure option needs Node.js and uses the independent JavaScript propagator. Each must reproduce the complete frozen terminal objects, not just aggregate counts. Cutoffs are never accepted as exclusions.

The compact determinant certificate format stores each complete rank word, nonzero integer weights indexed by lexicographically ordered hull quadruples, and SHA256 of the reconstructed165-element cubic coefficient vector. Coefficients correspond to lexicographically ordered combinations-with-replacement of three gap indices0,...,8. Hash input is the UTF-8 compact JSON integer list with separators(',',':'). The independent verifier expands5x5 Cayley-Menger determinants, checks every coefficient is nonnegative and some is positive, then authenticates the entire vector. No discovery optimizer is needed.

Read theorem.md for the precise scoped conclusion and published dependency pins. This packet excludes only the specified tight n18 nine-distance cases; it does not claim the full Erdős conjecture.
