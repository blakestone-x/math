# Ultra-log-concavity for three-letter ballot words

12 December 2026 · AI-assisted proof proposal for external review

[Ten-page manuscript](proof.pdf) · [TeX source](proof.tex) · [Ratio argument](ratio.tex) · [Other lattice-word results](../README.md)

For a word with $k$ copies each of $1,2,3$, require weakly decreasing prefix counts in letter order and forbid $321$ as a subsequence. Let $q_{k,j}$ count such words with $j$ adjacent strict descents and put $D=\lfloor 3k/2\rfloor-1$.

**Proposed theorem.** Divide each count by $\binom Dj$. The resulting row is strictly log-concave for every sufficiently large $k$. For every $k$, the strict inequality holds at all interior positions $1\le j\le34$. Direct integer checks also cover all rows through $164$.

For example, $k=4$ gives counts $1,22,84,96,30,1$. Division by the fifth binomial row gives $1,4.4,8.4,9.6,6,1$. This stronger test asks whether even the normalized sequence bends downward on a logarithmic scale.

[Shankar's Conjecture 9.3](https://arxiv.org/pdf/2608.30002#page=25) asks for ordinary log-concavity for **every** $k$. [Scott Schubr, edition 3](https://zenodo.org/records/24793449) already reports the eventual ordinary inequality across the entire row, with checks through $192$. The upper-edge leading convolution and the use of invariant cones for a lower-edge recurrence have precedents there. The present work targets the binomial normalization. The eventual argument gives no explicit cutoff. It leaves a gap between its asymptotic range and the finite checks. We claim neither a full answer for all $k$ nor established priority.

## What the proof checks

- Pages 1–2 group words by the number of $31$ descents and split the two ballot factors into a positive sum of products of six binomials.
- Pages 3–4 prove a ratio estimate when both $j$ and $3k-2j$ diverge. With $p=2j/(3k)$ and $m=kp(1-p)$, the ratio of the product of the neighbors to the central square is $1-4/(3m)+o(1/m)$, compared with $1-2/(3m)+o(1/m)$ in the binomial row.
- Page 5 bounds a moment integral for every fixed offset at the upper edge.
- Pages 6–9 prove the lower-edge leading coefficients remain strictly log-concave after multiplying by $j!$. The differential identity is certified by polynomial degree bounds and exact elimination. Five transformed differences give an invariant region for the recurrence.
- Page 10 uses the three regimes to prove the eventual theorem. For each of the first 34 positions, positivity of every Newton coefficient proves a stronger inequality at every admissible multiplicity. Prefix counts generate the samples independently of the ballot formula.

## Replay

Run in this directory with Python 3.10 or later, SymPy and assertions enabled. The last test packs rows of integer coefficients into single integers and takes the most memory.

~~~sh
python3 -B certify.py | diff -u certificate.txt -
python3 -B ratio.py | diff -u ratio.txt -
python3 -B edges.py | diff -u edges.txt -
tectonic proof.tex
~~~

[Initial counts](unc.py) · [Differential operator](operator_data.py) · [Auxiliary recurrence](minrec.py) · [Order-six recurrence](rec.py) · [Identity checks](certify.py) · [Ratio checks](ratio.py) · [Edge checks](edges.py)

[Identity output](certificate.txt) · [Ratio output](ratio.txt) · [Edge output](edges.txt)

The scripts establish the finite algebraic and enumerative parts of the argument. The limiting passage, combinatorial correspondence and proof of coverage require mathematical review. No proof assistant or independent human verification is claimed.
