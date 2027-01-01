# Refinement using nonzero low frequencies

Part of the [global localization proof](README.md). Use its notation, in particular $X=1-Y^{-1/2}/A$, $x_j=a_j\mu_j$, $a_j=(4j^2-1)^{-1}$ and $T=E F_0(Y)$. When taking Fourier coefficients we use the variable $\psi=2\theta$. This section allows nonzero coefficients at each of the first five indices.

## State of the calculation

Write $M=A^2=E(1-X)^{-2}$ and $u=1-1/M$. At each step we store upper bounds

$$
|x_j|\le u_j,\quad T\le T_+,\quad E X^2\le W,\quad -l\le X\le h,\quad E X^3\le P.
$$

The scalar $u$ and the indexed $u_j$ are separate. All entries in the state are nonnegative, with $l\le h$. Initially take $u_j=a_j$ except at $j=1,2,3$ where (3) of the main proof and $A\ge1$ give $u_j=C_j v_+$ with $v_+=0.0037$. Use (6) to bound $A\le1+v_+\sup r$, $W$ by $v_+q(0.927)^2$, and $T$ by $v_+\sup P_0$. The initial state in [refine.py](refine.py) has

$$
T_+=0.00013,\quad W=0.00104,\quad l=0.039,\quad h=0.071,\quad P=0.000074.
$$

Here $P\ge hW$ initially. We also have $M\le1.004$. Throughout the calculation we may take the minimum of any valid upper bounds on the same quantity, including bounds proved at earlier steps.

For a block size $m$ put

$$
G_m=1+\max_{0\le i<m}\sum_{0\le j<m,\ j\ne i} u_{|i-j|}/a_{|i-j|}.
$$

The Gram and interpolation arguments from the main proof give the updates

$$
W\gets \min\left(W,2\sum_{j<m,\ j>0}u_j^2+G_m L_m\right),
$$

and $l,h$ from the upper and lower interpolation polynomials for $1-X$, respectively. Take the best bounds for $m=2,\ldots,7$. We can use

$$
M-1=E\left[X^2\frac{3-2X}{(1-X)^2}\right]\le W\frac{3-2h}{(1-h)^2},
$$

$$
E X^4\le V_4=\min(h^2 W,(h-l)P+lhW),\qquad
E|X|^3\le V_3=\sqrt{WV_4}.
$$

The second bound on $E X^4$ follows from $X^2(X+l)(h-X)\ge0$. The bound on $M-1$ also bounds $u$.

## Using the signs of the low harmonics

[Audit of coefficients](harmonics.py). In $F_j((1-u)/(1-x)^2)$ the coefficient of $x^d$ is

$$
\sum_{r=j}^{\infty}
\frac{(-1)^{r-j} z^r\binom{2r+1+d}{d}(1-u)^{r+1}}{(r-j)!(r+j)!(r+1)},\qquad z=k^2/4.
$$

Use $0\le u\le0.004$, $0\le j\le6$ and $0\le d\le18$. Expand in $u$ through summation index 50. The omitted terms have ratios in absolute value below $1/2$, and their sum is at most $2\cdot4^{51}\binom{121}{18}/(51!)^2<10^{-70}$ in absolute value. Coefficients from degree 19 on in $x$ are bounded by $2000/(2/5)^d$ by Cauchy's formula. Indeed on $|x|=2/5$ we have $|Y|\le25/9$ for $Y=(1-u)/(1-x)^2$ and $k\sqrt{|Y|}<6.4$. The angular integral bounds each Bessel function there by $\exp(6.4)$. The same estimate with 2000 works after adding $\lambda(1-Y)$, with $\lambda=J_0(k)-10^{-9}$. Integrate the Bessel bound on the straight segment from zero to $Y$.

For $B(x)=F_0(Y)+\lambda(1-Y)$ this calculation gives constant term below $-1.318\cdot10^{-6}$, quadratic coefficient at most $10^{-5}$, cubic coefficient in $(0,1.972)$, and a residual of magnitude at most $8.2x^4$ on $|x|\le0.071$. As $E X=0$ and $E Y=1$,

$$
T\le -1.318\cdot10^{-6}+10^{-5}W+1.972P+8.2V_4. \tag{7}
$$

For $j=1,\ldots,6$ write

$$
F_j(Y)=\text{constant}+c'_j\big(x+\beta_j x^2+\gamma_j x^3+\epsilon_j(x)\big),\quad
|\epsilon_j(x)|\le d_j x^4.
$$

Both $c'_j$ and $\beta_j$ are positive. Bounds on these coefficients use the current $u$ interval and $|x|\le h$. The magnitude of the $j$th coefficient of $F_j(Y)$ at $x=X$ is at most $T_+$. For $j\ge3$ use also the bound

