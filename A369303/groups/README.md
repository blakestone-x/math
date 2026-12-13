# Splitting nine grouped requests in A369303

**13 December 2026 · AI-assisted proof proposal · The eventual leading-8 bit remains open**

[Eight-page manuscript](proof.pdf) · [Editable source](proof.tex) · [Algorithm](queues.py) · [Eight continuations](splits.py) · [Exact states](splits.txt) · [Audit notes](AUDIT.md)

For [Shannon’s A369303](https://oeis.org/A369303), the [previous queue argument](../symbolic/README.md) proved more than $6\cdot10^{21}$ changes of order of two individual cutoffs in each leading-8 decision trial. The present calculation can advance across changes of order among nine temporarily equivalent requests. It keeps the identities of all the unused numbers when the requests separate.

## What is computed

Start with a fresh interval leading with $d$, with every earlier number containing $d$ already used. Suppose every number in the interval matches all requests ending in $d$ except possibly one pair $rd$, where $r$ is nonzero and different from $d$. The exact state after a prescribed number of greedy outputs, or detection of an earlier exit, takes $O(k^2)$ arithmetic operations on $O(k)$-digit integers. Here $k$ bounds the decimal input lengths. At most 70,143 individual greedy choices are needed per endpoint, independently of interval length. Binary search finds the first exit.

Applied to the eight starts of the previous proof, this evaluates **115,004,406,131,650 greedy outputs** in total. In each run the exceptional selector 8 proceeds beyond the common prefix while all other selectors continue to use earlier holes. The computation goes through the exhaustion of those holes. Both the last two outputs and the occupied set on the far side are determined.

At the eighth trial, put $B=8\cdot10^{31}$ and $E=B-10^{28}+76774717273758\cdot10^{14}$. After 11,994,973,467,787 outputs, 5,026,532,213 positions remain in the first interval. The next request is 87. After **12,000,556,697,791** outputs, the final two are $E-2,E-1$ and the only occupied positions at least $E$ are the 556,697,791 numbers containing 87 in $[E,E+7175768875]$. Earlier frozen holes remain unchanged.

## Why a long jump works

Matches and misses of $rd$ are consumed in order on two separate lists. A contact occurs when an ordinary selector takes a match. The difference between the number of matches and the number of positions ending in $r$ gives a prefix score. A rise on a fully matched ten forces a known state. Far below the running maximum no contact can occur.

In each segment without contact, the lag of two gives a separate scalar recurrence for even and odd times. The spacing of entries ending in $r$ ensures that all feasible counts merge in twelve turns. Evaluating just the last 26 steps of the two recurrences resolves the endpoint. A decimal tree bounds the number of remaining tens requiring direct inspection, using exact prefix maxima even after a match.

## Replay

Use Python 3.10 or newer with assertions enabled. No third-party Python modules are required.

```sh
python3 -B verify.py | diff -u verification.txt -
python3 -B check.py | diff -u checks.txt -
python3 -B splits.py | diff -u splits.txt -
pdflatex -interaction=nonstopmode -halt-on-error proof.tex
pdflatex -interaction=nonstopmode -halt-on-error proof.tex
```

[Uniform certificate](verify.py) · [Bounds](verification.txt) · [Independent literal comparisons](check.py) · [Check results](checks.txt)

The certificate checks 2,592 block classes. The proof extends the bound to arbitrary lengths. The separate diagnostics check 12,245 adjacent parity paths, 216 literal four-digit summaries, 4,032 endpoint states, 864 complete occupied sets and 288 exits.

## What remains

These are initial segments of the [eight prescribed trials](../symbolic/proof.tex). The previous fixed-order obstruction covers a much longer interval. At each new state two pair requests can depend on the suffix. At the eighth state these are 57 and 87. Determine the first exchange of their cutoff order while retaining the numbers that match both. The full trial, the eventual bit and external verification remain outstanding.
