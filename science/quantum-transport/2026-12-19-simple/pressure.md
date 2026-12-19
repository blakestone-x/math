# Two stronger pressure tests for a simple pole

Use the notation and assumptions of [the anchor paper](anchor.md). The tests here apply at arbitrary background mixing and rank, with any finite number of individually balanced Fermi probes. The common pole is $a-i b$ in unshifted energy. In each row of the following two tables all parameters simultaneously in the indicated range obey
$$
               P/Q\le1/4.82,\qquad
               Q\le Q_*\ \Longrightarrow\ P<0.31555<P_*.
$$
The second statement uses $Q_*<1.520926$ and $P_*>0.31634$ from the [direct comparison](../2026-12-19-matched-heat/heat_intervals.py). Nonpositive power already satisfies this upper bound.

| Minimum half-width $b$ | Maximum positive bias $v$, any center $a$ |
|---:|---:|
| 0.25 | 0.44 |
| 0.50 | 0.61 |
| 1.00 | 0.83 |
| 1.50 | 0.98 |
| 1.96 | 1.089 |
| 2.00 | 1.095 |
| 3.00 | 1.24 |
| 4.00 | 1.34 |
| 5.00 | 1.41 |
| 8.00 | 1.50 |
| 10.00 | 1.51 |

| Maximum $\lvert a\rvert/b$ | Maximum positive bias $v$ | $A$ | $L$ |
|---:|---:|---:|---:|
| 2.50 | 0.35 | 663 | 250 |
| 2.25 | 0.70 | 622 | 245 |
| 2.03 | 1.10 | 580 | 242 |
| 1.75 | 1.60 | 530 | 242 |

The proof uses uniform logistic moment estimates certified by [an interval calculation](width.cpp) and [exact rational comparisons](pressure.py). The first test exploits the spread that every one-pole filter must retain around a Fermi surface. The second bounds the displacement of its weighted mean relative to its spread. The estimates apply to the entire stated regions, including all temperatures of the probes.

## 1. A temperature-dependent price

At logit $\ell(E)=\alpha+\beta E$ write $T=1/\beta$, $\mu=-\alpha/\beta$. Use the affine price
$$
                     p(E)=\ell(E)+\psi(\beta).
$$
At each state let $V$ denote the variance in $E$ for the probability density proportional to $t(E)g(\ell(E))$, with $g(z)=1/(4\cosh^2(z/2))$ and any nonzero transmission (1) of [the anchor proof](anchor.md). If
$$
                           |\psi'(\beta)|\le2\sqrt V                \tag{1}
$$
for all such weights and all states, each reciprocal pair again has nonpositive integrated price reward. Indeed use the straight segment of weighted Fermi moments from Section 3 there with $c=0$. Now the price derivative in logit coordinates is
$$
 B=\begin{pmatrix}1&\psi'\\0&1\end{pmatrix}.
