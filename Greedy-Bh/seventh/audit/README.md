# A balanced-coordinate audit of the decrease

12 December 2026 · AI-assisted computational verification for review

[Checker](check.py) · [Integer identities](offsets.txt) · [Expected output](verification.txt) · [Main proof](../README.md)

The question appears in [Nathanson and O’Bryant, p. 3](https://cs.uwaterloo.ca/journals/JIS/VOL27/OBryant2/obryant4.pdf#page=3), and again in [O’Bryant, §7](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v32i2p39/pdf/#page=12). The computed seventh positive terms satisfy

$$
\gamma_7(245)-\gamma_7(246)=14\,981\,306\,408\,989-14\,962\,890\,868\,513
=18\,415\,540\,476.
$$

This check uses the proposed terms as inputs. It verifies every greedy step from $1$ through index seven for both orders. It makes no use of formulas for previous terms, the box subdivision program or its carry lists. It does share the underlying collision criterion. It does not test whether this is the first decrease or prove any statement on an infinite progression.

## Two tests at each step

Let $W=(w_1,\ldots,w_s)$ be the strictly increasing list of positive terms already checked, with $w_1=1$. Zero is always present. If adjoining $x>w_s$ fails, cancel the common copies of $x$ in a collision. One side must still have $m\ge1$ copies since the old set already has unique sums. The resulting criterion is

$$
mx=D\cdot W,\qquad \sum_i\max(D_i,0)\le h,\qquad
m+\sum_i\max(-D_i,0)\le h .
$$

These conditions suffice as well. Separate the two signs and pad each side with zeros.

**Admissibility.** For each proposed term $y$, the first integer formula asks for such a collision at $x=y$. Every solution must satisfy $m\le\min(h,\lfloor hw_s/y\rfloor)$ and $|D_i|\le h$. After subtracting the contributions at indices $i,\ldots,s$ from $my$, the absolute residual is at most $hw_{i-1}$, since the remaining contributions in each sign are bounded by that quantity. Take $w_0=0$ here. These redundant bounds make the search faster. The last bound enforces exact equality.

**Minimality.** For $w_s<x<y$, write $x=d\cdot W$ by choosing each digit, from largest weight down, as the nearest integer to the current residual divided by that weight. Break ties toward $+\infty$. Write $B(r,w)=\lfloor(2r+w)/(2w)\rfloor$. The last weight one leaves zero residual. Each digit below the leading one satisfies

$$
|d_i|\le B(\lfloor w_{i+1}/2\rfloor,w_i),
$$

because the previous residual is integral and has magnitude at most $w_{i+1}/2$. Also $1\le d_s\le B(y-1,w_s)$. Reading digits from largest to smallest gives a vector lexicographically at most the vector for $y-1$. Indeed, at the first different digit the same partial sum has been subtracted from each number and rounding is monotone. These bounds deliberately allow extra digit strings.

Each row of the table gives $h,k,m,u_1,\ldots,u_s$ for $k=s+1$. The checker verifies $1\le m\le h$ and $u\cdot W=0$. Thus $D=md+u$ represents $mx$ exactly. The second integer formula asks for a digit string in the displayed bounds for which **every** listed identity violates a budget. Unsatisfiability proves that every smaller candidate fails. The method needs no completeness assumption on the list of identities. For index seven the lists have 59 and 55 rows respectively, including 19 and 10 rows with $m=2$.

The identities were found iteratively. For an uncovered digit string, enumerate signed representations of $mx$ for $m=1,2$ starting from the largest weight. Choose a representation with maximal minimum remaining budget, then record $u=D-md$. Only the final identities are needed for replay.

## Reproduction

Run from this directory with Python 3.10 or newer and the Z3 shared library, tested with version 4.13.3.

```sh
python3 -B check.py | diff -u verification.txt -
```

To inspect the 24 separate quantifier-free linear integer formulas or run a different solver, use the following command. This option only writes SMT-LIB files and skips the solver. Each file should return `unsat`.

```sh
python3 -B check.py --emit /tmp/greedy-bh-audit
```

The computations rely on exact integer arithmetic and the solver’s answers. This is a separate computational check, pending independent review.
