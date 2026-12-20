# A certified oscillation at a specified voltage

Use the [six-interval path](hopf.md), setting $M=6.01$ exactly. Thus the lead temperatures are both 2, the potentials are $-6.01,6.01$, and the constant probe densities and flux prefactor are one. Scattering and bias are static. We certify a periodic orbit directly, independently of the local bifurcation calculation.

**Proposed computer-assisted theorem.** In the specified annulus of the symmetric plane there is exactly one periodic orbit. It is hyperbolic and attracting in all four inventory variables. The following intervals enclose its period and extrema.

| Quantity | Lower bound | Upper bound |
|---|---:|---:|
| Scaled period | 3.511248 | 3.513396 |
| Period in original model time | 52369.5 | 52401.6 |
| Minimum common probe temperature | 0.978076 | 0.978080 |
| Maximum common probe temperature | 1.020448 | 1.020452 |
| Minimum $\mu_B=-\mu_A$ | 1.964856 | 1.964858 |
| Maximum $\mu_B=-\mu_A$ | 2.036135 | 2.036137 |
| Minimum left current | $-0.0001481088$ | $-0.0001481065$ |
| Maximum left current | $-0.0001156491$ | $-0.0001156470$ |

The current magnitude has peak-to-trough ratio in $(1.28065,1.28070)$. Its modulation depth, the difference of those magnitudes divided by their sum, lies between 12.3058% and 12.3076%. The work rate $2M I_L$ is negative throughout. These are predictions of an instantaneous Fermi equilibration model with external electrical work supplied. Other attractors outside the annulus, robustness to a change in routing, finite response times, and physical readout noise are separate questions.

## 1. Reproduction

Use Python 3 with NumPy and SciPy for the [numerical guide](annulus.py). The [verifier](annulus.cpp) requires C++17 with signed 128-bit integers, arithmetic right shift of negative signed integers and assertions enabled.

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B annulus.py
g++ -std=c++17 -O3 -fsanitize=undefined -fno-sanitize-recover=all annulus.cpp -o annulus
./annulus < annulus.dat
~~~

Compare [annulus.txt](annulus.txt). The generated scratch file contains 4,096 sets of exact dyadic numbers. The verifier needs no assumption about solver errors or the proximity of the guide to any orbit. A different numerical installation may propose a slightly different guide and yield different bounds. The printed bounds and the strict signs of the verifier tests are the criteria for acceptance.

## 2. A closed annular chart

Use the variables $(X,Y)$ of Section 1 in [the path calculation](hopf.md), with $m=2+X$, $c=\pi^2/3$ and $T^2=1+(2Y-4X-X^2)/c$. Denote its symmetric-plane vector field (1) by $f$, in time rescaled by $\epsilon s=0.2F(8)(1-F(8))$, $F(z)=1/(1+e^z)$. Let $J$ and $A$ denote respectively the symmetric and transverse derivative blocks there. Write $[v,w]=v_1w_2-v_2w_1$.

Divide $\theta\in\mathbb R/\mathbb Z$ into $n$ equal panels. The six integers of each input row, multiplied by $2^{-51}$, specify two coordinates of a point $P$, a real weight $G$, and their three derivatives with respect to $\theta$. Interpolate both $P$ and $G$ by cubic Hermite polynomials using those data at the two ends of each panel. The last panel ends at the first input row. These periodic curves are continuously differentiable. Define
$$
 C=(0.00197,0.00146),\qquad d=P-C,\qquad
 Z(\theta,\rho)=C+\lambda d,\qquad
 \lambda=1+\rho G,\qquad |\rho|\le\delta=10^{-5}.
