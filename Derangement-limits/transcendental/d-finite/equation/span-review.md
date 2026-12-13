# Review of the shift-span bound for the five-cell derangement series

13 December 2026 · Independent internal mathematical review

**Pass.** Assuming the manuscript's rational first-order system and its initial row, the addendum proves existence of a homogeneous recurrence with shift span at most 145 and coefficient degree at most 1580, valid for every $n\ge0$. It does not exhibit the coefficients or claim that either bound is minimal.

## Independent calculation

I replayed the supplied checker with python-flint 0.9.0 and reproduced its transcript byte for byte. I then imported the original seven blocks from the system builder, converted their entries to rational functions of one variable, and independently recomputed the bounds with SymPy. I used explicit matrix inversion for the period change and monic least common multiples for the denominators. The transformation matrix has determinant $zbV$ with $b\ne0$ and $V=(4z-1)/z$. Thus it is invertible over $\mathbb Q(z)$. Differentiating $TF$ gives the transformed matrix $(T'+TM)T^{-1}$ and row $rT^{-1}$.

| Block | Size | $\deg q$ | $A$ | $\deg Q$ | $B$ | Dimension bound |
|---|---:|---:|---:|---:|---:|---:|
| Rational | 1 | 43 | 43 | 39 | 39 | 61,809 |
| Radical 0 | 1 | 3 | 2 | 3 | 3 | 4,888 |
| Radical 1 | 1 | 2 | 3 | 6 | 6 | 9,629 |
| Radical 2 | 1 | 10 | 11 | 13 | 13 | 20,697 |
| Radical 3 | 1 | 8 | 8 | 8 | 8 | 12,794 |
| Cubic | 2 | 15 | 14 | 14 | 14 | 44,560 |
| Periods | 4 | 8 | 6 | 11 | 12 | 76,448 |

## Denominators and coefficient extraction

Writing $q=\prod f^{m_f}$ up to a scalar gives $q'/q=\sum m_f f'/f$. The squarefree factor of $q$ divides $Q$, so $zQq'/q$ is polynomial of degree at most $\deg Q$. The same degree bound holds for $zQ'$. Differentiating $(qQ^j)^{-1}u_jF$ with $\theta=z\,d/dz$ yields the three terms $zQu_j'$, $-(zQq'/q+jzQ')u_j$ and $u_j(QzM)$ at denominator $qQ^{j+1}$. Their degrees increase by at most $B$ at each step. This argument includes constant denominators and zero entries.

The seven blocks give $\sum l=11$, $\sum lA=119$ and $\sum lB=145$. At $m=1580$ the numerators of $z^a\theta^jD_0$ at denominator $qQ^m$ in each block have degree at most $145+A+mB$. The direct sum of the seven numerator-array spaces has dimension at most $11\cdot146+119+145\cdot1580=230825$. There are $146\cdot1581=230826$ arrays. Their rational dependence is sufficient even if the functions in the original system are dependent. Possible poles of individual coordinates at zero do not affect the resulting polynomial differential identity for the analytic series.

Collect the dependence by powers $z^a$ with polynomials $p_a(\theta)$. Some $p_a$ is nonzero since the powers of the polynomial indeterminate are independent. Extracting $z^{n+145}$ gives $c_s(n)=p_{145-s}(n+s)$ for $0\le s\le145$. This is a bijection of shift labels and translation preserves the polynomial degrees. The indices are nonnegative even for $n=0$.

The original operator has extreme shifts $+9,-716$. For the latter, the term from degree 727 of the eleventh-derivative coefficient contributes degree eleven in the recurrence variable, which lower derivatives cannot cancel. Its span 725 therefore exceeds the new upper bound. The manuscript's separate differential-order minimality question is unaffected. The least shift span and its optimal degree tradeoff remain open.
