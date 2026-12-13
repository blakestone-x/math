# The fixed points of A369303 have no natural density

**12 December 2026 · AI-assisted proof proposal · external review pending**

[Four-page proof](proof.pdf) · [Editable LaTeX](proof.tex) · [Exact checks](verify.py) · [Expected output](verification.txt) · [Earlier fixed-point theorem](../README.md)

For Scott R. Shannon’s [A369303](https://oeis.org/A369303), let $A(N)$ count fixed indices through $N$. Write $\ell$ and $u$ for the lower and upper limits of $A(N)/N$. The proposed theorem gives

$$
\frac1{81}\le \ell\le\frac1{36},\qquad
\frac19\le u\le\frac29,\qquad
u-\ell\ge\frac8{81}.
$$

Thus the fixed-point proportion **does not converge**. This remains true for arbitrary fixed finite lists of at least two distinct positive seeds using the same decimal rule.

## The obstruction below a power of ten

Start at $1,2$. Use the final digit of the older term followed by the leading digit of the newer term. Read the result as a number, dropping an initial zero. Choose the least unused positive integer containing that decimal string. For example, $210,120$ request $1$, giving $a(10)=10$. See Shannon’s [source entry](https://github.com/oeis/oeisdata/blob/main/seq/A369/A369303.seq) and the [comma transform](https://github.com/oeis/oeisdata/blob/main/seq/A367/A367360.seq).

Put $T=10^k$ and $\lambda=(9+\sqrt{117})/2$. For all sufficiently large $k$, the value $T-1$ remains unused until at least $8T-O(\lambda^k)$. After a time late in the preceding leading-9 block, every unused value below $T$ starts with 99. Until outputs reach $8T$, the only requests that can take $T-12,T-10,T-2,T-1$ are 9 and 99. Either request exhausts all smaller remaining values below $T$. Working backwards from a supposed output $T-1$ forces the immediately preceding outputs to be $T-11,T-10,T-2$ in chronological order. Even allowing the extra request 89 for $T-11$ leaves no possible predecessor. Page three gives every case.

Because a gap persists, an output raising the maximum cannot be fixed throughout this range. The cumulative count of irregular steps bounds the other possibilities. Only $O(\lambda^k)$ indices in $[T,8T)$ are fixed.

## What remains open

The fixed set in $[T,10T)$ differs from either $[9T,10T)$ or $[8T,10T)$ by $O(\lambda^k)$ indices in symmetric difference. Call the leading-8 block sparse in the former case and dense in the latter. A single regular record requesting 8 near the start of that block determines the choice. It either leaves an inaccessible gap or has used every positive integer through the record.

| Behavior of the leading-8 blocks | Subsequential limits of $A(N)/N$ | Width |
|---|---|---|
| Eventually sparse | $[1/81,1/9]$ | $8/81$ |
| Eventually dense | $[1/36,2/9]$ | $7/36$ |
| Both types infinitely often | An interval with endpoints given on page four | At least $13/66$ |

Which case holds for Shannon’s seeds remains open. Once an output can begin with 8, requests 8 and 98 can reach $T-2$. The five-value argument alone cannot decide that case. A next step is to analyze whether a residual gap survives the first regular single-8 request in each large block.

## Prior work and status

[Olivier Roland and Codex](https://github.com/lefttosolve2/open-math-agents/issues/91639) used digit avoidance and leading blocks to prove the permutation property. Their [Lean contribution](https://github.com/lefttosolve2/open-math-agents/pull/94648) also checks the listed fixed points through 7052. [Checkpoint 08](../proof.tex) proposed infinitude, the sharp $\Theta(\lambda^k)$ count of leading-9 exceptions, and lower bounds for the two densities. The present proof reproduces the needed estimates. The five-value obstruction, sparse leading digits 1 through 7, leading-8 alternative and nonexistence of natural density are the new claims here. Priority and external review remain pending. The new argument is not formally verified.

## Replay

Run from this directory with Python 3.10 or later and a standard LaTeX installation.

```sh
python3 -B verify.py | diff -u verification.txt -
pdflatex -interaction=nonstopmode -halt-on-error proof.tex
pdflatex -interaction=nonstopmode -halt-on-error proof.tex
```

The arithmetic inverted index agrees with direct string searches through 10,000 decimal terms and for four additional seeds. It reproduces the displayed 66 terms and the eleven fixed points through 7052. Generation through 999,999 gives 19 fixed points altogether. Such short runs are poor guides to the limit. The manuscript’s sufficient size test first holds at $k=1928$ for seeds $1,2$. The test persists because extending a word by one digit multiplies each avoidance count by at most ten.

A separate finite check starts just after $T-12$ has been taken and all smaller values exhausted. It admits every subset of remaining values in $[T-11,T)$ compatible with the necessary request inclusions, and every preceding final digit. It always chooses the smallest matching remaining value. When no old value matches, it allows an arbitrary output at least $T$ with any allowed leading digit and any ending, relaxing distinctness and minimality among those larger outputs. This includes all actual continuations. The search visits 7,745 states with other leading digits 1 through 7 and never reaches $T-1$. Adding lead 8 to this relaxed search makes $T-1$ reachable. That diagnostic is no assertion about actual leading-8 blocks. The unbounded theorem uses the direct argument in the proof.
