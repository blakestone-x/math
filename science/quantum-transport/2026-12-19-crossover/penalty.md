---
title: "The logarithmic cost of a finite channel budget above the crossover"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

Use [the uniform two-probe model](leading.md). Write $P_{\rm pair}(\delta)$ for the power supremum with two probes and unrestricted finite mode counts. The limit here is $N\delta\to\infty$, **uniformly for all sufficiently small positive $\delta$**, which may even stay fixed. Put
$$
 \Lambda=\log(N\delta),\qquad Y=\Lambda-3\log\Lambda .
$$
The proposed loss starts at order $\delta/\Lambda^2$. The next term determines the bias to additive $o(1)$, in a temperature-dependent normalization. In particular, along every sequence with $\delta\downarrow0$ and $N\delta\to\infty$,
$$
 \boxed{\displaystyle
 P_{\rm pair}(\delta)-P_N(\delta)
 \sim \frac{d C_\infty\,\delta}{\log^2(N\delta)}.}
$$
Here $d=\pi^2/3$ and $C_\infty=dT_H\Delta^2/(T_H+T_C)$. The reference is the two-probe free-mode supremum. More probes can improve that reference. There is no upper restriction on $\log(N\delta)$.

## 1. Reference and constants

We use the exact small-heat two-probe frontier from the companion paper [An exact small-heat limit with two unrestricted reservoirs](../2026-12-19-one-resonance/affine.md). Set $\eta=\Delta/T_H$, $\tau=1/T_C$,
$$
 J_F(u)=u((1-2u/d)^{-1/2}-1),\qquad
 \mathcal A(Q,P)=\tau(\eta Q-P)
       -T_H J_F(Q/T_H^2)-T_C J_F((P-Q)/T_C^2).
$$
The free-mode frontier at small heat is the root $\mathcal A(Q,P)=0$. At sufficiently small relative deficit the reference is
$$
 P_{\rm pair}(\delta)=\delta p_\delta,\qquad
 A_\delta(p_\delta)=0,\qquad
 A_\delta(p)=\delta^{-2}
       \mathcal A\!\left(\frac{\delta p}{\eta(1-\delta)},\delta p\right)
$$
using the root near $C_\infty$. Indeed the frontier increases and its efficiency strictly decreases near zero by Taylor expansion. All admissible heat inputs are $O(\delta)$ by the [directional upper bound](../2026-12-19-jeffreys/frontier.md). The intersection can be approached by taking slightly smaller heat then approaching the supremum there. We have
$$
 A_0(p)=\tau p(1-p/C_\infty),\qquad
 a_\delta=-A'_\delta(p_\delta)=\tau+O(\delta).
$$
These functions extend smoothly to $\delta=0$. For $p=P/\delta$ near $C_\infty$, one has $\mathcal A(Q,P)\le\delta^2 A_\delta(p)$ under the efficiency inequality, since $\partial_Q\mathcal A=\tau\eta+O(\delta)>0$.

At the reference $P^*=\delta p_\delta$, $Q^*=P^*/[\eta(1-\delta)]$, use the two signed heats
$$
 u_H^*=Q^*/T_H^2,\qquad u_C^*=(P^*-Q^*)/T_C^2.
$$
For each lead define
$$
 \Theta_i=T_i\sqrt{1-2u_i^*/d},\quad
 k_i^*=T_i/\Theta_i-1,\qquad t_i^*=J_F'(u_i^*).
$$
Use $\kappa=\Delta/(\Theta_H-\Theta_C)$ and $c_*=\Theta_C^{-1}-\Theta_H^{-1}$, both strictly positive. The coefficients below all depend on $\delta$:
$$
 \begin{aligned}
 R&=p_\delta\kappa/\Delta,&
 B_*&=\sum_{i=H,C}\frac{2+k_i^*+t_i^*}{2T_i},\\
 H_*&=\sum_{i=H,C}
     \frac{k_i^*(t_i^*-k_i^*)}{24(2+k_i^*)^3T_i^2},&
 \Gamma&=B_*R^2/a_\delta,\\
 D_*&=\tfrac23\sqrt{2c_*}\,R^{3/2},&
 w_*&=2\log(4a_\delta\Gamma/D_*).
 \end{aligned}
