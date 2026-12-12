# A logarithmic saving for distinct multiples

*Blake Stone math project · 12 December 2026 · AI-assisted proof proposal awaiting external review*

[Four-page manuscript](proof.pdf) · [LaTeX source](proof.tex) · [Exact checks](check.py) · [Recorded output](verification.txt)

Let $F(n)$ be the minimum length such that any block of that many consecutive integers contains distinct multiples of $1,2,\ldots,n$, one for each integer. We propose the bound

$$
F(n)\ll \frac{n^{4/3}}{(\log(2n))^{1/3}}.
$$

The [Chen–Korsky preprint, version 2](https://arxiv.org/abs/2607.26450v2) gives this upper bound for the primes alone and $n^{4/3}\exp(O(\log n/\log\log n))$ for all integers. The [earlier argument for arbitrary moduli](../README.md) gives $O(n^{4/3})$ here. The logarithmic saving for all integers uses a different choice of probabilities in the prime splitting.

## How the extra factor arises

For $1\le H\le n$ and $L\ge n^{3/10}$ integral, consider $m\ge1$ distinct moduli in $(H/2,H]$ and a block of $LH$ consecutive integers. Let $B$ be the set of their multiples in the block. Write $R=n/\log(2n)$. The manuscript proves

$$
\frac{|B|}{m}\gg \min\left\{\frac{L}{R^{1/3}},\frac{L^{3/2}}{R^{1/2}}\right\}.
$$

At a split by the valuation of $p$, the high branch forces another factor $p$ into every modulus there. We give that branch extra weight $p^{1/4}$. Let $A$ be the product of the primes selected high, with repetitions. Then $A\le n$, so the path has at most $\log_2 n$ high choices. This controls the expected loss of multiples from the low choices at large primes.

At a terminal family of size $s$, at least half the moduli share the same part $a$ supported on primes up to $2L$, with $A\mid a$. Each quotient by $a$ has at most three prime factors. Counting these products gives

$$
s\ll 1+\frac{n}{a\log n},\qquad s A^{3/4}\ll R.
$$

This is enough to absorb the extra branch weights in both cases of the midpoint count. Taking $L$ a sufficiently large constant times $R^{1/3}$, Hall's theorem applies in every dyadic range. Assigning separate blocks to these ranges costs at most $2nL$ integers altogether.

## Scope and prior work

The first part of [Erdős problem 711](https://www.erdosproblems.com/711) asks for $n^{1+o(1)}$ in the worst case. The displayed bound leaves this question open. The open-interval formulation changes the length by one for integral endpoints. The second part, concerning the difference from $f(n,n)$, was proved by [van Doorn](https://doi.org/10.5281/zenodo.18154085), Theorem 1.

The proof uses the path count of [Chen and Korsky, Lemma 2.1](https://pdfs.assets.alphaxiv.org/2607.26450v2.pdf) and includes the sieve and branch selection in full. In [problem 709](https://www.erdosproblems.com/709) the largest modulus may be arbitrarily large compared with the family size. A family of primes above $2L$ can have $a=A=1$ and retain its full size after splitting, so the estimate for $sA^{3/4}$ gives no corresponding saving in the number of moduli. A power saving even for large distinct primes would address this obstacle.

## Reproduction

Run `python3 -B check.py` with Python 3.10 or later. The script uses integer powers and exact rational arithmetic to test the branch inequalities near their cutoffs. It also checks 6,026 trees with two orders of prime selection, including repeated high choices and nonempty terminal deletions. It reconstructs surviving columns and tests uniqueness of divisors of short nonzero differences via least common multiples. These are diagnostics. The proof of the asymptotic result is independent of finite computation.

To build the paper, run `pdflatex proof.tex` twice.