$$
The determinant of the symmetric part of the product of the moment matrix with $B$ is $m_0^2(V-(\psi')^2/4)$, with positive upper left entry $m_0$. Thus the same congruence and integration argument proves the claim. Piecewise continuously differentiable, locally Lipschitz functions with finitely many corners suffice. Along a segment the composite with the coordinates is locally Lipschitz. At a corner level the derivative of the corresponding state coordinate is zero almost everywhere on that level set, where the derivative of the composite offset is also zero. This argument also applies to the clipped anchor prices below.

In $z=(E-\mu)/T$ consider the spread under weights
$$
          \frac{(u+wz)^2 g(z)}{(z-\nu)^2+d^2},\qquad
                  d=b\beta,\quad \nu=(a-\mu)\beta .                \tag{2}
$$
We will verify the following lower bounds $s(d)^2$ on their variance in $z$ for all real $\nu$ and real $u,w$ not both zero.

| Interval of $d$ | Variance lower bound |
|---|---:|
| $[0.125,0.50]$ | $4d/(3.24+d)$ |
| $[0.50,0.98]$ | $4d/(3.18+d)$ |
| $[0.98,2]$ | $4d/(3.13+d)$ |
| $[2,5]$ | $3.7d/(2.75+d)$ |

Use zero below the table. Retain the maximum of every available bound at or below the given width. This monotone extension is valid since a broader Lorentzian is a positive mixture of shifted narrower Lorentzians by the Cauchy convolution formula. More explicitly the densities $d/(\pi(z^2+d^2))$ have transforms $e^{-d|t|}$ in angular frequency. Convolution adds widths. Hold the numerator in (2) fixed across the mixture. Variance after normalization is at least the smallest constituent variance, by minimizing the integrated squared distance from a common center. This also handles arbitrary nonnegative quadratic numerators by decomposing them into sums of squares.

We therefore have $V\ge s(b\beta)^2/\beta^2$. Take
$$
              \psi'(\beta)=-2s(b\beta)/\beta,\qquad
              \Delta=2\int_{1/2}^1 s(b\beta)\,\frac{d\beta}{\beta}.
$$
Then $\psi(1/2)-\psi(1)=\Delta$, so the same lead balances as before give $P/Q\le 1/(2(1+\Delta/v))$. For each row of the first table the [rational check](pressure.py) evaluates a lower sum for the smallest allowed width. It uses 8,192 equal intervals, the left endpoint for $s$, the right endpoint for $\beta$ in the denominator and integer square roots rounded down. It gives $\Delta/v>1.41$ even at the largest indicated bias.

## 2. A sharper price at the hot chemical potential

Use the anchor at $c=0$ and write $y=\ell(0)$. In a row of the second table let $v_0$ be the largest allowed bias. Set
$$
 \Phi'(y)=1000/(A-Ly)\quad(-v_0<y<0),\qquad
 \Phi'(y)=0\quad\text{otherwise}
$$
apart from the endpoints, taking a continuous primitive. The proposed price is $p(E)=\ell(E)+\Phi(y)$. For $\rho=\Phi'(y)>0$ we certify the anchor determinant condition
$$
               (1+\rho)m_0m_2\ge (1+\rho/2)^2m_1^2,                 \tag{3}
$$
where the moments are taken with $t(E)g(\ell(E))$ about zero. For the derivatives that vanish the condition is automatic. In the coordinate $z=E/T$ the weights now have the form
$$
            \frac{(u+wz)^2g(z+y)}{(z-rd)^2+d^2},
             \qquad d=b/T,\quad r=a/b .
$$
The moment ratio is unaffected by the change of scale. As in [the anchor proof](anchor.md), sums of squared linear numerators inherit the inequality. Thus (3) gives nonpositive integrated pair rewards. The lead shift satisfies
$$
      \Delta/v=\frac{1000}{Lv}\log(1+Lv/A).
$$
This decreases in $v$. At each indicated upper endpoint the [exact check](pressure.py) proves it exceeds $1.41$ by a positive truncated series for twice the inverse hyperbolic tangent. This yields the second table.

## 3. Computing the moments

Write $U_j$ for moments against $g(z+y)/((z-rd)^2+d^2)$ and $G_j$ for those against $g(z+y)$. The following formulas apply for both tests, using $y=0$, $rd=\nu$ for the width test. Define
$$
 h=\frac1{2\pi}\sum_{j=0}^\infty\left(j+\frac12+\frac{d+i(y+rd)}{2\pi}\right)^{-2}.
$$
Then
$$
 U_0=\Re h/d,\qquad U_1=r\Re h+\Im h,
$$
$$
 U_{j+2}=G_j+2rd\,U_{j+1}-(1+r^2)d^2 U_j\qquad (j=0,1,2).
$$
To see this, integrate the Laplace formula for $1/(d-i(z-rd))$ against $g(z+y)$. The logistic characteristic function $\pi t/\sinh(\pi t)$ follows from [the beta integral](kurtosis.md). Expanding its positive geometric series on $t>0$ gives $h$, with the phase of modulus one preserving absolute convergence. Taking real and imaginary parts and then polynomial division gives the identities. Here $G_0=1,G_1=-y,G_2=y^2+\pi^2/3$.

To evaluate the series in $h$ take 12 terms explicitly and denote the first unused complex argument by $Z$, so $\Re Z\ge12$. The remaining sum, before division by $2\pi$, differs from
$$
           1/Z+1/(2Z^2)+\sum_{j=1}^7 B_{2j}/Z^{2j+1}
$$
by at most $|B_{16}|/12^{17}<4\cdot10^{-18}$ with Bernoulli numbers. Indeed integrate $e^{-Zt}t/(1-e^{-t})$ on $t>0$. The partial fraction formula
$$
          t/(1-e^{-t})=1+t/2+2\sum_{n\ge1}\frac{t^2}{4\pi^2 n^2+t^2}
$$
follows by logarithmic differentiation of the product for hyperbolic sine. Ordinary finite geometric expansion bounds the omitted part by the absolute next Taylor term for all $t\ge0$. Integrating its bound uses only $\Re Z$.

On the logit test's range $0<d\le0.001$ we enclose these same formulas directly in intervals, taking $d U_0=\Re h$ before dividing. In the determinant comparison alone we may replace $U_0$ by $\Re h/d_{\rm max}$ to obtain a lower value, since $U_0$ increases only the mass and the second moment is nonnegative.

For that test at $d\ge50$ multiply all moments by $(1+r^2)d^2$ and write $x=z/d$. The normalized rational weight is
$$
            \frac{1}{1-2rx/(1+r^2)+x^2/(1+r^2)}.
$$
Take its formal geometric expansion through degree seven with coefficients $c_0=1$, $c_{-1}=0$, $c_{j+1}=(2r c_j-c_{j-1})/(1+r^2)$. They satisfy $|c_j|\le j+1$ by factoring with $1/(r\pm i)$. The exact remainder is the original normalized weight times $x^8(c_8-c_7 x/(1+r^2))$. Its absolute contribution to moment $j$ is at most
$$
 \frac{10(1+r^2)(8+j)!}{d^8}\left(9+\frac{8(9+j)}d\right),
$$
since $g(z+y)\le e^{1.6-|z|}$. The individual $G_j$ through order eleven follow by shifting the logistic moments, with odd moments zero and even moments $(2^{2j}-2)|B_{2j}|\pi^{2j}$ for $j\ge1$, by the same characteristic function.

## 4. Centers outside the width test

For (2) the [checker](width.cpp) only needs $|\nu|\le64$, and reflection permits $\nu\ge0$. We give the remaining tail estimate here. Let $R=|\nu|\ge64$ and
$$
                 W(z)=(\nu^2+d^2)/((z-\nu)^2+d^2).
$$
Compare with the unmodified measure $p^2 g$ for $p$ linear or quadratic. The following inequalities for expectation under the normalized unmodified measure follow from the logistic moments:
$$
\begin{array}{c|ccc}
  \deg p & |\mathbb E z| & \mathbb E z^2 & \operatorname{Var}(z)\\\hline
  \le1 & \le2 & \le16 & >3.15\\
  \le2 & \le4 & \le64 &
\end{array}
$$
For details, write $m_j=\int z^jg$. On constants and linears, the compressed multiplication by $z$ has norm $\sqrt{m_2}$ and the second moment is at most $m_4/m_2$. For $p=u+wz$ of squared norm one, writing $s=w^2m_2$ gives variance $m_2[1+(m_4/m_2^2-5)s+4s^2]\ge0.96 m_2$. On quadratics the linear multiplication form pairs the even and odd subspaces. Its norm is at most $\sqrt{m_4/m_2}$ since the odd subspace is spanned by $z$. For the second moment use the positive definite matrix
$$
        \begin{pmatrix}64-m_2&64m_2-m_4\\64m_2-m_4&64m_4-m_6\end{pmatrix}
$$
on even polynomials and $m_4/m_2<16$ on the odd direction. The moment values are $\pi^2/3,7\pi^4/15,31\pi^6/21$.

For quadratic or lower $p$, Jensen gives $\mathbb E W\ge1/\mathbb E(1/W)\ge1/(1+8/R+64/R^2)$. For linear or lower $p$ of squared norm one use on $|z|\le R/2$
$$
                W(z)\le1+\frac{2\nu z}{\nu^2+d^2}+8 z^2/R^2.
$$
Indeed the coefficient of $z^2$ in the exact remainder is $(3\nu^2-d^2-2\nu z)/((\nu^2+d^2)((z-\nu)^2+d^2))$, bounded above by $8/R^2$ in this range. The quadratic majorant is nonnegative everywhere. On the remaining tails use $W\le65R^2$ since $d\ge1/8$, and $p^2\le1+z^2/3$. Thus
$$
 \mathbb E W\le1+4/R+128/R^2+
   130 R^2 e^{-R/2}\big(1+(R^2/4+R+2)/3\big).
$$
The last term decreases and is below $10^{-4}$ at 64. Apply the lower estimate to $(z-c)p$ and the upper to $p$ for any real center $c$, then minimize over $c$. This gives variance greater than $2.5$ after tilting by $W$, enough for every row.

## 5. How the finite boxes are certified

For fixed moment values and squared linear $(1+t z)^2$, set
$$
 M_j=U_j+2tU_{j+1}+t^2U_{j+2},\qquad j=0,1,2 .
$$
The function named `cert` checks the quartic inequality
$$
                  R M_0 M_2-M_1^2-V_0 M_0^2>0                     \tag{4}
$$
for all real $t$ including the homogeneous limit $t=\infty$. Substitute $t=\pm x/(1-x)$ and multiply through by $(1-x)^4$. The Bernstein coefficients of degree four on $[0,1]$ are the ordinary quartic coefficients divided by $\binom4j$, changing the odd signs for the negative substitution. Positive lower bounds on all coefficients imply positivity on the closed interval. If needed the checker takes up to eight levels of midpoint subdivision by de Casteljau's algorithm. This covers all nonzero linear factors up to rescaling.

In the moderate-width boxes we compute the moments just at the center and compare density multipliers. Moving from $(\nu_0,d_0)$ to $(\nu,d)$ in the denominator changes the weight by
$$
          \frac{(z-\nu_0)^2+d_0^2}{(z-\nu)^2+d^2}.
$$
The ratio between its largest and smallest values is $F^2$, where
$$
      m=\frac{(\nu-\nu_0)^2+(d-d_0)^2}{2dd_0},\qquad
      F=1+m+\sqrt{m(2+m)} .
$$
Indeed the two quadratic forms in $(z,1)$ divided by their respective widths have determinant one. The relative matrix has trace $2+2m$, giving eigenvalues $F,1/F$. The value of $m$ is convex separately in $\nu$ and $d$, and also separately in $r$ and $d$ if $\nu=rd$. Thus its maximum on a box is bounded using only the corners. When $y$ also varies, multiply the bound $F$ by $1/(1-\max|y-y_0|)$, which dominates the factor $e^{\max|y-y_0|}$ from Section 2 of [the anchor proof](anchor.md). The maximum here is less than one in all tested boxes.

For the width estimate, use (4) with $R=1$ and $V_0=F^2$ times the variance bound for that row at the upper endpoint of the box in $d$. Under the change of weights every normalized mean squared distance from a given center decreases by a factor of at most $F^2$, so this suffices by minimization. For the logit test put
$$
       Z=\frac{1+2/\rho+2\sqrt{1+\rho}/\rho}{F},
           \qquad \rho=1000/(A-L y).
$$
Take a lower bound on $Z$ over the box and require this to exceed one. Use (4) with $V_0=0$ and $R=((Z^2-1)/(Z^2+1))^2$ at that lower bound. Indeed $\sqrt R=\tanh(\log Z)$, and the multiplier can increase the inverse hyperbolic tangent of the absolute moment ratio by at most $\log F$ by the anchor comparison rule. Restoring that factor gives $\tanh(\log(ZF))=\sqrt{1+\rho}/(1+\rho/2)$ at the exact $Z$, as required by (3). The near-zero and large-width logit tests instead use direct interval enclosures from Section 3 with $F=1$.

Every accepted box obtains a strict sign certificate. Otherwise the program subdivides a coordinate at the same floating-point endpoint for both children, and requires success on both. The maximum allowed subdivision depths are 47 for the width test and 56 for the logit test. The splitting heuristic is irrelevant to coverage. The switch point at $d=0.001$ uses the same binary number on both sides, and the large-width boxes enclose $0\le1/d\le1/50$.

## 6. Arithmetic and replay

Run the [interval checker](width.cpp) on a platform providing correctly rounded binary64 arithmetic including square root, round to nearest, without contraction, reassociation or fast math. A working command is given in the [replay instructions](README.md). Keep assertions enabled. The functions for outward rounding enlarge each basic arithmetic endpoint result $x$ by
$$
                    (|x|+10^{-200})2^{-49}.
$$
This is more than sufficient even with rounding of the guard and of the final sum or difference. Each normal operation has relative error at most $2^{-53}$, and the absolute error allowance for subnormals is at most $2^{-1074}$. Exact small integers and dyadic fractions require no guard for their representation. The two floating bounds on $\pi$, the series tail constant, exponential estimates and the final lead comparisons are verified in [the rational script](pressure.py), using the actual binary64 values for the floating constants. The code uses no floating transcendental function other than square root.

[The interval transcript](width.txt) reports nodes visited and maximum depth by row, with mode and sign totals combined. [The rational transcript](pressure.txt) reports strict lower bounds on the lead shift ratio. These are sufficient exclusions only. They do not settle the matched-heat question at other parameters or for nonreciprocal flows.
