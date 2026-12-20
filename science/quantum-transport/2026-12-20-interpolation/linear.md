# Prescribing many equilibria inside an arbitrarily small window

Use the [two-probe model](../2026-12-20-multistability/many.md), including its stability and power conventions. All devices below use one mode at each lead and probe. The first construction uses deterministic reciprocal routing on finitely many disjoint swap intervals. Sections 6 and 7 give rational alternatives.

**Theorem.** Fix any two distinct lead chemical potentials and any $m\ge1$. Choose the following data.

* Choose $m$ distinct chemical potentials $M_j$ strictly between the lead values.
* Choose a temperature $s$ strictly between the lead temperatures, or their common temperature if they coincide.
* Designate each of the $m$ states as either a sink or a saddle, in any order.

For every sufficiently small $a>0$, choose $a_j$ in a sufficiently small open neighborhood of $a$. At equal temperatures require the $a_j$ to be pairwise distinct. There is a single device with at most $4m+8$ probe intervals and regular balanced states with the **exact** probe chemical potentials
$$
              \mu_{A,j}=M_j+a_j,\qquad \mu_{B,j}=M_j-a_j          \tag{1}
$$
for $\mu_H<\mu_C$. For the opposite bias reverse the signs of the offsets. Both probe temperatures at every indicated state can be kept arbitrarily close to $s$. At sinks the negative outgoing-current Jacobian in affine logits has positive definite symmetric part. Saddles have one unstable direction under both dynamics of the two-probe model. The $m$ powers are pairwise distinct. At unequal temperatures one optional direct band can make any chosen number of these states positive-power heat engines and the rest power consumers. At equal temperatures the powers are negative and their order can be prescribed by ordering the $a_j$.

**Consequences.** There is no positive bias threshold for strict chemical potential inclusion, even at arbitrarily large multiplicity. Both probes can lie in any common open interior window in chemical potential and temperature. At equal lead temperatures use any open temperature neighborhood of the common value. These results strengthen the voltage estimate in [Section 8](../2026-12-20-multistability/many.md), at the cost of additional intervals. There is no quantitative lower bound here on widths, power gaps or stability margins.

For $n$ sinks and $n-1$ saddles with prescribed positions use $m=2n-1$. If only neighborhood constraints are required, $4n+8$ probe intervals suffice, as shown at the end.

## 1. A continuous family at a singular limit

Take $\mu_H<\mu_C$, with $T_H\ge T_C$. For the other bias reflect energies and all chemical potentials in zero and complement the occupations. This preserves heat and power, reverses particle current and acts by congruence on the logit Jacobian.

Fix any $E_0$ strictly between the lead chemical potentials. Use
$$
 E=E_0+sN(x-2),\qquad \lambda=a/s,\qquad N=\lambda/\eta,
 \qquad r_A=0,\quad r_B=1,\quad (a_A^*,a_B^*)=(-2,-1).
$$
Here $a_i^*$ are the pinned logit intercepts from [the earlier construction](../2026-12-20-multistability/many.md). They are distinct from the offsets $a_j$ in (1). Fix $a$ small so all $M_j\pm a$ are interior and the $2m$ values are pairwise distinct. Write
$$
 y_j=(M_j-E_0)/(4a),\quad q_j=a_j/a .
$$
The parameter $\eta>0$ will be small after fixing $a$ and the $q_j$. At the pinned intercepts the probe logits are $N[a_i^*+b_i(x-r_i)]$ with
$$
 b_A=1+\eta B,\quad b_B=1+\eta C,\qquad
 d_A=-4,\quad d_B=\tfrac72+\tfrac34\eta .
$$
An internal contact at $x_l=2+4l\eta$, indexed by a **real** $l$, has physical energy $E_0+4al$. For $F(t)=1/(1+e^t)$ the occupation difference there is
$$
 \Delta_l=
 F(\lambda[4l+2B+4l\eta B])-F(\lambda[4l+C+4l\eta C]).
$$
With a positive internal contact measure $dw(l)$ define the two slope residuals of [Section 1](../2026-12-20-multistability/many.md)
$$
 U=d_A-b_A+\int x_l\Delta_l\,dw,\qquad
 V=d_B-b_B-\int (x_l-1)\Delta_l\,dw .
