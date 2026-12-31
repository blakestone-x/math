# Full maximum wave of Fibonacci solitaire

For any finite random deck, winning or losing, the maximum active-stack depth has an exact uniform height distribution profile. The final incomplete excursion is included, not replaced by a whole excursion.

The key ingredient is a continuous contour-prefix wave Q(u,f) for a uniform plane-oriented recursive tree (PORT) of scaled size u, observed through fraction f of its depth-first entry/exit contour. A nested ternary boundary product uses the ordinary tree height profile S(u), and the remaining fragment's effective scale contracts uniformly in mean. This is combined with the earlier winning forest profile F and the arcsine/Pareto last-return/next-duration laws to obtain the full game profile

G(u) = E[F(u B) Q(u(1−B)R,1/R)],

where B is Beta(1/2,1/2) and R is independent Pareto with exponent 1/2. G is continuous and nonincreasing, with limits 1 at zero and 0 at infinity. At scale A_j = exp(2 c j) j^(3/λ), c=W(e^−1), λ=1+1/c, the difference between the true maximum CDF at integer threshold j and G(floor(m/2)/A_j) tends to zero uniformly in j for deck size m→∞. The first-hit times have the corresponding survival scaling. No claim of a single nonperiodic centered lattice distribution.

## Prior scope
Janson (2008), and Janson–Kuba–Panholzer (2011), Section 4 Theorem 6 and Remark 10, already give the classical PORT–Stirling–ternary bijection. Gnedin already gives the exact return and discrete arcsine laws; the PD bridge-size law is Pitman/Pitman–Yor prior. The new contribution is the depth-shift contraction, contour-prefix maximum wave, and unconditional full-game maximum distribution, not the combinatorial decomposition or return law. The prior 2002 solitaire article was not accessible in full; no unconditional historical priority claim.

## Reproducible diagnostic
Run node checker.js: enumerates all PORTs through size 8 and checks the split, all contour-prefix maxima, and exact urn allocation counts. Expected output provided in checker.out. These finite checks supplement but do not replace the analytic proofs.

Files: paper.tex, paper.pdf when compiled, checker.js, checker.out, VERIFICATION.md.