$$
\frac12(T_++D_j),\qquad
D_j=\frac{4 y_+(zy_+)^{2j}}{(4j)!(2j+1)},\qquad y_+=(1-h)^{-2}.
$$

Indeed, average the nonnegative transform over $2j$ equally spaced directions starting at an angle that makes the $j$th term negative real. Only multiples of $j$ survive. For all indices $p\ge 2j$ the integrated alternating series gives $|F_p(Y)|\le y_+(zy_+)^p/((2p)!(p+1))$. Successive bounds have ratio below $1/2$. Counting both signs gives $D_j$.

Write $B_j'$ for the better bound on the magnitude. With $(X^2)_j$ denoting a Fourier coefficient,

$$
|x_j+\beta_j (X^2)_j|\le R_j=B_j'/c'_j+|\gamma_j|V_3+d_j V_4. \tag{8}
$$

For $1\le j\le m$ update $u_j$ by (8) using

$$
|(X^2)_j|\le\min\left(W,\sum_{i=1}^{j-1}u_i u_{j-i}+2\sum_{i=1}^{m-1}u_i u_{j+i}
 +2G_m\sum_{r\ge1}a_{mr}a_{mr+j}\right).
$$

The last sum uses Cauchy–Schwarz on each block of $m$ moments and on the block shifted by $j$, each with sum of squares at most $G_m$. Beyond $r=100$ use $a_{mr}\le a_m/r^2$.

### Keeping the cubic contribution small

For this paragraph let $L$ be the part of $X$ at $0<|j|<m$ and $H=X-L$. Use $A_H(s e^{i\psi})=\sum_{j\ge m} x_j s^j e^{ij\psi}$. Since $a_j=\int_0^1 s^j\,d\omega(s)$ for $d\omega(s)=(1-s)ds/(4s^{3/2})$,

$$
E H^3=6\Re\int_0^1\int A_H(se^{i\psi})^2\,d\mu(\psi)\,d\omega(s).
$$

Expand both sides to see this, with absolute convergence from $\sum a_j<\infty$. The norm in $L^2(\mu)$ of block $r$ of $A_H$ is at most $G_m a_{mr}s^{mr}$ by the Gram bound, used once on the coefficients and once on synthesis. By the triangle inequality the resulting upper bound on $E H^3$ is $G_m^2$ times the third moment for a regular $2m$-gon. Indeed the latter has $x_{mr}=a_{mr}$ and all other positive coefficients zero after rotation. The function `kernel(2*m)` in [symmetric.py](../FourierZeros-RotationalSymmetry-20270101/symmetric.py) computes this moment by direct integration.

The low part needs a signed estimate. Use

$$
E X^3=E H^3+3 E X^2L-3 E HL^2-2 E L^3.
$$

By (8), $3 E X^2 L\le\sum_{j=1}^{m-1}w_j(|x_j|R_j-|x_j|^2)$ for $w_j=6/\beta_j$. The two remaining terms together are at most $p\sum_{j=1}^{m-1}|x_j|^2$ where

$$
p=6\max_{1\le j<m}\sum_{i=1}^{m-1}
\begin{cases}
a_{i+j}, & i+j\ge m,\\
2u_{i+j}, & i+j<m.
\end{cases}
$$

Indeed $E HL^2$ uses pairs of positive indices and their conjugates, while $E L^3$ has three choices of the index of opposite sign. Apply $2|x_i x_j|\le|x_i|^2+|x_j|^2$ to each pair. All $w_j>p$ in the calculation. Completing the squares gives

$$
E X^3\le (E H^3)_{\rm upper}+\sum_{j=1}^{m-1}\frac{w_j^2 R_j^2}{4(w_j-p)}. \tag{9}
$$

First update $W$, then $P$ by (9) and $hW$, then $V_4,V_3$ and $T_+$, then $u_j$ and the range and variance. The first pass uses four iterations with $m=4$ and nine with $m=5$. The resulting bounds are checked against the initial state in [weighted.py](weighted.py).

## Weighted five-term blocks

Use $m=5$ and $G=G_5$. Below $\Gamma$ is the Gram matrix for $1,e^{i\psi},\ldots,e^{(m-1)i\psi}$ in $L^2(\mu)$. For block $r$ put $y_i=\mu_{mr+i}$ for $i=0,\ldots,m-1$ and $D_s=\operatorname{diag}(a_{mr+i}s^i)$. Then

$$
y^*\Gamma^{-1}y\le1,\qquad
\|\text{block }r\|_{L^2(\mu)}^2=s^{2mr}y^*D_s\Gamma D_s y .
$$

The first inequality is the norm bound on the orthogonal projection of 1 onto the block. Here $G<2$ by the initial bounds in `weighted.py`, so $\Gamma$ is positive definite. In the sequel $U_i=u_i/a_i$ for $i>0$.

