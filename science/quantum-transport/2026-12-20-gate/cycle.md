# A heat engine with a certified attracting orbit at gate shift $-0.12$

## 1. Operating point and result

Use [case A with seven bands](../2026-12-20-engine-cycle/comparison.md). The six probe intervals are those at $T_H=2$ in [the engine proof](../2026-12-20-engine-cycle/engine.md). The direct swap is centered at $2.73725848$ with full width $0.00000235362$. The states of the two leads remain fixed at
$$
   T_H=2,\quad T_C=1,\qquad
   \mu_H=-0.969815384814427,\qquad \mu_C=0.8237215466.
$$
Here $-0.12$ is the common shift from the exact decimals $-0.849815384814427,0.9437215466$. The voltage is 1.793536931414427. All these inputs are exact. The two floating probes follow the same instantaneous particle and energy inventory law at unit density. Each terminal has one mode. All seven swaps are reciprocal and time independent.

**Proposed computer-assisted theorem.** There is a hyperbolic attracting periodic orbit. Both hot heat and output power are strictly positive throughout. In the original model units the bounds are

| Quantity | Lower bound | Upper bound |
|---|---:|---:|
| Fundamental period | 3,217,264,857 | 3,217,264,858 |
| Mean hot heat in $10^{-9}$ | 1237.66822175 | 1237.66822178 |
| Mean power in $10^{-9}$ | 196.56253615 | 196.56253618 |
| Ratio of these means | 15.88% | 15.89% |

Power is the voltage times outgoing hot particle current. Its cycle mean is independent of reference since the probe inventories repeat. The proof concerns a single attracting orbit. It says nothing about the size of its basin or the effects of loss and finite relaxation times. In particular, a linearly unstable equilibrium can have higher power. Stability conditions on the comparator matter.

To replay, keep the [integer guide](guide.dat) and [verifier](cycle.py) together. Use Python 3 with assertions. Compare the [log](cycle.txt).

~~~sh
python3 -B cycle.py
~~~

No numerical initial guess, step-size tolerance or estimated integration error is trusted. The verifier uses the guide as exact rational coefficients, tests a differential equation residual over a whole turn and checks contraction in all three transverse directions. The chart separates a roughly $2\%$ loss of radial perturbation per turn from another mode whose contraction exponent has magnitude above $10^5$. Direct simulation of that faster mode over one period would underflow.

## 2. Equations and coordinates

Multiply time derivatives, heat and power by $10^9$. Write $X\in\mathbb R^4$ for the state coordinates defined by
$$
 \begin{pmatrix}\mu_A\\T_A\\\mu_B\\T_B\end{pmatrix}
 =
 \begin{pmatrix}4.76\\.45\\11.06\\.064\end{pmatrix}
 +\operatorname{diag}(.45,.45,.064,.064)\,X .
$$
Use $c=\pi^2/3$. For each swap between probe $i$ and terminal $j$, integrate $f_j-f_i$ and $(E-\mu_i)(f_j-f_i)$, with $f_i=(1+\exp((E-\mu_i)/T_i))^{-1}$. After summing and scaling denote the results by $I_i,W_i$. In physical state coordinates the rates are $(I_i,W_i/(cT_i))$. Divide by the diagonal scales for the vector field $F(X)$. The Jacobian $J=DF$ uses $\partial_{\mu_i} f_i=f_i(1-f_i)/T_i$ and $\partial_{T_i} f_i=((E-\mu_i)/T_i)\partial_{\mu_i}f_i$. Both the weight $E-\mu_i$ and the temperature denominator are differentiated. The hot observables $p(X),q(X)$ similarly integrate $f_H-f_j$ multiplied by the voltage and $E-\mu_H$, respectively, and scaled by $10^9$.

## 3. A frame around the orbit

