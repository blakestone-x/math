# A369303 · How far can a request from an earlier block reach?

**14 December 2026 · AI-assisted proof proposal for review · The leading-8 bit remains open**

[Nine-page proof](proof.pdf) · [Editable source](proof.tex) · [Exact arithmetic](verification.txt) · [Second calculation](checks.txt) · [Small-scale replay](replay.txt) · [Sources and limits](SOURCES.md)

For Scott R. Shannon’s [A369303](https://oeis.org/A369303), write $B=8T$. Use the eighth [boundary trial](../boundary/README.md) at $T=10^{29}$ with the actual holes inherited from the first seven trials, or any sufficiently large true scale $T=10^k$.

The first output at least $B$ is the crossing. The output equal to $B$ is the stop. Let $\tau_p$ be the first single-digit request for 8 answered at or above $pT$ from crossing through stop. These events can coincide. All test counts are taken **strictly before** the specified answer.

At crossing, every value in the following set $A$ is unused. In

$$[B-95{,}045{,}658{,}763{,}195{,}997{,}638{,}984,B)$$

take all numbers lacking each pair $r7$ with $1\le r\le9$. Let $X$ be those also lacking 8. To clear just the eight members of $X$ in the final ten by the stop, the counts already used must satisfy **all six** lower bounds.

| Test | Required in $A$ | Share exceeded | Required in $X$ | Share exceeded |
|---|---:|---:|---:|---:|
| $\tau_5$ | 5,423,434,055,082,122,928,005 | 49.90% | 292,928,710,989,526,849,594 | 38.41% |
| $\tau_6$ | 10,584,490,831,702,275,069,411 | 97.40% | 611,103,148,438,666,970,952 | 80.14% |
| $\tau_7$ | 10,861,601,877,696,992,124,920 | 99.95% | 757,162,176,486,396,916,909 | 99.30% |
| Entire sets | 10,866,939,237,259,914,118,047 | | 762,499,536,049,318,910,019 | |

No restriction on when a shared request reaches the final hundred is needed. Failure of any bound leaves a survivor in the last ten, forcing the [sparse alternative](../stabilization/README.md). The actual test counts are unknown.

## Why the inherited outputs matter

A request ending in 1, 2 or 9 after crossing needs an immediately preceding output below $3T$. A score on intervals of the first three crossings bounds these distinct predecessors by **459,404,287,615,396,401**. Separate bounds apply below $4T$ and $5T$.

Suppose, for example, that a 92 request takes a value in the final hundred. All earlier 92 matches must be used. Discard from $A$ the matches through every cutoff ending in 3 through 8. Among the remaining candidates outside the final hundred, each 92 match consumed one of the scarce predecessors. A count of decimal continuations bounds the fraction containing 92 from below, uniformly in the active cutoffs. This forces almost all of $A$ to have disappeared before $\tau_3$. The argument applies to other pairs and earlier blocks. The [previous final-ten argument](../retirement/README.md) determines which such requests are required.

There is also an order constraint. Suppose fewer than 10,091,699,258,363,787,001,793 members of $A$ have appeared before $\tau_1$ and fewer than 10,640,392,219,244,275,054,338 before $\tau_5$. Clearance then requires $B-6$ before $\tau_5$, followed strictly after that test by **three consecutive answers** $B-10,B-3,B-9$ via requests $7,97,7$.

## Reproduction

Use Python 3.10 or later with assertions enabled and LaTeX. Run in this directory.

~~~sh
python3 -B verify.py | diff -u verification.txt -
python3 -B check.py | diff -u checks.txt -
python3 -B replay.py | diff -u replay.txt -
pdflatex -interaction=nonstopmode -halt-on-error proof.tex
pdflatex -interaction=nonstopmode -halt-on-error proof.tex
~~~

[The certificate](verify.py) uses integer and rational arithmetic. [A separate calculation](check.py) checks 2,560 full interval summaries, 5,628 bounds on continuation ratios and 194 exact word counts. [The replay](replay.py) logs the two predecessors for each last-ten answer at three scales. At $B=8000$ six targets open at $\tau_7$ subsequently clear by requests for 99. [The failed extensions](FAILURES.md) explain why this small scale and freely chosen histories cannot be used for the decision.

**Next question.** Can the true count before $\tau_5$ reach 5,423,434,055,082,122,928,005? Even below the larger conditional bounds, excluding the consecutive triple would certify a survivor. External review, formal verification and priority confirmation remain outstanding.
