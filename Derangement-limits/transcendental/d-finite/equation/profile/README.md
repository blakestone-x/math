# The shortest recurrence for five-cell derangements

**13 December 2026 · AI-assisted proof proposal · External review and priority confirmation pending**

[Six-page proof](proof.pdf) · [LaTeX](proof.tex) · [Recurrence generator](span70.py) · [Optimality certificate](frontier.py) · [Two starting-index variants](variants.md) · [Forward solvability](forward.md)

**The minimum shift span is 70. At this span the least possible coefficient degree is 603.** This answers the question from the [order-eleven equation](../README.md). That equation gives an explicit recurrence of span 725. The [earlier dimension argument](../span-bound.md) gave existence at span 145.

Let $D_0(z)=\sum_{n\ge0}d_nz^n$ count derangements in the [five-cell class](../../../README.md). For nonnegative integers $s,m$, there are polynomials $c_0,\ldots,c_s$ of degree at most $m$, not all zero, with

$$
\sum_{b=0}^s c_b(n)d_{n+b}=0
$$

for all sufficiently large $n$ **if and only if**

$$
s\ge70,\qquad m\ge10,\qquad (s-69)(m-9)>593.
$$

Rational coefficients suffice, even when compared with arbitrary complex coefficients. Every such relation holds for $n\ge1$. To include $n=0$ as well, [replace 593 by 594](variants.md). This costs one degree at span 70. Requiring zero output from the associated differential operator gives a third threshold, also proved in the addendum.

| Maximum shift span | Least degree for an eventual recurrence | Least degree with $n=0$ included | Least order with zero differential output |
|---:|---:|---:|---:|
| 70 | 603 | 604 | 666 |
| 71 | 306 | 307 | 338 |
| 72 | 207 | 208 | 229 |
| 100 | 29 | 29 | 32 |
| 366 | 11 | 12 | 13 |
| 663 | 10 | 11 | 12 |
| 725 | 10 | 10 | 11 |

## How to find the minimum

The earlier rational system expresses $D_0$ in eleven independent functions. A direct count of common denominators overestimates the number of new conditions contributed by each derivative. Here we first replace the Euler derivative by an indeterminate in a quotient of rational rows. Controlling poles at zero, infinity and the finite singularities gives one finite matrix. A nonzero minor proves that no span below 70 works at **any** degree.

For the tradeoff we permit a polynomial output. Removing the rational coordinate gives an operator of order ten and width 663. A gcd of degree 593 gives another operator at order eleven with leading coefficient of degree 70. Dividing by the pair leaves a small matrix whose shape gives the upper bounds. [Full row ranks at 46 maximal pairs](frontier.txt) give the matching lower bounds. At span 70, degree 602 gives an invertible $592\times592$ matrix, while degree 603 adds one unknown.

## Reproduce the checks

Run from this directory with assertions enabled, Python 3.10 or later and [python-flint 0.9.0](https://pypi.org/project/python-flint/0.9.0/). The scripts read [equation.py](../equation.py), [exact.py](../exact.py), [coefficients.txt](../coefficients.txt) and [span.py](../span.py) one directory up. The independent series check uses [compare.py](../compare.py). The [parent manuscript](../proof.pdf) derives the system and proves independence. Its [replay instructions](../README.md) cover the derivation from the canonical automaton.

~~~sh
python3 -m pip install python-flint==0.9.0
python3 -B span70.py --export /tmp/d0-span70.txt | diff -u span70.txt -
python3 -B frontier.py | diff -u frontier.txt -
python3 -B variants.py | diff -u variants.txt -
python3 -B check.py | diff -u check.txt -
python3 -B check.py --at 100
tectonic proof.tex
~~~

- [span70.py](span70.py) checks all pole bounds and builds the integer matrix pencil. Its [transcript](span70.txt) includes the pivot determinant.
- [frontier.py](frontier.py) derives both operators over the rationals and checks the modular divisions and [46 ranks](frontier.txt).
- [variants.py](variants.py) checks [15 determinants and 49 further ranks](variants.txt) for the [addendum](variants.md).
- [check.py](check.py) evaluates the determinant recurrence by an exact rational solve. Four [zero residuals](check.txt) at indices 74, 100, 512 and 1024 test the implementation against the independent moment expansion of the integral. These comparisons do not prove an unbounded result.

## Using the recurrence

The exported file gives an $886\times887$ matrix $L(t)$ in sparse form. Its first line gives the dimensions. Each remaining line contains zero-based row and column indices followed by two integers $a,b$ for the entry $a+bt$. Other entries are zero. The expected file has 495,806 bytes and SHA-256

~~~text
69e32f24fc121b9ae1f0062da25818d9ad847a9a3f1b3da7b79fd4140ff8e192
~~~

Let $f_a(t)$ be $(-1)^a$ times the determinant after deleting column $816+a$, for $0\le a\le70$. Then

$$
\sum_{a=0}^{70} f_a(N)d_{N-a}=0\qquad(N\ge70).
$$

Dividing the 71 polynomials by their common gcd gives the primitive degree-603 recurrence, valid for $N\ge71$. This specifies the coefficients by determinants without printing their full expansion. For a single nonsingular index, the last line of the command with the option **--at 100** gives a primitive integer vector in order $d_{100},d_{99},\ldots,d_{30}$. It avoids even computing the polynomial gcd. The chosen pivot matrix can be singular at individual indices, including 71. The evaluator reports those cases. The [earlier order-eleven recurrence](../README.md) remains a convenient way to compute from nine seeds.

The [primitive recurrence is forward-solvable](forward.md) at every step $N\ge71$: its newest-term coefficient has rational roots exactly $0,1,\ldots,7,9/2$. Individual evaluator pivot matrices can still be singular.

**Next question.** Can the primitive recurrence be expanded or evaluated faster than its $886\times887$ sparse pencil while retaining optimal span and degree? The general convergence problem for derangement proportions in permutation classes is separate.
