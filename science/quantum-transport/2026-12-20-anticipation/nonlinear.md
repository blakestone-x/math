# A pulse, a runaway and an anticipatory thermometer

## 1. A nonlinear obstruction with one floating reservoir

Use the [coherent thermal source and instantaneous local fluxes](../2026-12-20-response/thermal_clock.md). Take one floating probe, any finite number of leads, and a constant unitary scattering matrix. The probe has positive flat storage density $N$ and couples to at least one lead. Each lead has a fixed positive temperature and a smooth bounded voltage history. Use the same thermal spectrum $G$ on all channels, either exact Fermi or the finite sine-window variant. Write
$$
 c=\pi^2/3,\qquad v=\int y^2(-G'(y))\,dy,\qquad a=1/(48\pi^2).
$$
For exact Fermi data $v=c$. Call a state history confined if potential is bounded and temperature stays between two strictly positive finite constants.

**Proposed theorem.**

* For each initial time and initial probe potential and temperature there is exactly one initial temperature derivative giving a confined future. A larger derivative leads to infinite temperature in finite time. A smaller derivative leads to zero temperature at least exponentially fast as time tends to infinity.
* For a prescribed whole-line drive there is exactly one confined whole-line response. It depends on future data. In particular, couple the probe by a full swap to a unit-temperature lead, initially at zero potential. Apply any nonzero smooth voltage pulse of compact support after time zero. **The confined response already has temperature strictly above one at every negative time.**
* If instead the probe is unperturbed before the pulse, its temperature drops below one and tends to zero. This occurs however small the nonzero voltage pulse. The equations on every finite smooth positive-temperature segment are causal. Choosing the exceptional confined solution introduces the anticipation.

This conflict concerns the continuum model with no high-frequency cutoff, instantaneous local flux measurements and unmodified inventory equations. It gives no evidence that a physical thermometer anticipates a signal.

## 2. Exact fluxes and the state equation

The incident particle and energy fluxes relative to the fixed zero-temperature sea are
$$
        \mu,\qquad \frac{\mu^2+v T^2}{2}-a\,\{u,t\},\qquad
        u'=T,\quad
        \{u,t\}=\frac{T''}T-\frac32\left(\frac{T'}T\right)^2 .
$$
The temperature term with a Schwarzian derivative for the Fermi profile is known. See the [comparison to prior work](../2026-12-20-response/thermal-prior.md), especially Portugal, Tuovinen and Flindt, Eq. (30). For clarity, in the two time arguments $t\pm r/2$ the incident kernel, after omitting the common diagonal delta function, is
$$
 i\sqrt{T_+ T_-}\exp\left(-2\pi i\int_{t-r/2}^{t+r/2}\mu\right)
   \left[\frac1{2\pi (u_+-u_-)}-\pi v(u_+-u_-)+o(r)\right].
$$
This uses the Fourier transform expansion of the even density $-G'$ at zero. The square root divided by the thermal-time difference is
$r^{-1}(1+r^2\{u,t\}/12+o(r^2))$ by Taylor expansion. Subtract $i/(2\pi r)$ and take the constant term and $i/(2\pi)$ times the linear coefficient. This gives the stated fluxes. The calculation is local. Each smooth positive segment on a compact time interval can be extended as part of a smooth history bounded away from zero. With a constant scatterer the resulting local formulas are independent of the extension.

Let $d_j$ be the total incoming transmission to the probe from lead $j$ (sum of squared moduli), $d=\sum d_j>0$ and $\pi_j=d_j/d$. By unitarity the net outgoing probe flux is $d$ times its incident pair of moments minus $d$ times the weighted mean of the lead moments. Denote lead potentials and temperatures by $V_j,T_j$. The particle balance is
$$
      \mu'=\frac dN\left(\sum_j\pi_j V_j-\mu\right).
$$
It determines a bounded future for any initial potential. On the whole line it has exactly one bounded solution, the causal exponential average from the infinite past. Subtracting $\mu$ times the particle balance from the energy balance gives
$$
   \frac{Nc}d TT'=\frac v2(F(t)-T^2)+a\{u,t\},\qquad
   F(t)=\sum_j\pi_j\left[T_j^2+\frac{(\mu-V_j)^2}{v}\right].
$$
In particular $F$ is bounded above and bounded below by a positive constant. Put
$$
   z=T^{-1/2},\qquad A=\frac{Nc}{ad},\qquad B=\frac v{4a}.
$$
The identity $\{u,t\}=-2z''/z$ gives
$$
      z''=A z^{-4}z'+B(F z-z^{-3}).                         \tag{1}
$$
Use $w=z'+A/(3z^3)$. The system becomes
$$
     z'=w-A/(3z^3),\qquad w'=B(F z-z^{-3}).                \tag{2}
$$
It has a unique local solution for every $z>0,w\in\mathbb R$, once the particle history is fixed. In particular an initial temperature and potential alone leave one more datum unspecified.

## 3. Forward alternatives

Fix the particle solution. Write $0<f_-\le F\le f_+$. The results below only need continuous $F$ with these bounds. Choose constants
$$
        0<l<f_+^{-1/4}\le f_-^{-1/4}<h
$$
strictly enclosing the initial $z$. A first contact with $h$ from inside has $z'\ge0$ and is followed by strict increase, since for $z\ge h,z'\ge0$
$$
          z''\ge B(f_--h^{-4})z.
$$
A contact with $l$ similarly gives strict decrease, since for $z\le l,z'\le0$
$$
          z''\le -B(1-f_+l^4)z^{-3}.
$$
In either case the crossing is transverse. A zero first derivative at first contact would put the preceding points strictly outside by the same inequalities at contact.

After an upper exit, the system has at most linear growth in $(z,z')$, hence the solution is global forward, and scalar comparison with a hyperbolic cosine gives at least exponential growth of $z$. After a lower exit, the solution reaches zero at a finite endpoint $t_*$ by the negative acceleration bound. No earlier singularity can occur away from zero, by the same linear growth estimate on each region bounded away from zero.

The leading term for runaway heating is universal.
$$
        T(t)\sim \sqrt{\frac3{4A}}\ (t_*-t)^{-1/2}.              \tag{3}
$$
Indeed $w$ decreases after lower exit, so $-z'\ge A/(6z^3)$ once $z$ is small enough. Thus $|dw/dz|=|w'/z'|$ stays bounded there. The resulting finite limit of $w$ implies $(z^4)'=4z^3 w-4A/3\to-4A/3$, proving (3).

With initial $z$ fixed, the sets of initial derivatives yielding these two exits are open by continuous dependence and transversality. Each is nonempty. While $l\le z\le h$ we have a uniform bound on $|w'|$ and on $|z'-w|$, so sufficiently large positive or negative $w$ initially forces the respective exit within unit time. The two open sets cannot cover the real line. Every remaining solution stays confined and extends globally forward. For a confined solution $w$ is bounded, since $w'$ is bounded and averaging $z'=w-A/(3z^3)$ over the next unit of time bounds the mean of $w$.

Subtract (2) for two solutions with the same drive. Their differences $x=z_1-z_2,y=w_1-w_2$ obey
$$
             x'=\alpha(t)x+y,\qquad y'=\beta(t)x,\qquad
           \alpha>0,\quad \beta\ge B f_->0 .                   \tag{4}
$$
These are the ordinary divided differences in (2), with continuous extensions. The positive quadrant is invariant and its nonzero vectors become strictly positive. Starting with the same $z$ and larger $w$, the difference in $z$ grows at least as the solution with $\alpha=0,\beta=B f_-$ from the same difference. This follows by integration or comparison of cooperative systems. Thus at most one derivative yields confinement. All larger $z'$ give the upper exit, all smaller ones the lower. Returning to the variable $T$ reverses these inequalities.

## 4. The whole-line response

Select the bounded particle solution. For each integer $k>0$ start a forward confined solution at $-k$ from a fixed $z$ in $[f_+^{-1/4}, f_-^{-1/4}]$. By the exit test, all such solutions stay in this same closed interval by letting $l,h$ approach its endpoints. The bounds on $w,w'$ are uniform. Compactness and diagonal extraction on bounded intervals give a confined whole-line solution of (2).

To prove uniqueness, compare any two such solutions, now using their own common positive compact bounds. In (4) both coefficients are bounded, say $\alpha\le M$. If their difference is nonzero somewhere and its two coordinates have the same weak sign, change the overall sign if needed and apply the forward argument. For opposite signs, run time backwards and change the sign of the second coordinate. After an overall sign choice the resulting positive vector evolves by a matrix bounded below entrywise by
$$
                     \begin{pmatrix}-M&1\\B f_-&0\end{pmatrix}.
$$
This matrix has a positive eigenvalue and positive left eigenvector. The scalar product with that vector must grow at least exponentially, impossible by boundedness. This proves uniqueness. A periodic drive therefore has a unique confined whole-line response, itself periodic.

We record a comparison for different prescribed forces. If $F_1\ge F_2$ throughout the line then the corresponding confined profiles satisfy $z_1\le z_2$ everywhere. In fact their differences solve (4) with an additional source $B(F_1-F_2)z_2\ge0$ in $y'$ and $\beta$ computed with $F_1$. If $x>0$ anywhere, either $y\ge0$ there and the forward comparison gives a contradiction, or $y<0$ and the backward comparison gives one. In the latter comparison the source remains nonnegative after both sign changes of time and second coordinate.

If the two continuous forces are not identical, the comparison is strict everywhere. At a contact $x=0$ we would have $x'=0$, hence $y=0$. A strictly positive source on any future subinterval would force positive $x$ by forward comparison. A strictly positive source on any past subinterval would do the same by backward comparison.

## 5. Opposite responses to one voltage pulse

For the stated swap and pulse we have
$$
                         F=1+(\mu-V)^2/v .
$$
In both histories considered the particle solution is the bounded whole-line one, equal to zero before the pulse. The force cannot be identically one, since $\mu=V$ would give $\mu'=0$ and hence $V=0$. Comparison with the constant solution $z=1$ for force one proves $z<1$ for the confined response. Thus $T>1$ at every finite time, including the entire pre-pulse interval. As $t\to\pm\infty$ the confined temperature tends to one. Indeed shifts tending either way have subsequences converging on compact intervals by the uniform bounds, and every limit is a confined solution for force one since $\mu$ decays exponentially after the pulse. Uniqueness identifies the limit.

Starting instead from the unperturbed past, (2) gives $z\ge1$ and $w\ge A/3$ by forward comparison with the constant state. Once any positive source interval has occurred we have $z>1,z'>0$. Equation (1) makes $z''>0$, so $z$ grows without bound, with no finite-time singularity. The forward exit argument gives the asserted convergence of temperature to zero. The calculation only uses finite-time restrictions, with no change of variables across a limiting zero temperature.

There is another form of the conflict if only the initial potential and temperature, without their prior history, are available. Fix $z(0)=1$ and $\mu(0)=0$. For a future without the pulse, the unique confined choice has $z'(0)=0$. For a nonzero pulse the unique confined choice needs $z'(0)<0$ by Section 3. Thus even a rule that selects a derivative at initialization from the present state and past inputs alone cannot ensure confinement for both possible futures.

All calculations are in the prescribed coherent preparation and local measurement model. A finite spectral cutoff, finite-time measurement, or additional response of the injected state changes the question. Passing a periodic entropy inequality does not establish that this feedback law describes a physical bath.
