# Verification

Independent analytic proof audits: root and stitching (cold). The proofs verify arbitrary-height central selector variation, fixed literal inventories, diagonal signs, general height-K pivot/support, descending elimination over composite moduli, low graded correction, signed completion and uniform all-larger-modulus optimization.

Author checker actually executed in V8: 1,213 exact positive selector cases over integers (h=2..6, s=2..3, all capacity values); 252 deterministic seeded modular reservoir cases (d=3..8, K=3..min(6,d), m=2,3,4,5,6,9,11; two cases each), 2,926 blocks. Checks literal inventories, central increments, assigned signed block examples, pivot support/unit and full ratio matrix. Seeded test signs are not independent random samples (LCG parity alternates). Replay: `node verify-selectors-reservoir.js` after copying supplied raw checker to this name. The finite diagnostic is not an exhaustive diameter solver.

Primary Smolensky arXiv:2612.48480v1, dated Dec 30; source supplementary repo exact f5e0c6c11b1ec03152122869214d36ca75c9f2c3. Canonical overlap gate at selection e8388e2108e8ea4833a0852ac5773a7a04d5f533 found no corresponding result. Rolling 90-day and older searches included Smolensky, CayleyPy Conjecture 8, Ellenberg thesis and Ellenberg–Tymoczko math/0510506. No matching onset exponent result found; registry coverage incomplete. No formalization or external acceptance claimed.

Independent referee deterministic alternate-seed variant: 1,213 selector cases, 504 reservoir cases, 5,852 blocks; root actual replay PASS. This is a variant of the same algorithm, not a separate proof or exhaustive random sample. Replay: `node alternate-seed-diagnostic.js`.