$$

**Proposed theorem.** Uniformly for $0<\delta\le\delta_0$ with $\delta_0$ sufficiently small and $N\delta\to\infty$,
$$
 \boxed{\displaystyle
 \frac{P_{\rm pair}(\delta)-P_N(\delta)}{\delta}
   =\frac{\Gamma}{Y^2}
     +\frac{4\Gamma-2\Gamma w_*-\delta H_* R^3/a_\delta}
            {\Lambda^3}
     +o(\Lambda^{-3}).} \tag{1}
$$
Attaining this precision, i.e. losing only $o(\delta/\Lambda^3)$ from $P_N$, requires
$$
 \kappa v=Y+w_*+o(1). \tag{2}
$$
In the joint limit $\delta\downarrow0$ we have $\kappa\to1$, $\Gamma\to d C_\infty$ and $H_*=O(\delta^2)$. In that case $w_*$ tends to the constant term of the large-product scalar optimizer in [the leading proof](leading.md). The $\kappa$ factor in (2) matters when $\delta\log(N\delta)$ is not small.

## 2. Localization of candidate sequences

We may test sequences with
$$
 0\le p_\delta-p\le\Gamma/Y^2+C_0/\Lambda^3,\qquad p=P/\delta,
 \tag{3}
$$
for a fixed sufficiently large $C_0$. The lower construction below verifies this precision independently. Give each lead its own coordinate $x=(E-\mu_i)/T_i$. For either lead write the logit of its corresponding probe as $x+kx+b$. Define from the actual moments
$$
 u_H=Q/T_H^2,\quad u_C=(P-Q)/T_C^2,\qquad
 n_H=I/T_H,\quad n_C=-I/T_C,\qquad I=P/V.
$$
For each lead set
$$
 t=J_F'(u),\quad U_0(k)=\tfrac d2(1-(1+k)^{-2}),\quad
 K=U_0^{-1}(u).
$$
Use $K$ in this section for the inverse at that lead. In particular $t=2K+O(K^2)$, $|K|\asymp\delta$ and $|t|\asymp\delta$.

For an arbitrarily small fixed $\omega>0$ and an arbitrarily large fixed $v_0$, we may assume $v\ge v_0$ and
$$
 |k-K|+|b|\le\omega\delta \tag{4}
$$
at both leads after relabeling, by making $\delta_0$ small enough and the threshold on $\Lambda$ large enough. Indeed otherwise there would be violations along $\delta\to0$, $\Lambda\to\infty$. Along that subsequence (3) gives $p\to C_\infty$. The leading proof forces $v\to\infty$ and the [escaping-bias contact estimate](escape.md), equation (3), gives the affine gaps $\delta h$ at hot and $-\delta k(E)$ at cold up to $o(\delta)$ in the local coefficients. The slopes in local coordinates are $u_i/d+o(\delta)=K_i+o(\delta)$ because $Q-UI=O(\delta^2)$, and both intercepts are $o(\delta)$. This proves the assertion, including its uniformity for fixed small $\delta$. Also $|n_i|\le C\delta/v$, so the ratio $|n_i|/\delta$ may be made uniformly small.

## 3. Sharp contact price through the cubic particle term

For one lead use
$$
 A_F(t)=tu-J_F(u),\qquad D_0=(2+K+t)/2,\qquad r=2D_0 n .
$$
Give each lead price $tx+r$ in its own coordinate. The integrated score for the corresponding contact, after subtracting entropy and dividing by $T_i$, is bounded above by
$$
 L=\int [((t-k)x+r-b)(F(x)-F(x+kx+b))]_+\,dx .
$$
Let $z=b/(1+k)$. Uniformly in (4) one has
$$
 L\le A_F(t)+D_0 n^2
   +\frac{K(t-K)}{24(2+K)^3}|n|^3
   -c_0\left[(k-K)^2+(z-n)^2\right]+O(\delta^2/v^4)
 \tag{5}
