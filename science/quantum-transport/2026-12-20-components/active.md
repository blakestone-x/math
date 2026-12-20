# Autonomous motion and the sharp power cost of paired probes

## 1. What changes when probes move?

Use the same two ideal leads and heat benchmark as in [the stable construction](stable.md), now allowing **any** fixed bias $v>0$. Use a time-independent reciprocal scattering law on the full real line. Each probe has the instantaneous unit flat-density inventory law. Average the hot heat and electrical power over any invariant probability measure supported on a compact subset of positive-temperature probe states. The compact set may depend on the device, with no uniform state bounds. Write
$$
     P=v\left\langle\int j_H\,dE\right\rangle,\qquad
     Q=\left\langle\int E j_H\,dE\right\rangle,\qquad
     0<Q\le Q_*.
$$
Here the outgoing particle densities are $j_i=\sum_j T_{ij}(F(z_i)-F(z_j))$ with reciprocal transmissions and affine logits, and angle brackets denote expectation. Probe inventories have zero mean derivatives, so this power convention is independent of the choice of energy zero. This includes periodic motion, equilibria, and subsequential time averages along any trajectory confined to such a compact set, by weak convergence of occupation measures on the state space.

**Proposed theorems.**

1. Allow arbitrary finite probe and mode counts, keeping one mode on each lead. The steady power ceiling $P_m=0.43162296413\ldots$ remains the exact supremum in the moving-probe problem. No finite device attains it.
2. Now allow at most $N$ one-mode probes. Outside a union of internal components containing in total at most $C N^{1/8}$ probes for fixed $C$, every internal component is an isolated probe or a pair. Each probe may meet **both** leads in these components. We also allow components of **three** probes provided each probe of such a component contacts at most one lead. A triangle of internal links is allowed. Then the minimum loss in the sense of an infimum has order $N^{-1/2}$, with no restrictions on the invariant measure beyond those above. In particular this holds with no exceptional components.
3. With a constant number of exceptional probes, the same order is attained on an autonomous **hyperbolic attractor with positive entropy visible in one current**, of any fixed return degree $k\ge2$ in [the solenoid construction](../2026-12-20-dynamics/chaos.md). On this attractor the hot heat can satisfy the cap pointwise, with $v\int j_H=P_m+O(N^{-1/2})$ pointwise as well. Only $O(N)$ intervals of disjoint swaps and reflection are used. The range of hot current on the attractor and the flow entropy per physical model time are both of order $N^{-1/2}$.

The steady ceiling and both orders also hold at *exact* mean heat $Q_*$. In part 3 one can enforce equality for a selected invariant measure. This statement counts the additional internal hardware. In the attaining device the time-dependent component shares the fixed leads with the steady component on disjoint bands. The constants in its signal and entropy rates can be extremely small. It provides no power gain over the steady ceiling.

## 2. An averaged contact inequality

Set $x=E-v$ and write $z_i=(x-\nu_i)/T_i$ for the probes. For $c=\pi^2/3$ their inventories and entropies in this reference are
$$
       n_i=\nu_i,\qquad W_i=(\nu_i^2+c T_i^2)/2,\qquad S_i=cT_i .
$$
The evolution has $(\dot n_i,\dot W_i)=-\int (1,x)j_i\,dx$. Differentiating $S_i$ therefore gives $\dot S_i=-\int z_i j_i\,dx$. All three derivatives have zero average. This follows by invariance and boundedness of the derivatives on the compact state set. Fermi tails there are uniformly exponential.

In particular the probe prices $r+s x+m z_i$ in [the contact formula](../2026-12-19-contacts/contact.md) pay zero on average for any fixed coefficients. The pointwise score bound in that proof is valid at every instant, so its fixed-bias steady supremum bounds $P$ also here. By [the matched saddle](../2026-12-19-support/matched_saddle.md), $P\le P_m$, and on any approaching sequence the voltages tend to $v_m$ and heats to $Q_*$. For the voltage statement one may use the steady values at the very same biases, approximating each by steady devices.

Put $\Delta=P_m-P$. We recall the estimates needed as $\Delta\to0$. Use the fixed matched prices $t,s,d,e$ of that saddle, with lead logits $a_H=(x+v)/2$, $a_C=x$ and displacements priced at $w_H=t a_H+d$, $w_C=s a_C+e$. The lead scores use prices $a_l+w_l$ and the probes use prices $z_i$. On average the resulting integrated score equals $\beta P-aQ/2$ with $\beta=1+s+(d-e)/v$ and $a=1-t+2s$, by conservation and the three derivative identities. Internal exchanges pay minus their entropy
$$
 R_{ij}=\int T_{ij}|z_i-z_j|\,|F(z_i)-F(z_j)|\,dx .
