# The shape of the one-pixel coefficient

Write $H(z)=z^{4/7}C(z)$. The oscillation has **one maximum and one minimum per multiplicative period**, both nondegenerate, and **every Fourier harmonic in log scale is present**. In particular the least period factor greater than one is exactly $128$. The separate integer calculation gives

$$
1.25419138635\ \le\ H(8)/H(64)\ \le\ 1.25419138639.
$$

These are two sample points. The full peak-to-trough ratio is at least the displayed lower bound. The shape proof and interval certificate concern the stated limiting integral. They do not prove the passage from a parking model to that integral.

## Shells

Let $X=1+\sum_{i\ge1}D_i8^{-i}$, with independent digits $-1,0,1$ of probabilities $1/4,1/2,1/4$. Write $P$ for its law. Set

$$
\mu=\sum_{\ell\in\mathbb Z}2^{-\ell-1}\operatorname{Law}(8^{-\ell}X),
\quad M(x)=\tfrac12\int_{(0,x)}v^2\,d\mu(v),
\quad C(z)=\int x e^{-zM(x)}\,d\mu(x).
$$

The support of $P$ lies between $6/7$ and $8/7$, so the shells are disjoint. Its digit cylinders are disjoint at each depth, and the largest mass at depth $m$ is $2^{-m}$, giving no atoms. We have $\mathbb EX=1$ and $\mathbb E X^2=1+1/126$. All smaller shells contribute $128^{-\ell}a$ to $M$ on shell $\ell$, where $a=(127/126)/(4\cdot127)=1/504$. Hence

$$
F(x)=a+\tfrac14\int_{v<x} v^2\,dP(v),\qquad
M(8^{-\ell}X)=128^{-\ell}F(X),\qquad a\le F(X)\le128a,
$$
$$
I(t)=\mathbb E[X e^{-tF(X)}],\qquad
C(z)=\tfrac12\sum_{\ell\in\mathbb Z}16^{-\ell}I(z128^{-\ell}).
$$

This implies $C(128z)=C(z)/16$. Write $G$ for the monotone inverse quantile of $F$ on $[a,128a]$, taking endpoint values $6/7,8/7$. Since $dF=x^2dP/4$ is atomless, its quantile pushes Lebesgue measure on this interval to $dF$. Values at interior jumps do not affect integrals against Lebesgue measure. Thus $I(t)=4\int_a^{128a} e^{-tf}/G(f)\,df$.

## Why there is exactly one crest

Let $T=\log128$, $\omega=2\pi/T$, $\beta=4/7$ and take the Fourier coefficients $c_n$ of $H(e^{\theta/\omega})$ with period $2\pi$. Unfold the shell sum on the real line in $\log z$ and substitute $t=z128^{-\ell}f$. Absolute convergence follows from $a>0$ and $\beta>0$. With $s_n=1-\beta+in\omega$ and $r=1/G$ this gives

$$
c_n=\frac{2\Gamma(\beta-in\omega)}{T}
       \int_a^{128a} f^{s_n-1}r(f)\,df.
$$

The function $r$ is decreasing. Stieltjes integration by parts gives

$$
s_n\int_a^{128a} f^{s_n-1}r(f)\,df
 =\tfrac{35}{6}a^{s_n}+\int_a^{128a} f^{s_n}\,d(-r)(f)
$$

because $128^{s_n}=8$. A right-continuous version may be used at jumps. Split the final integral just after the jumps into digits $0$ and $1$. The corresponding cumulative locations in units of $a$ are
$1+(126\cdot49+1)/256<26$ and
$1+(126\cdot49+1+2(126\cdot64+1))/256<89$.
The two new left endpoints in $X$ are $55/56$ and $31/28$. The modulus of the final integral divided by $a^{3/7}$ is therefore at most

$$
26^{3/7}(7/6-56/55)+89^{3/7}(56/55-28/31)+8(28/31-7/8)
 < 7/4,
$$

using $26^{3/7}<9/2$ and $89^{3/7}<7$. The boundary term dominates for every harmonic. The gamma function has no zeros, so all $c_n$ are nonzero, and the first harmonic forces the least period.

For $n\ge2$, Euler's product for gamma gives

