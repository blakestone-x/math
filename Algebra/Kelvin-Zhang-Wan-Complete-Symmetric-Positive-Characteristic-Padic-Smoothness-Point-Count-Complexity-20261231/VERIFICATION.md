# Verification

The mathematical proofs were independently reconstructed by two nonauthor reviewers (one root and one independent reviewer). Both accepted the exact algebraic parameterization, arithmetic minimum-root formula (including all (a=0) and (J>v_p(M)) branches), dimension estimates, finite-field capacity formula, irreducibility/normality, fixed-degree point count, and all-characteristic representation implications. The elementary counterpart and general elementary-coefficient bound were checked separately against the exact Xie geometry and the smooth-form lower bound. Final manuscript fidelity review is separate from mathematical proof review.

Exact finite diagnostics (standalone JavaScript; Node):
- Minimum-root/p-adic checker: 1,231 parameter triples, 31,855 nonzero prime-field polynomials; 1,196 singular parameter decisions. Characteristics 2, 3, 5, 7; (nle14,kle28), with a cap of 4,000 parameter-polynomial combinations per triple.
- Singular-cardinality checker: 176 parameter triples, 52,591 direct tuples, 1,960 singular tuples. Characteristics 2, 3, 5, 7; (nle6), (p^nle2500), (2le kle12).

Both checks returned equality in all tested cases. They are finite diagnostics; the proof is over an algebraic closure and does not assume that every singular point is prime-field rational. No formal proof-assistant compilation or external peer review is asserted.

Primary prior: Zhang–Wan 2020, Wan–Zhang 2021/2024, Cao 2024, Ren–Xiao online 2026, Ghorpade–Lachaud 2002 Theorem 6.1, Sheshadri ECCC TR26-287 Theorem 3.1(i), Xie arXiv:2610.00259v1 Theorem 1.1/Corollary 1.2, and the immutable earlier family 108 companion. Searches were directed at recent and older work about complete symmetric singular geometry and zero counts. Absence of a match is not proof of priority.

