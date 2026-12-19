# Fifteen finite examples with at most three internal steps

At lead temperatures 2 and 1, use one mode at each lead and the [matched model](../2026-12-19-disconnected/pairs.md). Set the voltage to 2.14 and the heat exactly to $Q_*$. Every probe temperature is strictly between 1 and 2. The internal components have two central probes joined by one edge, with two leaves on each central probe. Each leaf contacts only one lead. The [first checker](six.py) certifies an example with power above $.4316226554$ using at most 1,506 probes and at most $3.80\cdot10^{18}$ total probe modes. This recovers the power of the [contact witness](../2026-12-19-contacts/README.md) with a bounded internal diameter and an explicit, very large mode allowance.

The [second checker](trade.py) certifies fourteen smaller examples. Its selection below illustrates the rate at which this **particular construction** trades mode count for power. These are sufficient counts with no finite-budget optimality claim. The checks establish finite existence by moment inequalities. They do not demonstrate the asymptotic laws numerically or assert that these resources are practical.

| Maximum probes | Maximum probe modes | Power above | Gain above |
|---:|---:|---:|---:|
| 216 | 210,256 | .353523 | 11.7517% |
| 210 | 231,906 | .364709 | 15.2877% |
| 282 | 705,226 | .395209 | 24.9293% |
| 276 | 1,127,258 | .403223 | 27.4626% |
| 342 | 1,901,748 | .412866 | 30.5107% |
| 396 | 9,155,512 | .422629 | 33.5967% |
| 432 | 38,274,876 | .427083 | 35.0048% |
| 1,506 | $3.80\cdot10^{18}$ | .4316226554 | 36.43974% |

## 1. External data

Both checkers use the same [contact lines](../2026-12-19-contacts/contacts.json), [integer and rational enclosures](../2026-12-19-contacts/heat_intervals.py) and [outward rounding](../2026-12-19-contacts/lower_check.py). These lines specify the two leaf logits by endpoint values on each interval. Use direct exchange on the single gap between intervals. For each lead separately split a contact interval at any zero of its current. Denote the resulting signed bins by $i$. Write $q_i,m_i$ for the outgoing particle and $x$ moments from the lead, including any transmission factors, and $\xi_i=m_i/q_i$ for the mean. The logit at that mean is $z_i$. The effective bin point is
$$
              (\xi_i,y_i),\qquad y_i=z_i+\delta\,\operatorname{sign}(q_i).
$$
The common positive offset $\delta$ satisfies
$$
                    \sum_i q_i(1,\xi_i,y_i)=0.                      \tag{1}
$$

The first checker repeats the two-variable control solve for particle and energy balance. Its offset is the strictly positive reserve $-\sum q_i z_i$ divided by $\sum |q_i|$. For the second checker, the [input list](trades.json) specifies the offset and the used bins. Number the bins starting at zero, visiting each original interval in order, then hot before cold and left to right within each split interval on a lead. Use unit transmission on the listed bins except three controls. Solve for their transmissions in (1) by Cramer's rule. The checker proves that the determinant excludes zero and the three resulting transmissions are strictly between zero and one. There is no other lead-to-probe transmission on the original contact intervals.

The second set of examples was found by testing candidate offsets and active energy ranges with a linear program. For a fixed offset, adjustment to exact heat by one direct transmission gives a linear objective up to an additive constant. The replay needs only the selected inputs. Each checker restores the missing heat with a direct control in an otherwise unused range, $[-40,-38]$ for the full example and $[-42,\text{end}]$ from the candidate inputs for the others. It checks strict feasibility and compares the resulting exact-heat power against the [direct benchmark](../2026-12-19-contacts/heat_intervals.py). The individual controls are the exact solutions of their stated linear systems. Intervals containing zero in the recomputed equalities provide consistency checks, while nonsingularity and interior controls establish exact equality.

## 2. Splitting into components

