# Necessary allocations of modes across probe temperatures

Use the hypotheses, notation, and prices of [the uniform-bias mode bound](unrestricted-bias.md). Let $m_i$ count the modes of probe $i$, and $\rho=\max(\delta^2,\gamma)$. Fix the target $p>P_*$ and assume $P\ge p$. All estimates below are uniform in the bias, allowed set, and intercepts. They concern the actual temperatures used in the device.

## 1. A bound for every pair of reference temperatures

For any $a,b$ in the allowed interval, including $a=b$, one has
$$
 \boxed{\displaystyle
 \sum_i m_i\left[
   (\beta_i-a)^2(\beta_i-b)^2+
   \left|\beta_i-\tfrac{a+b}{2}\right|^6
 \right]\ \ge c_p>0.} \tag{1}
$$
The endpoints need not be used and the reference temperatures need not occur.

In Sections 1–4 of the uniform-bias proof replace $\beta$ with $\beta'=(a+b)/2$ and $D$ with $|a-b|/(2\beta')$. The auxiliary lead bound still has a fixed margin. Indeed, at bounded bias the change of slope in $z_0=(1-\beta')v+\beta' x$ costs an integrated $O(\delta)$, by the mean value theorem and exponential decay of $F'$ uniformly for slopes in $[0.49,1.01]$. For large bias use $w=x+v/2$ as before. A profitable hot contact requires $(\beta'-1/2)w>v/8$, so $w>v/5$ or $w<-10v$. On the former half-line bound its occupation gap by $e^{-h}$, on the latter by $e^{z_0+t}$. A profitable cold contact requires $(1-\beta')w>3v/8$, so $w>2v/3$ or $w<-10v$. Bound the gap by $e^{-z_0+t}$ or $e^x$, respectively. These integrals decay exponentially uniformly, so a sufficiently large fixed bias cutoff works.

For each probe define
$$
 A_i=|(\beta_i-a)(\beta_i-b)|+|\beta_i-\beta'|^3.
$$
The identity
$(\beta_i-\beta')^2-(a-b)^2/4=(\beta_i-a)(\beta_i-b)$
gives $|\xi_i^2-D^2|\lesssim A_i$ since replacing $\beta_i^{-2}$ by $(\beta')^{-2}$ in $\xi_i^2$ costs $O(|\beta_i-\beta'|^3)$. Also $|\xi_i|^3\lesssim A_i$. Thus the error estimate holds with $\delta\rho$ replaced separately by $A_i$, and with the same linear bound $C\delta |z_i|$. The entropy argument gives
$$
 P\le p-c+C\left(\delta\Sigma+
       \sqrt{\Sigma\sum_i m_i A_i^2}\right).
$$
The uniform entropy cap proves (1).

**Three separated groups.** Suppose $M\le C_0\delta^{-4}$ for a fixed $C_0$. There exist $\eta,c'>0$ independent of $\delta$ such that for every pair $a,b$, at least $c'\delta^{-4}$ modes lie outside both $\eta\delta$ neighborhoods. Indeed within the two neighborhoods the left side of (1) is bounded by $C_0(\eta^2+\delta^2)$, and each outside mode contributes at most $\delta^4+\delta^6$. Choose $\eta$ sufficiently small. Consequently at least three groups of inverse temperatures separated by distances comparable to $\delta$ must each carry a fixed fraction of all modes. To see this, partition the interval into a fixed number of cells of lengths at most $\eta\delta/4$. Select a cell with maximal mass, then one with maximal mass outside the neighborhood of its center, then one outside the two neighborhoods. At each step the largest available mass is bounded below by the guaranteed remaining mass divided by the number of cells. The selected cells have mutual separation at least $\eta\delta/2$.

**Three levels with unequal spacing.** Suppose three inverse temperatures are used, the two endpoints and one value at distance $\gamma$ from the nearer endpoint. Assume $\delta^2=o(\gamma)$ and $M\le C_0(\delta\gamma)^{-2}$. The nearer endpoint and the interior value must each carry order $(\delta\gamma)^{-2}$ modes, and the far endpoint must carry at least order $\delta^{-4}$. Indeed take as references the two levels other than the one being bounded. The sixth-power term is $O(M\delta^6)=o(1)$, and the product in (1) is nonzero only at the remaining level.

## 2. Both rows must carry the optimal order in a two-value device

For a distinguished inverse temperature $b$, put $M_{\ne b}=\sum_{\beta_i\ne b}m_i$. For devices of at most polynomial total size $M=O(\delta^{-s})$, with $s$ fixed, we claim
$$
 \boxed{\displaystyle M_{\ne b}\gtrsim(\delta\rho)^{-2}.} \tag{2}
$$
In particular with just two allowed levels **each** needs at least order $\delta^{-6}$ modes for a polynomial-size family. A single auxiliary one-mode reservoir cannot attain this rate.

Use the original affine and auxiliary prices of the uniform-bias proof. The ordinary comparison drops all auxiliary internal rewards. For edges joining two probes at inverse temperature $b$, keep the actual affine reward instead. We show its positive part integrates to $o(1)$.

At fixed energy, the affine price evaluated on probes in that row is the same function of the logit $z$,
$$
 p(z)=v[\phi(d)+\xi z\phi'(d)/t],\quad
 \xi=(b-\beta)/b,\qquad d=((1-\xi)z-z_0)/t .
$$
Its derivative is
$$
 p'(z)=\frac vt\left[\phi'(d)+
                 \frac{\xi(1-\xi)z}{t}\phi''(d)\right]
       \ge -C\delta |z|.
$$
Put $L=\delta^{-1/2}$. Where both logits have magnitude at most $2L$, the positive part of the reward is thus bounded by $C\sqrt\delta$ times the entropy production of that edge. If the larger magnitude exceeds $2L$ and the logit gap is at least half that larger magnitude, apply the linear price error bound at both ends and drop the auxiliary reward. This costs at most $C\delta$ times the entropy. In the remaining region both logits have magnitude above $L$ and the entire connecting segment has magnitude above half the larger one. Apply the squared-error Cauchy–Schwarz estimate of the uniform-bias proof on this tail. It costs at most
$$
 C\delta\rho e^{-L/8}\sqrt{M\Sigma},
$$
since $e^{-|z|/2}\le e^{-L/4}e^{-|z|/4}$ there. This tends to zero for polynomial $M$.

For all remaining edges carry out the usual comparison with the auxiliary prices. When $|z_i-z_j|\ge |z_i|/2$ the incidence at a probe $i$ costs at most $C\delta$ times the edge entropy. Otherwise, for the squared-error integral, charge the incidence to $i$ if $\beta_i\ne b$. If $\beta_i=b$, charge it to $j$, which is a lead or a probe outside the distinguished row. Indeed $|z_i|/2<|z_j|<3|z_i|/2$ gives
$$
 (|z_i|^2+|z_i|^3)^2e^{-|z_i|/2}
 \le C (|z_j|^2+|z_j|^3)^2e^{-|z_j|/3}.
$$
By reciprocity each charged vertex pays at most twice its incident capacity times an integrable weight in its own logit. Both leads have slopes bounded below. Thus
$$
 P\le p-c+o(1)+C\delta\rho\sqrt{(M_{\ne b}+2)\Sigma},
$$
which proves (2). The polynomial-size assumption is used only to discard the exponentially suppressed same-row tail.
