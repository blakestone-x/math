# A pole-dependent efficiency ceiling with arbitrary backgrounds

The [single simple matrix pole question](../2026-12-19-two-poles/paper.md) allows arbitrary constant background mixing. Here is an obstruction which does not require any reflecting, isolated or rank-one background. It also works with any finite number of individually balanced Fermi probes. It excludes part of the location and bias space. The global matched-heat comparison remains open in this analysis.

## 1. The proposed bound

Use the entire real energy axis and Fermi states with logit $\ell_i(E)=(E-\mu_i)/T_i$ and occupation $f_i=(1+e^{\ell_i})^{-1}$. Temperatures are positive. Transmission probabilities are reciprocal. Assume one common simple pole at $a-i b$, with $b>0$. In fact we only need every nonzero pair transmission to have the form
$$
       t(E)=\frac{q(E)}{(E-a)^2+b^2},\qquad q\ge0,\quad \deg q\le2 .    \tag{1}
$$
This includes probabilities of a bounded lossless rational matrix with that simple pole, since each entry has affine numerator over the complex linear denominator. It allows arbitrary rank, constant mixing, channel counts, and positive sums or mixtures with the same pole. Even the upper bound of one on each transmission is unnecessary. Each probe must balance particles and energy, and reciprocal thermal conductances between terminals are permitted.

Take any real anchor energy $c$ and put
$$
 h_0=\operatorname{artanh}\!\left(\frac{2}{1+\sqrt{3.98004}}\right),
 \quad h=h_0+\operatorname{arsinh}\!\frac{|a-c|}{b},
 \quad \Phi_h(y)=\int_0^y\frac{2\,dt}{\cosh(h+|t|)-1}.
$$
One may equivalently evaluate
$$
 \Phi_h(y)=2\operatorname{sgn}(y)
 \left[\coth(h/2)-\coth((h+|y|)/2)\right].
$$
Then the affine prices
$$
                        p_i(E)=\ell_i(E)+\Phi_h(\ell_i(c))
$$
give a nonpositive integrated reward on every reciprocal pair,
$$
                 \int_{\mathbb R} t(p_i-p_j)(f_i-f_j)\,dE\le0.        \tag{2}
$$

For the two external states $T_H=2$, $T_C=1$, $\mu_H=0$, $\mu_C=v>0$, define $\Delta=\Phi_h(c/2)-\Phi_h(c-v)$. At positive power $P$ and incoming hot heat $Q$ we obtain
$$
                \boxed{\displaystyle\frac P Q\le
                          \frac1{2(1+\Delta/v)}}                     \tag{3}
$$
for every $c<2v$. Indeed by both probe balances and global conservation the sum of the rewards is $(v+\Delta)P/v-Q/2$. A reciprocal heat link of nonnegative conductance $K_{ij}$ adds the nonpositive term $K_{ij}(T_i-T_j)(1/T_i-1/T_j)$ to the summed reward. For $c<2v$ we have $\Delta>0$.

This differs from a pointwise entropy price. The extra term is a nonlinear function of the logit at one energy. Its sign need not be favorable at every energy. Equation (2) follows by exploiting the restricted family (1) after integration.

## 2. A uniform moment inequality

Let $g(z)=1/(4\cosh^2(z/2))$. At a given Fermi state take the positive measure
$$
                   d\nu=t(E)g(\ell(E))\,dE.
$$
If $t$ is nonzero, write $m_j=\int(E-c)^j\,d\nu$ for $j=0,1,2$. We claim
$$
          \frac{|m_1|}{\sqrt{m_0m_2}}\le \tanh(h+|\ell(c)|).           \tag{4}
$$

Use $z=(E-c)/T$ and $y=\ell(c)$. First replace $g(z+y)$ by $g(z)$ and the pole denominator in $z$ by $z^2+d^2$, where $d=\sqrt{(a-c)^2+b^2}/T$. The numerator remains a nonnegative quadratic in $z$ after absorbing positive constants. The base weight $g(z)/(z^2+d^2)$ is even and its moments $u_j$ satisfy
$$
                             u_0 u_4>3.98004 u_2^2.