$$
Replace the second residual by
$$
 W=(V+U/2)/\eta=\tfrac34-C-B/2-2\int l\Delta_l\,dw .        \tag{2}
$$
The right hand side is regular at $\eta=0$. The slope coordinates required by (1) at pinned intercepts are
$$
 B_j(\eta)=-\frac{4y_j+q_j}{2+\eta(4y_j+q_j)},\qquad
 C_j(\eta)=-\frac{4y_j-q_j}{1+\eta(4y_j-q_j)}.                    \tag{3}
$$
Indeed $\mu_i=E_0+sN(r_i-a_i^*/b_i-2)$.

First let $\eta=0$, $q_j=1$ and formally use the entire line with constant density $dw=5\,dl$. For **every** real $y$, set $B=-(4y+1)/2$ and $C=1-4y$. Then $\Delta_l$ is even about $y$ with Lebesgue integral $1/2$ and first moment $y/2$. The integral follows by writing the difference of the translates as an integral of $-F'$ and using $F(-\infty)-F(\infty)=1$. Consequently $U=W=0$ all along this line. Differentiation in $y$ gives $U_B+2U_C=W_B+2W_C=0$. All relevant integrands and their derivatives decay exponentially at both ends for fixed parameters.

## 2. Independent control of the weak direction

At $\eta=0$ impose four scalar conditions at each of the $m$ targets (3)
$$
              U=0,\quad W=0,\quad U_B+2U_C=0,\quad
              W_B+2W_C=\sigma_j .                                \tag{4}
$$
Choose small $\sigma_j<0$ for sinks and small $\sigma_j>0$ for saddles. These conditions are affine in $dw$. At $q_j=1$ and $\sigma_j=0$ the constant density satisfies them.

The $4m$ weight coefficients in (4) are linearly independent functions of $l$ at these initial parameters. For target $j$ they are, up to nonzero factors,
$$
 \Delta_l,\qquad l\Delta_l,\qquad D_l,\qquad lD_l,
 \quad D_l=g(\lambda[4l+2B_j(0)])-g(\lambda[4l+C_j(0)]),
 \qquad g=F(1-F).
$$
Indeed with $z=e^{-4\lambda l}$ each Fermi value is $uz/(1+uz)$ and its corresponding $g$ is $uz/(1+uz)^2$, with $2m$ distinct positive parameters $u=e^{\lambda(4y_j\pm1)}$. A dependence has the form $R(z)+lQ(z)=0$ for rational $R,Q$. If $Q$ were nonzero, the rational function $-R/Q$ would equal $l$ as $z=e^{-4\lambda l}\downarrow0$, which is impossible since it is bounded at zero or grows at least exponentially in $l$. Thus $Q=R=0$. At the distinct poles the double and then the simple principal coefficients force all coefficients of the dependence to vanish.

Choose $4m$ sample points with independent columns of these weight coefficients. Small disjoint bounded intervals around them still give independent integrated columns. Truncate the constant density to $[-L,L]$ containing these intervals and restore (4) with $\sigma_j=0$ by adding a constant to the density on each chosen interval. The corrections tend to zero as $L\to\infty$ by exponential tail decay. Fix a large finite $L$. We may now choose the signed $\sigma_j$ sufficiently small and the $q_j$ sufficiently close to 1, solving the same linear equations, since the integrated matrix remains invertible. This gives a strictly positive piecewise constant density on the compact interval satisfying all of (4).

### Finite support with independent columns

Let $d=4m$, let $v(l)\in\mathbb R^d$ be the resulting column function and let $b=\int v\,dw$ be the desired vector of moments, which is nonzero by the first equation. There exist **exactly $d$ distinct points with independent columns and positive weights** giving $b$.

To see this, approximate the integral by finite positive sums on the subintervals of constant density. For a sufficiently fine sum, adjust the densities on the same $d$ chosen intervals to restore $b$ exactly, using the invertible approximating matrix. The adjustment tends to zero as the mesh shrinks. The resulting finite positive representation has full column span. Small perturbations of the sample points preserve such a representation by solving for the weights of $d$ independent columns.

