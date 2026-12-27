# Actual tied-pencil matrix characteristic-root equivalence and Chebyshev algebra in Lean

Author and director fresh pinned local builds: TiedChebyshev 19, TiedPencil 33, standalone importer 52 standard-only axiom reports; no warnings/errors/sorry/admit/native_decide. Not public clean-checkout CI. Actual source symmetric anti-bidiagonal matrix entries/mulVec, squared action, explicit vector, eigenvector uniqueness, bidirectional actual Mathlib charpoly.IsRoot iff Chebyshev F root and rational eigenvalue λ=a/U_n(z), for all nonzero a,b and sizes n+1≥2 over characteristic-zero field. Integrated exact branch uniqueness/simple algebra and root inverses. Topological monodromy and Galois group identification, Gibbs-variety consequences remain audited prose, not Lean. Classical critical locus prior.

Run `TIED_PENCIL_DEPS=/path/to/pinned/packages LEAN_BIN=/path/to/lean bash build.sh`. Source hash TiedPencil.lean ed69e72b7c26426d5c8c87853477bbe52a6c87f369c3611f19b874ad48519f01.
