# A passive storage law cannot remove the thermal-clock growing mode

Use the physical setting and the **local** fluxes in Sections 5–6 of [the thermal-clock analysis](thermal_clock.md), with one floating one-channel probe, arbitrary fixed leads and a rational inner scattering matrix. Assume the probe transmits to the leads on a set of positive measure. Use either of the two source profiles in that analysis. Normalize about a finite probe equilibrium so that $\mu=0,T=1$, measuring energy relative to the equilibrium chemical potential.

Write $J(s)$ for the two-by-two derivative of the outgoing particle and energy currents at a real exponential perturbation $(\delta\mu,\delta T)e^{st}$. It excludes the inventory derivative. In normalized variables the perturbation coordinates are the negatives of the variations of $(-\mu/T,1/T)$, conjugate to the two currents.

**Proposed theorem.** In the linearized balance replace the ordinary flat inventory derivative by any matrix admittance $Y$ satisfying
$$
  Y\ \text{analytic on }\Re s>0,\qquad
  Y(\bar s)=\overline{Y(s)},\qquad
  Y(s)+Y(s)^*\succeq0\quad(\Re s>0).
$$
Then
$$
                    \det(J(s)+Y(s))=0
$$
for some **real $s>0$**. Thus the homogeneous probe equation still has a growing exponential, provided $Y(s)$ gives its actual response on these histories. Symmetry, finite order, coercivity and a regular limit at zero are unnecessary. This includes ordinary positive differential storage, losses and passive cross coupling in the stated variables. The result holds at any operating point satisfying the assumptions, even if the fixed leads are out of mutual equilibrium.

This tests the feedback of thermal-clock fluxes into a passive response. It does not concern other source laws, a controller that changes the incident or scattered fields, or the existence of a nonlinear semiflow. The obstruction is at high frequencies in the unbounded continuum model.

## 1. Passive off-diagonal terms are controlled even without symmetry

For $s\ge1$ real put $y=Y_{11}(s)$. We will use
$$
 y\ge0,\qquad Y_{22}(s)=O(s),\qquad
   |Y_{12}(s)|+|Y_{21}(s)|=O(1+\sqrt{s y}).                       \tag{1}
$$
For completeness, the positive-real kernel
$$
          K(z,w)=\frac{Y(z)+Y(w)^*}{z+\bar w}
$$
is positive semidefinite. To see it put $F(u)=Y((1+u)/(1-u))$. On the unit disk, for $|u|,|v|<r<1$, expansion in Taylor series gives
$$
 \frac{F(u)+F(v)^*}{2(1-u\bar v/r^2)}
  =\int_0^{2\pi}
    \frac{\Re F(r e^{it})}{(1-u e^{-it}/r)(1-\bar v e^{it}/r)}
       \frac{dt}{2\pi} .
$$
Here $\Re$ denotes the Hermitian part. The right side is a positive kernel. Letting $r\uparrow1$ and multiplying by $(1-u)(1-\bar v)$ proves the claim.

Apply the two-point kernel inequality at $s$ and 1, in the first and second coordinates respectively,
$$
   |Y_{12}(s)+Y_{21}(1)|^2
       \le (s+1)^2 Y_{11}(s)Y_{22}(1)/s .
$$
The transpose $Y^T$ also meets the hypotheses, so the same bound holds in reverse. Using the second coordinate twice gives $Y_{22}(s)\le4sY_{22}(1)$, also when $Y_{22}(1)=0$. This proves (1). A bound on the symmetric part at a single real frequency would miss the skew terms.

## 2. The particle response when feedthrough is perfectly reflecting

Use the notation of [Section 6](thermal_clock.md). The probe reflection impulse is $d\delta_0+h(r)\,dr$ at nonnegative delays. Write $A=\bar d h(0)$. For either profile, denote the two incident variations at $(-r,0)$ by
$$
 a_s(r)=2\pi k(r)(1-e^{-sr})/s,\qquad -i b_s(r),
 \quad b_s(r)=k(r)(1+e^{-sr})/2+k'(r)(1-e^{-sr})/s .
