# Can the bridge effect survive imperfect cooling and manufacturing?

**27 December 2026 · Addendum to the [plate certificate](README.md).** This is a proposed continuum proof with exact arithmetic checks. It concerns the same two samples as the main note, now with three-dimensional heat losses, uncertain conductivity, heating errors and a range of contact conditions.

## 1. Main result

Take the rectangular plate of the main note with thickness one. Each broad face may lose heat to an exterior at zero temperature through an arbitrary nonnegative spatially varying Robin exchange coefficient bounded by $b$. The three narrow edges other than the bottom are insulated. At the bottom use Robin exchange $h$ to a reservoir at zero or the isothermal zero condition.

**With the nominal materials and uniform generation, the peak increases by more than 7.8% for every constant bottom exchange coefficient $h\ge10$, including the isothermal limit, when both broad faces are insulated. Allowing broad-face exchange up to $b=0.005$ still guarantees a peak increase above 1.6%.** The second bound allows different broad-face coefficients between samples. Both claims allow independent bottom exchange fields taking values in the same one of the following seven intervals:

$$
 [10,12],\quad[12,15],\quad[15,20],\quad[20,30],\quad
 [30,50],\quad[50,100],\quad[100,\infty].
$$

In the last interval take bounded measurable exchange fields with no common upper cap, or an isothermal bottom. Thus $h$ need not be spatially constant. Both specimens must use the same interval. This result does not compare a nearly insulated bottom in one specimen against a strongly cooled bottom in the other.

**A manufacturing example.** Fix $h=10$. Allow the conductivity inside the added bridge to take arbitrary values from 192 to 208, the heat source to vary from 0.995 to 1.005 and broad-face exchange to vary from 0 to 0.005. Keep the other materials at their nominal conductivities. The peak still increases by more than 1%. With a bottom held at zero, the corresponding bound is 2.8%.

At the illustrative scale in the main note the thickness is 1 mm, $h=10$ corresponds to $10^4$ W/(m² K) and $b=0.005$ corresponds to 5 W/(m² K). These are specified model inputs. Their suitability for any actual apparatus remains untested.

### Combined uncertainty budgets

Let $\eta$ bound the pointwise fractional generation error from one. It may vary independently throughout either three-dimensional sample. Let $e$ bound pointwise fractional conductivity error from the local nominal value, and allow an **additional** fractional error $d$ in the new bridge alone. Conductivities must be scalar and independent of thickness position, but may vary measurably in the plane, including within any single material region. The interface positions are fixed. Exchange coefficients may vary on the actual three-dimensional surfaces.

All entries in the final three columns are strict lower bounds on the percentage increase in the peak. Within each row the specified errors can occur simultaneously.

| $b$ | $\eta$ | $e$ | $d$ | Same interval | $h=10$ | Isothermal |
|---|---|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 7.8% | 13.9% | 20.5% |
| 0.005 | 0 | 0 | 0 | 1.6% | 7.0% | 15.7% |
| 0.005 | 0.5% | 0 | 0 | 0.6% | 5.9% | 14.5% |
| 0 | 3.5% | 0 | 0 | 0.5% | 6.2% | 12.3% |
| 0 | 0 | 0.1% | 0 | 0.4% | 6.1% | 13.4% |
| 0.003 | 0.5% | 0.025% | 0.5% | 0.6% | 6.1% | 13.2% |
| 0.003 | 0.5% | 0 | 2% | 0.4% | 6.3% | 10.7% |
| 0.005 | 0.5% | 0 | 4% | — | 1.0% | 2.8% |
| 0.002 | 0.5% | 0.1% | 1% | — | 1.2% | 7.6% |

A dash means that the bounding method did not certify a positive margin. The three special cases of fixed bottom exchange, isothermal contact and a shared interval are deliberately separated.

If both samples have identical cooling and the same positive constant generation, and the actual conductivity rises in the bridge while staying unchanged elsewhere, the spatial mean strictly decreases by the energy variational principle. Equality would require the solution to be constant on an open part of the bridge, contradicting the positive source. The table itself does not require identical drives or ordered conductivities outside the bridge, so that mean conclusion need not accompany every row.


## 2. Proof for uncertain planar conductivity

First fix a bottom condition from among the eight endpoints above, impose uniform generation one and insulate the broad faces. The solution is independent of depth by uniqueness. For a nominal two-dimensional material $k$ take the continuous polynomial trial $U$ of the main note at this endpoint. The checks supply bounds on its maximum and a lower bound over the top-left square of side $1/16$ for the modified sample, together with constants

$$
 \|u-U\|_E<\delta,\qquad
 \left(\int k|\nabla U|^2\right)^{1/2}\le D,\qquad
 \left(\int_{\rm bridge} k|\nabla U|^2\right)^{1/2}\le G .
$$

The last quantity is needed only in the modified sample. Here $\|w\|_E$ denotes the square root of the energy of the main note, including any exchange term. For a perturbed conductivity $\tilde k$ write $\lambda=1-e-d$, setting $d=0$ in the initial sample. Then $\widetilde E\ge\lambda E$, and residual testing gives

$$
 \|\tilde u-U\|_{\widetilde E}
 \le (\delta+eD+dG)/\sqrt{\lambda}.
$$

Indeed, testing the residual at $U$ against $w$ gives the nominal residual plus $\int (k-\tilde k)\nabla U\cdot\nabla w$. The absolute value of this additional term is at most $(eD+dG)\|w\|_E$ by Cauchy–Schwarz, splitting the pointwise uncertainty into its full-domain and extra bridge allowances. Now set $w=\tilde u-U$.

In the level-set argument of the main note, the error gradient and any boundary norm are bounded by comparison with the energy for conductivity one and the same bottom condition. Therefore the error height above the exceptional area $1/512$ is bounded by

