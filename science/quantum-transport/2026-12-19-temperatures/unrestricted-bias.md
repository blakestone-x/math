# A mode bound uniform in bias for every fixed gain above direct power

Use the setting of [the narrow-temperature theorem](spread.md) and [its prescribed-set extension](alphabet.md). Let $P_*$ be the best direct power and $Q_*$ its heat input. Choose either heat condition $0<Q\le Q_*$ or $Q=Q_*$. Let $P_{\rm free}$ be the supremum for that same condition over all finite reciprocal systems at arbitrary bias, with unrestricted probe temperatures, potentials and mode counts.

**Proposed sharpening.** For **every fixed** $P_*<p<P_{\rm free}$ the minimum number of internal modes permitting $P\ge p$ satisfies
$$
 \boxed{\displaystyle
 M_{\mathcal B_\delta}(p,\delta)\asymp
 (\delta\max\{\delta^2,\gamma\})^{-2}.}
$$
As before, $\mathcal B_\delta$ is any allowed set of inverse temperatures in $[\beta-\delta/2,\beta+\delta/2]$ containing both endpoints, $1/2\le\beta\le1$, and $\gamma$ is the supremum of distances in this set to the nearer endpoint. The lower bound allows arbitrary reciprocal probabilities and **escaping bias**. The upper bound uses at most three allowed temperatures, distinct one-mode probes and symmetric rational inner scattering. The constants may depend on the target and the heat condition. In particular the statement applies to every $P_*<p<0.4316226$ by the [certified contact example](../2026-12-19-contacts/contact.md). It does not assume equality of the two free suprema.

## 1. Auxiliary prices for all biases

By particle-hole symmetry take $v>0$. Put $\rho=\max(\delta^2,\gamma)$. Use affine probe logits $z_i=a_i+\beta_i x$, lead logits $h=(v+x)/2,x$ and $F(z)=(1+e^z)^{-1}$. Set $p_H=v,p_C=0$ and consider auxiliary prices
$$
 \widetilde p_i=v\,\Phi_x((z_i-z_0)/t).
$$
Here $z_0$ is affine in $x$ with slope $\beta$, $t>0$ is independent of $x$, and each $\Phi_x$ is nondecreasing, equals zero below $-1$ and equals one above $1$. Internal rewards are nonpositive and the unit contact rewards at the leads are bounded above by
$$
 v[F(h)-F(z_0+t)]_+,\qquad v[F(z_0-t)-F(x)]_+ .
$$

For $v>V$, with $V$ a sufficiently large fixed number, set
$$
 w=x+v/2,\qquad z_0=\beta w,\qquad t=v/8.
$$
The hot reward can be positive only if $(\beta-1/2)w>v/8$, hence only if $w>v/4$. The cold reward can be positive only if $(1-\beta)w>3v/8$, hence only if $w>3v/4$. Integrating the exponentials $e^{-h}$ and $e^{-z_0+t}$ over their respective half-lines bounds the total external reward, including the positive direct contribution, by
$$
 v(2e^{-3v/8}+2e^{-v/4}+e^{-v}).
$$
Choose $V$ so this is at most $P_*$ for all $v>V$.

For $0<v\le V$ use $z_0=(1-\beta)v+\beta x$ and $t=t_0>0$ as in Section 1 of the narrow-temperature proof. The reward is at most $P_*+4Vt_0$. Fix $t_0$ small enough to keep this strictly below $p$. Thus both regimes give
$$
 \int\sum_i\widetilde p_i j_i\,dx\le p-c,\qquad
 \inf t>0,\quad \sup v/t<\infty
 \tag{1}
$$
for a common $c>0$, uniformly in bias. The lead prices in the integral are the stated constants.

## 2. Center each affine approximation at that probe's own Fermi level

Let $\phi$ have derivative proportional to $(1-u^2)^3$ on $[-1,1]$, increasing there from zero to one, and be constant outside. It has three bounded continuous derivatives. For each probe set
$$
 u_i=(z_i-z_0)/t,\qquad
 \xi_i=(\beta_i-\beta)/\beta_i,\qquad
 h_i=\xi_i z_i/t,\qquad d_i=u_i-h_i.
