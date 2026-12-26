# Lean: exact nonabelian majority homomorphism correction
**Status:** author and two independent fresh-object replays pass against Lean4.30.0-rc1 and nine pinned dependencies; 21 + 21 standard-only axiom reports, no placeholders. Not yet immutable public replay.

For arbitrary finite groups G,H and a map f, e counts actual violations of ordered multiplication equations, N=|G|. If 6e<N², the ratio-majority construction is a genuine MonoidHom, and discrepancy b obeys b(N²−2e)≤Ne; each ratio-mode disagreement count obeys N bad≤2e. For 40e<N², 10b<N. The formal statement removes the nearby-hom existence assumption used in the deterministic residual reconstruction machinery, with the classical BCLR correction credited. It does not formalize the probabilistic VC/sample bound, query complexity or runtime. 

Use build.sh with BIST_MAJORITY_DEPS and LEAN_BIN for pinned dependencies; creates fresh objects and separate importer. See receipts.
