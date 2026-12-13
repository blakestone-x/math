# An explicit cutoff for ultra-log-concavity of three-letter descent counts

**[Sharp exponent theorem](sharp/README.md).** The largest $\eta$ for which $Q_j/\binom Dj^\eta$ is weakly log-concave in every row is $\log_3(64/15)$. Omitting the unique equality gives the sharp exponent $\log_2(9245/3288)$.

**[Normalized all-row theorem](normalized/README.md).** The stronger sequence $Q_j/\binom Dj$ is strictly log-concave for every multiplicity and every interior index. Independent interval, swap-state and finite-row audits passed.

12 December 2026 · AI-assisted proof proposal for independent review

[Fourteen-page manuscript](proof.pdf) · [Editable source](proof.tex) · [Other lattice-word results](../README.md) · [Fixed-cut theorem](cuts/README.md)

[Shankar's Conjecture 9.3](https://arxiv.org/html/2608.30002v2#S9.SS2) asks for log-concavity of the descent counts in every row of the full $321$-avoiding class. This proposal gives an explicit cutoff and growing ranges for a stronger inequality. **The remaining finite gap is far too large to check directly. Conjecture 9.3 remains open here.**

Take words with $k$ copies each of $1,2,3$, weakly decreasing prefix counts in letter order and no $321$ subsequence. Write $q_{k,j}$ for the count with $j$ adjacent strict descents and put

$$D=\lfloor 3k/2\rfloor-1,\quad r=3k-2j-2,\quad p=2j/(3k),\quad m=kp(1-p).$$

The proposed theorem gives strict log-concavity of $q_{k,j}/\binom Dj$ at every interior index $1\le j<D$ satisfying any one of the following conditions.

| Range | Condition |
|---|---|
| Central estimate | $m\ge10^{40}$ |
| Growing bands at both edges | $k\ge32\min(j,r)^3$ |
| Lower 34 or upper 15 interior positions | $j\le34$ or $r\le31$ |
| Direct complete rows | $k\le164$ |

In particular **every row with $k\ge10^{124}$** satisfies the stronger inequality. If the central estimate does not apply, then $\min(j,r)\le6m$, and the growing bands cover every remaining position in those rows.

[Scott Schubr, edition 3](https://research.luminaryoddities.org/LO-2026-0306/v/3) previously reported eventual ordinary log-concavity across the entire row and checks through $192$. The upper-edge leading convolution and the use of invariant cones for a lower-edge recurrence have precedents there. The target here is the binomial normalization with a quantitative cutoff. Priority and external verification are unconfirmed.

## Argument

- Pages 1–2 group words by the number of $31$ descents and split the two ballot factors into a positive sum of products of six binomials.
- Pages 3–6 tilt those binomials, keeping the same lattice for the three adjacent coefficients. A five-dimensional Gaussian integral gives a negative sign with slack. Explicit estimates bound the quadrature error and tails even if the binomial parameter approaches zero or one. [Central argument](central.tex)
- Page 7 proves a quantitative moment bound on the upper-edge convolution. Pages 8–11 certify a differential equation, a recurrence and a quantitative margin at the lower edge. [Upper edge](upper.tex) · [Ratio inequalities](ratio.tex)
- Pages 12–13 turn the two margins into growing bands using falling factorial bounds. Page 14 proves all-multiplicity statements by finite differences of exact polynomials at both edges. [Growing bands](bands.tex)

## Two obstructions and a remaining question

Let $T_b$ count descents at fixed number $b$ of twos before the last one, as in the [fixed-cut theorem](cuts/README.md). This subscript differs from the variable for $31$ descents on page 2. At $k=11$ the coefficients of $1000T_1+T_5$ at positions $9,10,11$ are $47176055,9027371,1794505$. The central square is smaller than the product of its neighbors. Hence a closure theorem for arbitrary nonnegative weights cannot hold. Also $\mathsf Q_{11}$ is squarefree of degree 15 with exactly 13 real roots. A common interlacing argument forcing real-rootedness of the sum cannot work.

A more specific question is whether, writing $T_{b,j}=[x^j]T_b(x)$ and taking invalid cut indices as zero, one always has

$$\sum_b T_{b,j}T_{s-b,j}\ \ge\ \sum_b T_{b,j-1}T_{s-b,j+1}$$

for each total cut $s$. Summing these inequalities over $s$ would prove ordinary log-concavity. The independent word checker verifies them through $k=22$ only.

## Replay

Run with Python 3.10 or later, SymPy and assertions enabled. The edge test packs rows of integer coefficients into single integers and uses the most memory.

~~~sh
python3 -B certify.py | diff -u certificate.txt -
python3 -B ratio.py | diff -u ratio.txt -
python3 -B edges.py | diff -u edges.txt -
python3 -B model.py | diff -u model.txt -
tectonic proof.tex
~~~

[Initial counts](unc.py) · [Differential operator](operator_data.py) · [Auxiliary recurrence](minrec.py) · [Order-six recurrence](rec.py)

| Check | Recorded output |
|---|---|
| [Exact differential and shift identities](certify.py) | [Certificate](certificate.txt) |
| [Invariant bounds and lower margins](ratio.py) | [Ratios](ratio.txt) |
| [Upper margins, complete rows and Newton coefficients](edges.py) | [Edges](edges.txt) |
| [Word recursion, leading coefficients and both obstructions](model.py) | [Model](model.txt) |

The scripts certify finite algebraic and enumerative parts of the argument. The combinatorial correspondence, analytic estimates and proof of coverage require mathematical review. No proof assistant verification is claimed.