$$
Write $j_{li}=T_{li}(F(a_l)-F(z_i))$ for contacts from lead $l$. The external score is the direct contribution plus the integral over separate contacts of $(w_l+a_l-z_i)j_{li}$. Its shortfall $D_{\rm ext}$ from the pointwise optimal integral at these prices is nonnegative. As in [the forest estimate](../2026-12-19-ring/forest.md), Section 1, for voltages near $v_m$ the matched residual $\mathcal E$ at fixed prices is nonpositive by strict voltage concavity. Thus
$$
 \left\langle D_{\rm ext}+\sum_{i<j}R_{ij}\right\rangle
  =\mathcal E+\beta\Delta+a(Q-Q_*)/2\le C_1\Delta .              \tag{1}
$$
In particular, within **each** component of the internal graph,
$$
 \sum_{i\ {\rm in\ component},l}
   \left\langle\int (1,x,z_i)j_{li}\,dx\right\rangle
       =\left(0,0,-\sum_{ij\ {\rm inside}}\langle R_{ij}\rangle\right) . \tag{2}
$$
Internal edges in (2) are counted once. The two leads are excluded from the internal graph.

## 3. Contact concentration

Let $Z_l(x)$, $j_l^*(x)=F(a_l^*)-F(Z_l(x))$ and $\Omega$ be the maximizing separate logit, current and open contact set at the **limiting** voltage, with $a_l^*$ its lead logit. Use
$$
                j^0_{li}=\mathbf1_\Omega T_{li} j_l^* .
$$
The transmissions are fixed in time. On an approaching sequence we have
$$
\begin{split}
 \sum_{li}\left\langle\int\big[
  (1+|x|)|j_{li}-j^0_{li}|+
   |z_i j_{li}-Z_l j^0_{li}| \right.\\
 \left.{}+|j^0_{li}|\min(1,|z_i-Z_l|)\big]\,dx\right\rangle
                   \longrightarrow0.
\end{split}\tag{3}
$$
Indeed, Section 3 of the forest estimate uses the contact deficits in (1) only through integrals and hence applies also with expectation. On compact energy sets away from ties and zeros of $j_l^*$, strict optimum forces vanishing contact weight inside the direct interval, and forces $z_i$ close to $Z_l$ in transmission-weighted measure in the exterior. In the exterior the summed lead transmission to probes tends to one in local mean. The discarded logit-weighted terms on compact sets are bounded by the discarded transmission times a constant plus the score loss by equation (4) of that estimate. Arbitrarily small neighborhoods of the finitely many ties and zeros can be discarded by capacity. For sufficiently large $|x|$ the lead logit and $a_l+w_l$ have the sign of $x$ and magnitude at least $b|x|$ with $b>0$. Unless $z_i$ has the same sign and at least half this magnitude, the contact deficit pays at least $b|x||j_{li}|/2$. Otherwise the occupations differ by at most $2e^{-b|x|/2}$. The same equation (4) thus controls the logit-weighted tails. The limiting profiles have exponential current tails and at most linear logit growth. These bounds prove (3).

Choose a nontrivial closed hot interval $I\subset\Omega$ strictly inside the first ray with
$$
   2.41<Z_H<2.44,\qquad j_H^*>0,\qquad |Z_H''|\ge b_1>0 .
$$
The first two conditions are available by Section 4 of the forest estimate. The third follows on a subinterval by analyticity and nonaffinity of the hot profile, as in [the resource theorem](../2026-12-19-resource-rates/resources.md). At nearby voltages use the hot optimizer at the actual voltage and fixed prices. Its curvature bound persists with $b_1/2$. On $I$ each contact unit farther than $\eta$ in logit from this optimizer loses at least $b_2\eta^2$ for $0<\eta<1$ by strict curvature in occupation. Direct or unused capacity there has a fixed positive deficit. A single affine logit comes within $\eta$ of the optimizer on length $O(\sqrt\eta)$ by the derivative split in Section 2 of the resource theorem. Consequently at each time the same interval gives an integrated deficit at least $c_1 n^{-4}$ for a finite number $n\ge1$ of probes, by using $\eta=c_2/n^2$ with $c_2$ small. This proves strict nonattainment also on averaging.

## 4. Selecting a component from the fixed spectra

Suppose for contradiction in part 2 that $\sqrt N\,\Delta\to0$. By the preceding estimate $N$ must diverge. The exceptional components cannot carry appreciable hot weight on $I$. Indeed their aggregate weight there is at most
$$
        O(N^{1/8}\sqrt\eta)+O(\Delta/\eta^2)