Choose those perturbations so $b$ lies in the span of no $d-1$ of the resulting columns. For any prescribed $d-1$ indices the determinant obtained by adjoining $b$ is a real analytic function of the points that is not identically zero, since the curve spans $\mathbb R^d$ and $b\ne0$. The finitely many zero sets can therefore be avoided simultaneously. Finally, while more than $d$ weights are positive, subtract a multiple of a linear dependence, reversing its sign if necessary, until some weight vanishes and none are negative. The representation cannot reduce below $d$, and the surviving $d$ columns must be independent. This proves the assertion.

## 3. Continuing the exact chemical potentials

At the finite targets and $\eta=0$, $U_C>0$ from the Fermi derivative and positive support. By (4)
$$
              \det D_{B,C}(U,W)=-U_C\sigma_j .
$$
For sufficiently small $\eta>0$ impose $U=W=0$ at the precise targets (3) by varying $2m$ of the internal weights. The coefficient rows for these equations have full rank at zero by the independent-column construction. Choose an invertible minor and keep the other weights fixed. All changes are $O(\eta)$, preserving positivity. All sample points now have $x_l>1$.

From (2),
$$
 \det D_{b_A,b_B}(U,V)=\eta^{-1}\det D_{B,C}(U,W).
$$
At each indicated zero, with $d_*=U_C>0$ evaluated at its $\eta=0$ limit, (4) gives
$$
 -D_{b_A,b_B}(U,V)=
 \frac{d_*}\eta
 \begin{pmatrix}
 2&-1\\ -1&1/2
 \end{pmatrix}+O(1).
$$
At a sink the determinant grows as a positive constant times $1/\eta$ while the antisymmetric part stays bounded. For a real two-by-two matrix, symmetrization subtracts the square of half the difference of its off-diagonal entries from its determinant. Hence the symmetric part here is positive definite. At a saddle the determinant is negative.

At the pinning energies $r_i$ the lead occupations strictly bracket $F(Na_i^*)$. At unequal temperatures the differences of logits divided by $N$ have nonzero limits with opposite signs since $T_C<s<T_H$. At equal temperatures the unscaled lead logits differ from $Na_i^*$ by the opposite-sign constants $(E_0-\mu_H)/s$ and $(E_0-\mu_C)/s$.

As in [Section 3](../2026-12-20-multistability/many.md), use external masses $1/(2h^2 N g(Na_i^*))$ at each $r_i\pm h$, split between the leads to produce effective occupations $F(N[a_i^*\pm d_i h])$. To maintain (1) exactly as $h$ becomes positive, write $\nu_{i,j}$ for the desired physical chemical potentials in (1) and constrain the slopes at state $j$ by its intercepts $a_{i,j}$ through
$$
        b_{i,j}=-a_{i,j}/[2-r_i+(\nu_{i,j}-E_0)/(sN)].              \tag{5}
$$
For fixed sufficiently small $\eta$ solve all $4m$ balance equations simultaneously, using the $2m$ intercepts and the same $2m$ adjustable internal weights. Scale the particle rows by $h^2$ as in Section 3. At $h=0$ their Jacobian in the intercepts is $-I$ and their weight block vanishes, even after (5). The first-moment rows have invertible weight block by the selected minor, since replacing $W$ by $V$ is invertible for $\eta>0$. Thus the implicit function theorem gives common positive weights and exact equilibria satisfying (1) at small $h>0$.

For stability the device weights are held fixed and the state variables are free. The negative unscaled Jacobian has intercept block $h^{-2}(I+o(1))$, bounded off-diagonal blocks and slope block tending to the negative slope Jacobian above. The Schur complement and congruence argument of Section 3 gives the positive definite symmetric part at sinks. The two slow eigenvalues at each saddle have opposite signs by [Section 6](../2026-12-20-multistability/many.md), with the two fast directions stable. The $h$-dependent weights converge to the positive weights already chosen, so the same block limits apply.

Finally take $h$ sufficiently small and replace masses by disjoint short swap intervals using [Section 4](../2026-12-20-multistability/many.md). After division by the common interval multiplier $\epsilon$, the averages extend smoothly through $\epsilon=0$ in all variables, including the adjustable widths. The simultaneous constrained Jacobian stays invertible at the chosen $h$ by continuity. Apply the implicit function theorem once more to keep (1) exact. Every strict stability conclusion persists. There are $4m$ internal intervals and eight external intervals. The temperatures $s/b_{i,j}$ can be kept arbitrarily close to $s$ by the successive choices of $\eta,h,\epsilon$.

## 4. Current separation

