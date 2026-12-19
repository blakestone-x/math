---
title: "The first crossover correction separates the direct and internal windows"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

Use the definitions and estimates of [the leading law](leading.md). The following strengthens that law for $N\to\infty$, $\delta\downarrow0$, $\lambda=N\delta$ bounded above, **including $\lambda\to0$**.

For positive $v,\lambda,p$ put $i=p/V$ and define
$$
 h(E)=\frac{i}{T_H}(1+v x_H/d),\qquad
 k(E)=\frac{i}{T_C}(1+v x_C/d),\qquad
 a=h(U),\ b=k(U),\ m=a+b,\ \alpha=h'+k'.
$$
Here $d=\pi^2/3$ and primes on $h,k$ mean derivatives in energy. Define
$$
 L=\sqrt{\frac{2ci}{\lambda g(v)}},\quad
 W=\sqrt{L^2+4Lm+8ab},\quad
 \chi=a+\beta_H m/c,\qquad \bar\beta=(\beta_H+\beta_C)/2,
$$
$$
 T=cUi,\qquad G=i^2(\beta_H+\beta_C)(1+v^2/d),\qquad
 B=Li/3 .
$$
At $p=p(v,\lambda)$ from the leading law one has $G+2B=T$. The first-order terms needed below are
$$
 \begin{aligned}
 G_1&=\tfrac32 i^3 (v/d)(1+v^2/d)(\beta_C^2-\beta_H^2),\\
 B_1&=B\left[\frac{\alpha}{c}
    +\frac{g'(v)}{g(v)}\left(\chi+\frac{\bar\beta L}{2c}\right)\right],\\
 J&=\frac{g(v)}{6c} W^3 .
 \end{aligned}
$$
Define the correction function, evaluated at $p=p(v,\lambda)$, by
$$
 \mathcal E(v,\lambda)=\frac{p}{G+B}
 \left[T(1-2\alpha/c)+G_1+B_1+J\right].
 \tag{1}
$$

**Proposed theorem.** Uniformly along the stated joint limits,
$$
 \boxed{\displaystyle P_N(\delta)
   =\delta\Phi(\lambda)+\delta^2\mathcal E(v_\lambda,\lambda)+o(\delta^2).}
 \tag{2}
$$
As $\lambda\to0$ one has $\mathcal E(v,\lambda)\to K(v)$ locally uniformly for $v>0$. For any positive finite limiting $\lambda$, requiring the same switching function on the two crossing pairs as in the [original switch](../2026-12-19-six-bands/comparator.md) gives a strictly smaller second coefficient. For this restriction equation (2) holds with
$$
 J_{\rm same}=\frac{g(v)}{c}\left[\frac{L^3}6+L^2m+2abL\right]
 \tag{3}
$$
in place of $J$. This difference is strict at every positive $v,\lambda$. All leading quantities and the design can also be evaluated at fixed bias, with the same expansion about that bias's leading power.

## 1. Rigidity at first order

Take any sequence with bounded $\lambda>0$ approaching the leading optimum in relative power. The leading proof gives compact positive bias, $p=P/\delta\asymp\lambda$ and $p/p(v,\lambda)\to1$, with $v-v_\lambda\to0$. The same assertions except the final one hold for fixed-bias relative optimizers. Pass to subsequences so $\lambda,v$ converge. Relabel probes as in the leading proof.

We claim
$$
 \begin{array}{ll}
 x_A(U)-x_H(U)=\delta a+o(\delta),&
 x_C(U)-x_B(U)=\delta b+o(\delta),\\
 \beta_A-\beta_H=\delta h'+o(\delta/\lambda),&
 \beta_C-\beta_B=\delta k'+o(\delta/\lambda).
 \end{array} \tag{4}
$$
All profile quantities can use the actual $p$. For positive limiting $\lambda$, the two Cauchy–Schwarz bounds on contact entropy and the crossing-pair bound must all be sharp up to $o(\delta^2)$. For the hot contact this gives
$$
 \int t_{HA}\bar g_{HA}\,(x_A-x_H-\delta h)^2
 +\delta^2\int(1-t_{HA})\bar g_{HA}\,h^2=o(\delta^2).
$$
Indeed expanding the square uses $\int h j_{HA}=\delta\int g(x_H)h^2+o(\delta)$ from the lead moments and the negligible other contacts, and $\bar g_{HA}$ tends to $g(x_H)$ with integrable tails. Since $h$ has a nonzero affine limit, the transmission tends to one locally in mean. The Gram matrix on a fixed interval is then uniformly positive definite, so both affine coefficients agree to $o(\delta)$. The cold argument is identical.

If $\lambda\to0$, the crossing pair alone uses the entire entropy budget at leading order. In particular $\sigma_{HA}+\sigma_{BC}=o(\delta I)$ and all other pairs except $AB$ have the same small bound. With $s=|\beta_A-\beta_H|>0$,
$$
 \int |j_{HA}|\le C\eta^2/s+\sigma_{HA}/\eta
$$
by splitting at logit gap $\eta$. Take $\eta=o(\delta)$ slowly enough that the last term is $o(I)$. Since $I_{HA}=I+o(I)$ one obtains $s=o(\delta^2/I)=o(\delta/\lambda)$, also valid for zero slope difference. The same holds on $BC$.

For the intercepts put $r=x_A(U)-x_H(U),\ t=x_C(U)-x_B(U)$. The hot contact energy moment about $U$ is
$$
 \int (E-U)j_{HA}=Q-UI-\sigma_{HC}/c
          -(\sigma_{HB}+t I_{HB})/(\beta_B-\beta_H)
          =O(\delta I)+o(|t|I).
$$
Thus $\sigma_{HA}=r I_{HA}+(\beta_A-\beta_H)\int(E-U)j_{HA}$ gives $r=o(\delta)+o(|t|)$. The cold relation gives $t=o(\delta)+o(|r|)$, by using the incoming moments at $C$ and $d_{AC}=(\beta_C-\beta_A)(E-U)-r$. This proves (4), since $a,b,h',k'=O(\lambda)$ and $\delta/\lambda=1/N\to0$.

## 2. A price for the crossing current and prices for both leads

Orient all edges from left to right in $H,A,B,C$. The four edges $HC,HB,AC,AB$ cross the particle cut separating $H,A$ from $B,C$, so their integrated currents sum to $I$. Give every crossing edge the price $\delta L$, every edge out of $H$ the additional affine price $2\delta h(E)$, and every edge into $C$ the additional price $2\delta k(E)$. Write $q_{ij}$ for the sum of these prices on each edge. Its score per unit transmission is
$$
 S_{ij}=(q_{ij}-d_{ij})(F(x_i)-F(x_j)).
$$
The exact integrated identity is
$$
 (1-2\delta\alpha/c)\sigma
 =\delta^2(2G+Li)-\int\sum_{ij}t_{ij} S_{ij}\,dE . \tag{5}
$$
Indeed the two lead currents have moments $(I,Q)$ oriented to the right, so their affine prices sum to $2\delta I(a+b)+2\delta\alpha(Q-UI)$, with $i(a+b)=G$.

For the two ordinary contacts let $S_H^*,S_C^*$ be the pointwise supremum of the corresponding score over an arbitrary logit at the probe. Both are nonnegative. Then
$$
 \int(S_H^*+S_C^*)=\delta^2 G+\delta^3G_1+O(\delta^4). \tag{6}
$$
For the hot edge set $r=x_A-x_H$. Only $r$ between 0 and $2\delta h$ can pay positively. Expanding the occupation difference gives the leading quadratic $(2\delta h-r)r\, g(x_H)$, with maximum at $r=\delta h$. The cubic term there equals $\delta^3 g'(x_H)h^3/2$. To justify the integrated remainder, the change of the cubic from that point is bounded by $C g(x_H)|\delta h|^2 |r-\delta h|$. Completing the square against the lost quadratic and using a Taylor bound on the segment gives error at most $C g(x_H) e^{2\delta |h|}|\delta h|^4$. This integrates to $O(\delta^4)$. The cold calculation reverses the sign of the cubic. Therefore
$$
 G_1=\tfrac12\int[g'(x_H)h^3-g'(x_C)k^3]\,dE,
$$
which gives the stated value by integration by parts.

The full internal crossing score is
$$
 N\int[S_{AB}]_+=\delta^2 B+\delta^3 B_1+o(\delta^3). \tag{7}
$$
In fact the positive region is $0<u<L$ for $u=d_{AB}/\delta$. The crossing energy is $U+\delta m/c+o(\delta)$, the common logit there is $v+\delta\chi+o(\delta)$, and the reciprocal slope difference is
$$
 (\beta_B-\beta_A)^{-1}=c^{-1}+\delta\alpha/c^2+o(\delta/\lambda)
$$
by (4). On the positive interval the mean density between the two logits is
$$
 g(v)+\delta g'(v)(\chi+\bar\beta u/c)+o(\delta).
$$
Integrate against $u(L-u)$, whose weighted mean is $L/2$. Since $\lambda g(v)L^3/(6c)=B$, the result follows. In particular the weaker slope remainder when $\lambda\to0$ is multiplied by $\lambda$.

## 3. The assignment at the crossing

The three alternative exterior scores $S_{HC},S_{HB},S_{AC}$ are nonpositive outside $|E-U|\le C\delta$ for some fixed $C$, by (4), slope separation and the size of the prices. Outside that range the two contact maxima and full internal score already bound the total. Inside, set
$$
 z=c(E-U)/\delta,\qquad u=z-m,\qquad A(u)=u(L-u).
$$
This coordinate $u$ differs by $o(1)$ from the variable in (7). All scores below are divided by $\delta^2 g(v)$, with uniform $o(1)$ errors on this bounded range of $z$. The scores on $HA,BC$ are $a^2,b^2$, also the corresponding leading maxima. The $AB$ score is $A(u)$ **per channel**. In subtracting the full internal score we retain its exact value on all $N$ channels and use this approximation only on the bounded number of displaced channels. The remaining normalized scores are
$$
 a^2+A+La,\qquad b^2+A+Lb,\qquad a^2+b^2+A+Lm+2ab ,
$$
respectively on $HB,AC,HC$, up to additive $o(1)$ including at zeros.

Put $R(u)=A(u)+Lm+2ab$. Relative to the baseline $S_H^*+S_C^*+N[S_{AB}]_+$, the largest possible excess is at most $[R(u)]_++o(1)$. Here is a direct capacity proof permitting fractional allocations. If $A\le0$, the two leads using other contacts have total excess per remaining pair of lead capacities at most $[A+La]_+ + [A+Lb]_+\le[R]_+$. If $A>0$, the total transmission from leads to probes displaces at least half that amount of internal crossing capacity, since the two probes together have $2N$ slots. Charge $A/2$ per contact. Then $HB$ and $AC$ have the better net scores on their respective leads, nonnegative and summing to $a^2+b^2+A+Lm$. Their excess is bounded by $R$. The direct fraction has excess $R$ in both cases. This proves the bound without assuming a permutation decomposition.

Integrating the excess gives at most $\delta^3 J+o(\delta^3)$, because $R$ is the quadratic with leading coefficient $-1$ and with positive interval
$$
 u_-<u<u_+,\qquad u_\pm=(L\pm W)/2,\qquad
 \int[R(u)]_+\,du=W^3/6 .
$$
The direct interval contains $0<u<L$. Thus the price bound favors a direct swap on the larger interval, a full internal swap on the smaller one, and ordinary contacts outside the larger interval.

Combining (5)–(7) and the efficiency bound $\sigma\le\delta^2 T/(1-\delta)$ gives
$$
 G+2B-T\le\delta[T(1-2\alpha/c)+G_1+B_1+J]+o(\delta).
 \tag{8}
$$
The left side as a function of $p$ is convex, vanishes at $p_0=p(v,\lambda)$ and has derivative $(G+B)/p_0$ there, bounded below on the relevant subsequences. The bracket on the right changes by $o(1)$ if evaluated at $p_0$, by relative convergence and compactness in $v,\lambda,p/\lambda$. Thus $P/\delta\le p_0+\delta\mathcal E(v,\lambda)+o(\delta)$. The continuous extension of (1) to $\lambda=0$ is $K(v)$ since $L\to3cU/2$, $G=o(B)$ and $2B\sim T$. For the global bound use $p_0\le\Phi(\lambda)$ and $v-v_\lambda\to0$. It suffices to test sequences approaching the first coefficient relatively, since $\delta/\Phi(\lambda)=O(1/N)$ in this regime.

## 4. Attaining the bound with exact balances

Use $p_0$ in all leading constants here, and let $\epsilon=1/N$, so $\delta=\lambda\epsilon$. At fixed $v$ take full direct transmission on the fixed scaled interval
$$
 m+u_-< c(E-U)/\delta <m+u_+ .
$$
Use full contacts $HA,BC$ outside that interval. Independently take full $N$-channel transmission between $A,B$ on
$$
 0<(x_B-x_A)/\delta<l
$$
for an unknown $l$ close to $L$. We will show that this second interval is contained in the first. During the solution of the equations treat these operations just as separate integrals.

Take $x_A=x_H+\delta\lambda h_0(E)$, $x_B=x_C-\delta\lambda k_0(E)$ for unknown affine functions $h_0,k_0$. Solve the four contact-to-interior moment equalities, with currents oriented to the right, after division by $\delta\lambda$. Also solve
$$
 \sigma/(\delta^2\lambda)=c U\,I/(\delta\lambda(1-\delta))
$$
where $I$ is the direct plus internal particle current. This last equality gives exact prescribed efficiency by the balances. All five equations extend smoothly to $\epsilon=0$ and $\lambda=0$ locally for bounded $\lambda$ and compact positive $v$. In detail the contact integrals factor out their gap $\delta\lambda$, or its square for entropy, leaving smooth exponentially decaying integrals. Their omitted band can be integrated in $z$. On the internal band change variable to $u=(x_B-x_A)/\delta$ and use the mean density to factor out $\delta u$. The width contributes another $\delta$, and $N\delta=\lambda$. On the direct band change to $z$ and factor out $\delta z$. The scaled direct contributions thus have factor $\epsilon$. The parameters from $p_0$ are smooth up to $\lambda=0$ by solving its equation in $p_0/\lambda$.

At $\epsilon=0$ put $j(l)=g(v)l^2/(2c)$. The four equations are
$$
 \int (1,E)g(x_H)h_0\,dE
 =\int(1,E)g(x_C)k_0\,dE
 =j(l)(1,U).
$$
Their two Gram matrices are invertible. At $l=L$ the solutions are $h_0=h/\lambda,\ k_0=k/\lambda$ by continuity. After eliminating the affine functions the fifth equation becomes
$$
 j(l)\left[\lambda j(l)(\beta_H+\beta_C)(1+v^2/d)
                   +2l/3-cU\right]=0 .
$$
The positive root is $L$ and its derivative in this equation is strictly positive. The implicit function theorem therefore gives smooth solutions for small $\epsilon$, uniformly on compact parameter sets. In particular the actual coalescing gaps have affine coefficients equal to those of $\delta h,\delta k$ up to $O(\delta^2)$.

For containment near $\lambda=0$ we need $l-L=O(\delta)$, stronger than $O(\epsilon)$. At $\lambda=0$ the direct scaled interval is exactly $0<z<L$ with $L=3cU/2$. Its contributions to the entropy equation cancel for every $\epsilon$, since its weighted mean in $z$ is $2L/3=cU$. The scaled contact entropy vanishes there, so the solution still has $l=L$ for every sufficiently small $\epsilon$. The smooth difference $l-L$ vanishes on both coordinate axes and is therefore $O(\epsilon\lambda)$. In $z$ the interior endpoints are now $m+O(\delta)$ and $m+L+O(\delta)$. The direct interval extends farther on either side by $(W-L)/2\gtrsim\lambda$, with uniform constants on the stated compact ranges. Since $\delta/\lambda=1/N\to0$, containment follows. All operations are disjoint reciprocal swaps at every energy.

The resulting power has $p=P/\delta=p_0+O(\delta)$ by smoothness of $I/(\delta\lambda)$, so (4) holds also with the actual $p$. The bound (8) is sharp up to $o(\delta)$ for these operations. Indeed on the ordinary contacts the gaps differ from $\delta h,\delta k$ using the actual $p$ by $O(\delta^2(1+|E|))$. The integrated quadratic loss from the maximum in (6) is $O(\delta^4)$ by the same Taylor estimate. On the internal interval the scaled right endpoint differs from $L$ at actual $p$ by $O(\delta/\lambda)$, while the left endpoint is the exact crossing. Since the score vanishes linearly at the optimum endpoint, its integrated loss is $O(\lambda\delta^2(\delta/\lambda)^2)=o(\delta^3)$. The direct interval gives precisely the excess $\delta^3J+o(\delta^3)$ by the scaled calculation and relative convergence. The entropy constraint is exact. Taylor expansion in (8) now has remainder $O(\delta^2/\lambda)=o(\delta)$, proving (1)–(2) at fixed $v$ and then at $v=v_\lambda$.

## 5. The restricted switch

Suppose $\lambda$ has a finite strictly positive limit. For a shared switch function $0\le t(E)\le1$ the $AB$ transmission is $Nt$ and the direct transmission is $t$, with complementary ordinary contacts. On any compact interval of $u$ the function $t$ must approach the indicator of $0<u<L$ in local mean along sequences approaching the leading optimum. Indeed the loss of internal score is
$$
 N\int([S_{AB}]_+-t S_{AB})\,dE=o(\delta^2)
$$
by first-order sharpness in (5)–(7), since the bounded exterior excess is only $O(\delta^3)$. In scaled coordinates this forces convergence off the two zeros of $A(u)$, and their small neighborhoods have arbitrarily small measure. The exterior excess in Section 3 is now bounded by $t R(u)+o(1)$ locally. Integrating gives (3).

For attainment, replace the direct interval in Section 4 by exactly the moving internal interval, keeping complementary ordinary contacts. The rescaled equations have the same limiting Jacobian, because the scaled direct contributions vanish at $\epsilon=0$. No containment argument is needed. All estimates proving equality in (8) apply with $J_{\rm same}$ instead. Finally $W>L$ since $a,b>0$. The omitted portions $u_-<u<0$ and $L<u<u_+$ have strictly positive integrated score $R$, giving $J>J_{\rm same}$.
