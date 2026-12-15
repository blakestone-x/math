# A369303 · Ordered cutoffs and the last ten

**14 December 2026 (US Central) · AI-assisted partial proof proposal for review · The leading-8 bit remains open**

[Eight-page manuscript](proof.pdf) · [LaTeX source](proof.tex) · [Exact certificate](verify.py) · [Independent calculation](check.py) · [Transition replay](replay.py) · [Sources, limitations and failed attempts](SOURCES.md)

For [Shannon’s A369303](https://oeis.org/A369303) let $B=8T$. Use the [eighth boundary trial](../boundary/README.md) at $T=10^{29}$ with every inherited hole retained, or a sufficiently large true scale $T=10^k$. Work from the first output at least $B$ through the output equal to $B$. Let $\tau_p$ be the first singleton 8 in this transition answered at or above $pT$. The tests may coincide.

At crossing let $A$ be the protected values in $[B-95{,}045{,}658{,}763{,}195{,}997{,}638{,}984,B)$ lacking every pair $r7$ with $1\le r\le9$, and $X$ those also lacking 8. Write $a_p,x_p$ for the numbers used **strictly before** $\tau_p$.

For all eight targets $B-10,B-9,\ldots,B-4,B-1$ to appear by the stop, the following new bounds are necessary.

| Count | Required minimum | Share exceeded | [Previous share](../predecessors/README.md) |
|---|---:|---:|---:|
| $a_5$ | 6,687,031,565,236,132,721,522 | 61.53% | 49.90% |
| $a_6$ | 10,714,399,421,248,752,895,186 | 98.59% | 97.40% |
| $a_7$ | 10,863,827,579,418,500,372,830 | 99.97% | 99.95% |
| $x_7$ | 759,387,878,207,905,164,819 | 99.59% | 99.30% |

Failure of any bound forces the [sparse alternative](../stabilization/README.md). Passing all four does not establish clearance.

## The order forced by one deficit

Suppose $a_5$ is below the displayed minimum for $a_6$ and the eight targets clear. Write $f_j=B-10+j$. All ten values must occur, in the following order when other values are ignored.

$$
f_4,\ f_0,\ f_7,\ f_1,\ f_i,\ f_2,\ f_j,\ f_3,\ f_k,\ f_9,
\qquad \{i,j,k\}=\{5,6,8\}.
$$

The answer $f_4$ precedes $\tau_5$. For some $h\in\{5,6,8\}$ four **consecutive** answers after $\tau_5$ are $B-100+10h+9,f_0,f_7,f_1$ by $9h,7,97,7$, with $9h$ denoting concatenation. The pairs $(f_i,f_2),(f_j,f_3),(f_k,f_9)$ are each consecutive. In particular $f_5$ precedes $\tau_6$ and $f_6$ precedes $\tau_7$. There is no separate hypothesis at $\tau_1$.

A 23-step [artificial continuation](replay.txt) realizes this complete order with $h=5$ and $(i,j,k)=(5,6,8)$. It uses a deliberately different seed history. Thus the local request pattern alone is compatible with greedy choice. Neither the deficit nor this order has been verified on the inherited trial.

## A smaller budget for earlier outputs

Each earlier crossing has a decreasing sequence of active request sets. A decimal block matrix maximizes an integer score under that nesting, with a free starting position. This strengthens the upper bounds on the number of outputs below $pT$ in the eighth transition.

| $p$ | New cumulative cap | Previous cumulative cap |
|---|---:|---:|
| 1 | 1,424,217,092,018 | 3,299,655,071,434 |
| 2 | 1,368,411,546,330,184 | 2,701,637,488,394,773 |
| 3 | 265,120,748,078,602,919 | 459,404,287,615,396,401 |
| 4 | 18,814,789,668,216,108,444 | 28,223,477,490,602,088,164 |
| 5 | 666,659,599,137,984,665,209 | 878,933,278,762,627,182,072 |

The matrix optimization is exact for its relaxation. The caps need not be attained. The actual counts before $\tau_5$ and the eventual bit have not been computed.

## Reproduction

Use Python 3.10 or newer with assertions enabled, and pdfLaTeX.

~~~sh
python3 -B verify.py | diff -u verification.txt -
python3 -B check.py | diff -u checks.txt -
python3 -B replay.py | diff -u replay.txt -
pdflatex -interaction=nonstopmode -halt-on-error proof.tex
pdflatex -interaction=nonstopmode -halt-on-error proof.tex
~~~

[The first transcript](verification.txt) includes the five full-depth scores and 5,544 continuation-ratio checks. [The second](checks.txt) recomputes the scores using a separate skip bit and reverse block joins. It also tests 15 short cases by literal enumeration of all nine selectors. [The replay](replay.txt) compares two searches through eight successive short artificial transitions at each of four widths and checks every step of the 23-answer example.

**Next question.** Can the actual earlier cutoffs exclude all three possible requests 95, 96 and 98 immediately before the triple, or can the true $a_5$ be bounded below the new clearance threshold? Formal verification, external review and priority confirmation remain outstanding.
