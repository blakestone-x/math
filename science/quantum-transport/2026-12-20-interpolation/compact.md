# Fewer resonances for prescribed states

In [the prescribed-state construction](linear.md), one can replace $4m$ internal intervals by $2m$, retaining the exact chemical potentials, arbitrary prescribed sink and saddle signs, and all conclusions on powers. Thus $2m+8$ probe intervals suffice. Equivalently, with [weak rational contacts](../2026-12-20-multistability/poles.md), $2m+4$ simple determinant poles suffice for the prescribed equilibria, with at most one extra pole for direct compensation. The latter statement also allows an arbitrarily small uniform bound on all off-diagonal probabilities. These are upper bounds.

## 1. Keeping the interpolation nonsingular at zero offset

Keep the notation of the prescribed-state proof. In its auxiliary $\eta=0$ problem define $z=4al$, $t_j=M_j-E_0$, and push $4a\,dw$ forward to a measure $d\nu$ in the $z$ coordinate. For $F=1/(1+\exp)$ and $g=F(1-F)$ set
$$
    u_j^\pm(z)=(z-t_j\pm a q_j)/s,\qquad
    X_j=\frac{F(u_j^-)-F(u_j^+)}{2a},\qquad
    Y_j=\frac{g(u_j^-)-g(u_j^+)}{2as}.
$$
The four equations (4) of that proof are equivalent to
$$
 \int (X_j,zX_j,Y_j,zY_j)\,d\nu
    = (5,\ 5t_j+3a(1-q_j),\ 0,\ 5+2\sigma_j).                \tag{1}
$$
Indeed the first two rows use $U$ and $4a W$. The two directional derivatives are $-2a\int Y_j\,d\nu$ and $-5/2+\tfrac12\int zY_j\,d\nu$, respectively.

These functions extend smoothly through $a=0$. At $a=0,q_j=1$ the two unmultiplied functions are
$$
             X_j=g((z-t_j)/s)/s,\qquad Y_j=-\partial_z X_j .
$$
At $\sigma_j=0$, $d\nu=5\,dz$ solves (1), by symmetry and integration by parts. There exists a strictly positive bounded piecewise constant density on a sufficiently large compact interval solving it as well. To justify this, put $r=\exp(-z/s)$ and $p_j=\exp(-t_j/s)$, so
$$
 X_j=\frac{p_j r}{s(r+p_j)^2},\qquad
 Y_j=\frac{p_j r(p_j-r)}{s^2(r+p_j)^3}.
$$
The $4m$ functions in (1) are independent. Separating rational and logarithmic terms, as in the prescribed-state proof, the third and then second order poles at each $-p_j$ force all the coefficients to vanish. Thus there exist $4m$ small disjoint fixed intervals with independent columns of integrated function values. Truncating the constant density to a large compact interval containing them creates only a vanishing moment error. Correct this error by vanishing changes of the densities on the small intervals. This preserves strict positivity.

## 2. Exact interpolation by $2m$ internal contacts

At the initial parameters of Section 1, after multiplication by the nonvanishing factor $1/r$, our $4m$ functions span
$$
      \{(r+p_j)^{-2},(r+p_j)^{-3},
            (r+p_j)^{-2}\log r,(r+p_j)^{-3}\log r:1\le j\le m\}.  \tag{2}
$$
Apply the [shifted-power theorem](cauchy.md) with $\alpha=2$, $h_j=2$ for each $j$. It gives an extended Chebyshev system of dimension $4m$, meaning that every nonzero member has at most $4m-1$ zeros counted with multiplicity. Section 4 of that theorem gives a positive formula on $k=2m$ distinct interior nodes with invertible weight and position Jacobian for the $4m$ moments. Use the push-forward of the compact full-support measure from Section 1 multiplied by $r$ to account for the removed common factor. Undoing this change of weights and the smooth change of positions preserves invertibility. Thus the formula solves (1) at $a=0,q_j=1,\sigma_j=0$ with full rank in its $4m$ point-mass parameters.

## 3. Continuation to exact devices

Choose a nonsingular $4m$-column minor in the weight and position variables. The implicit function theorem continues (1) for small $a>0$, $q_j$ close to one and independently signed small $\sigma_j$. All weights stay positive and positions distinct. Fix these choices. Returning to $l=z/(4a)$ and weights divided by $4a$ preserves full row rank. In particular the $2m$ rows for $U,W$ have an invertible minor in $2m$ of the position and weight variables.

Use this minor in every subsequent continuation of [the prescribed-state proof](linear.md). For small $\eta>0$ keep $U=W=0$ at all exact targets. For small $h>0$ add the $2m$ intercepts as variables. The scaled particle rows have zero derivative in every internal mass variable, including its position, at $h=0$. The first-moment equations retain their invertible block. The passage to finite swaps is smooth also in the centers, since an interval average is an integral over a fixed parameter domain after translation and scaling. Small changes preserve strict separation of centers. The stability proof holds with positions and weights fixed when taking the state Jacobian. The current identity uses only the two moments, so it also holds for this family.

For simple rational poles the varying centers require care. A proof is given next.

## 4. Weak rational devices with exact target potentials

Choose the parameters through a fixed positive $h$, with $k$ internal point masses and four external sites. At the resulting exact constrained zero let $Z$ denote the selected $2m$ internal weight and position variables and the $2m$ intercepts. Write $\Phi_0(Z)$ for the simultaneous constrained residual map. Its Jacobian $A$ at the chosen zero $Z_0$ is invertible.

