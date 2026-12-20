# The constant term in the current calibration

**Lemma.** In the [simultaneous approximation theorem](../2026-12-20-dynamics/observer.md), fix the target field, observable, compact box, leads, state windows and error tolerance. One can additionally prescribe the constant $b$ in $aJ_H+b$ to be **any sufficiently negative real number**, leaving $a\ne0$ free. This works for the finite swap intervals and the weak rational realization with simple determinant poles. In particular $|b|$ can exceed any given threshold. This statement is in calibrated units. The physical current can still be very small.

Use the unreflected construction. Denote the pin separation by $\ell$ to distinguish it from the sampling interval. Freeze the approximation architecture, the state-scale parameter and $N$ with strict error slack, as in Sections 2 and 3 of the linked proof. They supply a **fixed negative** multiplier $A$ for the variable part of the point current. Indeed at unequal temperatures the limiting coefficient of $Z_*$ after division by $p_*(r_*)$ is strictly negative, and at equal temperatures it is strictly negative after multiplication by $\sqrt{\delta}N$. All these scales are positive and independent of $\ell$.

For a pin site $x=r_i\pm\ell$ write
$$
 w_i=\frac{D_i}{2\ell^2 N g(Na_i^*)},\quad p=p_i(x),\quad
 f_{\rm eff}=p f_H(x)+(1-p) f_C(x).
$$
Its point contribution to the hot current has the exact decomposition
$$
 w_i p(f_H-f_i)=
 w_i p(1-p)(f_H-f_C)-p\,w_i(f_i-f_{\rm eff}).
$$
The second summands over all sites have a finite $C^1$ limit on the intercept graph by the affine interpolation and inventory argument of Section 3 of the simultaneous proof. In that argument their constant limiting term $-\sum_i p_i'(r_i)D_i(d_i-B_i)$ can be absorbed in an offset independent of $\ell$. Consequently it suffices to use calibration
$$
 A J_H^{\rm point}+b(\ell),\qquad
 b(\ell)=b_{\rm fixed}-A\,C(\ell),\qquad
 C(\ell)=\sum_{i,\pm}w_i p(1-p)(f_H-f_C).
$$
In the [simple-pole realization](../2026-12-20-multistability/poles.md), Section 2, fix the weak-coupling parameter $\kappa$ (called $d$ there) first. Its extra direct weight at each site is $\kappa w_i p(1-p)$, so use $(1+\kappa)C(\ell)$ instead. The probe equations are unchanged. The swaps use $C(\ell)$ itself.

The strict pin bracketing gives $0<p_i(r_i)<1$ and $f_H(r_i)<f_C(r_i)$ at every pin. Hence $\ell^2 C(\ell)$ has a strictly negative limit. Thus $b(\ell)$ is continuous for all sufficiently small $\ell>0$ and tends to $-\infty$. By the intermediate value theorem any sufficiently negative value can be selected within the range of pin separations where all approximations have slack. After fixing this separation, arbitrarily small center splits and then sufficiently small common width $\xi$ preserve the estimates with the **same** $b$. Indeed take $a=A/\xi$ and use convergence of $J_H/\xi$ to the point observable, with first derivatives. Reflection negates both the physical current and the multiplicative calibration, leaving the additive constant unchanged. This proves the lemma.
