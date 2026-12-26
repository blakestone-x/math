# Exact numerical enclosure at the logarithmic transition

For the constant in the theorem on the logarithmic Laplacian I obtain

$$
 \boxed{3.11685032187 \ \le\ T_0\ \le\ 3.11685032624.}
$$

This computation uses the form in that theorem. It is independent of the probabilistic proof and uses neither fractional-order extrapolation nor floating point arithmetic. Run the following from the directory containing [log-check.py](log-check.py).

    python3 log-check.py

The only dependency is Python's standard library. Do not pass the optimization flag that disables assertions. Compare the output to [log-check.txt](log-check.txt).

## The logarithmic quadratic form

Extend functions on $(-1,1)$ by zero. Work in the odd subspace with uniform measure $dx/2$ and ordinary Legendre polynomials $P_n$ satisfying $P_n(1)=1$. Write $B$ for the compressed Fourier form of symbol $\log|k|+\gamma+\log 2$ with the same normalization in physical and Fourier space. Its infimum on unit vectors equals $1+\log T_0$ by odd extension. In formulas below $\langle\cdot,\cdot\rangle$ is in $L^2(dx/2)$.

The form is the sum of the nonnegative form of
$$
 Af(x)=\frac12\int_{-1}^1\frac{f(x)-f(y)}{|x-y|}\,dy
$$
and multiplication by
$$
 V(x)=\log 2-\frac12\log(1-x^2).
$$
The first formula acts pointwise on polynomials. For general vectors its form is $\frac18\int_{-1}^1\int_{-1}^1 |f(x)-f(y)|^2\,dx\,dy/|x-y|$. To prove the identification, first replace $\log|k|+\gamma$ by
$$
 \int_0^R (1-\cos(kh))\,\frac{dh}{h}-\log R,\qquad R>2.
$$
The integral term by Plancherel is $\frac14\int_0^R\int_{\mathbb R}|f(x+h)-f(x)|^2\,dx\,dh/h$. Pairs inside the interval give the form of $A$. Exterior pairs give
$$
 \frac14\int_{-1}^1|f(x)|^2
       \left(\int_{1-x}^R+\int_{1+x}^R\right)\frac{dh}{h}\,dx .
$$
Subtracting $\log R$ times the squared norm and adding $\log2$ times it yields $V$. As $R\to\infty$ the multiplier converges to the asserted symbol by the cosine integral identity. The absolute difference from the limit is bounded by $C(1+|\log|k||)$ near zero and $C/|k|$ above one, integrable against squared transforms because of support and Plancherel. The identity also holds with infinite positive form value.

Direct polynomial division gives $A x^n=H_n x^n+\text{lower-degree terms}$, where $H_n=\sum_{m=1}^n 1/m$ and $H_0=0$. Indeed the coefficient is the sum of the leading contributions from integrating $x^{n-1-j}y^j\operatorname{sign}(x-y)/2$ for $0\le j<n$. Symmetry and the polynomial flag therefore give $A P_n=H_n P_n$. For any odd $g$ in the form domain one has

$$
 \langle g,Bg\rangle \ge
 \sum_{n\text{ odd}}(2n+1)(H_n+\log 2)|\langle g,P_n\rangle|^2 .
$$

To justify this for all vectors, subtract a finite Legendre projection in the nonnegative form of $A$, whose pairing with a polynomial is legitimate by cancellation of $x-y$ in the numerator. Pass to the limit and use $V\ge\log 2$. Legendre orthogonality and polynomial density give completeness and $\|P_n\|^2=1/(2n+1)$.

## Exact matrix entries

For $V_{nm}=\langle P_n,V P_m\rangle$ let $X_n=n(n+1)$. Opposite parities give zero, and for $n>m$ of the same parity one gets
$$
 (X_n-X_m)V_{nm}=\frac12\int_{-1}^1 x(P_n' P_m-P_n P_m')\,dx=1 .
$$
The first step follows by subtracting the Legendre differential equations and integrating by parts, using $(1-x^2)V'=x$ and $(1-x^2)V\to 0$ at each endpoint. For the last step integrate the first term by parts. Orthogonality eliminates both remaining integrals and the two endpoint contributions give one.

