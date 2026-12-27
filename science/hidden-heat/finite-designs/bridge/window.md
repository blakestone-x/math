# A square on the surface that gets hotter than the old peak

**27 December 2026 · Proposed proof for the [rectangular bridge](README.md).** The comparison involves an average over a finite area on the exterior. There is no need to locate an exact maximum or know its depth.

## Where to read

On either broad face of the plate, take the square $W=[0,1]\times[15,16]$ at the upper left. Write $T_i$ for the uniform average of the temperature rise on this square and $M_i$ for the maximum anywhere in sample $i$. Use the illustrative units of the main note. The square is 1 mm by 1 mm on a 32 mm by 16 mm by 1 mm plate, with nominal generation 2.56 W. The following are strict lower bounds.

| Bottom contact | Other assumptions | $T_1-T_0$ | $T_1-M_0$ |
|---|---|---:|---:|
| Isothermal | Nominal | 4.06 K | 2.55 K |
| Finite exchange $h=10$ | Nominal | 3.77 K | 2.89 K |
| Isothermal | Combined errors | 2.31 K | 0.78 K |
| Finite exchange $h=10$ | Combined errors | 1.27 K | 0.39 K |

Nominal means insulated broad faces, prescribed materials and fixed uniform heat generation. Combined errors allow independent broad-face losses into the reference ambient up to 5 W/(m² K), pointwise source error up to 0.5% and bridge conductivity anywhere from 192 to 208 W/(m K) with no variation through thickness. The other conductivities, interface positions, perfect bonds and bottom condition remain fixed. Here $h=10$ means $10^4$ W/(m² K). These bounds do not include the separate machining scenario.

For example, in the last row, an absolute error of at most 0.5 K on each window average still leaves a positive measured difference above 0.27 K. This observation assumes the measurement itself respects the prescribed boundary conditions. The comparison with $M_0$ is a model bound and does not assume a second sensor can see the entire interior.

## 1. Average error of a planar trial field

All equations below use the dimensionless variables of the main note. Each unit of temperature is 5 K. Write $\langle w\rangle_W$ for the integral over the unit square. Then

$$
 |\langle w\rangle_W|\le 1.23\|w\|_E
$$

for planar errors with the relevant homogeneous essential conditions. Integrate $w(x,y)$ from the bottom along each column. The vertical derivative has weight one until $y=15$, then $16-y$ up to the top. The bottom trace has weight one for finite exchange. Cauchy–Schwarz in the nominal energy gives the squared constant at most

$$
 14/200+1+1/3+1/h <1.23^2 ,
$$

omitting $1/h$ for isothermal cooling. Here the first 14 vertical units use conductivity 200 and the rest use 1. The bridge lies outside this column.

Let $U_i$ be the nominal planar trials. The corner square is one complete polynomial cell. Its mean is the arithmetic mean of its 49 Bernstein coefficients. [Rational checks](window.py) give

| Bottom | $\langle U_0\rangle_W$ below | $\langle U_1\rangle_W$ above |
|---|---:|---:|
| Isothermal | 2.95633 | 3.77638 |
| $h=10$ | 5.11091 | 5.87020 |

Use $\delta_i,G$ from the [robustness proof](robustness.md) and the stated relative error $d$ in bridge conductivity. For planar solutions with the actual conductivities at unit generation the nominal energy errors relative to $U_i$ are at most

$$
 r_0=\delta_0,\qquad r_1=(\delta_1+dG)/(1-d).
$$

This is the residual estimate of that proof after conversion back to the nominal energy. Put $H_i=\max U_i+c r_i+1/512$ with $c=3$ or $17/4$ as in the main proof, taking the maximum over the trial domain or an upper bound on it. These are planar peak bounds since both actual conductivities remain at least one.

## 2. A surface estimate through the full thickness

For a lower bound on the new temperature use unit generation and the largest allowed constant exchange $b$ on **both** broad faces. Call the resulting temperature $v(X,z)$, where $X=(x,y)$ and $0<z<1$. It is symmetric in $z$ and lies between zero and the planar solution $\tilde u$ with the same actual conductivity $\tilde k$ and insulated broad faces. Thus $v\le H_1$. Its thickness average $v_0$ obeys $v_0\ge(1-2bH_1)\tilde u$ by Section 3 of the robustness proof.

A bound on the interior average alone need not control a surface reading. For $n\ge1$ put $v_n=2\int_0^1 v(X,z)\cos(n\pi z)\,dz$. Odd terms vanish. Testing with a product of a planar test function and twice the cosine and integrating in $z$ gives for even $n$

$$
 -\operatorname{div}_X(\tilde k\nabla_X v_n)+n^2\pi^2\tilde k\,v_n
 =-4b v(X,0)
$$

with the same homogeneous lateral conditions. By comparison with zero and with the constant $-4bH_1/(n\pi)^2$,

$$
 -4bH_1/(n\pi)^2\le v_n\le 0.
$$

The lower constant is a subsolution since $\tilde k\ge1$ and its bottom boundary inequality has the correct sign for both cooling laws. The cosine series is absolutely summable with a uniform bound, and for almost every $X$ its continuous sum equals the one-dimensional Sobolev representative by completeness. It therefore gives both traces. Summing the even-index bounds gives

$$
 v(X,0)=v(X,1)\ge (1-2bH_1)\tilde u(X)-bH_1/6 .
$$

By comparison, independent smaller broad-face exchange coefficients can only increase these readings. This step uses scalar conductivity independent of depth and a bottom condition independent of depth.

## 3. Final inequalities

With source error bounded by $\eta$, comparison with constant extremal generation gives, in dimensionless units,

$$
 T_1\ge(1-\eta)\left[(1-2bH_1)
  (\langle U_1\rangle_W-1.23r_1)-bH_1/6\right],
$$

$$
 T_0\le(1+\eta)(\langle U_0\rangle_W+1.23r_0),\qquad
 M_0\le(1+\eta)H_0.
$$

Use $(d,b,\eta)=(0,0,0)$ or $(0.04,0.005,0.005)$. All factors $1-2bH_1$ are positive. Run **python3 -B window.py** for the [checks](window.txt), including reconstruction and rational integration of the four trials. The solver and method are shared with the main certificate. No empirical sensor calibration is claimed.
