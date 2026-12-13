# How close can a clean start be in A369303?

**13 December 2026 · Proposed bounds and a compression counterexample · External review pending**

[Ten-page proof](proof.pdf) · [Editable LaTeX](proof.tex) · [Exact inequalities](verify.py) · [Output](verification.txt) · [Trial code](trial.py) · [Short tests](trials.txt) · [Counterexample](obstruction.py) · [Both traces](obstruction.txt)

The eventual leading-8 bit remains open. For [Scott R. Shannon’s A369303](https://oeis.org/A369303), let $T=10^k$. At a **clean record** the current maximum $Z$ immediately follows $Z-1$, and every smaller number containing the leading digit of $Z$ has appeared. This supplies a place to restart the greedy calculation with only the earlier, temporarily inaccessible omissions.

* **Smaller trial.** At all eight boundaries $qT$, $1\le q\le8$, an explicit clean record within $10^{30}$ values of the boundary works for every sufficiently large $k$. Eight trials at $T_*=10^{33}$, each below $10^{30}$ outputs, recover the stabilized sets of omissions. The [previous cap](../recurrence/README.md) was $10^{49}$ outputs per trial. Ninety integer cutoffs encode occupancy across all the trial intervals.
* **Lower bound.** For $2\le q\le8$ there is no genuine clean record in the last $15\cdot10^{23}$ positions below $qT$ for sufficiently large $k$. Starting at any genuine clean record in the preceding block requires **more than $10^{24}$ greedy steps** just to cross. This rules out an inexpensive evaluation by moving the clean start closer and still computing one choice at a time. It gives no lower bound on a method that can skip choices.
* **Residue counts lose order.** For any fixed $m\ge3$, two artificial clean starts at $8T-2$ have the same ordered list of request sets and the same histogram of first $m$ digits, request sets and residues modulo $10^m$. One leaves nothing below $8T$ when $8T$ is chosen. The other leaves $T-1$ and $8T-1$. These starts vary with the scale. The lower bound excludes them as late crossings from any one fixed seed list.

## Why the bounds differ from the previous prescription

For the upper bound, an answer whose last digit falls outside the leading group of request types uses up one future opportunity to serve that group. Equation (2) charges for those answers explicitly. Equation (4) combines all the rank intervals and counts aligned decimal blocks at every smaller length. Maximizing the current record minus a slope times elapsed steps then gives a contraction estimate on successively narrower intervals where more pairs are guaranteed. This lets a 16-digit marker replace a long run of fully matching values at the original hole bound.

For the lower bound, a value containing no pair $rd$ with $r\ne0$ in the final part of the leading-$d$ block needs a single-digit request. Count ten units for each such value and subtract one unit for every position. A short decimal recursion finds a suffix whose score is too high to be covered by the available zero selectors before any purported late clean record. A separate bound on how fast the current maximum can advance converts distance into elapsed steps.

## Replay

Python 3.10 or newer with only the standard library is sufficient. Run from this directory, with assertions enabled.

```sh
python3 -B verify.py | diff - verification.txt
python3 -B trial.py | diff - trials.txt
python3 -B obstruction.py | diff - obstruction.txt
pdflatex -halt-on-error proof.tex
pdflatex -halt-on-error proof.tex
```

The first check uses integer and rational arithmetic. The second compares all choices and all final omissions with a literal search on 24 artificial starts. The third reproduces the 47-step and 45-step counterexample traces and compares four parameter pairs. The proof explains why the example persists at every stated scale. The `--full` mode of [trial.py](trial.py) is an executable prescription, far too long for an ordinary machine. It has not been run.

## Dependencies and next question

The [density proof](../density/proof.tex) provides the first cleared record. The [stabilization argument](../stabilization/proof.tex) explains why emptiness after the eighth transition means almost all leading-8 indices are fixed. The [recurrence proof](../recurrence/proof.tex) supplies intermediate clean records and the bound allowing old answers during a crossing. The present work uses the same permutation rule and does not need any finite extrapolation.

A single universal marker after the global hole estimate wastes most of the available decimal interval. A shorter direct start runs into the lower bound, and merging holes by residue counts runs into the counterexample. Can a long segment be certified by a joint update of the ninety cutoffs and the two most recent outputs, while preserving the order of the competing requests? Such an update would address the cost left open by these bounds.