$$
\frac{|\Gamma(\beta+in\omega)|^2}{|\Gamma(\beta+i\omega)|^2}
 =\prod_{k\ge0}\frac{(k+\beta)^2+\omega^2}{(k+\beta)^2+n^2\omega^2}
 \le \frac{n\sinh(\pi\omega)}{\sinh(n\pi\omega)}
 \le n e^{-\pi\omega(n-1)}.
$$

The first inequality increases $\beta$ to $1$ in each factor and uses Euler's product for $\sinh$. With $q=e^{-\pi\omega/2}<2/15$, we obtain

$$
\frac{|c_n|}{|c_1|}
 \le \frac{35/6+7/4}{35/6-7/4}
       \frac{|s_1|}{|s_n|}\sqrt n\,q^{n-1}
 < \frac{2}{\sqrt n}q^{n-1}.
$$

Here $|s_1|/\omega<14/13$ and the first factor is $13/7$. The elementary estimates use $\pi>3.14$, $\log 2<0.694$ and $\exp(2.02)>15/2$. Consequently

$$
\sum_{n\ge2}n^2|c_n| < |c_1|,
\qquad
\sum_{n\ge2} n^{3/2}q^{n-1}
 < \tfrac{17}{6}\tfrac{2}{15}+
       \frac{(26/5)(2/15)^2}{1-21/100}<\tfrac12
$$

since successive terms from $n=3$ onward have ratio below $21/100$.

The Fourier series converges with two derivatives. Multiply the modes $|n|\ge2$ by a common factor varying from zero to one. In the plane of first and second derivatives, the first harmonic has constant Euclidean norm $2|c_1|$. Each pair of modes $\pm n$ contributes norm at most $2n^2|c_n|$. The derivative pair therefore never vanishes along this deformation. By the implicit function theorem and compactness of the circle, the number of critical points stays constant. The initial sinusoid has two, proving the claim.

## Integer certificate for sample values

`python3 extra.py` reproduces [extra.txt](extra.txt) using only the Python standard library. This is a computer-assisted interval calculation with a mathematical proof of its bounds. It has no proof-assistant dependency. The final assertions also check the rational inequalities used in the shape proof.

At depth $m=8$, put $R=8^m$ and $B=504\cdot256^m$. A digit cylinder of center $A/R$ and mass $w/4^m$ has conditional mean $A/R$, variance $1/(126R^2)$ and endpoints $(7A\pm1)/(7R)$. Its interval in $F$ has length $\delta=w(126A^2+1)/B$. Adjacent intervals in $F$ touch. The mean and essential range width of $r(f)=1/G(f)$ on that interval are respectively

$$
\rho=\frac{126AR}{126A^2+1},
\qquad D=\frac{14R}{49A^2-1}.
$$

Indeed its mean is the ratio of the first and second conditional moments of $X$. For the interval $[u,v]$ let $E=e^{-tu}-e^{-tv}$. Its contribution to $I(t)$ lies in

$$
[4\rho E/t,\ \ 4\rho E/t+2\delta D E].
$$

To see this, subtract the product of the two means from the mean of $r(f)e^{-tf}$. The difference equals half the average of
$(r(f)-r(g))(e^{-tf}-e^{-tg})$ for independent uniform $f,g$ on the interval. This product lies between zero and $DE$. The bound uses the small variation of the reciprocal within a cylinder even when the exponential varies substantially.

The program sums $\ell=-2,\dots,5$. For $1\le z\le128$, all $\ell=-k$ with $k\ge3$ together contribute less than $2^{-160}$, since their terms are bounded by $16^k2^{-4000(k-2)}/2$ using $128^k/504\ge4000(k-2)$. For $\ell\ge6$, sandwich the exponential between $1-tF$ and $1$. This gives upper bound $8/(15\cdot16^6)$ and lower bound equal to this minus
$128z\cdot2048/(1008\cdot2047\cdot2048^6)$.

All interval operations round outward on the mesh $2^{-160}$. For $x\ge160$ the program uses $0\le e^{-x}\le2^{-160}$. For smaller nonnegative $x$, the degree-20 Taylor polynomial for $\exp(-x/2^{16})$ is an upper bound within $2^{-160}$ by the alternating series estimate. Horner evaluation and sixteen squarings propagate the intervals. Integer seventh-power comparisons enclose $z^{4/7}$. Conversion to the printed decimal intervals rounds outward again.