$$
for some $c_0>0$. The cubic term describes a short interval where reflecting the contact saves entropy.

In fact without the positive part the exact integral is
$$
 (t-k)U_0(k)+r z-\frac{2+k+t}{2}z^2
 =(t-k)U_0(k)+D_0 n^2-D_0(z-n)^2-\tfrac12(k-K)z^2 .
$$
The full-line Fermi moments used here are $z$ and $U_0(k)-z^2/2$. The first term is bounded by $A_F(t)-c_1(k-K)^2$ by uniform local convexity of $J_F$ and $J_F(U_0(k))=kU_0(k)$. In the last term use $z^2\le2n^2+2(z-n)^2$ and absorb its cost into a small fraction of the two quadratic losses plus $O(n^4)$.

It remains to estimate the effect of removing the negative part. At $k=K$, $b=(1+K)n$, the interval of negative score lies between the roots
$$
 -\frac{(1+K)n}{K},\qquad -\frac{(1+t)n}{t-K}.
$$
Its length is exactly $|n|/(2+K)$ since
$t-K=U_0(K)/U_0'(K)=K(1+K)(2+K)/2$.
The roots are $O(1/v)$. The mean Fermi density over the logit segment is $1/4+O(1/v^2)$ there. Integrating the negative product of the two linear factors therefore gives the cubic term in (5) up to $O(\delta^2/v^5)$.

To control its variation put $e=|k-K|+|z-n|$ and $q=(|n|+e)/\delta$. At either set of parameters the negative interval lies in $|x|\le C q$ because $k$ and $t-k$ have the same sign and magnitudes comparable to $\delta$. There the two factors have magnitude $O(\delta q)$ and change by $O(e)$. Hence the integrated negative part changes by at most $C\delta q^2 e$. This is bounded by $C e^3/\delta+C n^2 e/\delta$. Absorb the first term into the quadratic losses by (4) and the large choice of $v_0$, and the second by the same losses plus $O(n^4/\delta^2)=O(\delta^2/v^4)$. This proves (5).

The three positive terms in (5) can be attained up to $O(\delta^2/v^4)$ while **preserving the desired moments**. Use transmission one outside the fixed negative interval of the reference parameters $k=K,b=(1+K)n$ and reflection inside. At those parameters the full-line moments are $n,u-n^2/2$, and deleting the interval changes them by $O(\delta/v^2)$ since its length is $O(1/v)$ and the current there is $O(\delta/v)$. Adjust $k,b$ by $O(\delta/v^2)$ to restore exactly $(n,u)$. The full moment Jacobian tends to the nonsingular logistic Gram matrix when ordered by $(b,k)$, and removing the short fixed interval changes it by $O(1/v)$. Second derivatives are uniformly bounded on a fixed neighborhood, so a uniformly bounded inverse and ordinary contraction suffice. The full score formula and the variation estimate on the fixed removed interval now give the claimed accuracy.

## 4. Locating the crossing to bounded accuracy

Let $B(u)$ and $H(u)$ denote $B_*,H_*$ evaluated at the actual $u_i$ instead of $u_i^*$. Give the two probes zero prices. For the three edges $HC,HB,AC$, retain the integral $D_{\rm loss}$ of the **negative part in absolute value** of the score, multiplied by the actual transmissions. The score is the price difference times the particle current minus the edge entropy. The positive parts integrate to at most
$$
 C\delta^3 v^3 e^{-v/2}. \tag{6}
$$
Indeed by (4) each wrong logit gap has slope bounded away from zero, its value at $E=U$ is $O(\delta v)$, and the price has size bounded by $C\delta(v+|E-U|)$. Thus the profitable interval has length $O(\delta v)$ about $U$, where all logits are $v+O(\delta v)$ and both the price and the logit difference are $O(\delta v)$.

