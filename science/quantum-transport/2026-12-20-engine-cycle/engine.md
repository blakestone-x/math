# Two fixed heat engines with a supercritical Hopf bifurcation

## 1. Positive output during autonomous oscillation

Here are two explicit devices with one channel at each of two fixed leads and two floating probes. Each uses **six finite reciprocal swap intervals**, with reflection everywhere else. No channel directly transmits between leads. The scattering law is fixed independently of all states. Use the [instantaneous inventory dynamics](../2026-12-20-oscillation/two.md) at unit constant density, with $k_B$ and the common flux factor set to one.

**Proposed theorem.** In each column of the table below, fix $T_C=1$, the listed $T_H$, and the listed cold potential. There is a critical hot potential $h_*$ within $10^{-14}$ of the displayed value. For every constant $\mu_H$ slightly below $h_*$ there is a hyperbolic attracting periodic orbit, coexisting with an unstable equilibrium. On this orbit the outgoing hot particle current varies and stays positive. Hot heat input and electrical output stay strictly positive. The oscillatory branch is born at a supercritical Hopf bifurcation at $h_*$.

The values below the first two rows are rounded equilibrium quantities **at the crossing**. The corresponding cycle averages approach them as $\mu_H\uparrow h_*$. Angular frequency means the limit of $2\pi$ divided by the cycle period. The [certificate transcript](engine.txt) gives outward bounds.

| Quantity | $T_H=2$ | $T_H=8$ |
|:---|---:|---:|
| Fixed $\mu_C$ | 0.9437215466 | 6.683805061 |
| Critical $h_*$ | $-0.849815384814427$ | $-3.611426997487166$ |
| Probe $A$ temperature | 0.454926 | 0.884717 |
| Probe $B$ temperature | 0.064019 | 0.141799 |
| Hot particle current | $9.917\times10^{-8}$ | $3.145\times10^{-5}$ |
| Hot heat input | $1.238\times10^{-6}$ | $6.805\times10^{-4}$ |
| Electrical output | $1.779\times10^{-7}$ | $3.238\times10^{-4}$ |
| Efficiency | 14.36% | 47.58% |
| Angular frequency | $1.569\times10^{-9}$ | $4.959\times10^{-7}$ |

We use output $(\mu_C-\mu_H) I_H$ with the cold electrode as voltage reference. Its cycle average agrees with $-\mu_H I_H-\mu_C I_C$ averaged over the cycle since the probe inventories return to their initial values. Efficiency is the ratio of average output to average heat input. Both probe temperatures near onset are below $T_C$ and both potentials are above $\mu_C$. No cooling load is attached. Rates in these model units are small, with narrow energy bands. The certificate proves local onset and signs. It supplies neither a lower bound on modulation depth nor a specified bias interval width.

## 2. Exact circuits

All decimals here are exact. Denote a swap by its pair of terminals, center energy and **full width**. Use the following parameters.

| Parameter | $T_H=2$ | $T_H=8$ |
|:---|---:|---:|
| $x$ | 11.63716255 | 18.02592904 |
| $p$ | 4.94734489 | 9.784452243 |
| $a$ | 5.565449505 | 11.01700597 |
| $y$ | 11.70074541 | 18.16655742 |
| $w_1$ | $7.688517052\times10^{-7}$ | $2.248828105\times10^{-5}$ |
| $w_2$ | $1.548423805\times10^{-9}$ | $8.885787124\times10^{-7}$ |
| $w_a$ | $7.582219497\times10^{-9}$ | $4.620565097\times10^{-6}$ |
| $w_x$ | $5.462084841\times10^{-5}$ | $5.373043143\times10^{-4}$ |
| $w_y$ | 0.004 | 0.02 |

Use four individual swaps
$$
     (AB,x,w_1),\quad (AB,p,w_2),\quad (AC,a,w_a),\quad (BC,y,w_y)
$$
and two identical-width flanking swaps
$$
                (BH, x\pm(2w_1+w_x)/4, w_x/2).
