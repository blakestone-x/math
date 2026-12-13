# A recurrence of shift span at most 145

**13 December 2026 · Addendum to [The exact differential order of the five-cell derangement series](proof.pdf) · AI-assisted proof proposal**

[Exact degree calculation](span.py) · [Recorded output](span.txt) · [First-order system](equation.py)

Write $D_0(z)=\sum_{n\ge0} d_n z^n$ for the five-cell derangement series. The shift span of a recurrence is the largest index shift with a nonzero polynomial coefficient minus the smallest such shift.

**Proposed theorem.** There are polynomials $c_0,\ldots,c_{145}\in\mathbb Q[n]$ of degree at most 1580, at least one nonzero, such that

$$
\sum_{s=0}^{145} c_s(n)d_{n+s}=0\qquad(n\ge0).
$$

In particular, the shift span 725 of equation (2) in the manuscript is not minimal. The least possible span remains open. This is an existence proof. It does not compute the shorter recurrence.

The proof uses only the rational first-order system and the expression for $D_0$ in Sections 2–6 of the manuscript. The lower bound on differential order in Sections 7–8 is a separate result. Allowing more derivatives gives enough freedom to impose the smaller span.

## Keep the blocks separate

Let $\theta=z\,d/dz$. Express $D_0$ as a sum of seven products $rF$ with rational rows $r$ and columns $F$ satisfying $F'=MF$. Use one block for the rational part, one for each of the four radicals, one for the two trace-zero cubic coordinates, and one for the four periods. Only the last block needs a change of coordinates.

In the notation of the manuscript, let $J=J_0$, $V=(4z-1)/z$, and write $J'=aJ+bJ_1$ where $b\ne0$. Replace the period column $(J,J_1,J_2,J_3)^{\mathsf T}$ by $(J,zJ',VJ_2,J_3)^{\mathsf T}$. If $T$ denotes the change matrix, the new row and derivative matrix are

$$
rT^{-1},\qquad (T'+TM)T^{-1}.
$$

In the rest of this note $r,M$ refer to the resulting coordinates of each block.

Let $q$ be a least common denominator of the entries of $r$. Let $Q$ be the least common multiple of the squarefree part of $q$ and a least common denominator of all entries of $zM$. Scalar factors do not matter. Write $A$ for the maximum degree of the entries of $qr$, and $B$ for the maximum of $\deg Q$ and the degrees of the entries of $QzM$. Ignore zero entries.

| Block | Size $l$ | $\deg q$ | $A$ | $\deg Q$ | $B$ |
|---|---:|---:|---:|---:|---:|
| Rational | 1 | 43 | 43 | 39 | 39 |
| $\Delta_0^{-1/2}$ | 1 | 3 | 2 | 3 | 3 |
| $\Delta_1^{-1/2}$ | 1 | 2 | 3 | 6 | 6 |
| $\Delta_2^{-1/2}$ | 1 | 10 | 11 | 13 | 13 |
| $\Delta_3^{-1/2}$ | 1 | 8 | 8 | 8 | 8 |
| Cubic | 2 | 15 | 14 | 14 | 14 |
| Periods | 4 | 8 | 6 | 11 | 12 |

The table is an exact calculation over $\mathbb Q(z)$. Run **python3 -B span.py** in this directory with assertions enabled and python-flint 0.9.0. The program builds the seven blocks from the manuscript, checks the coordinate change by multiplying back by $T$, and uses polynomial gcds and exact division for the degree bounds. Its first two output lines come from the parent system builder. The calculation does not expand the scalar order-eleven equation.

## Growth of the denominators

For each $j\ge0$ an Euler derivative of a block can be written

$$
\theta^j(rF)=\frac{u_j}{qQ^j}F,\qquad
u_j\in\mathbb Q[z]^{1\times l},\qquad \deg u_j\le A+jB.
$$

Indeed $u_0=qr$. Differentiating gives the recurrence for polynomial rows

$$
u_{j+1}=zQ u_j' - \left(zQ\frac{q'}q+jzQ'\right)u_j + u_j(QzM).
$$

The squarefree part of $q$ divides $Q$, so $Qq'/q$ is a polynomial. Both $zQq'/q$ and $zQ'$ have degree at most $\deg Q$. The derivative of $u_j$ reduces its degree by at least one when nonzero. Each step therefore raises the degree by at most $B$.

## A finite-dimensional count

Fix $m=1580$ and consider all $z^a\theta^j D_0$ with $0\le a\le145$ and $0\le j\le m$. In each block bring all rows to denominator $qQ^m$. The polynomial numerators have degree at most

$$
a+A+jB+(m-j)\deg Q\le145+A+mB.
$$

By the table $\sum l=11$, $\sum lA=119$ and $\sum lB=145$. Thus the dimension over $\mathbb Q$ of the space of numerator arrays is at most

$$
\sum l(146+A+mB)=11\cdot146+119+145m=230825.
$$

There are $146(m+1)=230826$ arrays. A nonzero rational linear dependence gives

$$
\sum_{a=0}^{145}z^a p_a(\theta)D_0=0,\qquad \deg p_a\le m,
$$

where at least one $p_a$ is a nonzero polynomial. Clearing block denominators is valid over rational functions, even when particular coordinates have poles at zero. The displayed identity itself holds for the power series $D_0$.

Since $\theta z^i=i z^i$, the coefficient of $z^{n+145}$ gives the proposed recurrence with $c_s(n)=p_{145-s}(n+s)$. Distinct $a$ give distinct shifts and translation preserves nonzero polynomials. This proves the claim.

The order-eleven equation remains useful for explicit computation. Its leading shift is $+9$ and its lowest eventual shift is $-716$. The latter coefficient has a nonzero term of degree eleven coming from $[z^{727}]P_{11}$, so lower derivatives cannot cancel it. The new bound reduces the span from 725 to at most 145 without determining the optimal tradeoff between span and coefficient degree.