Before the final parameter choices let $h\to0$ in the point-mass hot current identity of [Section 5](../2026-12-20-multistability/many.md), with $\eta$ fixed. Write $p_i,p'_i$ for the value and derivative at $r_i$ of
$$
 p_i(x)=\frac{F(N[a_i^*+d_i(x-r_i)])-f_C(x)}{f_H(x)-f_C(x)} .
$$
At the slope roots $\int x_l\Delta_l\,dw=b_A-d_A$ and $\int(x_l-1)\Delta_l\,dw=d_B-b_B$. Hence the difference of the limiting state-dependent currents of any two selected roots, using $\delta$ for differences between their coordinates, is exactly
$$
 (p_A-p_B)(\delta b_A+\delta b_B)+p'_A\delta b_A+p'_B\delta b_B .     \tag{6}
$$
Here the weights are common to all states for each $h$. Their continuous adjustment does not affect the identity or its limit.

At unequal temperatures put $u=s/T_H<1$. The vacancy estimates of [Section 5](../2026-12-20-multistability/many.md) apply with fixed chemical potentials, giving $p_A/p_B\to0$ and $p'_i/(Np_i)=d_i-u+o(1)$ as $\eta\downarrow0$. Indeed at $r_i$ the cold vacancy is exponentially smaller than the effective one, which is exponentially smaller than the hot one. The logarithms of the ratios $p_i$ are $-(1-u)N(2-r_i)+O(1)$. Thus (6) divided by $p_B$ tends to $\lambda(7/2-u)\delta C(0)$, nonzero by (3).

At equal temperatures put $D=e^{(E_0-\mu_H)/s}-e^{(E_0-\mu_C)/s}>0$. In vacancy form the denominator of $p_i$ up to sign is asymptotic to $D e^{Na_i^*}$ at the pin, with logarithmic derivative $N(1+o(1))$. Both lead logits have derivative $N$ and the effective logit derivative is $Nd_i$. Differentiation therefore gives $p'_i/N=(d_i-1)/D+o(1)$. Thus (6) tends to
$$
             \frac{5\lambda}{2D}\,\delta(C(0)-2B(0))
             =\frac{5\lambda}{D}\,\delta q .
$$
This is nonzero and its sign follows the order of the offsets.

All separations thus hold for sufficiently small $\eta$, then sufficiently small $h$ and finally sufficiently small $\epsilon$ after current normalization. Without a direct band all indicated hot particle currents are negative because $f_H<f_i$ at the external contacts. At unequal temperatures the hot heat inputs are positive there since $E<\mu_H$. As in Section 5, a single adjustable direct band strictly above the lead logit crossing and $\mu_H$ can offset any desired number of these ordered negative currents while increasing the heat input. This proves the theorem.

For the lower interval count under neighborhood constraints, take $m=n$ sinks. Before choosing $h$, at fixed $\eta$ use [Section 6](../2026-12-20-multistability/many.md). Both slopes are strictly ordered in the same direction by (3), all $x_l>1$, and every slope determinant is positive. Thus an arbitrarily small constant change of $d_B$, holding the internal weights fixed, preserves the $n$ sinks and supplies $n-1$ regular saddles between them. Their coordinates stay between the extremes, ensuring the same common neighborhood bounds. Continue with fixed masses through $h$ and $\epsilon$ as in Sections 3 and 4 of that proof, without constraints (5). The strict power separations of the sinks persist. In this last variant only, the positions in (1) are approximated rather than imposed exactly.

## 5. Independent local adjustment of all states, powers and heats

**Corollary.** With at most $6m+8$ probe intervals, the device realizing (1) can in addition be made locally adjustable in all $6m$ observables
$$
           (\mu_A,T_A,\mu_B,T_B,P,Q_H)_j,\qquad 1\le j\le m .
$$
Specifically, after choosing the base device, every sufficiently small simultaneous perturbation of these data is attained by a nearby device with the same band labels and ordering. This includes independent changes in the $2m$ power and heat values while keeping both probe states fixed in all $m$ equilibria. Stability types persist. The optional direct interval may be kept fixed. The size of the open neighborhood is not uniform.

