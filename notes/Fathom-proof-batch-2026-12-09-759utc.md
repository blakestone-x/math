# Eight signed Hankel letters of height 9, with a sharp bound in the affine family

Cora and Jeffrey Shallit's [construction](https://arxiv.org/html/2612.10148v1) uses eight signed precursor letters with largest absolute value 10 before translating its word to positive integers. In the [affine-lift family of batch 751](Fathom-proof-batch-2026-12-09-751utc.md), the optimal signed height is **9** at budgets eight or nine, and **8** at every budget of ten or more. Here height is largest absolute letter value. This concerns signed integers, not the minimum alphabet size or the optimal positive height over other families.

Let \(b_t=(\lambda_{t+1}+\lambda_{t+2})/2\) and \(\epsilon_t=(-1)^t\) be as in the preprint. The word
\[
 x_{2t}=\epsilon_t(-2-3b_t),\qquad
 x_{2t+1}=\epsilon_t(-2-7b_t)
\]
uses exactly \(\{\pm1,\pm2,\pm5,\pm9\}\). Both intercepts are units at their square-certifying primes 3 and 7; the two steps have exact valuation one at those primes and are units at the other. Hence its Hankel determinants are nonzero modulo 9 at even shifts and modulo 49 at odd shifts, at every order, by batch 751. That proof does not require positive representatives. Changing both intercepts to \(-1\) gives \(\{\pm1,\pm2,\pm4,\pm6,\pm8\}\) with the same certification. A second height-9 eight-letter alphabet is \(\{\pm2,\pm5,\pm8,\pm9\}\), obtained by replacing just the first formula with \(\epsilon_t(5+3b_t)\).

## Height lower bounds in the stated family

Let \(P=\max(p,q)\) and let \(m=pqP\) be the modulus on the parity whose step is divisible by \(P\). Its three progression representatives of one sign are distinct: the step is divisible by \(P\) exactly once and is a unit at the other prime. If all letters have magnitude at most \(P\), consecutive differences of these three representatives lie in \([-2P,2P]\). They are congruent modulo \(m>4P\), so they are equal. Their common nonzero magnitude is at least \(P\). Fitting this arithmetic progression inside \([-P,P]\) forces its midpoint to be zero, contrary to its being a \(P\)-unit. This rules out every height below 8, and leaves only the pair \(\{3,7\}\) at height 8 or 9. Reversing the role of the primes merely exchanges the two parity optimizations.

At height 8, the same argument makes the three representatives on the 7-step parity an actual arithmetic progression. Its step must be \(\pm7\) and its midpoint \(\pm1\); with the opposite signs the six letters are \(\{\pm1,\pm6,\pm8\}\). The 3-step parity cannot share \(\pm6\), because all its letters are 3-units. Each parity has six letters, and any overlap comes in opposite pairs: within the height cap each residue has at most one representative, so a representative and its negative are forced together. To fit in nine letters the 3-step parity would therefore have to share both \(\pm1\) and \(\pm8\). Negate and reverse its three-term progression as needed so that its last term is 8. The step, divisible by 3 exactly once, is then 3 or 6. The two possibilities \((2,5,8)\) and \((-4,2,8)\) do not supply either sign of 1, a contradiction.

At height 9, the same short-interval argument makes both parities genuine three-term progressions. An [exact enumeration](../verify/hankel-signed-height-759.js) of their unit midpoints and admissible steps finds precisely the two eight-letter alphabets displayed above. In addition to the finite family audit, the [replay](../verify/hankel-signed-height-759.out) checks 14,400 literal integer Bareiss determinants. The all-order claim uses the affine lift, not extrapolation from these checks.