Integrating the prices against the actual signed moments, and using (5) with $rn=2D_0 n^2$, gives
$$
 \mathcal A(Q,P)\ge B(u) I^2-H(u) I^3
     +c_2\sum_i[(k_i-K_i)^2+(z_i-n_i)^2]
     +\sigma_{AB}+D_{\rm loss}-O(\delta^2/v^4).
 \tag{7}
$$
Here $\sigma_{AB}$ is the internal entropy. The error includes (6). As $v_0$ is large and $I\asymp\delta/v$, the first term absorbs the cubic and error with a fixed positive fraction left. Since $\mathcal A(Q,P)\le\delta^2 A_\delta(p)=O(\delta^2/\Lambda^2)$, this proves
$$
 v\gtrsim\Lambda,\quad |k_i-K_i|+|z_i-n_i|=O(\delta/\Lambda),
 \qquad \sigma_{AB}+D_{\rm loss}=O(\delta^2/\Lambda^2).
 \tag{8}
$$
Also $0\le P/[\eta(1-\delta)]-Q=O(\delta^2/\Lambda^2)$ by the positive derivative in $Q$. In particular $u_i-u_i^*=O(\delta/\Lambda^2)$. If $X$ is the common logit at the crossing of $A,B$, then
$$
 X=\frac{\mu_B-\mu_A}{T_A-T_B}
   =\kappa v+O(\delta v/\Lambda). \tag{9}
$$
Indeed $T_A,T_B$ differ from their reference temperatures by $O(\delta/\Lambda)$ and $|\mu_A|+|\mu_B-V|=O(\delta/\Lambda)$.

The three wrong particle currents have integrated absolute values $O(I/\Lambda^2)$. To see this, on $|d_{ij}|\ge C_3\delta v$ with $d_{ij}=x_j-x_i$ and a sufficiently large fixed $C_3$, the price difference has magnitude at most $|d_{ij}|/2$ by slope separation. The negative score then pays at least half the entropy. Use the bound on $D_{\rm loss}$ in (8). On the complementary interval the particle integral is $O(\delta^2 v^2 e^{-v/2})$ by the same argument as (6), decreasing $\delta_0$ if necessary. Thus the signed integrated internal current is $I(1+O(\Lambda^{-2}))$ by particle balance.

Split this current at gap $y=x_B-x_A$ of magnitude $C_4\delta v/\Lambda^2$. The larger gaps contribute at most half the current in absolute value by (8) for a sufficiently large fixed $C_4$. At smaller gaps the mean density is bounded above by $C\exp(-\kappa v+C\delta v/\Lambda)$ by (9) and slope separation. There are at most $N$ channels. Integrating in $y$ gives
$$
 \frac{\delta}{v}\lesssim N(\delta v/\Lambda^2)^2
                      \exp(-\kappa v+C\delta v/\Lambda).
$$
Taking logarithms first gives $v=O(\Lambda)$ and then
$$
 y_0:=\kappa v\le\Lambda-\log\Lambda+O(1). \tag{10}
$$

We also have the rough but uniform bound
$$
 \sigma_{AB}\gtrsim \delta^2 e^{(y_0-\Lambda)/2}\Lambda^{-3/2}. \tag{11}
$$
Indeed for $|y|\le1$ the mean density is at most $C e^{-y_0}$ by (9). Take a sufficiently small fixed multiple of $\sqrt{I e^{y_0}/N}$ as the gap threshold. This tends to zero by (10). The smaller gaps carry at most half the current by integration, so the larger ones must pay at least a constant times $I$ times the threshold.

Write $w=y_0-Y$. Since $v\asymp\Lambda$, (7) and Taylor expansion of $A_\delta$ give
$$
 p_\delta-p\ge \frac{\Gamma}{y_0^2}
         +\frac{c_5 e^{w/2}}{\Lambda^3}
         +\frac{c_6}{\delta^2}\sum_i[(k_i-K_i)^2+(z_i-n_i)^2]
         -\frac{C}{\Lambda^3}.
