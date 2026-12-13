# A369303 always makes the same eventual choice

**12 December 2026 · Partial theorem · AI-assisted proof proposal for external review**

[Four-page proof](proof.pdf) · [Editable LaTeX](proof.tex) · [Independent transition checks](verify.py) · [Expected output](verification.txt) · [Earlier density argument](../density/README.md)

The leading-8 blocks of Scott R. Shannon’s [A369303](https://oeis.org/A369303) **cannot switch infinitely often** between sparse and dense. The eventual choice is the same for every fixed finite list of at least two distinct positive seeds. Which of the two choices occurs is still open here.

Put $T=10^k$ and $\lambda=(9+\sqrt{117})/2$. There is a single $e\in\{0,1\}$ such that for each seed list and all sufficiently large $k$ the fixed indices in $[T,10T)$ differ from $[(9-e)T,10T)$ at $O(\lambda^k)$ positions.

| Eventual leading-8 behavior | Subsequential limits of the fixed-point proportion | Width |
|---|---|---|
| Sparse | $[1/81,1/9]$ | $8/81$ |
| Dense | $[1/36,2/9]$ | $7/36$ |

## Why the choice stabilizes

A hole is an unused positive integer below the current maximum. A record $v$ leading with $d$ is clean if the last two outputs are $v-1,v$ and no hole contains $d$. Older holes then stay inaccessible until the next decimal boundary. At any later clean record in that block exactly those same holes remain.

The key estimate concerns short intervals of **record values**. In any interval of length $10^j$, the last $j$ digits run through distinct suffixes. This bounds the number of possible skips uniformly in the size of the earlier prefix. Reapplying the estimate on smaller intervals gives two histories a common clean offset before each boundary. Their remaining older holes are paired by offsets from earlier boundaries. Extending the strings of nines and zeros on the two sides preserves every request, the ordering of every candidate and the last two digits needed by the rule. The least-unused choices agree up to a clean record in the next block.

Thus the entire set of earlier holes, represented by offsets, stabilizes after each transition at $T,2T,\ldots,9T$. The bit $e$ indicates whether this set is empty after the crossing at $8T$. Page four gives a finite prescription using $L=10^{5000}$. Its evaluation is beyond this calculation.

## Scope and prior work

The rule uses the [comma transform](https://oeis.org/A367360), with a zero dropped at the start of a request. The [earlier fixed-point proof](../README.md) reviews the permutation proof of [Olivier Roland and Codex](https://github.com/lefttosolve2/open-math-agents/issues/91639) and their [Lean contribution](https://github.com/lefttosolve2/open-math-agents/pull/94648). The [density proof](../density/proof.tex) excludes a natural density and gives three alternatives. Its estimates supply the fixed-index counts used here. The new argument eliminates the switching alternative and makes the remaining choice independent of the seeds. Formal verification, priority confirmation and external review remain pending.

## Checks and the unresolved obstruction

Run the following from this directory with Python 3.10 or later and a LaTeX installation.

```sh
python3 -B verify.py | diff -u verification.txt -
pdflatex -interaction=nonstopmode -halt-on-error proof.tex
pdflatex -interaction=nonstopmode -halt-on-error proof.tex
```

The checker compares 18,000 complete substring labels at three decimal lengths. A negative control shows why one initial nine may be insufficient. For 27 artificial starts with paired holes it compares literal greedy search with an arithmetic substring index over 260 steps at two different lengths. The test includes earlier holes that are actually filled. It checks the transfer mechanism only. These smaller windows have no proved connection to the eventual bit.

The five-value obstruction for leading digits 1 through 7 breaks down at 8 because requests 8 and 98 can reach $T-2$. A relaxed transition search can admit outputs that violate minimality among the larger candidates. Can one certify a surviving hole at $8T$ or prove full clearance without simulating the full certified window?
