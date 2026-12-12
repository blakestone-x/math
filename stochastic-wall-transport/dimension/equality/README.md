# A dimension advantage can vanish and return

[Three-page proof](Return.pdf) · [Editable source](Return.tex) · [Extended interval](extended-interval.md) · [Exact transfer](extended_interval.py) · [Fresh audit](extended-audit.md) · [Parent paper](../Dimension.pdf) · [Prior literature](../prior-art.md)

**Internally checked, pending external mathematical review.** Keep the slab height one, all horizontal periods $2\pi$ and the total gradient budget $B^2$ fixed across dimensions. An additional horizontal direction expands the set of available squared frequencies. Its advantage can disappear over an interval and then reappear at a larger budget.

| Budget | Dimension 3 | Dimension 4 |
|---|---:|---:|
| $B=8$ | $\le 1.359067$ | $\ge 1.359298$ |
| $\lvert B^2/2-72\rvert\le 1/160$ | Same optimum in all dimensions | Same optimum in all dimensions |
| $B=16$ | $\le 2.002346$ | $\ge 2.002379$ |

This makes the set of budgets where dimension four strictly improves on three disconnected. At 12 the common flux lies in $[1.670126548991,1.670126549186]$. The exact boundaries of the interval of equality remain open. The extended transfer enlarges the certified half-width in $b=B^2/2$ by a factor of 3.125.

## Reproduce

From this directory with Python 3.10+ and assertions enabled, run


```sh
set -e
python3 equality.py
python3 reunion.py
python3 interval.py
(cd ../gaps && python3 gaps.py && python3 gap_crosscheck.py && python3 verify16.py)
```


All checks use the Python standard library. The JSON files contain the exact witnesses. The finite claims can be audited without running any numerical optimizer. The proof builds on [the earlier dimension argument](../Dimension.pdf), including its independent-of-budget exclusion of squared lengths at or below 20.

- [Primary calculation](primary.md) and [transcript](checked.txt) use Hermite interpolation, exact reciprocal bounds, and directed block elimination.
- [Independent calculation](independent.md) and [transcript](results.txt) use Bernstein products, two different step functions, a bound on the integrated error from replacing the squared potential by cell averages, and scalar elimination. The final bound in this note concerns $B=12$.
- [Interval arithmetic check](interval.py) and [transcript](interval.txt) use exact scalar inequalities, with $I,J$ copied from the primary transcript. The argument is Section 3 of the new paper. It transfers the proven slack to the unknown optimum over the full stated budget interval.
- [Strict comparisons](../gaps/README.md) include $B=8$. At $B=16$ the [two checkers](../gaps/verify16.py) reuse those implementations with [one additional witness](../gaps/dim4-16.json). Its wavevector is $(5,1,1)$ of squared length 27, its scale integer is 2755235183, and the stretch integer is 1000030. Use 6 subintervals per panel. [Both calculations](../gaps/verified16.txt) cover all 256 positive sums of two squares through 759 and use the mass term above this range.

The examples are statements about a mathematical conductivity model. They give no claim of industrial or experimental benefit.
