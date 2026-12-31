# Marked renewal forest height wave

An exact full distribution profile for the maximum height of a tied-down forest of independently stopped affine preferential-attachment trees, with Fibonacci solitaire conditional on winning as the unit-fitness case.

For any real fitness r>0, let α=1/(r+1), and let S_r be the individual continuous height wave from the preceding companion. For PD(α,α) ranked masses P_i, the forest maximum wave is

F_r(u) = E[∏_{i≥1} S_r(u P_i)].

It is continuous, tends to one at zero and zero at infinity, and uniformly approximates the finite forest maximum CDF across integer thresholds at the explicit scale A_j. A marked renewal estimate controls the effect of arbitrarily small components. Unit fitness identifies the exact winning-deck maximum stack height profile; no claim for losing decks or incomplete excursions.

## Prior scope
The finite Sibuya renewed-size partition conditioned on a renewal at n is already classical: Pitman, Bernoulli 3(1) (1997), 79–96, Lemma 7, Proposition 8, equations (18)–(22) and (30)–(31), [primary full text](https://www.chapmanhall.com/be/sample/be030104.pdf). The PD(α,α) EPPF and Brownian/Bessel bridge size laws are antecedents. The contribution is the **tree-height marking, infinite product phase profile, and small-tall-block estimate**, not the size partition itself. The exact Gnedin PORT bridge and individual affine profile are mathematical prerequisites. Historical priority of the new formulas remains provisional.

Files: paper.tex, paper.pdf when compiled, VERIFICATION.md.
