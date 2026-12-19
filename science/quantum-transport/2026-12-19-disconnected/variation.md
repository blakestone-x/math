# When fractional probabilities change the band cost

Retain the matched-heat model and all probe and mode budgets of the [constant-interval theorem](intervals.md). The internal graph on probes is still a matching with possible isolated vertices. Write $T_{li}(x)$ for the probability from the single mode of lead $l$ into the modes of probe $i$, summed over these modes. Unused capacity may reflect. Compare two classes.

* In the unitary class a scattering matrix at every energy is unitary and its probabilities are reciprocal.
* In the relaxed class the pair probabilities need only be measurable, nonnegative, reciprocal and respect the capacity sums. Particle and energy balance still hold separately at every probe.

The extra budget $B$ may have **any one** of these meanings.

1. At most $B$ consecutive intervals on the full line on which the lead-to-probe probabilities are constant. The intervals form a common partition. The internal scattering may vary arbitrarily.
2. A bound $\sum_{l,i}\operatorname*{ess\,sup}_x T_{li}(x)\le B$ on the sum of individual peaks.
3. A bound $\sum_{l,i}\operatorname{TV}(T_{li})\le B$ on total variation of the external profiles. Here variation is taken on the real line modulo changes on null sets.

**Proposed sharp orders.** For $M\ge N$ and $\min(B,N)\to\infty$ the infimum loss from the unrestricted reciprocal ceiling has the following orders, with exact heat or under the cap.

| Probe restriction | Unitary | Relaxed |
|:---|:---|:---|
| $N$ probes, $M$ total modes | $\max(N^{-2},M^{-1/2},B^{-2})$ | $\max(N^{-2},M^{-1/2},B^{-2})$ |
| $N$ probes, one mode each | $\max(N^{-1/2},B^{-1/2})$ | $\max(N^{-1/2},B^{-2})$ |

Thus at one mode each, matching the order $N^{-1/2}$ needs order $N$ constant intervals for unitary devices, while order $N^{1/4}$ suffices for relaxed probabilities. The constructions have temperatures strictly between the leads. The lower bounds permit arbitrary positive temperatures.

## 1. A weighted tangent estimate

Put
$$
 S=1+\sum_{l,i}\operatorname*{ess\,sup}_x T_{li}(x).
$$
The relaxed lower bound $\Delta\gtrsim S^{-2}$ follows by one change to the [matching proof](matching.md). Suppose $S^2\Delta\to0$. Choose $\eta$ so $\Delta/\eta^2\to0$ and $S\eta\to0$. On a compact energy interval away from small neighborhoods of the finitely many curvature zeros, the set where a given line is within $\eta$ of the optimizing curve but its slope differs by at least $\delta>0$ has length at most $C\eta/\delta$. Its transmission mass is at most this bound times $\operatorname*{ess\,sup} T_{li}$. Thus the total discarded transmission there is $O(S\eta/\delta)$, with no dependence on the number of small peaks. Large logit errors still cost $O(\Delta/\eta^2)$ in transmission mass by the contact score. All subsequent estimates in the matching proof use capacities, concentration and bounded coefficients, without counting probes. Interpolating the test on one or two representatives per component gives the same contradiction.

Clearly $S\le 1+2N$. A common partition into $B$ intervals gives $S\le1+2B$ by adding the lead capacities over all intervals. For a total variation budget evaluate every profile at a common Lebesgue point where both capacity bounds hold. Its essential supremum is at most its value there plus its variation. Thus $S\le3+B$. This proves the $B^{-2}$ term in all relaxed lower bounds. The remaining terms follow from the matching and [diameter](diameter.md) estimates.

## 2. Unitarity with one mode per probe

In fact for this case only the hot peaks are needed. We claim
$$
 \Delta\gtrsim S_H^{-1/2},\qquad
 S_H=1+\sum_i\operatorname*{ess\,sup}_x T_{Hi}(x).
$$
At almost every energy the columns contributed by distinct probe components have disjoint support outside the two lead rows. Indeed any entries linking distinct components vanish almost everywhere, and the graph is finite. By unitarity their projections onto the lead rows are therefore mutually orthogonal across components. A component with positive transmission from a lead has a nonzero such projection by reciprocity. There can be at most two active components, hence at most four probes receiving hot transmission, at that energy.

Select every component containing a probe $i$ with $\operatorname*{ess\,sup} T_{Hi}\ge 1/8$. There are at most $8 S_H$ selected components. All remaining components together have hot transmission at most $1/2$ almost everywhere. This estimate uses an energy-dependent list of active probes and a fixed list of selected components.

Suppose $\sqrt{S_H}\,\Delta\to0$. Use the test of the diameter proof on the **selected components only**. Its integrated external payment still has strictly positive limit inferior. Indeed on the fixed strict hot interval the total hot contact transmission tends to one in local mean, so the selected components retain at least half the interval's length in limiting transmission mass. Discarding bad contacts there costs vanishing mass. On the remaining contacts the tested ideal current is bounded below by a fixed positive constant. Negative payments over all contacts have vanishing integral in absolute value, as follows from the [contact-test proof](../2026-12-19-thermal/thermal.md), section 1, with the small-slope modification of the diameter proof. Its compact good-contact errors, discarded-contact errors and absolute tail bounds hold on every subset.

Both endpoints of every selected internal link are selected. Thus the tested payment equals the sum of the corresponding internal payments, with no boundary term. In the diameter proof restricted to these components the capacity sum is at most $8S_H$, the diameter at most one, and the entropy is at most the total $R=O(\Delta)$. The uniform bound on the sum of absolute external moment demands still holds on this subset. Consequently for all sufficiently large $r$ the absolute payment is at most
$$
 r R+K S_H/r^2+K\big(R+S_H^{1/4}\sqrt R\big).
$$
Taking $r$ to be a sufficiently large constant times $\sqrt{S_H}$ contradicts the positive lower estimate. This proves the claim. The same reasoning shows why a mere count of the probes touched somewhere is unnecessary. The hot probabilities alone may be used in any of the three budgets for the one-mode unitary row.

## 3. Constructions

For the unitary class take the schedules of the constant-interval theorem. With $b$ whole-line constant permutation intervals the sum of peaks is at most $2b$, and the sum of variations at most $4(b-1)$ since each lead's profile vector changes by at most two in the sum norm at each cut. A fixed factor in the interval budget therefore suffices for any of the three conditions. The same construction proves the first row for the relaxed class.

For the second row in the relaxed class start from the multiple-mode construction of the constant-interval theorem with parameter $k$. There are $O(k)$ groups, $O(k^4)$ total modes, $O(k)$ constant intervals and loss $O(k^{-2})$. In each group the simultaneous internal exchange uses $m$ parallel modes per probe, including after the exact-heat thinning. Replace the group by $m$ identical one-mode probe pairs. Give each copy $1/m$ of each external probability and the full individual internal swap on the original internal interval. These intervals are in the direct band, disjoint from all probe contacts. Each copy therefore respects its one-mode capacity, and both signed balance equations are the original equations divided by $m$. Each lead sees the same total current. No further subdivision is required. This uses only the relaxed probability constraints, and the graph remains a matching.

Choosing $k$ to be the integer part of a sufficiently small constant times $\min(N^{1/4},B)$ proves the last estimate. The distinction concerns a single unitary scattering law at each energy. An averaged probability matrix need not obey the column orthogonality condition used in section 2.