$$
The [centered moment proof](kurtosis.md) establishes this by exact polynomial comparisons. A simpler self-contained proof with the constant $3$ in place of $3.98004$ follows because the weight is a positive mixture of centered Gaussians. The elementary product
$$
 4g(z)=\prod_{j=0}^\infty\left(1+\frac{z^2}{\pi^2(2j+1)^2}\right)^{-2}
$$
follows from the product for cosine. Each factor is a positive Laplace mixture of $e^{-s z^2}$, as is $(z^2+d^2)^{-1}$. For finite products with sufficiently many factors, the weaker inequality follows from the Gaussian fourth moment and Cauchy–Schwarz after normalizing the mass. Dominated convergence passes it to the limit, taking a fixed sufficiently long initial product as majorant.

For the squared linear numerator $(A+Bz)^2$ the ratio in (4) for this centered comparison measure is
$$
 \frac{2|AB|u_2}
 {\sqrt{(A^2 u_0+B^2 u_2)(A^2 u_2+B^2 u_4)}}
 \le\frac{2u_2}{u_2+\sqrt{u_0u_4}}\le \frac2{1+\sqrt{3.98004}}.
$$
The first inequality follows by expanding the product and using arithmetic-geometric mean. Every nonnegative quadratic is a sum of such squares. The same bound follows for the sum by Cauchy–Schwarz.

Here is a useful rule for changing weights. If the absolute first moment ratio is at most $\tanh h_0$ and the ratio between the supremum and infimum of a positive multiplier is at most $e^{2s}$, the new bound is $\tanh(h_0+s)$. Indeed for every real $\alpha$ compare the integrals of $(1+\alpha z)^2$ and $(1-\alpha z)^2$. The ratio is at most $e^{2h_0}$ by the moment bound. Multiplication changes this by at most $e^{2s}$. Maximizing over $\alpha$ proves the rule.

The multiplier $g(z+y)/g(z)$ has its two extreme values within a factor $e^{2|y|}$ because $|(\log g)'|\le1$. To restore the denominator multiply by
$$
           \frac{z^2+d^2}{z^2+d^2-2z(a-c)/T}.
$$
Its range ratio is at most $(1+\eta)/(1-\eta)$, where $\eta=|a-c|/\sqrt{(a-c)^2+b^2}$. This equals $\exp(2\operatorname{arsinh}(|a-c|/b))$. The rule proves (4).

## 3. Why a local derivative controls two arbitrary Fermi states

Write $Y=(1,E-c)^{\mathsf T}$ and $\ell=x^{\mathsf T}Y$, $x=(\ell(c),1/T)^{\mathsf T}$. For a fixed nonzero $t$ of (1) choose any reference Fermi state and put
$$
 U(x)=\int t Y(f_x-f_{\rm ref})\,dE,\qquad
 L(x)=\int t YY^{\mathsf T}g(\ell)\,dE.
$$
All currents converge, the derivative $D U=-L$ is negative definite, and the map is injective by strict monotonicity. Its image is convex. We supply the details because when the numerator is constant the total spectral mass is finite.

Let $\bar f$ be any convex combination of two Fermi occupations. To reach the corresponding convex combination of moments minimize
$$
           \int t(E)\left[\log(1+e^{-x^{\mathsf T}Y})
                                 +(x^{\mathsf T}Y)\bar f(E)\right]dE
$$
over $x_2>0$. The integrand is nonnegative and the integral finite in this half-plane. On a compact interval of energies where $t$ is bounded below by a positive constant, both $\bar f$ and $1-\bar f$ also have such a bound. Hence the integral dominates a positive multiple of $\int_{\rm interval}|x^{\mathsf T}Y|\,dE$, which controls $\|x\|$. By Fatou's lemma a minimum is attained on the closed half-plane when the boundary value is interpreted by the same integral.