$$
using the same length estimate at each time, then (1) for the rest. Set $\eta=\delta N^{-1/4}$ and take the sequence limit, then $\delta\downarrow0$.

For each remaining component $e$ put
$$
 m_e=\sum_{i\in e}\int_I T_{Hi}|j_H^*|\,dx,\qquad
 M_e=\sum_{i\in e,l}\int_\Omega T_{li} e^{-b_3|x|}\,dx ,
$$
with $b_3>0$ small enough that $(1+|x|)^2|j_l^*|e^{b_3|x|}$ is bounded. Write $E_e$ for its contribution to (3) and $R_e$ for its total mean internal entropy, zero for a singleton. Since $\sum m_e$ stays bounded below, $\sum M_e$ stays bounded, and $\sum(E_e+\sqrt N R_e)\to0$, we can select one component at each stage with
$$
     m_e\ge c_3/N,\qquad M_e\le C_3 m_e,\qquad
                       E_e+\sqrt N R_e=o(m_e).                 \tag{4}
$$
To see this, discard small $m_e$ first and large $M_e/m_e$ second, retaining at least half the total $m_e$ by suitable fixed choices. Minimize the ratio of the third expression to $m_e$ among the survivors.

Normalize the positive contact measures $|j_{li}^0|\,dx$ on this component by $m_e$. Extract weak limits $\mu_{li}$, passing to constant component size. They have bounded second moments by (4). No such limit has an atom at a current zero, by the $M_e$ bound and continuity of $j_l^*$ there. Thus we can restore the signs in taking limits, also for first moments and the at most linearly growing $Z_l$. Put $\sigma_l=\operatorname{sgn} j_l^*$ and $\mu_l=\sum_i\mu_{li}$. There is positive hot mass in $I$ by closedness. Equations (2)–(4) give
$$
            \sum_l \int (1,x,Z_l(x))\,\sigma_l\,d\mu_l=0.         \tag{5}
$$

### Four marked positions

In the plane $(x,z)$ mark the supports on their respective contact graphs $z=Z_l(x)$, omitting the current zeros themselves since they carry no mass. These marks cannot all lie on a single line. Here are details using the [cone lemmas](../2026-12-19-disconnected/cone.md). At least one point from each lead must participate by the first strict moment inequality in Lemma 1 applied to the two signed measures, reversing the cold sign. The hot and reversed cold signed columns coincide by (5). A single point on either side cannot supply that side's column, by the strict exclusions (C) and the opposite cone inequalities. Those comparisons hold also at the ray endpoints. The arguments apply directly to these measures since the strict inequalities integrate against positive measures with no atoms at the current zeros. Each side thus has at least two distinct abscissae. Any line through the hot marks would have slope in $(.5,.56)$, while a line through the cold ones would have slope in $(.57,.90)$, by the secant bounds.

For a probe line $z_i=A_i+B_i x$ use the compactified parameters
$$
             d_i=B_i/(1+B_i),\qquad a_i=A_i/(1+B_i).
$$
The corresponding line is $(1-d_i)z=a_i+d_i x$. The endpoint $d_i=1$ gives a vertical line and $d_i=0$ a horizontal one. We claim that for each probe with positive limiting mass its assigned marks lie on a single such line. Moreover if this line is unique then the parameters converge to its parameters in probability.

Indeed at a sampled state define its mismatch by summing over that probe's contacts the normalized integrals of $\min(1,|z_i-Z_l|)$ against $|j^0_{li}|$. By (3)–(4) its expectation tends to zero. For any sequence of states with mismatch tending to zero and any fixed assigned mark, there are contact positions tending to its abscissa with $z_i$ tending to the prescribed logit. To see this, each fixed open neighborhood has normalized mass bounded below in the limit inferior. Then shrink neighborhoods by a diagonal choice.
One mark bounds $a_i$, as $0\le d_i\le1$. Every subsequential parameter limit must pass through every assigned mark by the line equation. Such states exist by the expectation estimate. If the line is unique, failure of convergence in probability would allow a sequence of mismatches tending to zero outside a fixed parameter neighborhood, a contradiction. This step uses the same contact measures at every time, hence the static routing assumption.