$$
Over each of eight equal slices of every panel, interval evaluation checks
$$
 0<G<2,\qquad K=[d,P']>0,\qquad 0<K/|d|^2<12 .
$$
The last inequality means the direction of $d$ rotates counterclockwise, with total turn positive and less than $4\pi$. It therefore winds exactly once. The coordinates are injective modulo the period, with determinant $[Z_\theta,Z_\rho]=-\lambda G K<0$. The checker also verifies $[d,f(Z)]>0$, giving the positive time density
$$
      \frac{dt}{d\theta}=\frac{\lambda K}{[d,f(Z)]}.
$$
At $\rho=\sigma\delta$, $\sigma\in\{-1,1\}$, the two boundary tests are
$$
              H_\sigma=\sigma [Z_\theta,f(Z)]>0 .
$$
Since $\dot\rho=[Z_\theta,f(Z)]/[Z_\theta,Z_\rho]$, both boundaries point strictly inward. Section 4 below gives the continuous boundary test.

## 3. Existence, attraction and bounds on the signal

Flow through a full turn gives a strictly increasing continuous return map from the radius interval to its interior. This follows from positive phase speed, uniqueness and the boundary tests. There is a fixed point by the intermediate value theorem. The checker sums interval enclosures of $dt/d\theta$ and $\operatorname{tr}(J)\,dt/d\theta$ times the slice lengths, covering **all** radii in each slice. Over any periodic solution in the annulus it gives
$$
             -0.045386\le\oint\operatorname{tr}(J)\,dt\le-0.035092.
$$
The determinant of the symmetric return flow derivative is the exponential of this integral by the determinant differential equation. The tangent multiplier is one. Hence the other multiplier, equal to the derivative of the scalar return map at the fixed point, lies strictly between zero and one. All fixed points cross the diagonal with negative displacement slope. There can therefore be only one, since the endpoints have strict signs and the fixed points are isolated in a compact interval. A strictly increasing map cannot have higher-period cycles. This proves uniqueness within the annulus.

In the transverse block the checker bounds
$$
 \max\left\{A_{11}+2|A_{12}|,\ A_{22}+\tfrac12|A_{21}|\right\}
                      \le -2.99268.
$$
This gives exponential contraction in the norm $\max\{|v_1|,|v_2|/2\}$ by differentiating the active signed coordinate of a transverse perturbation. Both transverse multipliers thus have modulus below $0.000028$. The two blocks split along the entire invariant plane. This proves orbital exponential attraction in four dimensions.

For a scalar observable, let $[l_i,h_i]$ enclose its values over slice $i$ for every radius. The minimum on the periodic orbit lies between $\min_i l_i$ and $\min_i h_i$, because the orbit traverses every slice. The analogous statement holds for the maximum. These enclosures give the table, including the left current $I_L=-\epsilon\langle v+j\rangle$ of [the path calculation](hopf.md).

## 4. Proving the inward signs between samples

On a panel, let $t\in[0,1]$ now denote the local affine panel coordinate. Derivatives in $H_\sigma$ still refer to $\theta$. Bounding each cubic by sums of absolute coefficients times powers of 32, the checker verifies throughout the complex disk $|t|\le32$ that
$$
 |P_i|<0.05,\qquad |P'_i|<0.5,\qquad |G|<2,\qquad |G'|<4.
$$
Thus on either boundary $|X|,|Y|<0.051$ and both components of $Z_\theta$ have modulus below one. In particular $|T^2-1|<0.095$, so the analytic branch with positive real $T$ on the real panel satisfies $|1/T-1|<0.06$ by the binomial series. The imaginary parts of all probe logits $(2+X+E)/T$ for the physical band energies have modulus at most $0.051+12.151\cdot0.06<\pi/2$. Hence the Fermi occupations are analytic and have modulus at most one. Bounding (1) term by term with $s>0.0003$ gives $|H_\sigma|<10^5$. For example the first component of $f$ has modulus below $21000$ and the second below $100$.

By Cauchy's inequality the tail beyond degree 12 in $t$ on $[0,1]$ is at most $10^5\,32^{-13}/(1-1/32)<10^{-14}$. For a degree-12 polynomial on $[0,1]$, its supremum norm is at most 24 times the maximum magnitude at the 13 points $(1+\cos(j\pi/12))/2$. Indeed the polynomial in the cosine extends to an even trigonometric polynomial. Its 24 equally spaced samples recover its constant and top cosine coefficients with norm at most one and each other cosine coefficient with norm at most two, by discrete orthogonality.

For each boundary and each panel use the first sample $H_0$ as a constant reference. Let $b$ bound the absolute differences of all sampled $H_\sigma$ from that reference. Applying the polynomial inequality to the Taylor polynomial minus $H_0$ proves
$$
               H_\sigma(t)\ge H_0-24 b-25\cdot10^{-14}.
$$
The verifier checks a strictly positive lower bound in every case.

## 5. Intervals and integrals

The C++ intervals have integer endpoints in units $2^{-53}$. Each basic operation rounds outward using signed 128-bit intermediates. Bounds on stored endpoints ensure these products and sums fit. Integer square roots use a floating estimate followed by exact integer comparisons for the floor. The bracket for $\pi$ can be verified by 16 terms of Machin's formula for the arctangent at $1/5$ and $1/239$ with alternating remainders. The 13 cosine nodes follow by half angles. To evaluate the Fermi function, reflect a negative argument and evaluate the negative exponential of an argument in $[0,16)$. Divide the argument by 32, use a Taylor polynomial of degree 16 with error below $e^{1/2}2^{-17}/17!<2^{-53}$, then square five times.

For the band averages let $E=E_c+h z$ with $-1\le z\le1$ and $h$ the positive half width. The reflected negative internal band uses the same average by symmetry of the domain. Write the probe occupation as $U=\sum a_j z^j$ and $U(1-U)=\sum b_j z^j$. Use
$$
 b_j=a_j-\sum_{i=0}^j a_i a_{j-i},\qquad
            a_{j+1}=-\frac{h b_j}{(j+1)T}.
$$
The lead terms use the same recurrence with $m=M$ and $T=2$. Retain degrees through 16 at $E_c=\pm10$, and through 6 at the two external bands. The checker verifies $0.95<T<1.05$ on the probe boxes. For the inner bands use $|z|\le14$, and for the external bands $|z|\le1024$. In both disks the imaginary part of the logit has modulus below $\pi/2$. The occupation and its complement, and thus their product, each have modulus at most one. Cauchy's bound gives respective tails at most $14^{-17}/(1-1/14)$ and $1024^{-7}/(1-1/1024)$, both below $2^{-53}$ on $[-1,1]$. The checker integrates powers of $z$ directly, padding each normalized moment with multiplier $1,z$ or $z^2$ by that last amount before combining to form the energy moments.

For derivatives, $U_Y=U(1-U)(m+E)/(cT^3)$ and $U_X=-U(1-U)/T-m U_Y$. The formulas of [Section 1](hopf.md) use these and their first energy moments. On each angular slice we bound $f$ by the mean value formula from its value at the guide midpoint, using $J$ on the whole rectangular enclosure of the slice. This avoids a loss of precision when nearly equal fluxes cancel.

The guide itself is generated by shooting numerically on the symmetric plane. The extra weight $G$ helps distribute the normal contraction along the orbit. To see the choice, on an exact solution in scaled time let
$$
              L=\frac{[f,Jd]}{[f,d]} .
$$
The linearized growth rate in the radius measured along $G d$ is $L-d(\log G)/dt$, by differentiating the boundary determinant at zero radius. The generator integrates $L$ minus its period mean to obtain a candidate $\log G$. Only the final polynomial bounds enter the proof.

## 6. A finer replay

Repeating the certificate with 55 fractional bits and 16 slices per panel gives [the narrower period enclosure](stress.txt) from 52,376.9 to 52,394.2 in the original units. The exponential and band-series tail bounds in Section 5 remain below $2^{-55}$. The six input integers per row use the same units as before. The guide is unchanged, hence the two annuli are identical.

~~~sh
sed 's/bits=53/bits=55/;s/slices=8/slices=16/' annulus.cpp > stress.cpp
g++ -std=c++17 -O3 -fsanitize=undefined -fno-sanitize-recover=all stress.cpp -o stress
./stress < annulus.dat
~~~