All norms below are maximum norms, with induced row-sum operator norms. The guide supplies a period $T$ near 3.217265, two rates $d_1\in(-.022,-.021)$, $d_2\in(-22,-21)$, a four-vector $Y(u)$ and a $4$ by $3$ matrix $B(u)$. The argument $u$ is phase in turns. Values are real trigonometric polynomials of period one, with vector entries followed by matrix entries in column order. Each line after the first has a degree and then a constant followed by cosine and sine coefficient pairs in increasing order. All values except degrees are integers in units of $10^{-50}$. Primes on the polynomials denote differentiation with respect to $u$.

Define
$$
\begin{aligned}
 M&=[Y',B],\qquad R=T F(Y)-Y',\\
 L&=T J(Y)B-B',\qquad
 D=\operatorname{diag}(d_1,d_2,L_{43}),\qquad E=L-BD .
\end{aligned}
$$
The last column of $B$ has fourth entry one. Its rate is allowed to vary so this column need not encode the large variation in exponential decay in its own size. A small $R$ certifies the proposed path, while a small $E$ ensures that the proposed transverse directions nearly diagonalize the linearization along that path.

The [verifier](cycle.py) checks the following bounds at 1024 equally spaced arguments $u=j/1024$. The two residual bounds hold in the stated vector or matrix norm.

| Sampled quantity | Bound |
|---|---:|
| $\|M^{-1}\|$ | $<100$ |
| $\|M^{-1}M'\|$ | $<260$ |
| $\|R\|$ | $<10^{-34}$ |
| $\|E\|$ | $<10^{-7}$ |
| $|L_{43}+290000|$ | $<45000$ |
| $|p(Y)-196|$, $|q(Y)-1237|$ | $<2$, $<17$ |

For each polynomial the script also sums the absolute coefficients, with factors $(2\pi k)^j$ for derivative order $j$ at frequency $k$. In particular it checks globally $\|B\|<4,\ \|B'\|<15,\ \|M''\|<900$. If $u_0$ is the nearest grid point, Taylor expansion gives
$$
 \|M(u_0)^{-1}(M(u)-M(u_0))\|
 < 260/2048+100\cdot450/(2048)^2<.14 .
$$
Thus $M(u)$ is invertible everywhere, with inverse norm below 117.

## 4. Bounding every phase

Write $\phi=2\pi u$. In the complex strip $|\operatorname{Im}\phi|\le.4$ weight the coefficient sums by $(3/2)^k$, using $e^{.4}<3/2$. These checks give
$$
 |Y_i|<(.30,.22,3.1,.32)_i,\qquad
 \|Y'\|<22,\quad \|B\|<5,\quad \|B'\|<25 .
$$
In particular the thermal denominators never vanish. The analytic functions $F,p,q$ are bounded in norm by $4\cdot10^{10}$ even after adding any complex vector of norm at most .012 to $Y$. Here is a direct check. Each probe logit takes the form $(r-a)/(1+b)$ with $r$ the real logit at the zero of the state coordinates. For probe $A$ use $|a|<.32,|b|<.24$. On the two low bands $|r|<1.8$, so the imaginary part has modulus at most $(.32+1.8\cdot.24)/.76<1$. At the high band $r>15$, so the real part exceeds one. For probe $B$ use $|a|<3.12,|b|<.34$ and $|r|>9$. Since $1/(1+b)$ has real part at least $1/(1+|b|)$ and modulus at most $1/(1-|b|)$, the magnitude of the logit's real part is at least $9/1.34-3.12/.66>1$. Thus in every case occupations have modulus below 2. The scaled total width is below $4.1\cdot10^6$, the state scales are at least .064, the temperature moduli exceed .04 and $|E-\mu_i|<13$. These facts give the asserted bound.

Cauchy estimates on lines of radius .01 give first derivative norms at most $4\cdot10^{12}$ on the .001 neighborhood of this strip image. Taking two independent complex directions of radius .005 gives the second derivative norm bound $2\cdot10^{15}$ there. Consequently every scalar entry of $R,E,L_{43}+290000,p(Y)-196,q(Y)-1237$ has strip bound below $10^{16}$.

For any of these analytic periodic scalars, shifting the integration contour bounds the absolute value of Fourier coefficient $j$ by $10^{16}e^{-.4|j|}$. The tail beyond degree 320 is smaller than $10^{-38}$ in uniform norm by the geometric series. For the remaining real trigonometric polynomial $p_0$, Bernstein's trigonometric inequality twice gives $\|p_0''\|_\infty\le320^2\|p_0\|_\infty$ using radians. At a point of maximum absolute value its first derivative vanishes. The sample within $\pi/1024$ radians therefore bounds the maximum by the sample modulus divided by $1-(320\pi/1024)^2/2>1/2$. These inequalities apply to each entry separately. For $E$ also sum the three absolute bounds per row. We obtain
$$
 \|R\|<10^{-33},\quad \|E\|<7\cdot10^{-7},\qquad
 -390000<L_{43}<-190000,\quad
 |p(Y)-196|<5,\quad |q(Y)-1237|<35.                           \tag{1}
$$
The equally spaced average of that polynomial is its integral mean. This still holds after multiplication by $e^{2\pi i u}$ since the retained frequencies then have magnitude at most 321.

## 5. Contraction in the exact dynamics

Use time scaled once more by $T$ so the field is $TF$. Consider the map
$$
 X=Y(u)+B(u)y,\qquad \|y\|\le\delta=10^{-22}.
$$
Its derivative $M_y=[Y'+B'y,B]$ is invertible throughout, with inverse norm below 120 by the inverse bound on $M$. Local coordinates suffice. Global injectivity of the map on the tube is unnecessary. In these coordinates the exact equations become
$$
 \dot u=1+e_0,\qquad \dot y=Dy+e_s,\qquad
 M_y\binom{e_0}{e_s}=R+Ey+T\big(F(X)-F(Y)-J(Y)By\big).
$$
Indeed this is obtained by substituting the two rates in the chain rule for $X$. The final remainder has norm at most
$4\cdot 2\cdot10^{15}(4\delta)^2/2$ and its derivative in $y$ at most $4\cdot2\cdot10^{15}\cdot16\delta$. Thus (1) gives
$$
   \|(e_0,e_s)\|<10^{-25},\qquad
   \|\partial_y(e_0,e_s)\|<.002 .
$$
For the derivative one includes the additional term $\|B'\|\,|e_0|$ before applying the inverse.

Each transverse face points strictly inward because $D_{ii}<-.021$. The phase speed is positive, so use $u$ as independent variable. The derivative in $y$ of $(Dy+e_s)/(1+e_0)$ has diagonal plus absolute off-diagonal row sum below $-.018$ on every row. Indeed before division by $1+e_0$ the error on $D$ in row norm is bounded by
$$
          .002+(390000\delta+10^{-25})\cdot .002/(1-10^{-25}).
$$
Integrate this derivative on line segments between solutions at the same phase and take the signed coordinate attaining maximum distance. Its upper right norm derivative is at most $-.018$ times that distance. This gives strict contraction on the section cube after each turn. The return map hence has a unique fixed point in the cube and all its multipliers are strictly inside the unit circle.

The resulting closed motion projects locally diffeomorphically into the original dynamics. In particular the section derivative represents the transverse multipliers after the projected turn. The projected motion cannot be constant since $\dot u>0$ and $M_y$ is invertible. Even if the turn were a multiple cover the orbit would still attract hyperbolically. The next section excludes multiple covering.

## 6. Mean power, heat and fundamental period

The orbit differs from $Y$ by at most $4\delta$ at the same phase. Either scaled observable therefore differs by at most $4\cdot10^{12}\cdot4\delta$ there. Both rates are positive by (1). In averaging, the time weight $(1+e_0)^{-1}$ normalized to have integral one differs from one by less than $3\cdot10^{-25}$. The corresponding error in the mean is below $1300\cdot3\cdot10^{-25}$. Together with the Fourier tail in Section 4 this fits within the $10^{-8}$ pads added to the equally spaced sample averages. This proves the two mean bounds in Section 1.

The period for the complete turn lies between $10^9 T/(1+10^{-25})$ and $10^9 T/(1-10^{-25})$. For the first harmonic in actual time the phase fraction differs from $u$ by at most $3\cdot10^{-25}$, integrating the normalized time weight from zero. The exponential factor thus changes by less than $2\cdot10^{-24}$. Including this additional error, the complex integral with the positive exponential differs from the discrete first Fourier sum of $p(Y)$ by less than $10^{-8}$. The checker bounds the latter magnitude above $1/2$. A signal repeating two or more whole times within the turn would have zero first harmonic by summing roots of unity. Hence the turn gives the fundamental period of both the observable and the state.

## 7. Audit of interval arithmetic

The verifier uses real endpoints on the $10^{-60}$ grid, with outward integer arithmetic. It uses Machin's arctangent formula with 50 terms for $\pi$, allowing one grid unit for each alternating remainder. Halving the right angle repeatedly with positive square roots gives the first mesh angle. Integer square roots round outwards, and the addition formulas enclose all sampled sines and cosines. Matrix inversion uses interval elimination checking all pivots. For each occupation the code uses monotonicity in logit and computes $\exp(-|x|)$ with $|x|\le200$. After division by 1024, the 40th-degree Taylor remainder is below $1/10^{60}$ since $(200/1024)^{41}/41!<10^{-60}$. The fixed-point Horner recurrence explicitly adds outward rounding units before ten squarings.

For each band use $E=e+wt/2$ with center $e$ and width $w$. The rule for the **average** over $[-1,1]$ uses 18 Gauss–Legendre nodes. As in [the engine certificate](../2026-12-20-engine-cycle/engine.md), the numerical starts only propose sign brackets for all roots. Distinct rational brackets of radius $10^{-52}$ are verified. The derivative bound $\|P''_{18}\|_\infty\le18^4$ and the midpoint derivative give enclosures of the weights $1/((1-t^2)P'_{18}(t)^2)$.

At the samples $T_A>.35$, $T_B>.05$ and $w\le.004$. On the complex disk $|t|\le30$ every logit has imaginary part at most 1.2 in modulus, so $f$ and $1-f$ have modulus at most one. Also $|E-\mu_i|<13$, $|(E-\mu_i)/T_i|<260$. After multiplication by the total scaled width the summed absolute bounds on the scalar integrands for $F,J,p,q$ are each below $10^{16}$. For example an occupation derivative with respect to a scaled state coordinate costs at most $.45\cdot260/.05=2340$. The two possible derivatives of a heat weight or temperature denominator add at most .45 or a factor $.45/.05$ respectively, with all final receiver factors bounded by $13/(3\cdot.05\cdot.064)$ or $1/.064$. Apply Cauchy at radius 30, using positivity and exactness of the quadrature through degree 35. Each integrated scalar error is below
$$
           2\cdot10^{16}30^{-36}/(1-1/30)<10^{-36}.
$$
This is the pad used after evaluating the field, derivatives and observables.

## 8. Regenerating a guide

The separate [numerical construction](guide.py) uses a stiff integration followed by Fourier collocation on 129 points. Two near-periodic variational modes supply the first two transverse columns after removing constant exponential rates. The faster direction is solved with its last entry held at one. [High-precision refinement](make.py) recomputes the orbit residual by arbitrary precision and solves for corrections with a fixed floating-point linear system. The fast convergence is useful for generating candidate data. It is not an assumption of the verifier.

To try another build, keep a separate copy of the certified guide and use Python 3 with NumPy, SciPy and mpmath. This command writes a new guide in the working directory. The generated coefficients can differ across systems. Any changed guide requires fresh verification.

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B make.py
python3 -B cycle.py
~~~
