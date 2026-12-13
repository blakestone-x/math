# Queue balances shorten the leading-8 trials

**13 December 2026 · AI-assisted proof proposal for external review**

[Manuscript](proof.pdf) · [Editable source](proof.tex) · [Arithmetic certificate](verify.py) · [Exact output](verification.txt) · [Audit and limitations](AUDIT.md)

For Scott R. Shannon’s [A369303](https://oeis.org/A369303), the [stabilization result](../stabilization/README.md) leaves two possible intervals of accumulation for the proportion of fixed points. A single seed-independent bit distinguishes them.

The bit can be determined by eight trials at $T_*=10^{31}$, each taking fewer than $10^{28}$ greedy outputs. This reduces the [preceding bound](../windows/README.md) by a factor of 100. The global number of active holes before crossing, from a clean record in the preceding block, is at most $6\cdot10^{24}$.

**The bit is still open.** Even the reduced prescription is far too long for direct execution.

## What can be computed together?

For a set $I$ of pair requests ending in the current digit, assign each hole its indicator of ending in a selector from $I$ minus its indicator of matching at least one request in $I$. Between two times, the total score changes by the score of the newly covered interval, plus the number of choices from outside $I$ taking an $I$-match, with error at most two from the pending selectors.

The same identity handles the nine-pair bottleneck and the last two levels of a nested decimal marker. In those final levels, one or two request types still depend on the suffix. A joint bound for their scores controls what happens when one takes a match of the other. The proof uses ordered cutoffs throughout. The exact trial keeps their candidate identities through all eight crossings.

There is also a barrier in the genuine history. Two specified individual cutoffs switch order more than $6\cdot10^{21}$ times in **each** trial, even within a common prefix. The same holds after the corresponding records in every sufficiently late true history. A partition requiring fixed cutoff order would need at least that many pieces. Grouping requests with the same current eligibility remains possible. The next question is how such groups can separate later without losing the identities of earlier holes.

## Reproduction

From this directory, with Python 3.10 or later and LaTeX, run

```sh
python3 -B verify.py | diff -u verification.txt -
python3 -B check.py | diff -u checks.txt -
python3 -B trial.py | diff -u trials.txt -
pdflatex -interaction=nonstopmode -halt-on-error proof.tex
pdflatex -interaction=nonstopmode -halt-on-error proof.tex
```

[Literal checks](check.py) · [Results](checks.txt) · [Trial program](trial.py) · [Short trial results](trials.txt)

The certificate checks the rank bounds, score maxima, all eight nested markers, terminal clearance and the order-switch inequalities. The literal tests compare 88 complete score summaries with explicit four-digit words and check 4,599 balance identities. On 24 artificial short windows the 90-cutoff implementation agrees with a separate direct search on every choice and every remaining hole. The program’s `--full` mode describes the finite decision and has not been run.

The [density](../density/README.md), [stabilization](../stabilization/README.md), [recurrence](../recurrence/README.md) and [window](../windows/README.md) arguments supply earlier results as identified in the manuscript. Formal verification and external review remain outstanding.
