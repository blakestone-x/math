---
title: "Sharp price of the third reservoir"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

Keep the [three-reservoir model and notation](threshold.md) and the constants $D_N,w_l,E_n$ of [the approximation theorem](quantization.md). Put $m=Mq$, $U=(H+C)/H^3$, $v=V/(H-C)$ and $L=\pi^2/3$. For arbitrary joint limits $q\downarrow0$, $m\to\infty$, the three-probe bound strengthens to
$$
 \boxed{\displaystyle
 p_\infty(q)-p_{3,M}(q)\sim
          \frac{U q^2}{\log^2 m}+D_3 q^4,
 \qquad D_3=w_H E_1+w_C E_2.}
$$
This holds for exact heat and for a positive heat cap. The leading charge cost is unchanged from [two reservoirs](two-crossover.md), while the fourth-order term is strictly smaller. The third probe optimally serves the cold contact at this order, since $w_C>w_H$ and $E_2<E_1$. Achievability permits distinct states and passive reciprocal rational scattering of unrestricted order.

If $q\log m\to0$, Section 2 of [the threshold proof](threshold.md) already gives the result since the fourth-order term is negligible. By subsequences it remains to prove it when $q\log m$ is bounded below by a fixed positive number. In this case the displayed scale is comparable to $q^4$.

## Lower bound on loss

Consider any sequence with power gap $O(q^4)$. By the frontier bound $v\gtrsim1/q$, and the weighted cut of [the threshold proof](threshold.md) gives $v\le(1+o(1))\log m$. Use the charge-tilted prices and contact losses $\mathcal L$ from (8)–(9) of [the two-reservoir proof](two-crossover.md). Their derivation allows any number of probes. In dimensionless lead coordinate $x=(E-\mu_l)/T_l$, they use
$$
 b_l=t_l x+2n_l,\quad
 t_l=J'(u_l),\quad
 (u_H,u_C)=(q/H^2,(p-q)/C^2),\quad
 (n_H,n_C)=(p/(VH),-p/(VC)).
$$
Here $n_l=O(q^2)$ and the direct reward is $o(q^4)$. Consequently
$$
 p_\infty(q)-p\ge (1+o(1))U q^2/v^2+(C+O(q))\mathcal L-o(q^4).
$$
The fixed-count argument in Sections 2 and 4 of [the approximation proof](quantization.md) gives $\liminf C\mathcal L/q^4\ge D_3$ unchanged. Indeed subtract the **tilted** affine part $b_l/2$ before scaling each displacement by $q^{-2}$. The scaled ideal deviation still tends locally to $\gamma_l\psi(x)$ since $n_l/q\to0$, where
$$
 h_H=1,\quad h_C=-C/H,\quad
 \gamma_l=-\frac{h_l^2}{4L^2 T_l^4},\quad
 \psi(x)=x^2\tanh(x/2).
$$
A bounded limiting line at one lead still precludes a bounded limiting line at the other, and the unused option still has strictly positive limiting loss after division by $q^2$ away from zero. Fatou's lemma gives the asserted contact bound. Combining these two costs proves necessity.

## Three contact lines

Fix $0<\epsilon<1$, $K_0>1$, $\delta>0$. Use
$$
 v=(1-\epsilon)\min\{\log m,K_0/q\},\qquad
 p=p_\infty(q)-U q^2/v^2-(D_3+2\delta)q^4 .
$$
Then $v\asymp1/q$ along the subsequence. Take one line on the hot side and two on the cold side, with the fixed assignments of Section 5 of [the approximation proof](quantization.md), approximating $\psi$ with weighted costs summing to at most $D_3+\delta$. Use $\delta$ small enough that both cold lines are active. They can be taken to have **distinct slopes**. In detail, start with an optimal assignment, perturb one slope arbitrarily little if necessary and then add the same affine correction to both cold lines so the total residual is orthogonal to $1,x$ under weight $g=-F'$. The correction is small by continuity and the fixed invertible Gram matrix. It preserves the slope difference. Keep these assignments and lines fixed as $q$ decreases.

On the region assigned to line $P_i$ take the probe logit
$$
 x+t_l x/2+n_l+q^2\gamma_l P_i(x).
