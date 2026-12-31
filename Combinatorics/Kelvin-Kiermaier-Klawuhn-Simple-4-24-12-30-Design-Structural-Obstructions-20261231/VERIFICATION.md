# Verification and scope

Two nonauthor reviewers independently reconstructed the local intersection equations, both quartic witnesses, modular odd-count calculation, equality distribution, and prime/order-five cycle exclusions. Both found the proofs valid. The general half-size moment formulas were also checked.

Exact arithmetic diagnostic evidence (overlapping checks of the same mathematical claims, not independent discoveries):
- Independent Python rational arithmetic checked the general second/fourth hypergeometric moments for the 49 even values k=4,6,…,100; every comparison passed.
- Independent JavaScript exact integer arithmetic reconstructed the λ30 moments [644,0,1008,0,4608] and equality-row binomial sums [643,3852,10098,15180,14355]. Both match the proof.
- The author independently derived the same moment identities, quartics, and group-orbit restrictions.

All results are analytically proven in the manuscript; finite computations are supporting diagnostics, not a proof of an infinite-range statement or evidence of existence of a design.

Primary source newer v2 was checked directly: Example 7.8, arXiv:2612.00648v2 (Dec 12), retains the explicit open question at index 30. Harada arXiv:2610.41545v1 (Oct 30), Proposition 3.5(iii), is exact prior for self-orthogonality and is expressly credited. Tonchev 1986, classical Mendelsohn equations, and general LP methods are credited. Targeted recent and older literature searches found no identical quantitative restriction; that is not an exhaustive priority guarantee.

No construction or unrestricted nonexistence result is claimed. No external review or proof-assistant formalization.