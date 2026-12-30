# Verification

The proof was independently read and checked twice, including the rational optimum dual, exact clipping window, two-sided approximation argument at the first accepted power-of-two guess, Pfaffian coefficient witness recovery, and parity-chain reduction preserving planarity. The manuscript gives the compact rational dual construction explicitly by recording and replaying violated odd cuts in the standard exact feasibility algorithm. No half-integral-dual assumption is used.

Run the finite exact diagnostic with Python 3 (standard library only):

    python verify.py

Expected output is in [verification.log](verification.log). The checks generate exact rational dual certificates on complete graphs, with possibly signed original costs, large binary costs, and fractional slacks/odd-set weights; enumerate all perfect matchings, compare their original and compressed gaps, and simulate exact rounded-gap minimization with either label parity. Every external flag configuration is enumerated for triangle chains through degree 8. The diagnostic tests the mathematical reductions on finite cases, not the full polynomial-time implementation of perfect matching or the Pfaffian oracle.

Primary and priority checking: the above-gap exact/approximation statements were compared against Schlotter–Sebő arXiv:2211.12862v2, El Maalouly–Steiner–Wulf ISAAC 2023.28, and El Maalouly et al. ESA 2025.19 (especially their cycle/matching equivalence). The literal conservative Bellman–Ford modification was checked in Letchford–Pearson's original paper, p. 628; no claim against its nonnegative-weight algorithm is made. Exact source/topic searches in the current repository and public research registry, and historical/current literature searches, found no matching above-gap clipping or gap-FPTAS result. Classical antecedents are cited directly.

The six PDF pages were rendered and visually inspected; the final text compiles without overfull boxes or undefined references.
