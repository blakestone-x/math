# One simple pole with and without balanced probes

[One-page brief](brief.pdf) · [Editable brief](brief.tex) · [Combined paper](paper.pdf)

With rational scattering, hot and cold temperatures 2 and 1 and a single mode per external lead, the global **one-pole elastic power maximum is between 0.21799281600 and 0.21799281601**. Both bounds hold at the [reference heat cap](../2026-12-19-two-poles/paper.md) and without a heat constraint. A four-port reciprocal switch with one simple matrix pole and two self-consistent probes gives **over 12.67% more gross power** at that cap. A cooler version delivers **over 12.59% more power using less heat than every elastic one-pole maximizer**.

The switch has determinant degree two and an extra pair of internal ports. The direct design needs only degree one. These are proposed mathematical results in an ideal model, without experimental or tolerance claims. Both switches fall short of the **unrestricted** direct optimum 0.31634671137. Whether any simple matrix pole with arbitrary background and probes can beat that benchmark remains open here. Several new exclusions apply regardless of rank and background.

## Reading guide

* [Elastic maximum and switch designs](elastic.md) proves the direct interval and both performance gains. See the [global cover](elastic.txt) and [equilibrium checks](witness.txt).
* [Anchor price](anchor.md) introduces nonlinear offsets in the Fermi logits, proving efficiency ceilings even with arbitrary finite probe counts. [Centered moments](kurtosis.md) strengthens the constant. [Exact comparison logs](anchor.txt) and [polynomial check](kurtosis.txt) are included.
* [Temperature and logit tests](pressure.md) prove further exclusions. For example, every pole center with half-width at least 1.96 and bias between zero and 1.089 has power below 0.31555 at the cap. See the [interval log](width.txt) and [rational log](pressure.txt).
* [Narrow-line bound](narrow.md) gives a complementary estimate at small linewidth uniformly in the center. See the [rational check](narrow.txt).
* [Numerical exploration](search.md) documents local searches in unitary families and a relaxed cone. [The run log](search.txt) includes unsuccessful-start counts by subtraction and a quadrature comparison. No optimization trace is used as proof.

## Reproduction

Use Python 3.10 or later with assertions enabled and a C++17 compiler on a platform with correctly rounded IEEE binary64 arithmetic, including square root. Use round to nearest and disable contraction and fast math. The proof uses the standard libraries only. Both C++ checkers include [the interval layer](interval.hpp).

~~~sh
python3 -B witness.py
python3 -B kurtosis.py
python3 -B anchor.py
python3 -B narrow.py
python3 -B pressure.py
g++ -std=c++17 -O3 -ffp-contract=off elastic.cpp -o /tmp/elastic-cover
/tmp/elastic-cover
g++ -std=c++17 -O3 -ffp-contract=off width.cpp -o /tmp/width-cover
/tmp/width-cover
~~~

The [elastic certificate](elastic.cpp) should pass the entire domain. The [width certificate](width.cpp) should pass four width rows and four logit rows. Decimal diagnostics are rounded. Use the pass/fail checks for verification. Python scripts [witness](witness.py), [kurtosis](kurtosis.py), [anchor](anchor.py), [narrow](narrow.py) and [pressure](pressure.py) use integer or rational comparisons.

The optional search uses NumPy and SciPy. The [PDF build](paper.py) uses Pandoc and pdfLaTeX. Regenerating the PDF embeds repository links in place of relative links.

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B search.py
python3 -B paper.py
pdflatex -interaction=nonstopmode -halt-on-error brief.tex
~~~
