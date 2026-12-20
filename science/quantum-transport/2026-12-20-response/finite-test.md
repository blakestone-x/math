# One explicit filter gives opposite signs for two Fermi sources

Use the two preparations, mean entropy rate $\Sigma$ and local fluxes in [the source test](source_obstruction.md). Units are $h_{\rm Planck}=k_B=T_0=1$, with equilibrium potential zero. Compare the exact Fermi thermal clock with the mixture of thermal phases. The equilibrium occupations agree. Both feed the **same single-pole lossless filter**
$$
          S(E)=\frac{E-20-i}{E-20+i}.
$$
Use ordinary frequency $q=10$ and harmonic amplitudes $m=1,b=i$. Thus
$$
          \mu(t)=2a\cos(20\pi t),\qquad
          T(t)=1+2a\sin(20\pi t).
$$
The filter is fixed as $a\to0$. The [integer interval calculation](finite_test.py) gives the following strict enclosures for $\lim_{a\to0}\Sigma/a^2$.

| Preparation | Lower bound | Upper bound |
|---|---:|---:|
| Thermal phase mixture | $-0.066551187244$ | $-0.066551187243$ |
| Thermal clock | $0.100945939216$ | $0.100945939217$ |

Consequently the measured signs differ for every sufficiently small nonzero amplitude. No explicit finite-amplitude threshold or drive-work accounting is asserted. The negative sign concerns the nominal Clausius expression defined in this model.

## 1. A rational multiplier and two analytic profiles

Let $F(x)=1/(1+e^x)$, $g=-F'$, and define the even primitive
$$
            L(x)=-xF(x)-\log(1+e^{-x}),\qquad L'(x)=x g(x).
$$
Then
$$
 \begin{aligned}
 w(y)&=[F(y-5)-F(y+5)]/10,\\
 r_{\rm mix}(y)&=[L(y+5)-L(y-5)]/10,\\
 r_{\rm clock}(y)&=y w(y).
 \end{aligned}
$$
Equation (4) of the source test, including the factor two, gives the required coefficient as the integral on the real line of the real part of
$$
          B(y)=\frac{-40i(1-iy)(w(y)+i r(y))}
                                    {(y-20)^2-24-10i}.
$$
The multiplier before $(1-iy)(w+i r)$ is $2[1-S(y+5)\overline{S(y-5)}]$ on the real axis. Its absolute value there is at most four.

## 2. Integral enclosures

For real $|y|>64$, use $g(x)\le e^{-|x|}$. Since $w$ is the average of $g$ on the interval of radius five about $y$ and $r_{\rm mix}$ the corresponding average of $xg(x)$, in both cases
$$
             |B(y)|\le4(1+|y|)(6+|y|)e^{5-|y|}.
$$
The omitted integral is bounded by $8e^{-59}(64^2+9\cdot64+15)$.

On $[-64,64]$ use 1024 consecutive intervals of length $1/8$, with centers $j/16$ for odd $j$ from $-1023$ through $1023$. On each complex disk of radius $1/2$ about a center the factors $F$ and $1-F$ at all real translates have modulus at most one, since the exponential has positive real part. Thus $|g|\le1$, $|w|\le1$ and $|r|\le70$ by the analytic extensions of the average formulas. The two denominator roots $20\pm(5+i)$ are at distance at least $1/2$. Therefore $|B|<10^6$. The Taylor expansion about each center through degree 27 has total absolute integration error at most
$$
             128\cdot10^6\,\frac{8^{-28}}{1-1/8}
$$
by Cauchy's estimate and the interval half-width $1/16$. Together with the omitted tails the error is below $10^{-16}$.

## 3. Replay and arithmetic

Run with Python 3.11 or newer and assertions enabled. The [expected output](finite_test.txt) also includes the separate determinant test in [the single-pole root calculation](exact.md).

~~~sh
python3 -B finite_test.py
~~~

The checker uses integer endpoint intervals with unit $10^{-40}$, outward rounding in all operations and rational comparisons. To initialize the series for $x\ge0$, compute $e^{-x/128}$ by degree 40 and enlarge by one unit on each side. The argument lies in $[-1,0]$ and the remainder is bounded by $1/41!$. Seven squarings give $a_0=e^{-x}$. For $z=a_0/(2+a_0)\in[0,1/3]$ compute $\log(1+a_0)=2\operatorname{atanh}z$ through the term of degree 95. The positive remainder is at most $2\cdot3^{-97}/(97(1-1/9))$, below one unit. Negative arguments follow by $F(-x)=1-F(x)$ and evenness of $L$.

For the Taylor coefficients at $x$ use $F'=F^2-F$ and $L'=-x F'$. Thus $nF_n=\sum_{j=0}^{n-1}F_j F_{n-1-j}-F_{n-1}$ and $L_n=-x F_n-(n-1)F_{n-1}/n$ for $n\ge1$. Divide the complex numerator series of $B$ by the quadratic denominator, using the conjugate of the constant coefficient to divide at every step. Integrate the even real coefficients exactly up to interval rounding. The final assertions include the analytic errors above.
