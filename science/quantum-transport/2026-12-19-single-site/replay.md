# Evaluating the periodic window and switch coefficient

This is a finite numerical check of the analytic construction in [the one-location proof](constant.md). It uses the angular polynomial directly. It does not need a spectral factor, quadrature, or subtraction of an infinite series.

## 1. The exact coefficients

For the even $n$ construction there, define
$$
 b_k=\frac{2}{n}\left[(1-k/n)\cot(\pi k/n)+1/\pi\right],
              \qquad 1\le k<n,\quad k\ \text{odd}.
$$
The periodic window has the finite expansion
$$
              V_n(t)=\frac12+\sum_{k\ {\rm odd}} b_k\sin(2\pi k t/n).
$$
Here and below the odd indices stop at $n-1$. To see this, use $V_n(t+n/2)=1-V_n(t)$ and $V_n(-t)=1-V_n(t)$ to eliminate all but the stated frequencies. At integer nodes $j=0,\ldots,n-1$ the values are one on $0<j<n/2$, zero on $n/2<j<n$, and $1/2$ at the two jumps. The $t$ derivatives at the nodes are zero except for $+1,-1$ respectively at $0,n/2$. Indeed $H_*'(0)=2$ and all other integer derivatives of $H_*$ vanish. The derivative series in the periodization converges locally uniformly by (5) in the proof and its derivative.

Write $a_k$ for the complex Fourier coefficients with positive exponent convention. The length-$n$ discrete transforms of the sampled values and derivatives, divided by $n$, give for each positive odd $k<n$
$$
 a_k+a_{k-n}=-\frac{i}{n}\cot(\pi k/n),\qquad
 \frac{2\pi i}{n}\big(k a_k+(k-n)a_{k-n}\big)=\frac{2}{n}.
$$
The first identity sums the finite geometric series on the high half of the window. Solving gives $a_k=b_k/(2i)$.

## 2. Two finite moments

In the coordinate $\theta=2\arctan x$ the rising change is at $-\pi/2$. The unmodified window is $P_0=1/2+\sum c_k\cos(k\theta)$ where $c_k=(-1)^{(k-1)/2}b_k$. Put $w=\sin^2(\theta/2)$ and let $A_l(w)=1+w+\cdots+w^{l-1}$. The notch multiplies $P_0$ by $(1-w)^2 A_l(w)^2$. Since $dx=d\theta/(2(1-w))$ and $x^2=w/(1-w)$ the two moments are
$$
 I_0=\tfrac12\int_{-\pi}^\pi P_0 (1-w) A_l(w)^2\,d\theta,\qquad
 I_2=\tfrac12\int_{-\pi}^\pi P_0 w A_l(w)^2\,d\theta.
$$
By the binomial expansion,
$$
 \int_{-\pi}^\pi P_0 w^j\,\frac{d\theta}{2\pi}
 =4^{-j}\left[\tfrac12\binom{2j}{j}
            -\sum_{k\le j,\ k\ {\rm odd}} c_k\binom{2j}{j-k}\right].
$$
Only $j\le2l-1$ are needed, so the [numerical check](check.py) costs $O(l^2)$ arithmetic operations for $l=\lceil n^{1/3}\rceil$. It uses 70 decimal digits and first checks the interpolation equations at eight small orders. At $n=262144$ it gives $d^2(1-R)\approx39.5307$ versus the limiting $4\pi^2\approx39.4784$. The [full output](check.txt) shows that convergence can be slow and nonmonotone. These finite designs need not be optimal at finite degree.

The [separate rational check](phase-lower.py) for Section 7 uses alternating Taylor series at $z_0=.705$ and Machin's formula $\pi=16\arctan(1/5)-4\arctan(1/239)$. Its [output](phase-lower.txt) reports a lower bound for the stated delay constant. The strict decimal comparison itself is made in rational arithmetic.