Start with the finite device proved above. The $2m$ adjustable internal widths from Section 3 give an invertible derivative for the $2m$ particle and energy balances at $A$, with **all states fixed**. Indeed at the point-mass stage with pinned intercepts their derivative on the two slope rows per state is invertible. For internal weights these rows integrate $x\Delta$ and $-(x-1)\Delta$, an invertible recombination of the $A$ currents in moments $1,E$. The rank persists through small $h$ and $\epsilon$ by continuity after the common normalization.

For each of the contact types $HA$ and $BC$, add $m$ disjoint intervals in a spare open energy range, using distinct centers. We show how to choose the centers. For a lead $J$ and the corresponding probe $i$ in one of these types, put
$$
        v(E)=\big((1,E)[f_{i,j}(E)-f_J(E)]\big)_{j=1}^m
                \in\mathbb R^{2m}.
$$
Here $f_{i,j}$ is the physical Fermi profile of probe $i$ at state $j$. The curve spans $\mathbb R^{2m}$ on every open interval. In a putative linear dependence, the coefficient of each $f_{i,j}$ is an affine polynomial in $E$. By analytic continuation the dependence holds meromorphically. Each such Fermi function has infinitely many simple poles with real part $\mu_{i,j}$, shared with none of the other functions in that dependence by (1) and the interior conditions. The polynomial vanishes at all these poles and thus vanishes identically.

Choose $m$ centers $u$ so the $2m$ columns $v(u),v'(u)$ are independent. Inductively project to the quotient by the columns already chosen. If the quotient has dimension at least two, the projected curve and derivative are independent somewhere in any spare open interval. Otherwise, wherever one component is nonzero, all component ratios to it are constant locally. Analyticity would force the projected span to have dimension at most one. This proves the selection rule.

Give all added intervals a common small positive width $t$. The constrained implicit function argument in Section 3 still applies, with $t$ as a new parameter starting at zero. Adjust the original internal widths and the intercepts to preserve the exact chemical potentials (1). All prior strict conditions persist. At each such $t$ the derivatives of the integrated moments with respect to the two endpoints of an added interval are, up to signs, the values at those endpoints. Taking their difference divided by $t$ and keeping one of the two columns gives the two limiting columns $v'(u),v(u)$ as $t\downarrow0$, since the adjusted states converge. Thus each family of added intervals controls its $2m$ moment rows at fixed states with full rank.

Use the following row order for the simultaneous equations, taking all $m$ states in each group. First impose hot power and heat, then the two $A$ balances, then the two $B$ balances. Use as variables the $2m$ endpoints of the added $HA$ intervals, the $2m$ adjustable internal widths, and the $2m$ endpoints of the added $BC$ intervals, in that order. At fixed states the resulting derivative is block lower triangular with invertible diagonal blocks. Power and heat are an invertible recombination of the two hot currents in moments $1,E$ since the bias is nonzero. The implicit function theorem now lets all state coordinates and all prescribed hot outputs vary independently. Keep the changes sufficiently small to retain strict disjointness of the new intervals, positivity of widths, and the strict stability conclusions. This proves the corollary.

## 6. One prescribed resonance, arbitrarily weak transmission

**Rational corollary.** Prescribe any lower half-plane point and $0<\alpha<1$. There exists $\kappa_0>0$ such that for every fixed $0<\kappa<\kappa_0$, all the nearby data in a sufficiently small open neighborhood in Section 5 can also be realized by symmetric rational inner amplitudes using only repetitions of the prescribed pole, with the following conventions.

* All probe temperatures and chemical potentials are realized exactly. Every prescribed power and heat is multiplied by $\kappa$, exactly. All indicated equilibrium types are retained.
* At every real energy and every port, the total probability of transmission to other ports is less than $\alpha$.

The multiplicity at the pole can be large. For the same exact-data conclusion with $\kappa=1$ omit the weak transmission bound.

Here is a proof. Use the [prescribed-pole gates](../2026-12-19-prescribed/one.md) of Section 4 there, directly on the movable interval indicators of Section 5 above. There are at most six gates, one per unordered pair. Choose the half-angle $0<\phi\le\pi/4$ by $\sin^2(2\phi)=\kappa$. In the notation of that construction $F$ is a convolved indicator with values in $[0,1]$. The coefficients are
$$
 a_0=1-(1-\cos\phi)F,\qquad b_0=F\sin\phi,\qquad
 c_0^2+d_0^2=2(1-\cos\phi)F(1-F).
