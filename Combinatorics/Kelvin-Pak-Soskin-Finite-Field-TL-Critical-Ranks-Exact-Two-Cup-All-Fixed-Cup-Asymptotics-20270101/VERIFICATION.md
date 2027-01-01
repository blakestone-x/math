# Verification

Independently cold-reviewed twice: the exact two-cup exterior row-space decomposition, all projective axis/nonaxis capacity and marginal-cost cases, sharp bilinear pairing for any finite q including the binary exceptional even group, and general all-m dimension squeeze, exact projective probability identity, rounding Taylor estimate, and stability in every normalized factor chart. The parent rank representation is cited immutably. No nondegeneracy assumption about generic finite-field self-pairings is made.

## Reproduce
```sh
python3 verify_two_cup.py
python3 verify_allm_binary.py
```
Compare output with the respective `.out` files.

Two-cup: exact finite-field complement determinant and exterior coefficients; 9,548 exhaustive factor configurations and 94 sharp pairing constructions, fields q=2,3,4,5,7,8. GF(4) and GF(8) use actual polynomial quotient arithmetic (not modular integer arithmetic); exceptional binary t=10,16 tested. All-m: exact F2 row bitsets, direct complement determinants and exterior coefficients, actual coefficient Gram pairing ranks, 29 cases across m=2,3,4 up to t=14. Confirms B≤rank Y≤rank H≤B+E and relevant exact balanced count checks. At q=2,m=3,t=14, B=224, rank H=267 and rank Y=248, concretely distinguishing factor and pairing ranks.

## Prior
Pak–Soskin arXiv:2612.47933v1 Lemma 5.1, Rhoades–Skandera 2005 Propositions 3.10/4.3/4.7, and immutable critical-coordinate predecessor are credited. Kovačević arXiv:2605.23291v2 (revised Nov 10 2026), Corollary 4.1, Eq. 4.4, Theorem 4.4/Eq. 4.12, and the broader Theorem 3.5 establish the entire projective sampling extremum and stability used here. Published DOI10.1016/j.disc.2026.115585. Earlier Delić–Ivetić 2025 and Anari–Oveis Gharan–Vinzant 2021 credited. Targeted recent and older TL exact-rank searches found no exact matching finite-field rank transfer; no absolute priority claim. Finite checks corroborate, not replace, analytic proofs.


Independent local Python replays reproduced both expected outputs.
