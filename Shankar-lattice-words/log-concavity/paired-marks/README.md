# Paired marks and descent log-concavity

12 December 2026 · AI-assisted proof proposal for independent review

[Six-page proof](proof.pdf) · [Editable source](proof.tex) · [Exact checker](check.py) · [Expected output](checks.txt) · [Previous cutoff and edge bands](../README.md)

[Umesh Shankar, Conjecture 9.3](https://arxiv.org/html/2608.30002v2#S9.SS2) asks whether the descent counts in each row of the $321$-avoiding lattice-word class are log-concave. For $k$ copies of each letter $1,2,3$, impose weakly decreasing prefix counts in letter order and forbid $321$ as a subsequence. Let $Q_j$ count words with $j$ adjacent strict descents. Put

$$ D=\lfloor 3k/2\rfloor-1,\qquad p=2j/(3k),\qquad m=kp(1-p),\qquad r=3k-2j-2. $$

**New estimate.** The proposed proof gives strict log-concavity of $Q_j/\binom Dj$ at every $1\le j<D$ with $m\ge360\,000$. Using the earlier growing edge bands, this covers every row $k\ge41\cdot10^{18}$. The corresponding previous thresholds were $10^{40}$ and $10^{124}$.

**Conjecture 9.3 remains open here.** The interior indices outside the union of this estimate and the previous normalized ranges satisfy all of

$$ 165\le k<41\cdot10^{18},\quad j\ge35,\quad r\ge32,\quad m<360\,000,\quad k<32\min(j,r)^3. $$

The [earlier paper](../proof.pdf) supplies the six-binomial sum on pages 1–2 and the growing edge bands on pages 12–13. Its introduction discusses Scott Schubr's previous report of eventual ordinary log-concavity and finite checks through 192. The gap displayed above concerns the stronger normalized inequality.

## Argument and limitation

In the six-binomial sum, a descent can be added by increasing both entries in any of three disjoint pairs. Split each neighboring coefficient across its parents using the exact binomial ratios. With the third pair weighted by $k/(2xy)$, the leading deviations cancel in the difference between the forward and backward rates. The resulting estimate compares the two neighbors simultaneously. A small box supplies a lower bound on the central coefficient, and binomial tails control the omitted summands.

A comparison using just one pair can have the wrong sign away from the center of that pair's distribution. Even with three pairs, boundary terms can lack a parent, so the local argument alone cannot cover the whole sum. A useful next question is whether the squared difference of the two rates admits a small bound **on average** over the six-binomial weights. The current proof takes its maximum on a box and pays for the entire complement.

## Replay

Run from this directory using Python 3.10 or later, SymPy and Tectonic.

~~~sh
python3 -B check.py | diff -u checks.txt -
tectonic proof.tex
~~~

The checker verifies the rate identities symbolically and the numerical endpoint inequalities by rational arithmetic, using positive Taylor sums to bound exponentials. The [previous independent word check](../model.py) tests the six-binomial input on small rows. These are algebraic and finite checks. The transport, tail estimates and coverage arguments require mathematical review. No proof assistant verification or priority claim is made.
