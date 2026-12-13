# Exact recurrences for the fixed counts of A369303

**13 December 2026 · AI-assisted proof proposal for external review · Leading-8 bit still open**

[Eight-page manuscript](proof.pdf) · [LaTeX source](proof.tex) · [Exact certificate](verify.py) · [Expected output](verification.txt) · [Decision procedure](trial.py) · [Short trials](trials.txt)

For Scott R. Shannon's [OEIS A369303](https://oeis.org/A369303), write $F_d(k)$ for the number of fixed indices in $[d10^k,(d+1)10^k)$. Earlier [density](../density/README.md) and [stabilization](../stabilization/README.md) results give a seed-independent eventual shape. Leading digits 1 through 7 are sparse and 9 is dense. The choice for 8 eventually stabilizes.

## Exact counts satisfy a common recurrence

Let $b_d$ be 1 for a dense block and 0 for a sparse one. For every fixed finite list of at least two distinct positive seeds, the deviations $D_d(k)=|F_d(k)-b_d10^k|$ eventually obey

$$
P(E)D_d=0,\qquad P(X)=(X-1)\prod_{s=1}^{8}(X^2-10X+s)\prod_{s=1}^{9}(X^2-9X+s-10),
$$

where $E$ shifts the exponent forward one place. Thus **the counts themselves eventually satisfy $(E-10)P(E)F_d=0$**, independently of the unknown bit. These are annihilating polynomials. Their minimality is open.

All fixed seed lists have the same eventual counts. With $\lambda=(9+\sqrt{117})/2$ and $\mu=(10+\sqrt{96})/2$, the result sharpens the earlier error estimate to

$$
D_d(k)=C_d\lambda^k+O(\mu^k),\qquad 0\le C_d\in\mathbb Q(\sqrt{117}).
$$

The constant is positive in every dense block, in particular for $d=9$. The argument does not give its numerical value.

An interior index needs only a bounded interval of candidate values. It sees at most two adjacent high prefixes. Writing these as $Ac99\ldots9$ and $A(c+1)00\ldots0$ leaves a count of common prefixes $A$ that avoid prescribed pairs $rd$. Seventeen two-state recurrences and a single summation over carry lengths give the polynomial above. A fixed-width neighborhood of each boundary contributes an eventual constant.

## A smaller certified decision window

The [previous prescription](../stabilization/proof.tex) used a window of $10^{5000}$. **Eight trials at a single scale $10^{52}$, each taking fewer than $10^{49}$ greedy outputs, suffice.** These are artificial starts at prescribed clean records. No assertion is made that an ordinary run at that scale has stabilized.

For each of the ten possible requests ending with the block digit $d$, track the largest answer so far. A short exact word count controls the bias toward answers ending in $d$. At a time of maximum surplus of the largest value over elapsed steps, only recent requests can account for the largest answers. Comparing their number with the supply of matching words bounds all ten thresholds down to the single-digit request. A prescribed 17-digit word then forces a common clean record.

The trial is still far too large to run here. Its result would choose between the cluster intervals $[1/81,1/9]$ and $[1/36,2/9]$. Small trial windows cannot certify that choice. Page eight also gives exact artificial greedy continuations clearing the last holes via requests 8 and 98. Those examples use seeds that vary with the scale. They show why the earlier five-value obstruction needs more information at 8.

## Replay

Run with Python 3.10 or newer. The standard checks take only small finite calculations.

```sh
python3 -B verify.py | diff -u verification.txt -
python3 -B trial.py | diff -u trials.txt -
pdflatex -interaction=nonstopmode -halt-on-error proof.tex
pdflatex -interaction=nonstopmode -halt-on-error proof.tex
```

The certificate enumerates 9,900 conditional digit cases and uses exact rational arithmetic at every threshold rank. It prints the expanded recurrence, checks both coordinates of the two-state counts by short-word enumeration, and independently reconstructs the complete feature histograms for 33,318 adjacent-prefix pairs. It also verifies both artificial clearances. The trial code defaults to short artificial starts, comparing monotone cursors against a restarted literal search. The impractical full algorithm is included for specificity and has not been executed.

The [original proof](../README.md) discusses Shannon's [source entry](https://github.com/oeis/oeisdata/blob/main/seq/A369/A369303.seq), the [comma transform](https://oeis.org/A367360), and [Olivier Roland and Codex's permutation proof](https://github.com/lefttosolve2/open-math-agents/issues/91639). The new claims use the earlier cleared-record and block-shape results. Neither external nor formal verification is claimed.

**Next question.** Can the ten thresholds force a surviving hole at the transition to 8, or certify complete clearance, without traversing the full window?

[Referee handoff](AUDIT.md)