$$
Now $d_i$ is constant in energy, equal to $u_i$ at $z_i=0$. Take the affine price
$$
 p_i=v[\phi(d_i)+h_i\phi'(d_i)] .
$$
With $D=\delta/(2\beta)$ we have uniformly
$$
 |\xi_i|\lesssim\delta,\qquad
 |\xi_i^2-D^2|\lesssim\delta\gamma+\delta^3\lesssim\delta\rho.
$$
Indeed the numerator $(\beta_i-\beta)^2$ differs from $\delta^2/4$ by at most $\delta\gamma$ and replacing $\beta_i^{-2}$ by $\beta^{-2}$ costs $O(\delta)$.

We use the following auxiliary function, with $[\,\cdot\,]_{[0,1]}$ denoting clipping to $[0,1]$:
$$
 \Phi_x(u)=[G(u)]_{[0,1]},\qquad
 G(u)=\phi(u)-\tfrac12 D^2 (z_0/t+u)^2\phi''(u).
$$
The clipping is important because $z_0/t$ is unbounded. We show that $\Phi_x$ is nondecreasing for every $x$ when $\delta$ is sufficiently small.

On $-1<u<0$, let $f=\phi'>0$, so $f'>0$. Log concavity of $f$ gives $\phi f'\le f^2$ by integrating $f'(s)/f(s)\ge f'(u)/f(u)$ against $f(s)$ from $-1$ to $u$. Direct differentiation gives
$$
 ff''/(f')^2=(5u^2-1)/(6u^2)\le2/3.
$$
Where $G>0$, writing $W=z_0/t+u$, we have $D^2 W^2f'/2\le\phi$. Thus $D^2|W| f'\le\sqrt{2}D f$ and $D^2 W^2 f''/2\le 2f/3$, the latter immediate when $f''\le0$. Consequently
$$
 G'=f-D^2 W f'-D^2 W^2f''/2
     \ge(1/3-\sqrt{2}D) f>0.
$$
This proves monotonicity after clipping on the left half, where $G\le\phi\le1/2$. Reflection $u\mapsto-u$, $z_0\mapsto-z_0$ gives the right half. Both agree at $1/2$ in value at zero, and the tails are unchanged.

## 3. A local error estimate with no growing bias factor

We claim that for each probe
$$
 |p_i-\widetilde p_i|
 \le C\min\{\delta |z_i|,\ \delta\rho (|z_i|^2+|z_i|^3)\}. \tag{2}
$$
Taylor expansion at $u_i$ gives
$$
 p_i/v=\phi(u_i)-\tfrac12 h_i^2\phi''(u_i)+O(|h_i|^3).
$$
Since $z_0/t+u_i=z_i/t$, the difference from $G(u_i)$ is bounded by
$C(\delta\rho |z_i/t|^2+\delta^3 |z_i/t|^3)$.

Clipping $G$ adds at most the distance of $p_i/v$ from $[0,1]$ to that error. This distance is $O(|h_i|^3)$. Indeed, for $d_i\in(-1,1)$ let $r=1-|d_i|$. Then $\min(\phi(d_i),1-\phi(d_i))\gtrsim r^4$ and $\phi'(d_i)\lesssim r^3$. An overshoot requires $r\lesssim |h_i|$, and its size is $O(|h_i| r^3)$, which suffices for $|h_i|\le1$. The bound for $|h_i|\ge1$ is immediate from bounded $\phi'$. Outside $(-1,1)$ there is no overshoot.

The linear bound follows separately by comparing $p_i/v$ and $\Phi_x(u_i)$ to $\phi(u_i)$. The errors are respectively $O(|h_i|)$ and $O(\min(1,D^2 |z_i/t|^2))$. Multiplying both estimates by $v$ proves (2) by (1).

## 4. Integrate using the entropy budget

Recall $\Sigma=Q/2-P=\int\sum_{i<j}T_{ij}|z_i-z_j||f_i-f_j|\,dx$. For probe incidences with $|z_i-z_j|\ge |z_i|/2$, (2) bounds the total integrated price error against the currents by $C\delta\Sigma$, counting each edge at most twice. Else the mean value theorem gives
$$
 |f_i-f_j|\le e^{-|z_i|/2}|z_i-z_j|.
$$
By Cauchy–Schwarz the remaining error is at most
$$
 C\delta\rho\sqrt{2\Sigma}
 \left(\int\sum_{i\ {\rm probe},j}T_{ij}
       (|z_i|^2+|z_i|^3)^2e^{-|z_i|/2}\,dx\right)^{1/2}
 \le C'\delta\rho\sqrt{M\Sigma}.
$$
The last step changes variables separately at each probe using $dx=dz_i/\beta_i$ and the incident capacity bound. It is uniform in all intercepts and in the bias.

The affine prices integrate against zero probe moments. Hence $P\le p-c+C''(\delta\Sigma+\delta\rho\sqrt{M\Sigma})$. For $P\ge p$ we have the uniform entropy bound $\Sigma\le Q_*/2-p$, proving $M\gtrsim(\delta\rho)^{-2}$.

## 5. Preparing the matching upper construction at any strict target

Fix one bias and one finite reciprocal system beating $p$ at the prescribed heat condition. Only existence is needed since $p<P_{\rm free}$. For the heat cap use the finite contact preparation in [the rational construction](../2026-12-19-contacts/rational.md), mixing with a small amount of the strict example. This gives the data of Section 3 of the narrow-temperature proof, with strict heat slack.

For exact heat we give a separate argument so that no assumption on the saturation of a heat inequality is needed. Retain the original external operations as a mixture of contact labels at each energy. Use the direct weight $T_{HC}$. On its complement independently choose the hot and cold contacts with conditional probabilities proportional to their original lead transmissions, dividing by $1-T_{HC}$ and including reflection for unused capacity. If $T_{HC}=1$ the complement is empty. Fresh labels may be used for each occurrence of a probe. This preserves all five integrated contact data $(N,W,R,Q,P)$ of the original external operations. Here $N=W=0$ by probe balance and $R\ge0$ by the nonnegative internal entropy production. These moments are absolutely integrable for the fixed finite system.

There exists a bounded interval of negative physical energy with direct heat $D_0>Q_*$ at full transmission. Indeed the heat on the whole negative half-line is
$$
 \int_0^\infty s[F(s/2)-F(s+v)]\,ds
 \ge 3\int_0^\infty sF(s)\,ds=\pi^2/4>Q_*.
$$
Use an additional direct label on such a bounded interval, with a common coefficient $\tau$. Let the strict contact example have heat $Q_0<Q_*$, its two independent hot controls, and strictly positive reserve. Mix weights $\theta,L\theta,1-(1+L)\theta$ of the strict example, the additional direct design and the original external design, respectively. At
$$
 \tau=\frac{Q_*+(Q_*-Q_0)/L}{D_0}
$$
the heat is exactly $Q_*$. Choose $L$ large and fixed for $0<\tau<1$, then $\theta>0$ small enough to retain the strict power margin. The mixture has $R>0$ and the hot controls together with $\tau$ span the three totals $N,W,Q$.

Truncate to sufficiently large bounded support, retaining the extra labels in full, and perform the finite-cell approximation of Section 1 of the rational construction, using slope $\beta$ and distinct intercepts for the contacts. All five data and the three derivative columns converge by integrability and compact approximation. The controls remain affine, so restoring $N=W=0$ and $Q=Q_*$ exactly uses interior controls near the original settings. This gives the requisite finite data with a grouped direct adjustment independent of both probe totals.

The prescribed-set construction now applies to these fixed data, including the grouped direct control whenever equality is required. This proves the upper bound with the stated restrictions.
