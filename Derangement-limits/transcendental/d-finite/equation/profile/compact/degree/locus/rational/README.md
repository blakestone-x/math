# Rational quadratics on the derangement defect curve

**13 December 2026 · AI-assisted proof proposal · External review, formal verification and priority confirmation pending**

[Eight-page manuscript](proof.pdf) · [Editable source](proof.tex) · [Exact local tests](check.py) · [Height sieve](sieve.cpp)

## What a rational exception would have to look like

The five-cell derangement series has a [recurrence degree formula](../../README.md). For a residual quadratic $K$ the coefficient degree at the minimum span is $623-\kappa-\delta$, where $\kappa$ measures overlap with the leading symbol $A=[t^{603}]q(t,z)$ and $\delta$ is the extra defect. The [geometric classification](../README.md) identifies positive defect with membership in the curve $C_2$ outside $K\mid A^2$, for quadratics with nonzero constant term.

Take primitive integer coefficients $K=az^2+bz+c$ with $a>0$ and $c\ne0$. Put $B=\max(a,|b|,|c|)$. We prove the implication

$$
\boxed{\delta>0\ \Longrightarrow\ b^2\ne4ac,\quad
\gcd(K,A)=1,\quad B>32\,768,\quad 1\le\delta\le16.}
$$

Thus **no rational double root and no rational quadratic meeting the symbol gives an extra defect, at any height**. The coefficient degree of any exceptional rational quadratic is at least 607.

- If $\delta\ge9$, the product $18\,029\,145\,786\,517$ of the six sieve primes divides $ac$, forcing $B\ge4\,246\,075$.
- If $\delta=16$, then $110\,608\,256\,359$ divides both $b$ and $c$.
- An interior reduction off the symbol pairs at any of the six primes implies $\delta\le2$. Here interior means $p\nmid ac$, and a symbol pair means $\overline K\mid\overline A^2$.
- At an interior residue of bound one, any genuine exception has a rational parameter $t$.

The existence of a rational exception above the search range remains open. The interval for the least rational defect degree stays $[2,20]$.

## Local proof

The [expanded operator](../../../expand.py) supplies the rows $P_i=z^i q(t-i,z)$. For monic $K=(z-x)(z-y)$ the normalized adjacent determinant is

$$
M(t;x,y)=\frac{q(t,x)yq(t-1,y)-q(t,y)xq(t-1,x)}{(y-x)G(t)},
$$

continued polynomially at $x=y$. Here $G$ is the known degree-593 adjacent factor. The polynomial defining the defect divides $M(t)$, $M(t-1)$ and the determinant of the remainders of $P_0,P_2$. This necessary condition survives zeros of $G$.

For the four tests below, **every** $y\in\mathbb Q_p^\times$ is excluded as a source of a finite common parameter of the adjacent pair, even over $\overline{\mathbb Q}_p$. This handles a rational quadratic with a repeated root and every split one meeting $A$. The four irreducible rational quadratic factors of $A$ are covered by the height sieve.

| Test | Prime | Unit classes | Degree in $t$ |
|---|---:|---:|---:|
| $x=1$ | 163 | 162 | 611 |
| $x=1/4$ | 173 | 172 | 611 |
| $x=-1$ | 269 | 268 | 609 |
| $x=y$ | 193 | 192 | 613 |

The [pencil checks](pencils.txt) use full finite-field gcds, so the parameter can reduce to a nonrational element. When $t$ tends to infinity, the first homogeneous terms of the reversed polynomial and its shift difference have no common projective direction. At $y=0,\infty$ the reduced equations do share factors. Exact Taylor coefficients through order three in $t$ and a comparison of valuation ratios exclude lifts. We use the [simple-root lifting property](https://stacks.math.columbia.edu/tag/04GE) over [complete local rings](https://stacks.math.columbia.edu/tag/04GM).

## Projective census and height proof

For each prime the table contains precisely the retained monic interior quadratics $z^2+bz+c$, one pair of residues $b,c$ per line. The [table transcript](tables.txt) verifies all 157,936 interior classes. The [projective bounds](bounds.txt) also cover all $2p+1$ classes on the two boundary lines.

| Prime | Tested interior | Kept |
|---|---:|---:|
| [149](p149.txt) | 22,052 | 206 |
| [151](p151.txt) | 22,650 | 223 |
| [157](p157.txt) | 24,492 | 190 |
| [163](p163.txt) | 26,406 | 206 |
| [173](p173.txt) | 29,756 | 188 |
| [181](p181.txt) | 32,580 | 233 |

The [height pass](sieve.txt) skips primes dividing $ac$, leaving at least two active primes throughout the box. It keeps 323,689,367 pairs $(a,c)$ after the first projections and enumerates 3,211,365,082 lifts of two congruences for $b$. The remaining primes and primitivity leave 3,739 triples. [At the final prime](finish.txt), $1\,000\,000\,009$, every characteristic-zero adjacent degree survives and all three-polynomial gcds are constant. The checker also verifies the SHA-256 of the ordered triple stream.

## Replay

Use Python 3.10 or later with assertions enabled, [python-flint 0.9.0](https://pypi.org/project/python-flint/0.9.0/), GCC with C++17 support, and the [operator expansion dependencies](../../../README.md). From this directory in the repository, run the following in Bash.

~~~sh
set -euo pipefail
python3 -m pip install python-flint==0.9.0
work=$(mktemp -d)
python3 -B ../../../expand.py --export "$work/q.csv" | diff -u ../../../expand.txt -
python3 -B check.py "$work/q.csv" | diff -u pencils.txt -
python3 -B check.py "$work/q.csv" tables | diff -u tables.txt -
python3 -B check.py "$work/q.csv" bounds | diff -u bounds.txt -
g++ -O3 -std=c++17 -Wall -Wextra -pedantic sieve.cpp -o "$work/sieve"
"$work/sieve" > "$work/candidates.txt" 2> "$work/sieve.txt"
diff -u sieve.txt "$work/sieve.txt"
python3 -B check.py "$work/q.csv" finish "$work/candidates.txt" | diff -u finish.txt -
tectonic proof.tex
~~~

The table checks can also run separately with a list of primes in place of `tables`. The checker needs the exact upstream CSV, whose digest it verifies on every invocation. It rechecks the adjacent congruences, primitivity, leading orders and the two endpoint factorizations. The derivation of the operator and its recurrence interpretation remain inherited.

## Limitations and next question

A naive search using only affine unit residues misses the common roots at the two endpoints and possible loss of leading degree at infinity. Adjacent determinants can also lose information if the middle row vanishes. The three sieve minors provide necessary conditions. Use the normalized minors in Section 2 of the manuscript or the [exact degree algorithm](../../degree.py) to decide a specific input.

Does any separable rational quadratic coprime to $A$ with height above 32,768 have a nonconstant normalized gcd? Every irreducible parameter factor would have degree at most 16. This bounds the degree of a possible witness, without bounding its height.
