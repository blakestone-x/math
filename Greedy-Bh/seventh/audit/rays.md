# Review of the infinite seventh-term calculation

[Proof under review](../proof.pdf) · [Alternate admissibility checker](rays.py) · [Expected output](rays.txt)

**12 December 2026.** This internal check uses the printed formulas for terms five through seven. It verifies admissibility by a separate carry argument, then checks the period, threshold and signs. It also reviews and replays the original proof of coverage. The input formulas for terms five and six and the [finite prefix](../terms.txt) remain dependencies. The [two-row check](pair.md) of the original counterexample uses none of those inputs.

From this directory run `python3 -B rays.py | diff -u rays.txt -` with Python 3.10 or later. The inputs are the [sixth-term coefficient rows](../../sixth/verification.txt), the [seventh-term table](../formula/polynomials.txt) and the prefix. The program reads neither digit file and imports neither of the original checkers.

## Admissibility from a triangular carry bound

Let $h=H+300n$ with $247\le H\le546$ and $n\ge0$. Put $w_0=1$ and list the first six positive terms as $w_0,\ldots,w_5$. Let $w_6$ denote the proposed seventh term. Work in ordinary powers of $n$. Multiplying by $H+300n$ and adding the next coefficient implements Horner's rule for the substitution. All constant denominators divide the resulting coefficients. A positive constant and nonnegative other coefficients suffice for strict positivity throughout the progression. This verifies

$$
h w_{j-1}<2w_j\quad(1\le j\le5),\qquad 2w_6<hw_5<3w_6.
$$

For each $r=1,\ldots,6$ divide $w_r$ successively by $w_{r-1},\ldots,w_0$ at $n=0$ and $1$ to guess affine digits $a_{r,i}$. The checker proves the polynomial identities and remainder bounds

$$
w_r=\sum_{i<r}a_{r,i}w_i,\qquad
0\le R_{r,j}=\sum_{i<j}a_{r,i}w_i<w_j\qquad(0\le j<r)
$$

coefficientwise, with the strict inequality requiring a positive constant in the difference. This proves the digits for every $n$.

Suppose $mw_6=\sum_{i=0}^5 d_iw_i$ gives a collision with $m=1$ or $2$. These are the only possible multiplicities. There are integer carries $e_1,\ldots,e_5$ such that, with $e_0=0$,

$$
d_j=m a_{6,j}+\sum_{r=j+1}^5 e_r a_{r,j}-e_j.
$$

Indeed the coefficients $d_5,\ldots,d_1$ determine the carries in that order, then $d_0$ is forced. For $j\ge1$, cancellation of the relations internal to the lower weights gives

$$
\sum_{i<j}d_i w_i=mR_{6,j}+\sum_{r=j+1}^5 e_r R_{r,j}+e_j w_j .
$$

The left side has magnitude at most $h w_{j-1}$ by the signed budgets. Thus $|e_j|<2+m+\sum_{r>j}|e_r|$. Integrality gives the inclusive bound

$$
|e_j|\le 1+m+\sum_{r>j}|e_r|.
$$

The checker tries the whole range at each step, splitting the remaining integer interval of $n$ at the sign change of the affine coefficient $d_j$. Charge $d_j$ to the positive budget when nonnegative and $-d_j$ to the negative budget otherwise. Keeping both remaining budgets nonnegative intersects the interval with affine half-lines. An empty interval ends that branch. The check finds no collision, including after the forced last coefficient. Different $n$ may follow different branches.

As a negative control, after forming the digits for $H=247$, subtract one from the constant part of the unit digit of $w_6$. The one-copy test still succeeds, while the two-copy test detects a collision at $n=0$. This is also the example on page 5 of the manuscript.

## Coverage review

The [coverage checker](../formula/cover.cpp) requires only a sufficient set of translations. The following are the steps where a discarded case or a rounding error could have produced a false certificate.

- For top digit $q'\ge1$ and last carry $f\le m$, the last signed coefficient $mq'-f$ stays nonnegative. Decreasing $q'$ can only reduce the positive cost. Testing $q-1$ covers every smaller top digit. At top digit $q$, splitting at the first smaller lower digit covers the rest, even if the resulting boxes include redundant digit strings.
- In a subdivision the two integer ranges end at an affine cut and start again one unit later. Every old point remains in a child for each fixed $n$. Removing a translation can only make coverage harder. A common translation at the two extreme costs is valid by subadditivity of the positive and negative parts, checked separately for constant and slope.
- A missed point violates a signed subset bound for every retained translation. A maximizing subset can include every term known nonnegative and omit the strictly negative terms. On a term identically zero either choice is harmless. The budgets are nonnegative, so the empty subset cannot violate one. A zero-size list of violations for a translation means it covers the box.
- The violation inequality is strict before introducing a unit of slack for integrality. At that stage and later in elimination, whenever $g>0$ and $A$ is integral,
  $gA\le b+cn$ implies $A\le\lfloor b/g\rfloor+n\lceil c/g\rceil$ for $n\ge0$. The replacement weakens the constraint even for negative slopes. The extreme-corner test discards a violation only when this weaker inequality cannot hold anywhere. Positive combinations and dropping redundant or unhelpful rows cannot discard feasible points. Contradiction requires a negative right side for every $n\ge0$ after eliminating the left side.

The following replay from `../formula` reproduced all 300 output lines with undefined-behavior checks enabled.

~~~sh
g++ -std=c++17 -O2 -fsanitize=undefined -fno-sanitize-recover=all -D_GLIBCXX_ASSERTIONS cover.cpp -o /tmp/seventh-checked
/tmp/seventh-checked | diff -u cover.txt -
~~~

This reviews the existing coverage implementation. It does not supply a second proof of minimality on the infinite progressions.

## Period, threshold and direction

The $h^5$ coefficients change under each shift $300/p$ for $p=2,3,5$. Any period failing to be a multiple of 300 would give a proper divisor period via the greatest common divisor, hence a period $300/p$ for some such prime. Polynomial identity on common progressions justifies comparing coefficients. The table agrees with every prefix value from 92 and disagrees at 91, so its threshold cannot be lowered by changing periods.

Direct comparison checks steps through $546\to547$. For each $547\le H\le846$, the signed difference at $h=H+300n$ has positive constant and nonnegative other ordinary coefficients, taking the negative of the difference on $H\bmod30\in\{1,5,11,15,21\}$. This gives exactly the stated sign rule on the tail.