At least one probe has two distinct assigned marks determining a **nonhorizontal** line. In the three-probe case keep the one-lead assignments fixed on a subsequence. There are at least four marks by (5), so two belong to one probe, on a strictly increasing curve. For a pair, neither probe can have just one mark or none. Otherwise a line contains the marks of the other probe, and applying its affine equation to (5) puts the possible remaining mark on it as well, since that mark has a single nonzero sign by (C). This would make the full set collinear. Now take a probe with a hot mark in $I$. The hot curve is strictly increasing and no point of the cold contact arcs has logit in $[2.41,2.44]$ by Section 4 of the forest estimate. Thus the second mark of this probe forces a nonhorizontal line. A one-probe component was excluded by noncollinearity.

## 5. A price obtained by differentiating a storage function

The parameters $(a_i,d_i)$ equal $(-\nu_i/(1+T_i),1/(1+T_i))$. For each probe carrying positive limiting contact mass take a further weak limit $\lambda_i$ of its state law in these parameters. Tightness follows from the one-mark argument above and the vanishing mismatch in probability. Every line in its support passes through every assigned mark. Indeed the diagonal argument proves this for every limit along states with vanishing mismatch. Any point of the limiting support can be obtained as such a limit, first requiring a fixed open neighborhood of positive limiting mass and then shrinking. The nonhorizontal line just proved yields a unit atom in one $\lambda_i$ at a finite $(\nu_0,T_0)$, allowing $T_0=0$.

For any smooth $\Psi(\nu,T)$ of compact support on the plane, take the same function at every probe of this component and form the affine price
$$
              p_i(z)=\partial_\nu\Psi(\nu_i,T_i)+
                               c^{-1}\partial_T\Psi(\nu_i,T_i)z .
$$
The coefficient functions in $(a,d)$ are bounded, Lipschitz, and supported in $|a|\le K$, $d\ge b>0$, setting them to zero on $d=0$. Along the inventory law,
$$
 \frac{d}{dt}\Psi(\nu_i,T_i)=-\int p_i(z_i) j_i\,dx .
$$
The derivative has zero mean. Thus in expectation the price applied to incoming external currents equals its payment on outgoing internal currents.

For every sufficiently large $r$ the absolute value of the internal payment at an instant is bounded by
$$
        r\sum_{ij\ {\rm inside}} R_{ij}+K_\Psi/r^2 .              \tag{6}
$$
Indeed use [the internal price bound](../2026-12-19-thermal/thermal.md), Section 2. Its proof needs a temperature bound only on an endpoint with nonzero coefficients. Here such an endpoint has $T_i\le 1/b$. To recall the estimate, on the slice $k\le z_i\le k+1$ put $H_k=2+|k|$. For an excess over the entropy charge on edge $ij$ we need
$$
 r|z_i-z_j|<|p_i(z_i)-p_j(z_j)|\le C_\Psi(H_k+|z_i-z_j|).
$$
This bounds the occupation difference by $C_\Psi e^{-c_0|k|}H_k/r$. If $H_k\le c_\Psi r$ for sufficiently small $c_\Psi$, the Lipschitz property and $|x|\le C_\Psi H_k$ give
$$
 |z_i-z_j|\le C_\Psi H_k^2 |d_i-d_j|/r
$$
by using $a_i=(1-d_i)z_i-d_i x$ and absorbing the term in $H_k|z_i-z_j|$. Equal slopes cannot give positive excess. Otherwise the length of this region is at most $C_\Psi H_k^2/r$ by $|d_i-d_j|\le |B_i-B_j|$. Larger $H_k$ have this length bound already by the bounded slice length. Multiply by the price bound $C_\Psi H_k$ and sum over slices and the bounded number of edges, proving (6).

Choose $r=\sqrt N\,L_N$ with $L_N\to\infty$ slowly enough that $rR_e=o(m_e)$, possible by (4). The second term of (6) is $o(m_e)$ too. Divide the external payment by $m_e$ and use (3)–(4). Since the coefficients depend on the state while the normalized reference measures are deterministic, the limits give
$$
 \sum_{i,l}\int\!\!\int \left[\Psi_\nu+
              c^{-1} Z_l(x)\Psi_T\right]\sigma_l(x)\,
                     d\lambda_i\,d\mu_{li}(x)=0 .                \tag{7}
$$
Here terms with zero contact mass are omitted. The derivatives are evaluated at the state corresponding to $(a,d)$ and taken to be zero at $d=0$. This argument is valid for every fixed such $\Psi$ on the same subsequence.

Now localize (7) to $(\nu_0,T_0)$. Use
$$
 \Psi=\big[u(\nu-\nu_0)+w c(T-T_0)\big]\,
           \chi\big((\nu-\nu_0,T-T_0)/h\big)
