# Digit sums, greedy multiples and the primes

**Proof proposal for external review · 12 December 2026**

Paul Tek’s [A242704](https://oeis.org/A242704) asks whether the greedy sequence starting at 1 and taking the least unused positive multiple of the preceding term’s binary digit sum is a permutation. **Yes.** Moreover, the powers of two occur in increasing order and their successors are precisely the primes in order.

**Index correction.** With $p_1=2$, the successor of $2^m$ is $p_{m+1}$ for every $m\ge0$. The formula with $p_m$ in Michael De Vlieger’s February 2026 comment already fails at $2\to3$.

[Four-page paper](proof.pdf) · [Editable LaTeX](proof.tex) · [Exact checks](verify.py) · [Expected output](verification.txt) · [Independent prefix check](independent.py)

## Why the sequence covers every integer

For $1\le u\le b^L$, the two length-$L$ blocks of $u(b^L-1)$ are complementary. Their base-$b$ digit sum is $(b-1)L$. At the first term reaching $b^{2L}$, every smaller multiple of the required divisor has already occurred. Choosing $L$ to be a large power of $b$ forces arbitrarily many terms of digit sum $b-1$.

This also describes every row in Hasler and Sada’s [A380488](https://oeis.org/A380488). From the first multiple of $b-1$ onward, the row permutes the positive multiples of $b-1$. That first position, [A380489](https://oeis.org/A380489), is at most $(b-1)(2b-3)$. These results require no computation.

## Why the primes follow the powers of two

The paper counts shifted complementary blocks to bound all earlier digit sums by a quantity smaller than $p_{m+1}$ for $m\ge19$. It then counts values of each small weight that must have occurred by $2^m$. Their successors exhaust all smaller composites. The remaining least unused integer is the next prime.

The finite part of this second proof covers $0\le m\le18$ by generating the first 135,453 terms. The program also checks the small prime counts by trial division. A second implementation scans a separate byte array for every divisor and checks the digest of the entire prefix. Both require only Python 3.10 or later and the standard library.

```sh
python3 -B verify.py | diff -u verification.txt -
python3 -B independent.py
pdflatex -interaction=nonstopmode -halt-on-error proof.tex
```

The scripts do not formalize either proof. A natural remaining question is the asymptotic position of $2^m$.