$$
The last two touch the central $AB$ band at its boundaries. Use half-open intervals. The script verifies separation of all other bands. The two flanking bands let both interactions use the same mean energy without assigning two simultaneous swaps to probe $B$.

## 3. Equilibrium, crossing and nonlinear sign

Let $z=(\mu_A,T_A,\mu_B,T_B,h)$ with $h=\mu_H$. Write $c=\pi^2/3$, $r_i=(E-\mu_i)/T_i$, $f_i=1/(1+e^{r_i})$, $g_i=f_i(1-f_i)$. The raw inventories of probe $i$ are
$$
                 (\mu_i,(\mu_i^2+cT_i^2)/2).
$$
Form the four-vector $R(z)$ of inventory rates by integrating $-(1,E)(f_i-f_j)$ at probe $i$ over each swap with $j$. For numerical scaling multiply all rates by $m=10^9$ for $T_H=2$ and $m=10^6$ for $T_H=8$. Divide the rates by this factor when returning from the scaled calculation.

For the derivative and cubic test use local inventory displacements normalized separately at each probe. Relative to a fixed candidate base point they are
$$
 u_i=\Delta\mu_i/T_i,\qquad
 v_i=\frac{(\Delta\mu_i)^2+c((T_i+\Delta T_i)^2-T_i^2)}{2T_i^2}.
$$
These are an invertible affine change of the raw inventories. The local rate uses receiver factor $-(1,r_i)/T_i$ instead of $-(1,E)$. The perturbed source occupation at a probe is
$$
     F\left((r_i-u_i)/\sqrt{1+(2v_i-u_i^2)/c}\right),\qquad
     F(r)=1/(1+e^r).
$$
Thus its linear coefficient pair is $(g_i,g_i r_i/c)$. Integrating with the signed receiver factors gives the $4\times4$ matrix $J(z)$ in local coordinates. Its eigenvalues agree with those in raw inventory coordinates at every base point. Higher homogeneous terms follow from the same occupation formula.

Write $\det(\lambda I-J)=\lambda^4+A_1\lambda^3+A_2\lambda^2+A_3\lambda+A_4$ and put
$$
                   H=A_1A_2A_3-A_3^2-A_1^2 A_4.
$$
The checker solves the square system $\mathcal R=(R,H)=0$. It verifies a root in each of the two specified boxes with every $A_i>0$. Thus the polynomial factors as
$$
   (\lambda^2+\omega^2)(\lambda^2+A_1\lambda+A_4/\omega^2),
            \qquad \omega^2=A_3/A_1,
$$
with a simple imaginary pair and two roots in the open left half-plane. Since the linearization is invertible, there is a smooth equilibrium branch parametrized by $h$. The checker verifies $dH/dh>0$ on that branch at the root, using the first four equations to compute the derivative of the four probe parameters. The imaginary pair crosses transversely toward the left as $h$ increases. Indeed, replacing the first factor by $(\lambda-\alpha)^2+\omega^2$ with second factor $\lambda^2+q\lambda+r$ gives at $\alpha=0$
$$
       \partial_\alpha H=-2q[(r-\omega^2)^2+q^2\omega^2]<0 .
$$
Variations of $q,r,\omega$ alone give zero derivative there.

The checker integrates the homogeneous terms of orders two and three and uses [the first Lyapunov coefficient calculation](../2026-12-20-oscillation/two.md) of Section 3 there, with $J$ in place of $D$. Let $B,C_3$ be the second and third derivatives with respect to the local inventory displacements. For a right eigenvector $q$ of $J$ at $i\omega$ with first component one, and a left eigenvector row $p$ with $pq=1$, the coefficient is
$$
 \begin{aligned}
 l_1=\frac1{2\omega}\Re\,p\big[&
 C_3(q,q,\bar q)-2B(q,J^{-1}B(q,\bar q))\\
 &+B(\bar q,(2i\omega I-J)^{-1}B(q,q))\big].
 \end{aligned}