Use the three-port external rows and two-port internal rows of [the weak-coupling construction](../2026-12-20-multistability/poles.md). The fixed $h$ ensures the four external centers are distinct. Their induced direct lead weights are independent of state and only add a common current to all the selected states. They have the same negative hot particle sign in the positive-bias orientation, since the external sites lie far in the negative tail. If desired use the one compensating row there for the unequal-temperature case. Pick its current with strict slack between the thresholds in the point-mass model. Shrink the parameter ball about $Z_0$ so that centers remain separated, all active weights stay bounded away from zero and every prescribed strict inequality persists at the selected configurations.

With rational width scale $\xi>0$ let $\Phi_\xi$ be the corresponding simultaneous residuals divided by $\xi$, including the same fixed row scalings as for $\Phi_0$. The single-row moment convergence used in [the weak-coupling proof](../2026-12-20-multistability/poles.md) is uniform on this closed ball. Indeed the radii of the disjoint center neighborhoods may be chosen independent of $Z$, and after translating by each center all coefficient and tail bounds are uniform. The same holds for the unconstrained first derivatives in the probe states, since those derivatives affect only the Fermi functions. It also holds for the lead observables. We do not require uniform differentiation with respect to the moving centers.

Choose a sufficiently small closed ball of radius $r$ about $Z_0$. Differentiability at $Z_0$ gives
$$
               \|Z-A^{-1}\Phi_0(Z)-Z_0\|\le r/3
$$
throughout. By uniform convergence, $Z\mapsto Z-A^{-1}\Phi_\xi(Z)$ maps that ball into itself for all sufficiently small positive $\xi$. It is continuous, hence has a fixed point by Brouwer's theorem. This gives simultaneous exact equilibria with the prescribed chemical potentials. All strict stability, power and temperature comparisons persist by the stated uniform bounds. The number of simple poles is $k+4=2m+4$ before compensation and at most $2m+5$ afterward.

## 5. Other target locations

In the unequal-temperature case the argument also applies to arbitrary distinct finite $M_j$ outside the lead chemical potential interval. There is no use of interior location in the interpolation or stability step. At the pinning energies the bracketing follows solely from the strict temperature gap and $T_C<s<T_H$ as $N\to\infty$. One may even take identical lead chemical potentials and any fixed $E_0$, obtaining distinct hot particle currents by the same separation estimate. In this case all powers vanish. For equal temperatures and nonzero bias, keep $E_0$ strictly between the lead chemical potentials for bracketing, but $M_j$ may again be anywhere finite. In these extensions there is of course no assertion that the target chemical potentials obey a lead inclusion bound.

## 6. Equal temperatures can also use identical offsets

The requirement of distinct $a_j$ at equal lead temperatures can be dropped if one only wants pairwise distinct powers. Pick $E_0$ in the open interval between the lead potentials as before. Let
$$
     D=e^{(E_0-\mu_H)/s}-e^{(E_0-\mu_C)/s}>0,\qquad
     t_j=(M_j-E_0)/a
$$
in this section only, taking the positive-bias orientation. The equal-temperature vacancy estimates in [the current identity](linear.md) have exponentially small remainders. Indeed at each pin the two lead vacancies and the effective vacancy are constants times $e^{Na_i^*}$ up to relative $O(e^{-N})$. Hence $p_A-p_B=O(e^{-N})$ and $p_i'/N=(d_i-1)/D+O(e^{-N})$. With $a$ fixed and $\eta\to0$, the difference of currents in (6) there is therefore
$$
 \frac{\lambda}{D}
     \left[5\,\delta q+\eta\,\delta Z(t_j,q_j)+O(\eta^2)\right],\qquad
 Z(t,q)=\frac52\left[(t-q)^2-\frac12(t+q)^2\right]-\frac34(t-q).
$$
This uses $B_j=-(t_j+q_j)/(2+\eta(t_j+q_j))$, $C_j=-(t_j-q_j)/(1+\eta(t_j-q_j))$ and $d_B=7/2+3\eta/4$. When two offsets coincide their first-order coefficients are distinct unless $t_j+t_k=6q_j+3/5$. For $q_j=q_k=1$, this rules out only finitely many choices of $E_0$. Choose $E_0$ avoiding these values and then take the neighborhood of 1 in the $q_j$ sufficiently small to keep all such inequalities strict. For unequal offsets the leading term still separates the currents. For equal offsets the first-order term suffices. Thus even the exact common offsets $a_j=a$ are possible with distinct powers. Prescribing an arbitrary order by means of distinct offsets remains available.

## 7. Independent local adjustment at the reduced counts

The independent adjustment of all $6m$ state and output coordinates in Sections 5–7 of [the prescribed-state proof](linear.md) also works with the $k=2m$ internal contacts here. The resulting counts are at most $4m+8$ probe intervals or $4m+4$ simple poles, plus the optional direct interval or pole. Use the interior targets and nonzero bias in that theorem.

Indeed the same $2m$ adjustable internal positions and weights as in Section 3 give full rank for the $A$ particle and energy current rows at fixed states. At the point-mass stage this follows because $x\Delta$ and $-(x-1)\Delta$ are a fixed invertible recombination of the two internal moments, also when differentiated with respect to the positions. The rank persists for small positive pinning separation and for short swap intervals, since the scaled averages converge with their first position derivatives. Keep this block in the lower triangular argument of [Section 5](linear.md), adding the same $m$ contacts of each type $HA$ and $BC$. The prescribed-pole and simple-pole continuations in Sections 6 and 7 there use only continuity and uniform moment convergence on control neighborhoods, which hold for the moving centers as in Section 4 above.