$$
Here replacing $B(u)$ by $B_*$ and $p$ by $p_\delta$ in the quadratic costs $O(\Lambda^{-4})$ in normalized power. Use the supporting tangent $y_0^{-2}\ge Y^{-2}-2w/Y^3$ and compare with (3). The function $c_5e^{w/2}-2\Gamma(\Lambda/Y)^3w$ tends uniformly to infinity at either end of the real line, since $\Gamma$ stays bounded above and below by positive constants. Therefore
$$
 w=O(1),\qquad |k_i-K_i|+|z_i-n_i|=O(\delta\Lambda^{-3/2}).
 \tag{12}
$$
In particular (9) sharpens to $X=y_0+o(1)$, even at fixed small deficit, and the actual slope difference is $c_*+o(1)$.

## 5. Sharp internal cost and optimization

Set $l=\sqrt{2c_* I e^{y_0}/N}$, of order $\delta/\Lambda^2$ by (12). For $0<y=x_B-x_A<l$ the mean Fermi density is $(1+o(1))e^{-y_0}$ uniformly. Dropping the nonpositive contributions outside this interval gives
$$
 l I_{AB}-\sigma_{AB}
    \le (1+o(1))\frac{N e^{-y_0}l^3}{6c_*}.
$$
Hence $\sigma_{AB}\ge(1-o(1))2l I/3$, or
$$
 \sigma_{AB}/\delta^2
    \ge (D_* e^{w/2}+o(1))\Lambda^{-3}. \tag{13}
$$
Substitute in (7). The squared-current term contributes $\Gamma/y_0^2$ to normalized loss up to $O(\Lambda^{-4})$. The cubic term contributes $-\delta H_* R^3/(a_\delta\Lambda^3)+o(\Lambda^{-3})$. Expanding $1/y_0^2$ at $Y$ gives
$$
 \Lambda^3\left(p_\delta-p-\frac{\Gamma}{Y^2}\right)
 \ge -2\Gamma w+\frac{D_*}{a_\delta}e^{w/2}
      -\frac{\delta H_* R^3}{a_\delta}+o(1).
$$
The strictly convex expression is minimized at $w_*$ with the value in (1). Its second derivative is uniformly positive for bounded $w$, proving the bias statement at the claimed precision.

## 6. Matching construction

Fix a small constant $\epsilon>0$, set $v=(Y+w_*)/\kappa$, and choose $p$ so that its normalized loss $p_\delta-p$ equals the two displayed terms in (1) plus $\epsilon/\Lambda^3$. Put $P=\delta p$, $Q=P/[\eta(1-\delta)]$. Use one contact mode on each side, with the filtered contact construction following (5), restoring exactly the particle and energy moments $(I,Q)$ in the hot-to-cold orientation. The resulting contact scores attain (5) with the quadratic penalty absorbed into the $O(\delta^2/v^4)$ remainder. There are no direct or wrong contacts. The internal entropy required by the desired moments equals
$$
 \mathcal R=\mathcal A(Q,P)-B(u)I^2+H(u)I^3+O(\delta^2/v^4)
  =\frac{\delta^2}{\Lambda^3}
    \big[D_*e^{w_*/2}+a_\delta\epsilon+o(1)\big].
$$
The first equality follows by subtracting the two realized contact entropies from the total. The second uses the same Taylor expansions as in Section 5 and $D_*e^{w_*/2}=4a_\delta\Gamma$. The missing internal moments $(I,Q)$ have mean logit gap $s=(x_B-x_A)(Q/I)=\mathcal R/I$ by the affine gap identity.

The constructed parameters satisfy $X=y_0+o(1)$, where $y_0=\kappa v$. In fact the contact corrections are $O(\delta/v^2)$ and $u_i-u_i^*=O(\delta/\Lambda^2)$, so the perturbations of the slopes relative to the reference are $O(\delta/\Lambda^2)$ and the deviations of the chemical potentials from the leads are $O(\delta/\Lambda)$. Use $N-1$ parallel internal channels starting at gap zero. At unit transmission the gap endpoint needed for particle current $I$ is $(1+o(1))l$ by the same density estimate as in (13), with $1-1/N\to1$. The resulting internal entropy is $(D_*e^{w_*/2}+o(1))\delta^2/\Lambda^3$, strictly below $\mathcal R$.

