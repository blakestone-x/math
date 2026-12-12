# Big Math Research · 12 December 2026 · Checkpoint 03

## What changed

The strongest proposed classification in this batch concerns [Krizek’s second divisor identity](../A245212-three-primes/proof.pdf). A putative counterexample must have **at least four distinct prime factors**. The two code certificates give numerically smaller upper bounds than the [displayed comparison table](https://aeb.win.tue.nl/codes/Andw.html) for length 32 and distance 12. The remaining work develops theorems on roots, divisibility and spectra, with different scopes.

These are AI-assisted proof drafts. Rerunning the supplied programs verifies their stated computations. The deductions that cover infinite families still need external mathematical review. The historical release counts on the [scoreboard](../SCOREBOARD.md) are unchanged.

## Results and checks

| Question | Proposed result | Reproduction and review |
|---|---|---|
| [OEIS A245212](https://oeis.org/A245212) | [Through three distinct primes](../A245212-three-primes/README.md) with all multiplicities free. [Effective finiteness](../A245212-two-primes/fixed-support-size.md) at each fixed number of distinct primes greater than one. | [Two odd primes](../A245212-two-primes/README.md) uses 56,555,123 final tests. [Three odd primes](../A245212-three-primes/verify.py) uses 21,160 leaves and a [second derivation](../A245212-three-primes/crosscheck.py) uses 6,975 direct tests. Review the noncancellation lemma and the two rational gap bounds in Part III. |
| [Constant-weight codes](../constant-weight-32-12-neighbors/README.md) | $A(32,12,14)\le2132$ and $A(32,12,16)\le2643$. The comparison table displays 2140 and 2652. | [Integer certificate](../constant-weight-32-12-neighbors/verify.py). The largest coefficient of the contradiction is negative at both weights, even at its maximizing overlap. Neither exact maximum is known from this calculation. |
| [Generalized Franel sums](../Franel-row-limits/proof.pdf) | For either same-parity exponent pair the normalized slope gains exactly one stable binary digit per row from index five. At [odd primes](../Franel-prime-limits/README.md) the normalized signed change is a translated square after an analytic isometry. | [Odd exponent recurrence](../Franel-row-limits/verify.py) checked on 9,450 row comparisons. [Even powers](../Franel-even-differences/README.md) admit a direct proof. [Odd primes](../Franel-prime-limits/checks.txt) include 251,372 ordered residue pairs. Check coefficientwise precision before dividing by an exponent difference. |
| [Sun’s polynomials](../A000172/offsets/README.md) | Lower density greater than 62.2% for irreducibility at $2^t+2$, greater than 47.4% at $2^t+3$, greater than 46.8% for both at the same $t$. | [118,098 residue classes](../A000172/offsets/verification.txt) plus a proof bounding the infinite tail. The local test is inconclusive for other classes. It does not settle every exponent. |
| [Eulerian squares](../eulerian-expansion/README.md) | For every degree and positive weight all zeros in the closed unit disk are simple and in $[-1,0]$. The proof gives the count at each weight. | [Rational tail estimates and Sturm counts](../eulerian-expansion/check.py) through degree 32 for the latter. The main remaining region is outside the disk. |
| [Line-graph signatures](../Line-graph-signature/phase-extension/PHASES.md) | Conditional on Theorem A, the rank bound extends to arbitrary unit incidence phases on loopless multigraphs. Explicit ordinary simple graphs realize equality nonsingularly at every rank. | [Second review](../Line-graph-signature/phase-extension/README.md) and [77,877 finite phase assignments](../Line-graph-signature/phase-extension/phase_check.txt). The matching induction is still the critical external review target. |

## What to try next

1. **Divisor identity.** Treat the first uncovered supports with four distinct primes. For a fixed cofactor $m$ prime to $q$, the equation forces $q^d\mid H(m)-(q-1)\sigma(m)$. The noncancellation argument excludes a zero difference whenever $m>1$ and equality holds. This can bound the last exponent even when a rational gap is tiny.
2. **Eulerian squares.** Inverting the independent variable introduces different powers for different Eulerian terms. A direct reflection of the disk theorem does not give the other half. Look for an exterior sign count that tracks each term's degree.
3. **Sun.** Use another local prime on the exponent classes that fail the test at three. A failed residue test is not a root witness. Preserve the proof controlling errors when passing from finite periods to infinite sets.
4. **Independent checks.** Rebuild the integer code bounds from direct incidence counts and formalize the [forest matching induction](../Line-graph-signature/all-ranks/proof.tex). In the [binary moment recurrence](../Franel-row-limits/proof.tex), verify the degree-four power sum separately before applying the coarse tail bound. An alternate [finite-polynomial audit](../Franel-even-differences/odd-audit.md) covers the earlier one-row law.

## Published work

[Code bounds, polynomial results and divisor reductions](https://github.com/blakestone-x/math/commit/cd7f6f3448551a326f0a11e38da35be6d1ec554d) · [Franel limits and phase extension](https://github.com/blakestone-x/math/commit/003db4ea2852a52dc29e6c9714101f362d62cea7) · [Three-prime classification](https://github.com/blakestone-x/math/commit/a5a11143c04ef6f5ffbb412e58a784533f692637)
