# Checking the proposed seventh term

[Exact checker](arithmetic.py) · [Output](arithmetic.txt) · [Digits](digits.txt) · [Direct prefix](../independent.md)

Run `python3 -B arithmetic.py | diff -u arithmetic.txt -` here with Python 3.10 or later. The checker uses the two preceding formulas and the finite prefix. Its admissibility test uses no list of carries. The proof that all smaller candidates fail is separate.

## Admissibility over a whole progression

Put $h=H+300n$ with $247\le H\le546$ and $n\ge0$. The weights $w=(1,b,u,v,X,Y)$ are the first six positive terms. Each $w_i$ has degree $i$ in $n$, starting at $i=0$. The integer divisions in the formulas are exact throughout a progression because parity and the residues modulo 6 and 30 are fixed. Each proposed digit is affine, so the candidate $x$ has degree at most six. Seven evaluations determine every polynomial used here.

Write polynomials in the basis $\binom{n}{j}$. Its coefficients are the successive forward differences at zero. Nonnegative coefficients with positive constant imply strict positivity at all nonnegative integers. The checker verifies nonnegative digits, each lower subtotal smaller than the next weight, and $x>Y$, $2x<hY<3x$. The digits therefore agree with descending division. The [signed collision criterion](../independent.md) only needs $m=1,2$.

For a representation of $mx$, every subset of the signed coefficients must sum to a number in $[m-h,h]$. These conditions are sufficient by selecting the positive and negative parts. After fixing larger coefficients, let $R$ be the residual, $g=w_i$ the current weight and $w_{i-1}$ the largest smaller weight. Necessarily

$$
 |R-dg|\le h w_{i-1}.
$$

The recursion takes an integer $s$ canceling the degree $i+1$ term in $R-sng$. It verifies integrality on every branch. At any particular $n$, the integer $c=d-sn$ lies between the ratios $(R-sng\pm h w_{i-1})/g$. The numerators have degree at most $i$. All Newton coefficients of $g$ through degree $i$ are strictly positive, so each ratio is a weighted average of the corresponding coefficient ratios. Taking the ceiling of the lower extreme and the floor of the upper extreme gives a finite range for $c$.

For each $c$, intersect the allowed integer interval of $n$ with all new subset inequalities for $d=c+sn$. Every inequality is affine. At weight one the residual forces the last coefficient. In every branch the interval becomes empty. This argument allows different choices of $c$ for different $n$.

**Two copies matter.** At $h=247+300n$ the checker finds no single-copy obstruction to $x-1$, yet

$$
 2(x-1)=w\cdot\big((27,-40,-60,34,-27,185)
                 +n(32,-48,-76,44,-28,224)\big).
$$

The positive budget used is $246+300n$ and the negative budget used is $127+152n\le h-2$. The checker verifies the identity and signs for this entire progression.

## Period, threshold and decreases

On each class modulo 300 the checker recovers the integer coefficients of $27000P_r(h)$ by finite differences. No nonzero cyclic shift smaller than 300 preserves even the coefficient of $h^5$. Any other eventual period $p$ would preserve the coefficient rows under shift $p$. Indeed, the same polynomial modulo $p$ must agree identically with the two rows on the infinite progressions $r+300pt$ and $r+p+300pt$. Thus the least period is 300. This identity argument also makes the last of the [42 exceptions](arithmetic.txt) unavoidable. At 91 the extrapolation is 40,367,109,492 and the exact value is 40,331,906,156. The sharp threshold is 92.

Let $S=\{1,5,11,15,21\}$. The leading coefficient is $46/675$ on $S$ modulo 30 and $224/3375$ elsewhere. The checker compares consecutive terms directly through the step from 546 to 547. On each progression starting at $H+300$, the signed first difference has positive initial value and nonnegative Newton coefficients, with the sign reversed for $H\bmod30\in S$.

Consequently there are no ties. A decrease from $h$ to $h+1$ occurs exactly when $h\ge245$, $h\bmod30\in S$ and $h\notin\{255,275\}$. These orders have density $1/6$. Along the decreases, the relative loss tends to $1-(224/3375)/(46/675)=3/115$.
