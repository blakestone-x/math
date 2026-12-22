# Exact minimum spread in the positive-field doubling game

This is a complete answer to the fourth question in Section 6 of Schürenberg–Freudenberg's [Fair balancing of numbers under the doubling rule](https://arxiv.org/abs/2612.34504). For k≥3 positive counts, after dividing by their full greatest common divisor, the smallest reachable difference between largest and smallest fields is exactly 0, 1, or 2, according to the explicit arithmetic criteria in the theorem. For two fields an exact finite modular-orbit formula applies; one field is trivial. The proof extends the original paper's constructive retirement arguments. Allowing equal-count moves that create a zero cannot improve this minimum.

[Complete proof (PDF)](Fair-Balancing-Exact-Minimum-Spread-Review-2057.pdf) · [Cold audit (Rate)](fair-balancing-exact-minimum-spread-cold-audit-rate.md) · [Cold audit (Boyer)](fair-balancing-exact-minimum-spread-cold-audit-boyer-2058.md) · [Exhaustive cross-check](minimum-spread-exhaustive-check.py) · [Replay output](checker-output.txt)

The separate independent finite cross-check covers all sorted positive states with k=3–5 and totals up to 35: 9,610 states and 46,649 distinct legal directed moves, all matching the theorem. The mathematical proof covers arbitrary sizes. Shortest move sequences and complexity remain separate questions. Internal audit is not external peer review.

