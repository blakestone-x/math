# Verification

Two independent analytic reconstructions passed the prime-index theorem, including the exact matrix coefficients, trace logarithm, simple residual root, algebraically closed valued-field reduction, and deletion transfer to arbitrary parallel families. Two independent analytic reconstructions separately passed the fixed-index large-prime transfer and explicit (2ell) family, including the good-reduction exclusions, unramified Hensel lift, degree bounds of both normalized factors, and explicit discriminant comparison.

Supplementary exact checks:
- An independent JavaScript implementation tested 24 primes 5 through 101: 75,984 direct matrix-trace congruence evaluations and 24 dual-number derivative evaluations modulo the respective prime squared. All passed.
- A separate exact symbolic diagnostic checked matrix coefficients and restriction identities for indices 1,2,3,4,5,7, and the quadratic discriminant modulo nine primes 5,7,11,13,17,19,23,29,31. Discriminant was square exactly at 13. These are diagnostics, not the argument.

Primary source: Ang Li and Suijie Wang, arXiv:2612.43465v1, §7.6 final sentence identifies the unresolved parallel case for (kge4). Proposition 7.5 settles (k=1,2,3); Theorem 1.4 settles connected rank-at-least-two components; both are credited. Lemma 7.2 proves degree and root facts used in the transfer. Their pair matrix, pair-base independence and degree-preserving deletion are explicit prior inputs. Classical trace logarithm, Gauss valuation, pure inseparability, good reduction and Hensel lifting are not asserted as new.

Exact scope: all prime indices; all indices (mell) for any fixed previously certified (m) and sufficiently large primes (ell); explicit (m=2,ellge5,ell
e13). The excluded index 26 is not claimed reducible. No effective uniform threshold for arbitrary (m), unrestricted composite-index theorem, or external acceptance is claimed. Targeted current and older primary-literature and proof-registry searches found no matching theorem beyond the stated source; this is not an absolute priority guarantee.

Run the accompanying `verify-independent.js` with Node for the exact trace and derivative checks. The proofs do not depend on any numerical calculation. No formal proof-assistant verification is asserted.
