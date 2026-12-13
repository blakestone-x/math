# The first exchange between 57 and 87 in A369303

**13 December 2026 · AI-assisted proof proposal · The leading-8 bit remains open**

[Nine-page proof](proof.pdf) · [Editable source](proof.tex) · [Exact restart states](trials.txt) · [Audit notes](AUDIT.md)

At the eighth [previous restart](../groups/README.md), an 87 request has already reached beyond the range used by the other selectors. How long does its cutoff stay ahead of 57, given that the two requests can take each other's candidates?

The first reversal is at step **80,628,540,788** after that restart. The 87 cutoff is at offset 88,738,379,530. Request 57 takes offset 88,738,379,557, a match for **both** 87 and 57. In all eight trials the first overtaking value is a shared match. [The transcript](trials.txt) gives the exact times, previous leaders and new answers.

## The eighth continuation

The first ordinary selector to take a 57 or 87 match does so at step 580,269,415,916. It requests 67 and takes offset 575,466,070,200. The exceptional cutoffs have exchanged order **76,656 times** before that step. This count stops at first contact.

The computation then evaluates 91 stretches where the trailing request and the ordinary ones can use a common list. Elsewhere the two exceptional requests themselves can share a list. One such stretch covers 478,365,442 outputs with only three direct choices at the end.

At step **8,801,254,211,200**, write

$$
H=8{,}800{,}000{,}000{,}000,\qquad Z=8{,}820{,}834{,}573{,}389.
$$

Use the origin $E=8\cdot10^{31}-10^{28}+76774717273758\cdot10^{14}$ from the previous proof. The last two answers are $E+H-2,E+H-1$. Among values $E+x$ with $x\ge0$, exactly the following are occupied.

* Every offset below $H$.
* The 1,810,908,991 offsets in $[H,Z]$ containing 57.

Earlier frozen holes remain unchanged. Across the first seven trials through their first exchanges and the eighth through this new state, the computation adds **9,328,952,856,238** greedy outputs to the previous work.

## How the calculation is certified

Each phase partitions candidates into matches of the leading request, matches of the other request only, and misses of both. At an exchange, the shared positions are reassigned by rank. Three prefix inequalities bound the first possible event. A lag-two recurrence then recovers a distant state only when every interval for its ranks collapses to a singleton. All score summaries retain the exact total and maximum prefix, suffix and subinterval sums, including after a match.

The proof uses [the event calculations](engine.py), [ordinary contacts](drain.py), [long shared stretches](common.py) and [the trial driver](trial.py). The [separate small checks](check.py) include 12,096 literal score summaries, 72 occupied sets and 575 isolated endpoints.

## Replay

Use Python 3.10 or newer with assertions enabled, plus LaTeX for the manuscript. No third-party Python modules are needed.

~~~sh
python3 -B trial.py | diff -u trials.txt -
python3 -B check.py | diff -u checks.txt -
pdflatex -interaction=nonstopmode -halt-on-error proof.tex
pdflatex -interaction=nonstopmode -halt-on-error proof.tex
~~~

[Trial transcript](trials.txt) · [Diagnostic results](checks.txt)

## What remains

The [decision theorem](../symbolic/README.md) needs the final retained hole set after all eight boundaries. This computation still lies inside the first region with two exceptional requests. There is no general runtime claim for later phases. Can repeated ordinary-contact stretches be combined into one forced reset, especially when the test on page six first fails? Any extension must handle a pair spanning the prefix and suffix.