$$
 R=c\,\frac{\delta+eD+dG}{\lambda},\qquad
 c=\begin{cases}3 & \text{isothermal},\\ 17/4 & \text{finite exchange}.\end{cases}
$$

The last level iteration for the true solution costs at most $1/(512\lambda)$ since $\tilde k\ge\lambda$. Thus write

$$
 L=\inf_P U-R,\qquad H=\sup U+R+\frac1{512\lambda}.
$$

The true planar peak lies in $[L,H]$ whenever the patch $P$ has area greater than $1/512$. The calculation uses conservative lower and upper coefficient bounds for the two extrema of $U$.

## 3. Proof for three-dimensional losses

Let $z\in(0,1)$ be the thickness coordinate. By the weak maximum principle, raising a nonnegative Robin loss on any face decreases the temperature for any fixed nonnegative source. To see this, take the positive part of the difference between the more strongly cooled solution and the other solution as a test. The extra boundary term has nonpositive sign on the right-hand side. An isothermal face gives the same comparison by zero trace of the positive part there. A larger source gives a larger temperature by the same argument.

For the initial sample therefore use the **lower** endpoint of the bottom interval, an insulated pair of broad faces and source $1+\eta$. Its three-dimensional peak cannot exceed $(1+\eta)H_0$ by §2. For the modified sample take the **upper** endpoint and first consider generation one. Let $v$ be its three-dimensional solution with the allowed broad-face losses and $\tilde u$ its planar solution without these losses. Then $0\le v\le\tilde u\le H_1$, including the corresponding trace bounds. Test the three-dimensional equation with functions independent of $z$. Since the conductivity and the chosen bottom condition are independent of $z$, the thickness average $\bar v$ has exactly the planar equation with right side

$$
 1-b_-(x,y)v(x,y,0)-b_+(x,y)v(x,y,1)\ge 1-2bH_1 .
$$

Here $0\le b_\pm\le b$. Comparison gives $\bar v\ge(1-2bH_1)\tilde u$. This argument uses no approximate thin-plate law. The peak of $v$ is at least the peak of $\bar v$. Comparison with the smallest permitted source and linearity now give the ratio bound

$$
 \frac{M_1}{M_0}\ge
 \frac{(1-\eta)(1-2bH_1)L_1}{(1+\eta)H_0}.
$$

All cases use positive lower factors. The same proof applies to the fixed endpoint columns using that endpoint for both samples.

## 4. Verification and limits

Run **python3 -B robust.py --full** with NumPy and SciPy to reproduce all sixteen rational energy checks and the final comparisons. The array at the top of [robust.py](robust.py) records conservative bounds in integer units for each endpoint. The generator uses five grading levels for $h=10$ and the isothermal case, and four levels at the other endpoints. It uses the same exact integral formulas as [the original verifier](certificate.py), also accumulating gradient energy only in the bridge. The quick command **python3 -B robust.py** checks just the final inequalities with rational arithmetic on these reported bounds. [Quick log](robust.txt) · [Witness checks](witnesses.txt).

The proof gives sufficient margins for the stated uncertainty sets. It does not certify optimal tolerances. A shifted discontinuous material interface is generally a large pointwise coefficient change. Section 5 treats one type of alignment error separately. The [internal bond calculation](bonds/README.md) treats contact resistance in separate error scenarios.


## 5. Independent machining errors at the two ends of the bridge

In a separate test, keep nominal conductivities, uniform heating and insulated broad faces. Allow each horizontal end of the new bridge to move independently by up to $0.02$ length units, i.e. 20 micrometers at the stated scale. Its horizontal range stays $3<x<4$. The peak rise still exceeds **4% for $h=10$ and 2% for an isothermal contact**. This covers a position shift, a length change or both. These are sufficient margins, without a claim of sharpness.

Use a change of variables in the modified sample only. Let $\phi(x)$ equal one on $[3,4]$, zero off $[2,5]$ and be linear in between. Let $\psi(y)$ vanish off $[9,14]$, take the two specified signed displacements at 10 and 13, and interpolate linearly between consecutive knots. For $t=1/50$ we have $|\psi|,|\psi'|\le t$. The map

$$
 (x,y)\longmapsto (x,y+\phi(x)\psi(y))
$$

is bi-Lipschitz, fixes the exterior and all other material interfaces as sets, and maps the nominal bridge exactly to the desired one. Its derivative has rows $(1,0)$ and $(a,s)$ with $|a|,|s-1|\le t$. The pulled-back source equals $s\ge1-t$, so comparison permits us to bound the pulled-back solution below by $1-t$ times the solution with unit source. The bottom condition is unchanged. The conductivity becomes the nominal scalar times

$$
 \begin{pmatrix}s&-a\\-a&(1+a^2)/s\end{pmatrix}.
$$

Its difference from the identity has operator norm at most $\sqrt2\,t+2t^2/(1-t)<0.03$. Indeed the traceless matrix with diagonal $s-1,1-s$ and off-diagonal $-a$ has norm $\sqrt{(s-1)^2+a^2}$. The remaining lower-right entry is $((s-1)^2+a^2)/s$. The change is supported inside $R=(2,5)\times(9,14)$.

The same residual argument as §2 works for symmetric tensors with this operator norm bound. The checker also verifies $\sqrt{\int_R k|\nabla U|^2}<G_R$, with $G_R=2.9$ for $h=10$ and $G_R=5.7$ for the isothermal case. Thus the modified peak is at least

$$
 (1-t)\left(\inf_P U-c\frac{\delta+0.03G_R}{0.97}\right).
$$

The supremum is unchanged by the coordinate map. Comparing with the original sample's certified upper bounds gives the stated margins. This calculation does not combine the machining errors with the other budgets in §1.