$$
Use the same spectral completion and common phase in each gate, and form $S=UU^{\mathsf T}$ from their product $U$. This gives symmetric rational inner amplitudes with poles only at the prescribed point. After stripping each scalar phase the gate differs from identity in operator norm by at most $\sqrt{2(1-\cos\phi)}\le\phi$, since its Hermitian part on the active pair is $a_0 I$. The product and transpose thus differ from identity up to phase by at most $12\phi$. The total probability outside any diagonal entry is at most $144\phi^2$. Choose $\kappa_0$ accordingly.

For sharp indicators the gates at each energy have at most one active pair, giving the identity or the corresponding rotation through angle $2\phi$, up to phases. All currents and fixed-device state derivatives are therefore scaled by $\kappa$ compared to the interval design. As the smoothing order grows, the actual currents and state derivatives converge to these values uniformly on compact small control and state neighborhoods. Indeed the integral in the circle coordinate of the square root of each indicator error tends uniformly to zero by the cited kernel bound, since the number of jumps is bounded. Each phase-stripped amplitude error is bounded by a constant times this square root. Occupation differences and state derivatives with the energy factors and change of measure are uniformly bounded by exponential tail decay. At fixed smoothing order all moments depend continuously on the interval endpoints, by the cited factorization with strictly positive completed polynomials for every nonconstant gate. Gates with empty support are omitted.

For fixed $\kappa>0$ divide the current equations by $\kappa$. At specified nearby states use the $6m$ interval controls in Section 5 and take as local coordinates the ideal errors in the four balances, power and heat at all states. The ideal zero is interior by the invertible derivative there. On a small closed ball in these coordinates the rational errors are $z+e(z)$, with $e$ continuous and uniformly tending to zero. Brouwer applied to $-e$ gives exact data for sufficiently large smoothing order. A common ball and order suffice on a smaller compact neighborhood by the implicit function theorem and uniform convergence. The fixed-device state derivatives are close after the same positive normalization. All strict stability and saddle conditions therefore persist.

## 7. A linear bound with simple poles

An alternative rational realization uses **at most $4m+4$ simple determinant poles**, plus one optional direct pole. It satisfies (1) and all equilibrium, power separation and sign conclusions of the theorem, with arbitrarily weak uniform transmission as in Section 6. With at most $6m+4$ simple poles plus the optional pole one can again realize an open set of the $6m$ observables independently. The power and heat scale of that open set may be very small.

Use the point masses of Section 3 after fixing $h$, before the passage to intervals. Apply [the weak-coupling construction](../2026-12-20-multistability/poles.md), Sections 2 and 3 there. To recall it, for $0<d<\alpha/8$ put $b=(1+d)/2$. A row $X$ at a two-port contact with weight $w$ has entries $bw/d,bw$ at its two ports. At a shared external center with lead weights $p,q$ use entries $b(p+q)/d,bp,bq$ at its probe and the two leads. Other entries are zero. In the point-mass limit this adds a direct contact of weight $dpq/(p+q)$ at each external center. The probe equations are unchanged. Each additional direct contact shifts hot currents equally at every state and makes the uncorrected hot particle current more negative, since $f_H<f_C$ there. At unequal temperatures it also increases hot heat. Choose one optional compensating contact above the lead crossing and above $\mu_H$ as in the cited proof. Use a distinct center for every row.

For centers $z_r$ and small scale $\delta>0$, take
$$
 V_{ri}=\sqrt{\delta X_{ri}/(2\pi)},\qquad
 S(z)=I-2i V^\top(zI-\operatorname{diag}(z_r)+iVV^\top)^{-1}V .
$$
This has one simple lower determinant pole per row and satisfies the desired uniform leakage bound. Dividing currents and their state derivatives by $\delta$ gives convergence to the indicated point model. These facts hold uniformly in small compact neighborhoods of all positive weights, distinct centers and states used here. Indeed center separation, nonzero row sums and temperature lower bounds remain strict and the constants in the isolated-row estimates of the cited proof can be chosen uniformly. The approximation is continuous in the controls for each sufficiently small $\delta>0$.

