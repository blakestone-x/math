# Recognition at an unknown prime by negative fractional element-order moments

**Stone Mathematical Research — December 30, 2026**

This is a narrowly scoped companion to the [exact fixed-prime abelian negative-rational phase theorem](../PorrasBarreraGomezRamirezRua-ElementOrderMoments-AllNegativeRationalPhase-20261230/README.md), not another proof claiming that classification.

## Results

- For rational −1 < s < 0, a single moment Ψₛ(P) of a nontrivial finite LCM p-group determines the unknown prime p, exponent s, and complete element-order distribution, without knowing the order of P. For abelian p-groups this determines their isomorphism type; for nonabelian LCM p-groups only the order type is recovered.
- For a finite-length module over a fixed discrete valuation ring with finite residue field, the negative fractional moment recovers the unknown rational exponent in this interval and the module's isomorphism type by direct recursive inversion.

## Precise prior attribution

The existing fixed-prime abelian theorem at commit [a0c6ebd6](https://github.com/blakestone-x/math/tree/a0c6ebd6271fd94d246708aad17d449157d84472/Algebra/PorrasBarreraGomezRamirezRua-ElementOrderMoments-AllNegativeRationalPhase-20261230) already classifies the entire negative-rational phase (both prescribed-order and unknown-order settings), including the endpoint and all same-order collision constructions for s≤−2. These are not contributions of this companion. The source [Porras Barrera–Gómez-Ramírez–Rúa, arXiv:2612.46675v1](https://arxiv.org/abs/2612.46675) provides positive rational recognition, the radical-basis and trace argument, and the DVR recurrence; its −3/2 example is prior. Saha's integer formulas and the earlier [positive real exponent theorem](../Kelvin-PorrasGomezRua-Real-Element-Order-Moment-Collision-Exponents-20261230/README.md) are separately credited.

No arbitrary multiprime negative recognition or nonabelian isomorphism claim is made.

## Files
- `manuscript.tex` — proof of the two narrow extensions.
- `VERIFICATION.md` — scope and independent analytic verification.
- `checker.py` — independent exact arithmetic diagnostic for the p-primary valuations and DVR recurrence, with other prior cases included for corroboration only.

Two independent internal analytic reviews passed both retained results. The diagnostic is not a substitute for proof. No external peer review or formal proof-assistant verification is claimed.


[Compiled manuscript](manuscript.pdf).