$$
Restore the two exact lead moments by a common intercept and slope shift of size $o(q^2)$ on each lead. This follows from the fixed-count construction in [the approximation proof](quantization.md). Before adding $n_l$ the normalized moment errors relative to zero charge and heat $u_l$ are $o(q^2)$ by the total orthogonality above. Adding the constant $n_l$ changes these particle and heat moments by $(n_l,0)+o(q^2)$ since the limiting derivatives are $1,0$. The limiting two-control Jacobian is $\operatorname{diag}(1,L)$. The common adjustments leave the two cold slopes separated by a fixed nonzero multiple of $q^2$.

The integrated contact loss at the tilted prices now satisfies $C\mathcal L\le(D_3+\delta+o(1))q^4$. This uses the same Taylor expansion and dominated convergence as at zero offset. For the tails, the optimizer of the scalar reward changes by at most $2|n_l|$ upon adding the offset to its price, by the derivative bound in its stationarity equation. Thus the profile error divided by $q^2$ remains polynomially bounded with an integrable exponential weight. There is no direct path, so the tilted support calculation with these actual losses gives the entropy reserve
$$
 C R=p_\infty(q)-p-U q^2/v^2-C\mathcal L+o(q^4)\asymp q^4 .
$$
The constants may depend on the fixed choices.

## Completing the three internal links

Use the cold lead coordinate $x=(E-V)/C$ for all internal vectors, pairing particles and the moment in $x$. Let $y_i$ be minus the intercept and slope of the probe logit in that coordinate, indexing the two cold probes by 1,2 and the hot probe by 3. Let $b_i$ now denote the incoming two-moment vector at probe $i$ from its lead. Then
$$
 \sum_i b_i=0,\qquad \sum_i y_i\cdot b_i=R,\qquad |b_i|=O(q).
$$
The norm bound follows directly on the two cold assignments by the exponential tails. The hot vector also obeys it by conservation. The cold intercepts are $O(q^2)$ and their slope difference has magnitude comparable to $q^2$. The hot intercept has magnitude comparable to $v$, and its slope is separated from the cold slopes by a fixed gap. Thus
$$
 |\det(y_1-y_2,y_1-y_3)|\asymp q^2 v\asymp q .
$$
In particular the small slope separation costs only a power of $1/q$ in the linear solve.

Orient internal moment vectors from lower to higher index. Put $c_{12}=w$, $c_{13}=b_1-w$, $c_{23}=b_2+w$. Solve
$$
 (y_1-y_2)\cdot w=R/3,\qquad
 (y_1-y_3)\cdot w=(y_1-y_3)\cdot b_1-R/3 .
$$
The determinant bound gives $|c_{ij}|=O(q^{-2})$ by the two-by-two inverse, and all three edges spend exactly $R/3$ by the pairing identity.

The cold-to-cold crossing is bounded in $x$ with bounded common logit, while each hot-to-cold crossing has common logit $v+O(1)$ since $qv=O(1)$. On an edge with crossing $X$ in $x$, the prescribed relative moment $(c_{ij})_2-X(c_{ij})_1$ has the sign of the slope gap and magnitude between constant multiples of $q^4$ and $q^2$, by the edge entropy. Its particle-to-relative-moment ratio has size $O(q^{-6})$. Two windows at displacements $q^7\le\pm(x-X)\le 2q^7$ strictly bracket this ratio for small $q$. At unit transmission the absolute relative moment on each is at least a constant times $e^{-v}q^2(q^7)^3$ by the Fermi derivative and slope lower bound, including the fixed Jacobian. Hence both required positive coefficients are $O(e^v q^{-21})$. This is $o(M)$ because $v\le(1-\epsilon)\log m$ and $\log m\gtrsim1/q$. Split the coefficients over independent parallel pairs with interior transmissions, reserving an additional contact mode at each probe. All balances are exact.

At fixed design the external assignments can first be truncated and their transmissions decreased slightly below one, restoring the lead moments by the four common affine controls. The two window columns on each tree edge are independent and restore the probe balances under these arbitrarily small perturbations. The same finite-control [rational approximation argument](../2026-12-19-contacts/rational.md) then gives passive rational realization at exactly the target without increasing the mode count.

Finally send $\delta,\epsilon$ down to zero and $K_0$ to infinity. The extra loss from clipping the voltage is at most $Uq^4/[(1-\epsilon)^2K_0^2]$ above the bound with $(1-\epsilon)\log m$. This proves the equivalent on the retained subsequences, hence on all sequences. Under the heat cap any competing actual heat $q'$ satisfies $q'\sim q$ by monotonicity and the positive limiting derivative of $p_\infty$. Both comparison terms have the same equivalents at $q'$, proving the cap assertion.