$$
The result lies in $(-2.34,-2.28)$ for $T_H=2$ and $(-2.91,-2.90)$ for $T_H=8$. The supercritical Hopf theorem now gives the attracting branch on the stated side. The real part of the hot-current derivative in direction $q$ is strictly negative, so its leading oscillatory harmonic is nonzero. The current, heat and power remain positive by continuity as the orbit shrinks to the crossing.

## 4. Reproducing the proof

Run `python3 engine.py` with [the checker](engine.py) in its release directory. It uses the standard library and [the rectangular interval module](../2026-12-19-nine-poles/exact.py). The script encloses arithmetic with integers and rational endpoints on a $10^{-50}$ grid. Only the starting guesses for quadrature nodes use floating point. Node inclusion and separation are checked independently. Square roots use outward integer square roots. Exponentials use degree 60 at arguments divided by 256, with error at most $3/61!<10^{-75}$ there, then eight squarings.

For each interval write $E=e+w t/2$ with $e$ its center, $w$ its physical width and $-1\le t\le1$. Integrate by 32-node Gauss–Legendre quadrature on this variable. The code brackets all roots of $P_{32}$ by distinct rational sign intervals of radius $10^{-44}$ and computes interval weights
$$
          [(1-t^2)P'_{32}(t)^2]^{-1}
$$
for the **average** on $[-1,1]$. To bound $P'_{32}$ on the root intervals use the exact derivative at the midpoint and $\|P''_{32}\|_\infty\le32^4$ by Markov's polynomial inequality twice and $\|P_{32}\|_\infty=1$.

Here is the integrated error bound. Each contact satisfies $4w<T_i$ for every incident reservoir throughout the tested box. Hence on $|t|\le8$ all logits have imaginary part of modulus less than one. Both $F$ and $1-F$ then have modulus at most one by the positive real part of the exponential. Also $|E|<24$, $|r_i|<202$ and $1/T_i<20$, by the stated boxes and the real-node check $|r_i|<200$ (compare with any one real node). The scalar integrands before rate and width multiplication have modulus less than $10^{14}$. Indeed the local receiver factors are bounded by $4040$, their first parameter derivatives by $2\cdot4040\cdot20$, the linear source terms by $202$ and their parameter derivatives by $20\cdot202(3\cdot202+1)$. The quadratic and cubic source coefficients from `coefs` are bounded by $10^8$ by direct substitution with $c>3$. The raw rates and first derivatives, current and heat observables satisfy the same loose bound.

Cauchy estimates at radius 8 thus bound the tail past degree 63 by $10^{14}8^{-64}/(1-1/8)$ on the real interval. The averaging rule is positive and exact through degree 63. The total error over six gates of width at most one, with the larger scaling factor $10^9$, is at most
$$
        12\cdot10^9\cdot10^{14}\frac{8^{-64}}{1-1/8}<10^{-31}.
$$
The script adds this radius to every integrated scalar before further operations.

For each circuit let $z_0$ be the five exact decimals in `seed`. Use the closed maximum-norm ball about $z_0$ of radius $r=10^{-23}$. The checker differentiates the integral formulas directly. In particular
$$
      \partial_{\mu_i}g_i=g_i(1-2f_i)/T_i,\qquad
      \partial_{T_i}r_i=-r_i/T_i.
$$
Both receiver and source terms are differentiated when forming $D_zJ$. The characteristic coefficients are sums of signed principal minors and are differentiated by the product rule. Let $L$ be the inverse of the midpoint matrix of the derivative enclosure at $z_0$. Interval elimination verifies the pivots. The script checks
$$
   \|L\mathcal R(z_0)\|_\infty<r/2,\qquad
   \|I-LD\mathcal R(z)\|_\infty<1/2
$$
throughout the ball. Therefore $z\mapsto z-L\mathcal R(z)$ contracts the ball into itself, proving a unique root there. The subsequent linear systems, derivative signs and Lyapunov test use interval arithmetic on the entire ball. In particular invertibility of the trailing $3\times3$ submatrix for the eigenvector solves is checked. The missing first equation follows from singularity at the actual root.

The devices were found by optimizing trial point contacts, continuing a crossing to nonzero interval widths and rounding the physical gate data. The proof uses the final finite bands directly.