Set $w_n=(2n+1)V_{nn}$. Then $w_0=1$ by direct integration. Apply $(2n+1)xP_n=(n+1)P_{n+1}+nP_{n-1}$ in both sides of $\langle xP_n,V P_{n+1}\rangle=\langle P_n,VxP_{n+1}\rangle$. The preceding off-diagonal entries give
$$
 w_{n+1}-w_n=\frac{1}{(n+1)(2n+1)(2n+3)}.
$$
Consequently
$$
 w_n=2H_{2n}-2H_n+\frac1{2n+1},\qquad
 d_n=(2n+1)\langle P_n,BP_n\rangle=2H_{2n}-H_n+\frac1{2n+1}.
$$

## Upper and lower bounds

Take a real polynomial $f=\sum_m a_m P_m$ supported in the first $N$ odd modes, with $a_1\ne0$. For odd $n$ write
$$
 b_n(\lambda)=\langle P_n,(B-\lambda)f\rangle
   =\frac{(d_n-\lambda)a_n}{2n+1}+\sum_{m\ne n}\frac{a_m}{|X_m-X_n|},
 \qquad
 Q(\lambda)=\sum_n a_n b_n(\lambda),
$$
using $a_n=0$ beyond the trial. A negative $Q(\lambda)$ gives an upper bound $\lambda$ for the form infimum. For a lower bound, suppose $\lambda<H_3+\log 2$. Write an arbitrary odd form vector as $g=t f+h$ where $h\perp P_1$. Use the form lower bound on $h$ and complete squares mode by mode in the cross term. This gives
$$
 \langle g,(B-\lambda)g\rangle \ \ge\
 |t|^2\left(
 Q(\lambda)-\sum_{\substack{n\ge3\\ n\text{ odd}}}
 \frac{(2n+1)|b_n(\lambda)|^2}{H_n+\log 2-\lambda}
 \right).
$$
Here $Bf$ is square integrable because $f$ is a polynomial and $V\in L^2$. Thus a nonnegative parenthesis proves the bound.

For $K=2M+1$ with $M\ge N$, subtract $1/X_n$ from every reciprocal in the off-diagonal sum for $n\ge K$. This shows
$$
 |b_n(\lambda)|\le \frac{C}{X_n},\qquad
 C=\left|\sum_m a_m\right|+
 \frac{\sum_m |a_m|X_m}{X_K-X_{2N-1}}.
$$
The tail of the sum in parentheses is at most
$$
 \frac{C^2}{K^2(H_K+\log 2-\lambda)}
$$
by the telescoping identity $\sum_{n\ge K}(2n+1)/X_n^2=1/K^2$ over all integers $n\ge K$.

## Integer arithmetic

The script uses $N=1024$, $M=3072$, $S=10^{21}$. It generates a trial by fourteen rounded Gauss–Seidel sweeps with $a_1=S$. Only the resulting integers and the verified bound $|a_n|\le S$ enter the proof. The tested values of $\lambda$ are integer multiples of $1/S$.

* The harmonic table $h_n=\sum_{j=1}^n\lfloor S/j\rfloor$ has $0\le SH_n-h_n\le n$. Consequently $2h_{2n}-h_n+\lfloor S/(2n+1)\rfloor$ differs from $S d_n$ by at most $5n+1$.
* All summands in the evaluated $b_n$ use integer floor division. Each off-diagonal summand costs at most one absolute error. The diagonal costs at most $1+(5n+1)/(2n+1)$, including its floor division. Thus $N+5$ bounds the total absolute row error. Multiplication by $|a_n|$ gives the corresponding error budget in $Q$.
* For each loss term, use the absolute value of the computed row plus $N+5$, an upward-rounded quotient, and a lower denominator obtained by replacing $SH_n$ by $h_n$ and $S\log2$ by $\lfloor 2S/3\rfloor$. The latter bound follows by strict convexity of $1/x$ on $[1,2]$. The denominators are positive and the tail uses the same lower bounds with $C$ rounded upward.
* The final conversion uses $\exp(x)$ at $x=\lambda-1\in(0,2)$, with the sum through order 40 and omitted tail at most $2x^{41}/41!$ by a geometric series. All displayed interval endpoints round outward.
