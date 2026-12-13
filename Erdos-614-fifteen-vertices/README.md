# Fifteen-vertex windows in Erdős Problem 614

**[Clipped-score improvement](clipped-scores/README.md).** Pairing branch scores with their reversals improves the negative $n^{14/15}$ multiplier to $47/25=1.88$. A necessary colored-triangle inequality now couples the two prefix systems at their actual middle edge. The linear interval remains $[2/5,11/20]$.

**[Reverse-prefix capacity improvement](reverse-capacity/README.md).** The negative $n^{14/15}$ multiplier improves to $4/\rho=1.71145279759\ldots$. A paired-tournament obstruction shows why the present incidence relaxation alone cannot change the order of the saving. The linear interval remains $[2/5,11/20]$.

**12 December 2026 · Blake Stone math project with OpenAI Codex · Proof proposal for review**

[Six-page manuscript](proof.pdf) · [Editable LaTeX](proof.tex) · [Checks](check.py) · [Expected output](verification.txt) · [Earlier nine-vertex case](../Erdos-614-nine-vertices/README.md)

**[Paired-prefix improvement](prefix-pairs/README.md).** The latest follow-up multiplies the negative $n^{14/15}$ term by $4(4/15)^{2/3}=1.65719\ldots$. A projective-plane family shows why one prefix alone cannot improve the linear coefficient.

**[Sublinear incidence saving](incidence-saving/README.md).** The earlier follow-up proves
\[
g(n)\le(n/2)^{6/5}+\frac{11}{20}n-\frac{2^{1/15}}{10}n^{14/15}+O(n^{13/15}).
\]
The limsup linear coefficient remains in $[2/5,11/20]$.

**[Sharper linear error](linear-error/README.md).** The earlier follow-up proves
\[
g(n)\le (n/2)^{6/5}+\frac{11}{20}n+O(n^{4/5}),
\]
so Benson's lower construction places the optimal limsup linear coefficient in $[2/5,11/20]$. This remains a one-sided partial result; the exact coefficient is open.

For [Erdős Problem 614](https://www.erdosproblems.com/614), let $g(n)=\binom n2-f(n,13)$. This is the maximum number of edges in a graph with no fifteen vertices inducing minimum degree at least two. The proposed result is

$$
g(n)\sim(n/2)^{6/5},\qquad g(n)\le (n/2)^{6/5}+O(n).
$$

At $n=2(1+q+\cdots+q^5)$ for primes $q$, the generalized hexagon has $(n/2)^{6/5}+(2/5+o(1))n$ edges. This rules out an upper error of smaller order. The optimal linear coefficient, the exact values and the general problem remain open here.

## What changes from nine vertices

1. After deleting $O(n)$ edges the graph has girth at least six. At each vertex $v$ a set $S_v$ of at most 102 other vertices meets every six- or eight-cycle through $v$. The bound comes from ruling out two cycles joined by an appropriate path and two eight-cycles meeting in one vertex.
2. Keep five-edge paths carrying no marked pair in either direction. Two with the same ends form a ten-cycle. On these cycles only, the multiplicity of arcs of length at most four is bounded by cutting at a marked vertex or an intersection. This induction needs the sets of arcs to be closed under taking shorter arcs.
3. If two consecutive opposite pairs on the ten-cycle each admit many five-arcs, two fresh arcs give internally disjoint paths of lengths $4,6,6$, a fifteen-vertex obstruction. Since there are five opposite pairs, two consecutive pairs must both have bounded multiplicity. Their shared four-edge arc supports only boundedly many charged cycles.
4. Split high degrees at $\lceil4d\rceil$, with $d$ the mean degree after deletion. The gain over the tangent to $x\log x$ on the full blocks pays for the extra vertices in the count of walks. A collision of selected walks with equal split endpoints projects to a genuine ten-cycle. Forbidden configurations are tested on original labels. A neighborhood count in the graph of endpoints gives the sharp factor $1/2$ on ordered endpoint pairs.

## Context and limits

The [discussion by Tang](https://www.erdosproblems.com/forum/thread/614) links the finite-family reduction with Ma. [Shmalo's v1 source](https://github.com/yspennstate/erdos614/blob/a122a23fdf0e7046beb768b16292589263094e1e/erdos614.tex) gives the order at $k=13$ and uses generalized hexagons for the lower bound. See also the [archive](https://doi.org/10.5281/zenodo.25072443). [Benson's Theorem 2](https://doi.org/10.4153/CJM-1966-109-8) gives the required incidence graphs. The proposed upper estimate is proved directly. No priority claim is made.

An earlier attempt at the ten-vertex problem, $k=8$, ran into a different situation. Four cyclically ordered positions allow alternating heavy and light pairs. The parity step above does not extend to that case. A natural next target for $k=13$ is to bound the limsup linear coefficient by $2/5$. This will need more precise control of the path losses and the short-cycle deletions.

## Reproduction and verification

Run **python3 -B check.py** from this directory with Python 3.10 or later, standard library only, assertions enabled. Compare with [verification.txt](verification.txt). The checks are independent of the analytic proof.

- The script constructs four pairs of linked cycles, two eights meeting once, and the ten rotations of the fresh-arc obstruction. It verifies order fifteen and minimum degree two directly. All eleven independent heavy masks on five positions leave adjacent light positions. Four positions supply a negative control.
- After fixing the first path, the internal vertices reused by the second correspond to partial injections between two four-element sets. Assign fresh labels in order to the remaining positions. Excluding equality gives 208 patterns. The six with girth at least six have symmetric differences of lengths six, eight and ten with counts three, two and one.
- On 400 graphs with concentrated degrees, the script counts walks by five adjacency multiplications and tests the split-graph inequality with integers. In 349 examples a vertex actually splits.
- Benson's equations over the two-element field give 63 points and 63 lines. The script checks all incidences, cubic regularity and girth twelve by shortest paths with an edge removed.

The manuscript is an AI-assisted proposal. The checks are finite tests and there is no formal verification.
