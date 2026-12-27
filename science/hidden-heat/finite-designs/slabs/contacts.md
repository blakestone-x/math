# Identical summed current despite finite contact resistance

**27 December 2026 · Supplement to [Six pieces](README.md).** Exact equality persists with nonzero thermal resistance at every join and at both baths for the following contact law. Separate errors can also be bounded.

## A coating attached to each piece

Use the nominal six pieces in the first example without merging identical neighbors. Put $\tau=3/50$. Give **each face** of a piece labeled $p$ a massless, source-free contact of resistance per area

$$
 R_p=\frac{\rho\tau}{2p},\qquad \rho\ge 0 .
$$

The two face resistances together are $\rho$ times the piece's bulk resistance. Touching faces of neighbors add in series. Each outer face has one contact to its bath. Use the same $\rho$ for all pieces and both arrangements. Baths have identical prescribed temperatures. Keep the source uniform in the bulk.

**Result.** The summed current, total heat content and entire Dirichlet characteristic function still agree between samples. At unit steady heating and zero bath temperatures their peak rises are exactly

$$
 M_P(\rho)=0.016776+0.017208\rho,\qquad
 M_Q(\rho)=0.015048+0.015336\rho.
$$

Their ratio increases from $233/209$ toward $239/213$. The left shares of total steady outward current stay at $67/250$ and $103/250$. One separate left reading distinguishes the two even if the common coating parameter is unknown.

### Transfer proof

A massless contact passes the flux unchanged and the temperature from left to right increases by $R_p kU'$. In the state convention of the main proof its matrix is

$$
 J_p=\begin{pmatrix}1&\rho\tau\sqrt s/(2p)\\0&1\end{pmatrix}.
$$

The coated transfer $J_p M_p J_p$ has diagonal entries $c+\lambda h$, upper right $(h+2\lambda c+\lambda^2 h)/p$, and lower left $ph$, where $\lambda=\rho\tau\sqrt s/2$. The letters $c,h$ denote the original hyperbolic functions. This has precisely the common matrix form from Section 3 of the main proof. Its determinant is one and all entries are positive for $s>0$. The identity applies. The constant particular solution $\widehat f/s$ has no jumps and zero flux, so the source reduction is unchanged. Analytic continuation in the unscaled flux state gives the characteristic identity. The contacts store no heat.

### Steady proof

In Section 4 notation the two face increments in $V$ from left to right are $\rho b_i/2$ and $\rho(b_i-1)/2$. The net increment across a coated piece is therefore $(1+\rho)(b_i-1/2)$. The equation determining $J$ is unchanged. The flux changes sign in piece three at $b=3/5$ in $P$ and $b=1/5$ in $Q$. Each jump before that point is nonnegative and every subsequent jump is nonpositive. Including the entering half contact gives

$$
 M(\rho)=(1+\rho)M(0)+\frac{\rho\tau^2}{2}b(1-b).
$$

This gives the stated numbers. [Exact checks](contacts.py) include the transfer algebra and the steady calculation.

## Independent errors, including contact mismatch

For fixed nominal $\rho>0$, keep the log-error budgets $\eta=0.0025$ in thickness and $\zeta=0.005$ in bulk conductivity from Section 6. Allow each positive contact resistance its own log-error at most $\gamma=\eta+\zeta=0.0075$ relative to nominal. The bound can apply to each half separately because the sum then obeys the same bound.

* **Peak separation above 9.2%.** Take the resistance measure $d\mu=dx/a$ in pulled-back coordinates plus contact atoms of mass $R$ at the joins and both bath ends. The two integrals in Section 6 giving the peak use $d\mu$ in place of $dx/a$. This follows by integrating the slope and adding jumps. Both traces are available when taking the supremum. At fixed generation the peak increases with the measure by the same minimization argument. At fixed resistance, comparison in the source follows by testing the difference equation with its negative part, since each jump term has positive conductance. Consequently the peak changes by a factor between $e^{-(\eta+\gamma)}$ and $e^{\eta+\gamma}$. Apply this twice and use the minimum nominal ratio at $\rho=0$.
* **Complex admittance disagreement below 2.2%.** Use piecewise $H^1$ functions with prescribed exterior bath values. Add $\sum [u][v]/R$ to the bilinear form of Section 6, with the jump across each contact including both terminal contacts. All real energy terms are nonnegative for $v=\bar u$. The contact conductances have log-error at most $\gamma$, just like the bound for the bulk diffusion coefficient. The rotated energy estimate and Cauchy–Schwarz argument there apply unchanged at every nonzero frequency.
* **A large separate signal remains.** The starting flux is $j=\int F\,d\mu/\int d\mu$ where $F$ is cumulative generation. The left fraction is $j/F(1)$. Each $F(x)$ lies between $e^{-\eta}$ and $e^\eta$ times nominal and the measure between $e^{-\gamma}$ and $e^\gamma$ times nominal. Thus the fraction has log-error at most $2(\eta+\gamma)=0.02$. It is below 27.4% in $P$ and above 40.3% in $Q$. The threshold 34% separates the two, with over six percentage points of margin on each side.

These statements hold with independent errors in the two samples. They concern a controlled one-dimensional heat equation. General interface laws, extra heat storage, uncertainty in volumetric heat capacity and lateral losses are outside these bounds.
