# Eight enclosed designs

Consider a single channel with unit transmission inside an interval, zero elsewhere. Set $k_B=h_{\rm Planck}=1$, $\Delta=T_H-T_C$. Write $x=(E-\mu_H)/T_H$ and use positive voltage $\mu_C-\mu_H=W\Delta$. Both potentials are optimized after the filter is chosen.

## The cost of voltage at peak power

Here are rounded optimal endpoints in $x$ and power in units of $\Delta^2$. These are ideal design targets. The maximizing potentials set the origin of the offsets.

| $T_C/T_H$ | $W$ | Lower end | Upper end | $P/\Delta^2$ |
|---|---:|---:|---:|---:|
| 0.50 | 1.15 | 1.179053 | 5.239500 | 0.304106 |
| 0.50 | 1.17 | 1.327460 | 3.567345 | 0.249310 |
| 0.50 | 1.19 | 1.544642 | 2.788225 | 0.166955 |
| 0.50 | 1.20 | 1.738918 | 2.404097 | 0.095889 |
| 0.80 | 1.15 | 1.193565 | 5.875667 | 0.303941 |
| 0.80 | 1.17 | 1.402779 | 3.997357 | 0.245502 |
| 0.80 | 1.19 | 1.729172 | 3.034806 | 0.148429 |
| 0.80 | 1.20 | 2.181248 | 2.364234 | 0.022329 |

For comparison, the step gives $0.31634671\ldots$ in these units at its own maximizing voltage $1.14455\ldots$. At temperatures 2 and 1 with hot potential zero, the 1.20 row requires a cold potential of 1.20 and a band from about 3.47784 to 4.80819. Even the optimal filter then retains only about 30.3 percent of step power. The numerical precision of the table does not express a fabrication tolerance.

## Why the endpoint equations have an exact solution

Use $s=1-r$, $r=T_C/T_H$ and $V=sW$. For $y=(x-V)/r$ form the vector
$$
 H(x)=\binom{F(x)-F(y)}{\log(1+e^{-x})-r\log(1+e^{-y})-VF(x)} .
$$
By (1) and (2) in the [interval proof](frontier.md), it suffices to solve $R(a,b)=H(a)-H(b)=0$ with $W<a<b$. The checker also verifies that the step optimum lies below the smallest target. The voltage bound and strict concavity on a given interval show that each root qualifies. The supporting inequality then certifies optimality against all measurable transmission spectra in the one-channel class.

[The program](designs.py) uses the integer intervals of [the frontier checker](frontier.py). At the input pair $z$ it takes the box $z+B$ of coordinate radius $10^{-11}$. With an explicit nonsingular preconditioner $M$ obtained from the derivatives at the center, it verifies
$$
             -M R(z) + (I-M R'(z+B))B\ \subset\ \operatorname{int} B.
$$
Thus $u\mapsto u-MR(u)$ maps the box to itself and Brouwer gives a root. The derivative column uses $(-g(x)+g(y)/r,-F(x)+F(y)+Vg(x))$ with the sign reversed for the upper end. For computing $e^{-x}$ take the reciprocal of the positive exponential Taylor enclosure. The first omitted term on $[0,12]$ is at most $12^{101}/101!$, with successive ratios below $1/2$. At a root the power in the table's units is $W^2(F(a)-F(b))$.

See [full enclosures](designs.txt). All eight powers are enclosed to a width of $10^{-10}$.
