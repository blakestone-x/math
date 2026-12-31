# Proof dependencies and checks

Theorem 1 uses the companion cut-dichotomy theorem at commit edb8bd16f09cd772545f9ef2520ba97029b48164 and continuity theorem at f236e8d21740e2206e7dd2719340f8bbd951101e. The new necessity proof applies to arbitrary nonnegative L1 eigenfunctions, not just the canonical free-pair derivative.

Independent mathematical reconstructions checked the terminal tilt identity, GKS free-limit bound, FKG conditioning, finite-energy estimate, GHS continuity and uniqueness squeeze on both index sets. They also checked the finite prefix Gibbs kernel for every eigenmeasure, shift-invariance of hν, conditional entropy formula, integrable clipped logarithmic coboundary and variational Gibbs identification. Final bibliographic edits leave those arguments unchanged.

Classical inputs: Kelly–Sherman (GKS), Griffiths–Hurst–Sherman (GHS), Fortuin–Kasteleyn–Ginibre (FKG). EFMV arXiv:2404.07326 v1 Section 2.2 and Proposition 3.1 state the corresponding Gibbs/eigenmeasure and eigenfunction/equilibrium relationships. Friedli–Velenik Chapter 6 Eq. (6.103), Theorem 6.82 directly identify variational free-energy minimizers as translation-invariant Gibbs measures for absolutely summable translation-invariant interactions; here the interaction norm is |H|+2ΣJ(k). Standard nonzero-field Gibbs uniqueness is not claimed as a new result.

Build: compile manuscript.tex twice with standard LaTeX AMS packages, geometry and hyperref. Four pages produced without unresolved references or overfull boxes. No computation is needed in the proof.