$$
with $\chi$ smooth of compact support and identically one near zero. First pass to (7) for each $h>0$, then let $h\downarrow0$. The first derivatives are uniformly bounded in $h$, so dominated convergence gives for arbitrary $u,w$
$$
    \sum_l\int (u+w Z_l(x))\,\sigma_l(x)\,d\gamma_l=0,\qquad
    \gamma_l=\sum_i\lambda_i(\{(\nu_0,T_0)\})\mu_{li}.
$$
At least one measure is nonzero. Every contributing mark lies on the line $x=\nu_0+T_0 z$. Therefore the same cancellation holds with the price $x$, even for a vertical line. This gives (5) for a nonzero collection of contact measures whose marks all lie on one line. Section 4 ruled this out. This completes the lower bound.

## 6. Simultaneous high power and observable chaos

The [stable pairs](stable.md) prove the matching upper bound even without exceptions. To obtain the additional dynamical conclusion fix $k$ and the matched leads. Take the [solenoid construction](../2026-12-20-dynamics/chaos.md) with swap intervals, in the unreflected orientation. Fix the point masses, centers and all approximation parameters except the last common physical width multiplier $\xi$. Take the large energy scale there sufficiently large, then the pin offsets sufficiently small. In the current coordinate $x=E-v_m$, all its centers then lie strictly to the left of the direct interval of the matched saddle. In fact the scaled contact coordinates in [the four-layer proof](../2026-12-20-dynamics/arbitrary.md) are nonpositive before any small shifts, and the origin in those coordinates is $E=v_m/2$. Shifts separating coincident centers can preserve this clearance.

At this stage the number of probes and swaps is a fixed finite number depending on $k$. The scaled field and the particle current divided by $\xi$ converge in $C^1$ on the compact neighborhoods used in the proof. Choose the point realization with strict slack in the return and observation estimates. The same nonzero affine calibration of the **scaled** current then works for all sufficiently small $\xi$, by the persistence and compactness arguments there. In particular, the marker crossings and the gap between high and low calibrated currents persist with uniform margins. Hence the range of the original current on the attractor is of order $\xi$. Both original return times, minimum and maximum, are of order $1/\xi$. The flow entropy per model time is of order $\xi$ by the suspension formula, since the return entropy is $\log k$. More explicitly, for each invariant probability on the return set its suspension has entropy per time given by the return measure entropy divided by its mean return time. Every invariant flow probability arises this way. The variational principle and the return time bounds give the stated order. Hot heat and power are $O(\xi)$ pointwise there, since the swap interval lengths have this order in total and their energies are bounded at fixed point design.

Take $\xi=\epsilon$ with $\epsilon=C_2/\sqrt N$ as in the stable construction. Reserve the finitely many intervals of this subsystem, removing a set of length $O(\epsilon)$ at bounded energies from the two exterior contact rays. We describe how to implement the stable construction with these holes.

* Split the mesh additionally at their endpoints and set the target densities to zero inside. This changes the moment errors by $O(\epsilon)$ and adds only a bounded number of bins. The three correcting intervals may be chosen away from the finitely many centers. All shell allocations stay inside their assigned bins. The internal windows and the direct interval are untouched.
* The heat before the final mixture is below $Q_*$ by $O(\epsilon)$. By taking the coefficient $K_1$ of uniform thinning sufficiently large in advance, we can make the shortfall exceed any fixed multiple of $\epsilon$. Indeed the errors in Section 2 there are bounded independently of $K_1$ beyond the uniform thinning itself, and discarding groups only reduces hot heat. In particular we can leave enough slack to meet the combined heat cap pointwise.
* Alternatively, for exact mean heat choose any invariant probability of the chaotic attractor, for instance the suspension over a periodic history. Target $Q_*$ minus its mean hot heat for the stable pairs. In the final mixture exclude the holes also from the direct-only control. Its heat still exceeds $Q_*$ by a fixed margin since the change is $O(\epsilon)$. Thus the exact target is reached with mixing weight $O(\epsilon)$. The pair balances, stability estimates and band count survive as before.

Choose $C_2$ sufficiently large after fixing all these constants to leave room for the fixed exceptional subsystem. In both variants the combined power is $P_m+O(\epsilon)$ pointwise. All internal components interact only through the fixed leads, so the dynamics are a Cartesian product. Each equilibrium of a constructed pair has strictly stable linearization by the local quadratic decay inequality. The product of these equilibria with the chaotic set is therefore a hyperbolic attractor. Its hot current differs by a constant from the exceptional current. The entire identification by the scalar record, including the five generic samples, is unchanged after recalibration. This establishes the claims without any time modulation of the scatterer.

This is an AI-assisted mathematical derivation for independent review.
