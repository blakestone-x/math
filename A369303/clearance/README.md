# A369303 · How early must the protected holes disappear?

**13 December 2026 · AI-assisted proof proposal · The leading-8 bit remains open**

[Six-page proof](proof.pdf) · [Editable source](proof.tex) · [Exact arithmetic](verification.txt) · [Actual-seed replay](replay.txt)

In Scott R. Shannon's [A369303](https://oeis.org/A369303), put $B=8T$.
Use the eighth [boundary trial](../boundary/README.md) at $T=10^{29}$ with its exact inherited holes, or a sufficiently large true scale $T=10^k$.
At the first output at least $B$, every integer in

$$[B-95{,}045{,}658{,}763{,}195{,}997{,}638{,}984,B)$$

lacking all nine pairs $r7$ for $1\le r\le9$ is still unused.
The [stabilization result](../stabilization/README.md) gives the dense leading-8 alternative exactly when no earlier hole remains at the output **equal to** $B$.

## An earlier test for a surviving hole

Find the first **single-digit request for 8 answered at or above $7T$** from the crossing onward. Its answer may itself be $B$. For all the protected no-8 holes to disappear by $B$, both lower bounds must hold **strictly before** this test.

| Protected set | Unused at crossing | Minimum used before test |
|---|---:|---:|
| No pair $r7$ | 10,866,939,237,259,914,118,047 | 9,924,336,348,768,124,518,781 |
| Also lacking 8 | 762,499,536,049,318,910,019 | 731,727,551,258,172,315,670 |

**If either bound fails, at least one protected no-8 hole in the last hundred survives**, forcing the sparse leading-8 alternative. The second bound requires over 95.96% of the protected no-8 holes to have disappeared by the test. We have not evaluated the actual state at this event.

Every inherited hole below $7T$ lacks 7. When the test answer appears, any remaining inherited holes also lack 8. The [transition bound](../boundary/proof.tex) keeps all new answers below $9T$, so inherited holes are then inaccessible. Each remaining protected no-8 hole requires a singleton 7. The two preceding outputs limit how many such choices are possible in a final interval. Applied first to the last ten, then to the last hundred, this forces entire earlier sets of matches to have appeared. The count uses their exact union. In the four-digit case, six additional suffix requests can include two ending in 9. At least four are low-digit pairs, of which three suffice for the bound.

A separate necessary condition concerns the last thousand. Let $G$ count inherited outputs immediately followed by a value in $[B-1000,B)$ between crossing and stop. Let $G_0$ count those inherited outputs ending in zero. Clearing all 528 protected no-8 holes there requires $G+G_0\ge155$ and hence $G\ge78$.

## Checks and limits

Run from this directory with Python 3.10 or later, assertions enabled, and LaTeX.

~~~sh
python3 -B verify.py | diff -u verification.txt -
python3 -B check.py | diff -u checks.txt -
python3 -B replay.py | diff -u replay.txt -
pdflatex -interaction=nonstopmode -halt-on-error proof.tex
pdflatex -interaction=nonstopmode -halt-on-error proof.tex
~~~

[Forward counts](verify.py) evaluate 3,396 lists of requests. [Reverse counts](check.py) use the digits of the complementary offset and agree on [all 6,792 comparisons](checks.txt). [Direct replay](replay.py) starts at $1,2$ and continues to the first output equal to 800,000.

**The same test can fail at small scales.** At $B=8000$ the maximum reaches 10,711, and 39 outputs below $7T$ occur after the test. Six protected-type targets in the final ten remain at the test and all six clear by the stop. The [earlier examples with artificial histories](../recurrence/proof.tex) also illustrate why access to inherited holes must be justified. Neither a finite replay nor freely chosen holes can determine the limiting bit.

The next question is whether a request shared by the whole band can reach the last hundred before the test, or four distinct digits $t$ in $1,\ldots,6$ can each send $t$ or $9t$ to the last ten. Excluding both would prove the sparse alternative. The argument awaits external review and formal verification.
