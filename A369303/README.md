# Infinitely many fixed points in Shannon’s A369303

**[Smaller leading-8 windows and a compression obstruction](windows/README.md).** Each trial needs fewer than $10^{30}$ outputs at scale $10^{33}$, but genuine clean starts require more than $10^{24}$. Anonymous residue/request histograms cannot retain hole identity in general. The bit remains open.

**[Finite leading-8 prescription and recurrences](recurrence/README.md).** The eventual bit is reducible to eight trials below $10^{49}$ greedy outputs each at scale $10^{52}$, and exact fixed counts satisfy an eventual order-36 recurrence. The bit remains unknown.

**[The leading-8 alternative stabilizes](stabilization/README.md).** Sparse and dense leading-8 blocks cannot switch infinitely often. Every fixed seed list has the same eventual bit, so the cluster interval is eventually either $[1/81,1/9]$ or $[1/36,2/9]$. Which one remains open.

**[The natural density does not exist](density/README.md).** If $A(N)$ counts fixed indices, then $\liminf A(N)/N\le1/36$, $\limsup A(N)/N\ge1/9$, and the oscillation is at least $8/81$. The proof classifies all sufficiently large decimal blocks up to a leading-8 alternative.

**12 December 2026 · AI-assisted proof proposal for external review**

[Four-page proof](proof.pdf) · [Editable LaTeX](proof.tex) · [Independent generators and checks](verify.py) · [Expected output](verification.txt)

Scott R. Shannon’s [OEIS A369303](https://oeis.org/A369303) lists eleven fixed points through 7052 and suggests that there are infinitely many. **Yes.** Among the $10^k$ indices in $[9\cdot 10^k,10^{k+1})$, the number with $a(n)\ne n$ is

$$
\Theta\!\left(\left(\frac{9+\sqrt{117}}{2}\right)^k\right).
$$

The exceptional fraction tends to zero. The fixed indices have lower density at least $1/81$ and upper density at least $1/9$. For $P=919293949596979899$ and every sufficiently large $j$, every index in $[(P+1/2)10^j,(P+1)10^j)$ is fixed.

The estimate extends to every base $b\ge2$, with any finite list of at least two distinct positive seeds. For indices in $[(b-1)b^k,b^{k+1})$ the error is $\Theta(\lambda^k)$, where $\lambda$ is the positive root of $x^2=(b-1)(x+1)$.

## Question and prior work

Start with $1,2$. Form the [comma transform](https://oeis.org/A367360) of the last two terms by joining the final digit of the older term to the leading digit of the newer term. Drop an initial zero. Choose the least unused positive integer whose decimal representation contains that string. For example, 210 and 120 request the digit 1, giving $a(10)=10$. See the [source entry](https://github.com/oeis/oeisdata/blob/main/seq/A369/A369303.seq), revision 11, 19 January 2024.

Olivier Roland and Codex’s [written solution](https://github.com/lefttosolve2/open-math-agents/issues/91639) proves the permutation property and explicitly leaves the infinite fixed-point question open. Their [merged Lean contribution](https://github.com/lefttosolve2/open-math-agents/pull/94648) verifies the permutation and the finite list through 7052. See also the [statement review](https://github.com/lefttosolve2/open-math-agents/issues/214404). We use their digit-avoidance and leading-block ideas. We found no earlier resolution of the infinite fixed-point question in these records or targeted searches for A369303. Priority and external review remain pending. The new proof has no formal verification.

## From rare gaps to exact equality

A bound such as $a(n)\le n+o(n)$ leaves open long runs shifted by one. Instead, track the history of values skipped when the maximum increases. Each skipped value omits a possible request. Counting such words bounds the total number of steps that create or fill gaps.

Near the end of the block with leading digit $d<9$, consecutive records force a request for the single digit $d$. Thus any missing number from that block lies so close to the boundary that its second digit is 9. In the leading-9 block, each run of consecutive records with a gap now has bounded length. For the converse, consider indices ending in 01 that avoid 99. If the two preceding positions are fixed in the same block, the request is 99, so the index cannot be fixed. The proof counts a disjoint family of these triples.

## Verification

Run from this directory with Python 3.10 or newer and a LaTeX installation.

```sh
python3 -B verify.py | diff -u verification.txt -
pdflatex -interaction=nonstopmode -halt-on-error proof.tex
pdflatex -interaction=nonstopmode -halt-on-error proof.tex
```

The standard-library checks reproduce all 66 displayed source terms and the eleven reported fixed points. A fresh arithmetic search agrees with a separate string-based generator through 10,000 decimal terms and in 242 further base and seed cases. Exhaustive short words verify the two counting recurrences. A longer run tests the gap accounting, short-run argument and disjoint obstructions, including the decimal sequence through 999,999.

| Leading-9 interval | Fixed indices observed |
|---|---:|
| 9,000–9,999 | 1 |
| 90,000–99,999 | 0 |
| 900,000–999,999 | 0 |

The finite data make extrapolation unreliable. The sufficient inequalities first hold for the decimal seeds at $k=1458$, guaranteeing more than 90% fixed in each leading-9 block from then on. The calculation uses integer recurrences without generation at that scale. This bound is conservative. The asymptotic proof is independent of the computations.

The next question is whether fixed indices with leading digits 1 through 8 have density zero. If they do, both global bounds are equalities.