$$
For $p$ the regular convolution in the first variable only, evaluated at $(0,0)$, the corresponding columns satisfy
$$
       p_\mu=h(0)\frac{\log s}{s}+O(1/s),\qquad
       p_T=-\frac{i h(0)}{4\pi}\log s+O(1).                       \tag{2}
$$
The second estimate is proved in that section. For the first, use $2\pi k(r)=1/r+O(r)$ near zero, $h(r)=h(0)+O(r)$, and
$\int_0^1(1-e^{-sr})\,dr/r=\log s+O(1)$. The same estimates with absolute values give
$$
 \int_0^\infty e^{-\epsilon r}|a_s(r)|\,dr=O(\log s/s),
 \qquad
 \int_0^\infty e^{-\epsilon r}|b_s(r)|\,dr=O(\log s)
$$
for every fixed $\epsilon>0$ as $s\to\infty$.

For the double regular convolution $q$, split the two delays at their minimum $u$ and difference $r$. Each variation carries an extra factor $e^{-su}$, so $q_\mu=O(\log s/s^2)$ and $q_T=O(\log s/s)$. The derivatives of $q_\mu$ are $O(1)$ by differentiating one regular convolution, which produces its boundary value and its derivative density. Also $\partial_1 p_\mu=O(1)$ by the same argument. These statements concern variation coefficients at time zero.

The particle row of $J$ is the direct contribution $(1-|d|^2,0)$ minus $2\Re(\bar d p)$ and $q$. The contribution of the single convolutions to $J_{21}$ is
$$
        (2\pi)^{-1}\Im\{\bar d (2\partial_1 p_\mu-s p_\mu)\}.
$$
The direct contribution to this entry vanishes. Thus (2) sharpens the high-frequency bounds on both mixed entries. Combining with the energy row in the thermal-clock proof gives, when $|d|<1$,
$$
 \begin{aligned}
   J_{11}&=1-|d|^2+O(\log s/s),\\
   J_{12},J_{21}&=O(\log s),\\
   J_{22}&=-(1-|d|^2)s^2/(48\pi^2)+O(s\log s).
 \end{aligned}
$$

When $|d|=1$, the column unitarity identity proved there gives
$$
          A=-\sum_j\int_0^\infty |h_{ji}(u)|^2\,du<0 ,
$$
where $i$ is the probe and $h_{ji}$ are the regular impulse entries. In particular $A$ is real. This cancels the possible logarithmic terms in **both** mixed entries. It also fixes a strictly positive leading coefficient in the particle diagonal. We obtain
$$
 \begin{aligned}
   J_{11}&=-2A(\log s)/s+O(1/s),\\
   J_{12},J_{21}&=O(1),\\
   J_{22}&= A s\log s/(8\pi^2)+O(s).
 \end{aligned}                                                     \tag{3}
$$
Only bounding the particle diagonal by $O(1)$ would not suffice for arbitrary passive responses.

## 3. A real root for every passive admittance

For $s>0$ all matrices are real. The static derivative $J(0)$ is symmetric positive definite by coupling and the strict monotonicity of the incident occupation. Continuity therefore gives a positive definite symmetric part for $J(s)$ at small $s>0$. Adding $Y(s)$ preserves this property, so the determinant is positive even if the admittance has no finite limit at zero.

At large $s$ the first diagonal of $J+Y$ is positive and the second negative. If $|d|<1$, the magnitude of their product is bounded below by a positive constant times $(1+y)s^2$, whereas the mixed product has magnitude $O(1+\log^2 s+s y)$ by (1). If $|d|=1$, equations (1) and (3) give a lower bound by a positive constant times $\log^2 s+s y\log s$ for the magnitude of the diagonal product. The mixed product is only $O(1+s y)$. In either case the determinant is strictly negative for sufficiently large $s$, uniformly in the possible behavior of $y$ for that admittance. Continuity yields a real positive root and a nonzero real null vector.

Thus even passive responses with additional internal time scales cannot remedy this particular instability merely by changing the storage law. The frequency range of validity of the source and flux prescriptions matters.
