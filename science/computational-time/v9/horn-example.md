# Designing a horn from one resonance at each length

Can a single horn produce a prescribed curve of fundamental tones as we move the open end? Here is a numerical test of the [proposed inverse theorem](horn.md). We prescribe the scaled eigenvalue directly, recover the area, and solve the original pressure equation at 32 different lengths. On the finest grid the largest relative discrepancy is **1.2 parts per billion**.

## The design

Use unit wave speed and measure length in units of a reference length. Put $t=\log R$ and prescribe

$$
E(t)=R^2\lambda_1(R)=\frac{\pi^2}{4}
   \exp\big(0.36\sin(2t)+0.16\cos(3t)\big).
$$

The factor $\pi^2/4$ is the scaled eigenvalue of a uniform tube. The modulation produces two distinct peaks per cycle. The physical eigenvalue decreases throughout because

$$
-\frac{d}{dt}\log\lambda_1(e^t)=q(t)
      =2-0.72\cos(2t)+0.48\sin(3t)\ \ge 0.8.
$$

![Recovered horn radius on a logarithmic length axis, prescribed eigenvalue curve with 32 independent forward solutions, and signed relative errors in parts per billion.](horn.png)

The area itself need not repeat. Under the proposed uniqueness theorem a period of the data corresponds to a shift of the same logarithmic area slope. Thus $A(e^{2\pi}x)=c A(x)$ for a constant $c$. Normalizing $A(1)=1$, the calculation gives **$c\approx1.5988103$**, with sampled areas between $0.4961334$ and $1.6746013$ over this cycle. Panel A plots both signs of the relative radius $\sqrt{A(x)/A(1)}$ for a circular section. The logarithmic horizontal axis compresses a length ratio of about 535 to one.

## Two calculations

**Inverse.** Integrate the first $n$ components of [the tail field (8)](inverse.md), setting higher tails to zero. In the $t$ coordinate the field is multiplied by $q$, with forcing $g=E/q^2$. Start at zero and take five periods of classical fourth-order Runge–Kutta steps without projection. The Euclidean change of the tail vector over the last period is below $10^{-11}$ on each grid. Use that last period of $S=Y_1$ to compute

$$
 r=q(S-1/2)-q'/(2q),\qquad
 \log A(e^s)=\int_0^s(1+2r(a))\,da.
$$

Extend $r$ periodically and use trapezoidal quadrature for the area in panel A.

**Forward.** The shooting routine receives only $r$ and the sampling configuration. It solves $-(A p')'=\lambda A p$ with zero left flux and $p(R)=0$. Write $s=\log x$, $f=e^{-s/2}\sqrt{A(e^s)}p(e^s)$, $d=f'-rf$. At trial scaled energy $z$, the continuous angle $\alpha=\operatorname{atan2}(-d,f)$ obeys

$$
 \alpha'=\sin^2\alpha-2r\sin\alpha\cos\alpha
           +z e^{2(s-t)}\cos^2\alpha.
$$

Set $\alpha(t-10\pi)=0$ to approximate the natural endpoint by a reflecting boundary at $x=R e^{-10\pi}$. Solve for $\alpha(t)=\pi/2$ without wrapping the angle. At each such crossing $\alpha'=1$, so this terminal angle picks out the first pressure zero. The endpoint angle increases strictly with $z$ by variation of constants, since the forcing of its $z$ derivative is $e^{2(s-t)}\cos^2\alpha$. All 32 lengths $t_j=2\pi j/32$, $0\le j<32$, use the same bracket $[0,8]$ and 37 bisections. Each forward Runge–Kutta step spans two inverse grid spacings, so the midpoint samples of $r$ are available directly.

## Refinement and controls

| Tails | Inverse steps per cycle | Forward steps per cycle | Maximum relative error | Mean of $1+2r$ |
| ---: | ---: | ---: | ---: | ---: |
| 12 | 512 | 256 | $3.070\times10^{-7}$ | 0.074685035 |
| 24 | 1024 | 512 | $1.917\times10^{-8}$ | 0.074685021 |
| 40 | 2048 | 1024 | $1.201\times10^{-9}$ | 0.074685020 |

The error falls by a factor of about 16 per refinement. Both the truncation and step counts change, so this test measures their combined effect. With the finest recovered roots held fixed, moving the reflecting boundary one cycle closer to zero leaves an endpoint angle error below $3\times10^{-10}$ radians. For a separate uniform tube check, $r=-1/2$ and $z=\pi^2/4$ give an angle error below $5\times10^{-9}$ radians.

These are floating-point checks at selected lengths. They give neither a certified uniform error bound nor fabrication tolerances for a three-dimensional horn.

Run [horn_check.py](horn_check.py) with Python and NumPy from this directory. The optional second command also regenerates the figure using Matplotlib.

```bash
python3 horn_check.py
python3 horn_check.py --plot
```