For exact (1) use the constrained local coordinates from Section 3 at fixed $h$, varying the intercepts subject to (5) and the $2m$ internal weights. The coordinates are the $4m$ ideal point-balance errors, invertible by the constrained derivative there. The same Brouwer argument as in Section 6, now with the $\delta$ normalization, gives exact zeros with (1). Stability and power conditions persist by uniform convergence. This uses $4m$ internal rows, four shared external rows and at most one direct row.

For the open set of data, first augment the point model by $m$ additional $HA$ and $m$ additional $BC$ contacts. Use the centers of Section 5 selected for the present point states and common small weight $t>0$. The same constrained implicit function argument keeps (1) exact before rational approximation. With states fixed, the columns obtained by varying each weight and center are, up to the port sign, $v(u)$ and $t v'(u)$ at the adjusted states. They have full joint rank for small positive $t$ by the selection proof after dividing the second columns by $t$. The lower triangular argument of Section 5 thus applies to the point model. The extra direct weights at shared external centers are fixed throughout this last adjustment. Use the same $6m$ control coordinates and Brouwer correction as in Section 6. For fixed sufficiently small $\delta>0$ this realizes all nearby data, multiplying every power and heat by $\delta$. The result is an open set since this last scaling is invertible.

## 8. Why linear resources are necessary for local adjustment

Fix the leads. Suppose the $6m$ observables of Section 5 range over a nonempty open set, with all indicated probe equilibria regular. Then a uniform budget of $b$ disjoint swap intervals must satisfy $2b\ge6m$. In the symmetric rational inner class a uniform budget of determinant degree $D$ must satisfy
$$
                          5D+10\ge6m .
$$
Thus the orders in Sections 5 and 7 are sharp for this local adjustment problem. These lower bounds do not address the number of equilibria alone.

For intervals, the endpoints give at most $2b$ real parameters. There are finitely many discrete choices of port labels and any infinite endpoints may be held fixed. The currents are smooth in the remaining parameters and states, using the interval integrals even at touching endpoints.

For symmetric rational inner amplitudes choose a scalar phase from a countable dense set so that the phase-adjusted $S$ has no eigenvalue $-1$ at infinity. This does not affect probabilities. The same exclusion holds in the open upper half-plane, since otherwise a unit vector $v$ with $S(z)v=-v$ there would force $v^*S v=-1$ identically by contractivity and the maximum principle. The Cayley transform
$$
              K=i(I-S)(I+S)^{-1}
$$
is symmetric, has nonnegative imaginary part as a matrix above the line, is real symmetric on the regular real axis and is finite at infinity. Thus
$$
             K(z)=K_0+\sum_j \frac{X_jX_j^{\mathsf T}}{t_j-z}
$$
with distinct real $t_j$, real symmetric $K_0$ and real full-column-rank matrices $X_j$ of size $4\times r_j$. Indeed reflection locates all poles on the real line. For any real vector the scalar quadratic form cannot have a pole of order at least two, since its leading imaginary part would change sign on a small upper semicircle. The allowed sign of every simple pole gives the stated positive semidefinite coefficient.

The determinant degree is exactly $\sum_j r_j$. In $\det(iI+K)$ the pole at $t_j$ has order $r_j$ by splitting off the range of $X_j$. On its orthogonal complement the regular block at $t_j$ is $iI$ plus a real symmetric matrix, hence invertible. The determinant is nonzero at infinity and has no zeros on or above the line by its positive definite imaginary matrix part. All its $\sum_j r_j$ zeros with multiplicity are therefore strictly below the line. The numerator $\det(iI-K)$ has reflected zeros, so no cancellation occurs in $\det S=\det(iI-K)/\det(iI+K)$.

Consequently each rank pattern needs at most $10+\sum_j(1+4r_j)\le10+5D$ real parameters. The entries of $S=2i(iI+K)^{-1}-I$ are smooth in these parameters on the compactified real line. Indeed multiplication of the determinant and adjugate by $\prod_j(t_j-z)^{r_j}$ clears denominators, since no minor has higher pole order, and the cleared determinant has no real zero and nonvanishing leading coefficient. Exponential Fermi tails now give smooth dependence of all moment integrals.

In either model regularity and the implicit function theorem express the chosen equilibria and their outputs locally as smooth functions of the device parameters. Countably many such charts suffice by second countability in the joint parameter and state spaces. If the parameter count were less than $6m$, each image would have zero $6m$-dimensional measure by local Lipschitz continuity, as would their countable union. This proves the bounds.