### First block

Set $J=(1.008a_5)^2,\ B=(1.012a_6)^2$ and $d_i=a_{5+i}$. The program tests positive definiteness of the real symmetric matrix with diagonal $J-d_0^2,B-d_1^2,\ldots,B-d_4^2$ and off-diagonal entries $-(B+d_i d_j)U_{|i-j|}$. All such tests use interval Schur complements with strictly positive pivots.

For $0\le s\le1$ this implies

$$
D_s\Gamma D_s\ \preceq\ Bs^2\Gamma^{-1}+(J-Bs^2)e_0e_0^* .
$$

Indeed $\Gamma^{-1}\succeq 2I-\Gamma$. After this substitution on the right, the difference has diagonal bounded below by that of the tested matrix scaled on both sides by $\operatorname{diag}(1,s,\ldots,s)$. The absolute values of the off-diagonal entries are bounded above by the corresponding absolute values in that scaled matrix. Apply the tested quadratic form to the vector of absolute values. The argument works also with $D_s^2$ on the left, since the off-diagonal bounds only decrease.

Let $t=\min(1,u_5/a_5)$. As $J>B$, the block norm is bounded by

$$
s^m\sqrt{Q+Ds^2},\qquad Q=Jt^2,\qquad D=B(1-t^2).
$$

The same bound at $s=1$ applies to the Euclidean norm of the first block of Fourier coefficients $x_j$.

### Other blocks and summation

For $2\le r\le5$ let $f_r=1.022$ and for $6\le r\le20$ let $f_r=1.11$. The tests in `weights` give $\Gamma\preceq f_r a_{mr} D_1^{-1}$ by the same diagonal and absolute off-diagonal comparison. For $s>0$ we thus have $D_s^{1/2}\Gamma D_s^{1/2}\preceq f_r a_{mr} I$. This bounds the norm of $\Gamma^{1/2} D_s \Gamma^{1/2}$ by $f_r a_{mr}$, proving the block norm bound $f_r a_{mr}s^{mr}$ by the projection inequality. Also $D_1^2\preceq a_{mr}D_1\preceq f_r a_{mr}^2\Gamma^{-1}$, so $f_r a_{mr}$ bounds the Euclidean coefficient norm. Use $G$ for all later factors.

For the high variance $EH^2$ take twice the sum of the squares of these bounds at $s=1$. For the high cubic $EH^3$ integrate six times the square of the sum of the block bounds against $d\omega$. In each cross term with the first block use concavity of the square root with probability weight $s^n d\omega/a_n$ for $n=m(r+1)$, giving

$$
\int s^n\sqrt{Q+Ds^2}\,d\omega\le a_n\sqrt{Q+D a_{n+2}/a_n}.
$$

For clarity, put $G'=\max(G,1.008,1.012,1.022,1.11)$ and $q_*=2\sum_{r\ge1}a_{mr}$, the maximum of $X$ for the regular $2m$-gon. The part with $r>20$ adds at most $2\tau$ to the variance and $6q_*\tau$ to the cubic where

$$
\tau=(G')^2a_m^2/(3\cdot20^3).
$$

Indeed, for terms with at least one large index use a union bound over the two choices, $a_{m(r+j)}\le a_{mr}$ for the integrated product, and $\sum_{r>20}a_{mr}^2\le a_m^2/(3\cdot20^3)$.

## Final bound for the angular mean

In this phase $h\le0.039,\ l\le0.020,\ W\le0.000249$ and $u\le0.001$. Repeating the coefficient bounds for $B(x)$ on this smaller box reduces the fourth-order multiplier to $7.6$. The quadratic coefficient is at most $10^{-5}-2.95u$ by enclosing the constant and the terms divisible by $u$ separately in the truncated polynomial, charging the truncation error to the constant.

Write $v_X=E X^2$. The exact identity for $M-1$ gives $2.95u\ge8.5v_X$ since $M\le1.001$ (from $W,h$) and $(3-2X)/(1-X)^2\ge3.04/1.02^2$. Hence

$$
T\le -1.318\cdot10^{-6}+(1.972+7.6(h-l))P+
\max_{0\le v_X\le W}\left((10^{-5}+7.6lh)v_X-8.5v_X^2\right).
$$

[weighted.py](weighted.py) uses sixteen more iterations with the new bounds on the mean, high variance and high cubic, retaining (8) and (9). [audit.py](audit.py) verifies the initial state, all transfers and the final bounds in [Section 3](README.md#3-consequences-of-the-refinement). The [recorded output](all-checks.txt) rounds the successive upper bounds **up** to units of $10^{-9}$ in the refinement stages. The actual iterations retain interval precision.