Increase the endpoint to give mean gap exactly $s$. This is possible since $s=O(\delta/\Lambda^2)$ and at endpoint $2s$ the mean is $(4/3+o(1))s$, while the mean varies continuously and strictly increasingly with the endpoint. Thin by a common transmission to reach exactly $I$. The mean forces the energy moment to be exactly $Q$ as well. All operations are disjoint reciprocal swaps, with reflection on any unused modes. Sending $\epsilon$ to zero proves (1) and justifies the initial restriction (3).

No uniform rational order, upper energy cutoff or lower linewidth is imposed. In particular the leading logarithmic mode penalty concerns energy-dependent measurable reciprocal scattering.

## 7. Exact heat or a heat cap in place of prescribed efficiency

The same result has a direct fixed-heat form. Let $q>0$ be sufficiently small and use either $Q=q$ or $0<Q\le q$. Write $P^*=p_2(q)$ for the free-mode two-probe root, and $P_N^{\rm heat}(q)$ for the supremum under the chosen heat convention with $N$ modes per probe. In the constants of Section 1 make the following substitutions:
$$
 Q^*=q,\quad p_\delta\ \mapsto\ P^*/q,\quad
 a_\delta\ \mapsto\ a=-\partial_P\mathcal A(q,P^*)=(1+t_C^*)/T_C,\qquad
 \Lambda=\log(Nq),\quad Y=\Lambda-3\log\Lambda .
$$
Energy and temperature units are fixed in this expression. In particular $R=P^*\kappa/(q\Delta)$. Define $\Gamma,D_*,w_*,H_*$ by the same formulas with these substitutions. Then, uniformly for small positive $q$ and $Nq\to\infty$,
$$
 \boxed{\displaystyle
 \frac{P^*-P_N^{\rm heat}(q)}{q^2}
  =\frac{\Gamma}{Y^2}+
   \frac{4\Gamma-2\Gamma w_*-qH_*R^3/a}{\Lambda^3}
   +o(\Lambda^{-3}).}
$$
The same necessary bias relation (2) holds at this precision. As $q\downarrow0$, $\Gamma\to (1+T_C/T_H)/T_H^2$.

Here is the precise transfer. Consider $P^*-P=O(q^2/\Lambda^2)$, the counterpart of (3). For the cap, monotonicity of the two-probe root with derivative approaching $\eta>0$ implies $q-Q=O(q^2/\Lambda^2)$. By the Taylor expansion of $\mathcal A(q,P^*)=0$,
$$
 \delta_{\rm eff}=1-P/(\eta Q)
   \sim \frac{\eta q}{C_\infty}
 \quad(q\to0,\ \Lambda\to\infty).
$$
Thus $N\delta_{\rm eff}\to\infty$ and $P/\delta_{\rm eff}\to C_\infty$ in this joint limit. The same contradiction argument as in Section 2 gives (4) uniformly now with $q$ on its right, including fixed sufficiently small $q$. All the contact estimates and (6)–(13) use only the scales $|t_i|,|K_i|,P\asymp q$, $|n_i|=O(q/v)$ and the near-reference errors. Replace $\delta$ in those estimates by $q$. In place of the efficiency residual use
$$
 \mathcal A(Q,P)\le\mathcal A(q,P)
   =a(P^*-P)+O((P^*-P)^2).
$$
Also $u_i-u_i^*=O(q^2/\Lambda^2)$, $P/q=P^*/q+O(q/\Lambda^2)$ and $I\sim q R/\Lambda$ after localization. Substituting gives the displayed normalized loss by the identical minimization. The construction in Section 6 uses $Q=q$ and $P$ set by the displayed loss with an additional $\epsilon q^2/\Lambda^3$. The two contacts and the internal transfer restore the exact moments in either convention.