At $x_2=0$ the integral diverges for a quadratic numerator with nonzero leading coefficient. For a constant numerator the value is finite, but at fixed $x_1$ the derivative in $x_2$ tends to $-\infty$ as $x_2\downarrow0$. Indeed that derivative integrates $t(E)(E-c)(\bar f-f_x)$. On both far tails for small $x_2$ its integrand is nonpositive, since the two temperatures in $\bar f$ have inverse temperatures strictly greater than $x_2$. Its pointwise limit at zero has divergent negative integral from the $1/E^2$ decay of $t$ and the nontrivial constant limit of $f_x$. Apply Fatou to the negative tails and use bounded convergence on the middle. Continuity of the original integral as $x_2\downarrow0$ follows by dominated convergence, bounding $\log(1+e^{-x^{\mathsf T}Y})+(x^{\mathsf T}Y)\bar f$ on the tails by a constant plus an affine factor times the exponentially small occupation error there. Thus this boundary cannot minimize either. There is no nonconstant linear numerator nonnegative on the whole line.

The interior first-order equations give precisely the required moments. This proves convexity. The inverse is continuously differentiable on the image by the inverse function theorem.

Now view the price coefficients $(x_1+\Phi_h(x_1),x_2)$ as functions of $U$. Their derivative is $-B L^{-1}$, with $B=\operatorname{diag}(1+\rho,1)$ and $\rho=2/(\cosh(h+|x_1|)-1)$. The symmetric part of $B L^{-1}$ is positive semidefinite exactly when the symmetric part of $L B$ is, by congruence with $L$. This last condition is
$$
 (1+\rho)m_0 m_2\ge(1+\rho/2)^2m_1^2,
$$
which follows from (4) since $\sqrt{1+\rho}/(1+\rho/2)=\tanh(h+|x_1|)$. Integrate the price derivative along the straight segment of $U$ joining the two terminal states, taking the inner product with that segment's direction. Convexity ensures the entire segment is available. This proves (2).

## 4. Concrete exclusions at the reference heat

At the [reference heat](../2026-12-19-two-poles/paper.md) $Q_*=1.520925068455\ldots$, it suffices to have $\Delta/v\ge1.41$ to exclude power as high as $P_*=0.316346711370\ldots$. The following ranges work **for every linewidth** by taking $c=a$, with $a$ the unshifted pole center in energy.

| Bias $v$ | Allowed $a/v$ throughout the indicated range |
|---:|---:|
| $0<v\le1.5$ | $[0,1]$ |
| $0<v\le2$ | $[0,0.96]$ |
| $0<v\le2.5$ | $[0.08,0.91]$ |
| $0<v\le3$ | $[0.19,0.85]$ |
| $0<v\le3.5$ | $[0.34,0.76]$ |

The following additional exclusions use $c=v/2$.

| Bias $v$ | Upper bound on $\lvert a-v/2\rvert/b$ |
|---:|---:|
| $0<v\le1$ | 0.36 |
| $0<v\le1.5$ | 0.28 |
| $0<v\le2$ | 0.20 |
| $0<v\le2.5$ | 0.14 |
| $0<v\le3$ | 0.08 |
| $0<v\le3.5$ | 0.02 |

For each row $\Delta/v$ decreases as $v$ increases with $c/v$ and $h$ fixed, by concavity of $\Phi_h$ on the positive half-axis and oddness. In the first table it is concave in $a/v$ on each indicated interval, so endpoint checks suffice. In the second table the worst case takes the largest allowed displacement from the anchor in linewidth units. [The exact replay](anchor.py) verifies the finite comparisons.

For a prescribed $a,b,v$ any other $c<2v$ may be used to improve the bound. In particular this argument covers nontrivial arbitrary-background cases but leaves high-energy resonances and many narrow resonances unsettled.