Reverse the cold signs only for comparing the common moments from the two leads. The full example checks (A), (B) and exclusion of the opposite cone in [the four-bin lemmas](../2026-12-19-disconnected/cone.md) on every effective point. Here the two anchors are the actual current zeros of the two piecewise linear contact profiles, with ordinates given by the lead logits there. The script verifies the order of both anchors and both endpoint comparisons in Lemma 3 at 2.86 and 15.2. Consecutive secant checks give strict slopes in $(1/2,.56)$ on the hot side and $(.6645,.90)$ on the cold side. Thus Lemma 4 supplies groups of four with positive common particle demand $J$ and mean $X$ between these endpoints. The common ordinate at the intersection is bounded by 9.99 in absolute value by the two hot test lines.

For the other examples all active bins precede the direct interval. There are four classes given by lead and current sign. On each lead choose any one bin of either sign, using one of each. Abscissas of negative bins lie to the left of positive ones after reversing the cold sign. Test all such same-lead chords, whose slopes are strictly between $1/2$ and 1. The script checks that at the common trial abscissa called **left**, greater than every chosen bin mean, every hot chord is above every cold chord. At **right** this order is reversed. Hence **every** selection of one member of each class admits a strictly positive dependence among the four original signed columns in (1). Indeed at the chord intersection $X$ between the trial abscissas, write the common point by extrapolation along each chord. The left coefficient is negative, the right positive, precisely the signed pattern required. The common ordinate is bounded by the lower and upper hot chord values at the two trial abscissas.

To see that such groups exhaust the smaller examples, any four representatives, one from each class, have rank three because their two chords cross transversely. Their signed columns have a unique dependence up to scale, strictly positive, so every triple is independent. Every triple determinant in fixed class order has constant sign as representatives vary. Indeed, changing the representative in one class leaves the determinant omitting that class unchanged. Strict positivity of the dependence fixes the relative signs of the other minors. By multilinearity all these strict signs persist for convex averages within each class. Therefore a positive dependence among the available signed columns cannot omit an entire class. Otherwise the averages of its at most three represented classes would be dependent. Fill any absent classes with arbitrary original representatives in this argument. Equation (1) consequently requires all four classes whenever any amount remains. Scale the four-bin dependence to exhaust the first bin and repeat.

In both cases every step exhausts at least one bin and the last step exhausts at least four. The number of components is at most the initial bin count minus three.

## 3. Realizing the internal currents and bounding the modes

Use the six-vertex tree of [the star theorem](stars.md), now with a uniform offset. In each group keep the original contact line on each of its four leaves and the allocated bin share as transmission factor. For the hot center use the chord through the two hot effective points. For the cold center use its corresponding chord shifted up by $\delta/2$. The aggregate leaf demands on the two sides are $(J,JX)$ and its negative. The center logit minus the leaf logit at the leaf mean has the sign of $q_i$ and magnitude at least $\delta/2$, at most $3\delta/2$. At the center intersection abscissa $X$ the cold center exceeds the hot center by $\delta/2$.

Use a half-window on either side of each required mean, of width $\delta/4$ in the first checker or $\delta/2$ in the second. All slopes are between $1/2$ and 1. The differences retain their signs and are at least $\delta/4$ in magnitude. Every leaf window has both logits bounded in absolute value by $|z_i|+2\delta$. On the central window they are bounded by the common ordinate bound plus $\delta$, hence by 10 for the first checker. At a bound $V$ the Fermi derivative magnitude is at least $F(V)(1-F(V))\ge F(V)/2$. The checkers use these rationally enclosed lower bounds $g_e$. Each half-window thus supplies particle current at unit transmission of magnitude at least $g_e\delta^2/C$ with $C=16$ or $8$ respectively.

To deliver amount $I_e$ in absolute value, split it positively between the windows so the weighted mean is exactly the target. Rounding the two required strengths up to integer modes costs at most
$$
                         2+\frac{C I_e}{g_e\delta^2}
$$
modes per endpoint of the link. Use separate parallel reciprocal partial swaps and reflect any spare capacity. The sum over all leaf links uses the original $|q_i|$ because their shares sum to one. The sum of the central amounts is the total hot particle current on the separate contacts. Counting both ends of every internal link and four additional contact modes per component gives the mode bounds in the [full](six.txt) and [reduced](trade.txt) transcripts. As in the star theorem, contact shares are a mixture of disjoint choices at each lead and may be purified to exact swaps. The estimates do not control the number of resulting switching bands.
