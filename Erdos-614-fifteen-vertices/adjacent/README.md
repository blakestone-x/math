# Adjacent marks on twelve-cycles and two score thresholds

**13 December 2026 · Blake Stone math project with OpenAI Codex · Proof proposals for review**

[Manuscript](proof.pdf) · [LaTeX](proof.tex) · [Exact checks](check.py) · [Transcript](verification.txt) · [Previous failure bound](../pressure/README.md)

For [Erdős Problem 614](https://www.erdosproblems.com/614) at $k=13$, write $g(n)=\binom n2-f(n,13)$. On a fifteen-set, complementary degrees sum to fourteen. Thus $g(n)$ maximizes the edge count of an admissible graph, one with no fifteen-vertex subgraph of minimum degree at least two.

## Two unconditional improvements

We obtain

$$
g(n)\le (n/2)^{6/5}+\frac{11}{20}n
-\frac{189}{100}\frac{2^{1/15}}{10}n^{14/15}+O(n^{13/15}).
$$

The multiplier of the negative term rises from $1.88$ to $1.89$. For the [twelve-cycle test](../twelve-cycles/README.md), the fraction $\eta$ with at least one nongood four-edge arc satisfies

$$
\eta\ge\frac{567}{50}d^{-1/3}-O(d^{-4/9}).
$$

The coefficient rises from $5.64$ to $11.34$. This second bound applies to the split graph of an admissible graph of girth at least seven and mean degree $d\ge(n/2)^{1/5}$, with the splitting in [linear-error](../linear-error/proof.tex). A clean arc belongs to no eight-cycle. Longer paths and cycles are clean if all their arcs are. A clean ten-cycle has type two when two opposite pairs each admit at least three clean five-paths. Its two free arcs are the ones left after trimming end edges from the halves at those two pairs. A good arc is free on a type-two cycle and on no nonclean ten-cycle.

**Both advances are sublinear.** The failure lower bound tends to zero. The optimal limsup linear coefficient remains in $[2/5,11/20]$. The exact extremal function and the general problem remain open here.

## The two arguments

The [paired prefix graphs](../clipped-scores/proof.tex) bound the indegrees and outdegrees of oriented branches. We apply the same incidence inequality at cuts $1$ and $5/4$ with weights $11/10$ and $23/20$. Along a line of fixed total score there are two places where the slope can jump upward. One affine upper cap on the score handles both. The resulting concave minorant has average at least $a-400/189$ on score sum $a$. Sections 03–05 prove the bound on the full continuum by interpolation and an exact grid certificate.

For the second result, a mark is a selected five-path with its last edge removed, or the reverse of that four-edge arc. The family contains both directions of each selected path. We prove a more general formula for the fraction $\pi$ of twelve-cycles hit by these marks. Suppose all $2h$ marks from $h$ ordered paths are distinct and clean, and each ordered three-edge prefix supports $O(d/u)$ selected paths, where $1\le u\le d^{1/5}$. With $B=nd^4$ and $k(T)$ counting selected paths with ordered interior $T$ of length three,

$$
\pi=\frac{24h}{B}-\frac{12}{dB}\sum_T k(T)^2+
O\left(\frac{h}{Bu}+d^{-1/2}\right).
$$

The proof uses a rank-two approximation to five-step walks. Extending marked arcs one edge before applying the resulting norm bound controls pairs with disjoint edge sets. Looking from both ends handles overlaps of one or two edges. Only adjacent marks can contribute twice at leading order. The number of compatible five-edge windows at a given interior is exactly $k(T)^2$.

For the actual high-score family, $\pi\le\eta$. A bound $\sum k(T)^2\le(\theta+o(1))dh$ for fixed $\theta<1$ would improve the failure multiplier to $(2-\theta)567/50$ under the regime specified in Section 11. Even this would leave the order unchanged.

## Sharpness of the spacing argument

For every fixed $\theta\in[0,1]$, formal marks in finite generalized hexagons realize $h/B\sim d^{-1/3}$ and $\sum k(T)^2\sim\theta dh$ for $\theta>0$, with $o(dh)$ at zero. The number of completions per interior is controlled by matching outside neighbors. At $\theta=1$, a selected interior always produces the two adjacent marks. These graphs have the correct order and degree and satisfy all the hypotheses of the formula for $\pi$. They have **no heavy pairs**. This example proves sharpness only for the spacing argument applied to arbitrary selected paths.

## Verification and sources

Run **python3 -B check.py** with Python 3.10 or later, standard library and assertions enabled. Compare the output with [verification.txt](verification.txt). Compile **proof.tex** twice with pdfLaTeX.

- The score certificate checks $381\times257=97{,}917$ mesh values with integer square roots rounded down. The minimum certified margin exceeds $1/10000$ and the interpolation allowance is $1/40000$. This finite step is part of the proof.
- The remaining checks illustrate separate counting claims. All $531{,}441$ signed words yield just twelve allowed words with two marks. The code reconstructs all $24{,}192$ rooted directed twelve-cycles of the Tutte twelve-cage from [its LCF array](https://mathworld.wolfram.com/Tutte12-Cage.html). Six selections test the adjacent-pair identity, path completions and the trace bounds for all sign and gap choices.
- The [UCSD archive](https://mathweb.ucsd.edu/~erdosproblems/erdos/newproblems/SparseInducedSubgraphs.html) gives the question and its original attribution. [Benson, Theorem 2](https://doi.org/10.4153/CJM-1966-109-8) supplies the generalized hexagons. The [arc accounting](../arc-frontier/proof.tex), [score inputs](../clipped-scores/proof.tex), [path estimates](../twelve-cycles/proof.tex) and [previous selection method](../pressure/proof.tex) are identified by section in the manuscript.

**Next question.** Can the two incident tournaments prevent near-full occupancy of selected interiors by genuine heavy branches? The larger goal is a fixed positive lower bound on the nongood fraction or another source of linear saving. No external peer review, formal verification or priority claim is implied.
