# Sharp full-partition stability for the weighted infinite double bubble

## Abstract

We prove a quadratic stability inequality for compact perturbations of the weighted lens in every dimension $n\ge2$, for arbitrary positive isotropic tensions satisfying the strict triangle inequalities. The distance counts mismatch of **all three** chambers, including both infinite ones, modulo rigid motions. For fixed finite-chamber volume the optimal large-support-radius decay of the stability constant is $R^{-(n+1)}$. The argument is an estimate for finite-perimeter partitions. It uses neither a bound on the number of components nor graphical caps, regularity of triple junctions or regularity of nearly minimizing partitions.

## 1. The inequality

Write $d=n-1$, $e=e_n$, $x=(y,z)\in\mathbb R^d\times\mathbb R$, $H^\pm=\{\pm z>0\}$. The interfaces $EA,EB,AB$ of a locally finite-perimeter partition $\mathcal X=(E,A,B)$ are the pairwise common reduced boundaries. Count each once, with constant costs
$$
 \alpha,\quad\beta,\quad t,\qquad 0<\alpha,\beta,\quad
 |\alpha-\beta|<t<\alpha+\beta,
$$
respectively. Denote this weighted area measure by $P(\mathcal X;\cdot)$. Let
$$
 a=\frac{t^2+\alpha^2-\beta^2}{2t},\quad
 b=\frac{t^2+\beta^2-\alpha^2}{2t},\qquad
 K=\overline B_\alpha(ae)\cap\overline B_\beta(-be),\quad k=|K|.
$$
For finite mass $V>0$ put $\lambda=(V/k)^{1/n}$. The reference partition is
$$
 \mathcal L=(\lambda K,\ H^-\setminus\lambda K,\ H^+\setminus\lambda K).
$$

Assume $|E|=V$ and that after an isometry $\mathcal X$ agrees with $\mathcal L$ off a compact subset of a ball of radius $R>0$ with **arbitrary center**. Work in such an alignment. Put
$$
 \delta=P(\mathcal X;U)-P(\mathcal L;U),\qquad
 \Delta=\inf_T\frac12\sum_{i=1}^3 |\mathcal X_i\mathbin{\triangle}T(\mathcal L_i)|,
\tag{1}
$$
where $U$ is any bounded open neighborhood of the perturbation and $T$ ranges over rigid motions. Null changes are disregarded. The perimeter difference is independent of $U$ by locality. Any placement of the lens at finite distance has the same **oriented** exterior half-spaces: distinct oriented half-spaces differ by infinite measure. Thus the infimum reduces to horizontal translations of the solid lens. All these placements have identical energy differences relative to the flat background on sufficiently large cylinders, by the insertion identity in [L, §2] recalled below. This also makes $\delta$ independent of the initial alignment.

**Theorem.** For a constant $C$ depending only on $n,\alpha,\beta,t$,
$$
 \boxed{\displaystyle \Delta^2\le C (R+\lambda)^{n+1}\,\delta .}
\tag{2}
$$
The quadratic exponent in $\Delta$ is sharp even at fixed $R,V$. At fixed $V$ the power $n+1$ in the large-$R$ estimate is sharp. No optimal small-$R$ dependence is claimed. The constants can be chosen uniformly on compact subsets of the strict tension range.

This extends the planar unweighted stability theorem of Bonacini–Cristoferi–Topaloglu [BCT, Theorem 2.5] in their full-partition distance. It is stronger than finite-chamber asymmetry control alone: both displacing the exterior interface and vertically translating the lens relative to the far plane have to be detected. No planar-growth assumption is needed in high dimension here, since the perturbation is compact.

**Normalization.** Dilate by $1/\lambda$. Volumes and distances of the form $\Delta$ scale by $\lambda^{-n}$ and $\delta$ by $\lambda^{-d}$. Thus it suffices to take $V=k$, enlarging the rescaled support radius to at least one. In the rest of the proof $R\ge1$ denotes this radius. We will prove
$$
             \Delta\le C\,\mathcal D,\qquad
             \mathcal D=R^{1+d/2}\sqrt{\delta}.
\tag{3}
$$

## 2. Two defects and a signed trace bound

Let $\nu_I$ be the outer normal of chamber $I$, put $\nu=\nu_E$, and integrate interfaces with $dS=d\mathcal H^d$. Set
$$
 (\gamma,\sigma)=
 \begin{cases}(\alpha,a)&\text{on }EA,\\(\beta,-b)&\text{on }EB,\end{cases}
 \qquad w=\gamma\nu+\sigma e.
$$
In particular $\sigma$ need not have opposite signs on the two interfaces. Let $h_K$ be the support function of $K$ and $P_K$ the associated anisotropic perimeter. We have
$$
 \delta=\frac t2\int_{AB}|\nu_A-e|^2\,dS + D,\qquad
 D=\int_{\partial^*E}(\gamma+\sigma\nu_z)\,dS-nk
       \ \ge\ P_K(E)-nk\ \ge\ 0.
\tag{4}
$$
Here and below a subscript $z$ denotes vertical component. Indeed on a large vertical cylinder, the flux of the vertical field with phase values $t1_A+b1_E$ gives
$$
 t\int_{AB}\nu_A\cdot e -a\int_{EA}\nu_z+b\int_{EB}\nu_z
       = t\,(\text{base area}),
$$
where the integrals in this display are restricted to that cylinder. On $\mathcal L$ the exterior normal from $A$ into $B$ is $e$ and $w=x$ on the caps, so the reference energy is exactly $t$ times the base area plus $nk$, by divergence on $K$. Subtract to get (4), using $a+b=t$. The inequalities follow from $h_K(\nu)\le\gamma+\sigma\nu_z$ and the Wulff inequality. This is [L, (4)]. In particular
$$
 P(E)\le C(1+D),\qquad
 \inf_{\xi\in\mathbb R^n}|E\mathbin{\triangle}(\xi+K)|\le C\sqrt D
\tag{5}
$$
by $\gamma-|\sigma|>0$ and [FMP, Theorem 1.1]. Here $P(E)$ is ordinary perimeter.

We need the following additional estimate when $D\le1$ and $E\subset B_{C_0 R}(0)$ up to null sets, for fixed $C_0$. Let $c$ be the barycenter of $E$ minus the barycenter of $K$. Then
$$
     \int_{\partial^* E}|x-c-w|\,dS\le C(\sqrt D+R D).
\tag{6}
$$
The constant here may also depend on $C_0$. We give the argument, in particular the nonsymmetric version of the additive trace step of [Q, §1].

**Transport.** Use the Brenier map $T:E\to K$ as in [FMP, proof of Theorem 2.3, (2.24)–(2.27)], with its bounded convex-gradient extension taking values in $K$ and its interior BV trace $T_*$ on $\partial^* E$. Its derivative is a positive semidefinite matrix measure and $\det\nabla T=1$ a.e. in $E$. Writing $E^{(1)}$ for the density-one set,
$$
 nk\le\int_E\operatorname{tr}\nabla T\,dx
 \le \operatorname{Div}T(E^{(1)})
 =\int_{\partial^*E}T_*\cdot\nu\,dS\le nk+D .
$$
Since $|T_*-\sigma e|\le\gamma$ on each contact,
$$
 |w-T_*|^2\le 2\gamma(\gamma+\sigma\nu_z-T_*\cdot\nu),
 \qquad
 \int_{\partial^* E}|w-T_*|^2\,dS\le C D.
\tag{7}
$$
We also have $|D(T-\mathrm{id})|(E^{(1)})\le C\sqrt D$, with $D(\cdot)$ the distributional derivative. Indeed the singular part is bounded by the singular trace mass, at most $D$. For the absolutely continuous part, the eigenvalues $\mu_i$ of $\nabla T$ satisfy $\sum_i(\sqrt{\mu_i}-1)^2\le\sum_i\mu_i-n$ by arithmetic-geometric mean. Factor $|\mu_i-1|=|\sqrt{\mu_i}-1|(\sqrt{\mu_i}+1)$ and apply Cauchy–Schwarz and the trace integral above.

**Trace.** For $G\subset E$ of finite perimeter with $\xi=|G|/k\le1/2$, write $J$ for the $K$-perimeter of $G$ on $\partial^*E$ and $I$ for the part in $E^{(1)}$. The finite-perimeter decomposition gives
$$
 P_K(G)=I+J,\qquad P_K(E\setminus G)=P_K(E)-J+I',
$$
where $I'$ uses the **opposite** normal on the interior cut. We need only $I'\le C I$ since $K$ contains a fixed positive ball around zero and is bounded. With $p=d/n$, Wulff on both sets yields
$$
 J-I'\le D+nk(1-(1-\xi)^p)
       \le D+2^{p-1}nk\,\xi^p\le D+2^{p-1}(I+J).
$$
The middle bound uses $1-(1-\xi)^p\le\xi$ and $\xi^{1-p}\le 2^{p-1}$. As $2^{p-1}<1$, this gives $J+|G|\le C(I+D)$, using Wulff once more for the volume term.

Take a component $f$ of $T-\mathrm{id}$ and any median $m$ of $f$ on $E$. Apply the preceding estimate to $E\cap\{f>u\}$ above $m$, and to $E\cap\{f<u\}$ below $m$. Integrate over a range of length $O(R)$ containing the values on $E$ and their inner traces. For almost every $u$ the exterior contact term is on the corresponding strict level side of the inside trace $f_*$: use the interior half-ball trace at a reduced boundary point, excluding $u=f_*$ by Fubini. The interior cuts integrate to at most $C|Df|(E^{(1)})$ by coarea. Since $h_K$ is bounded below on the unit sphere, layer cake gives
$$
 \int_{\partial^* E}|f_*-m|\,dS+\int_E|f-m|\,dx
       \le C(\sqrt D+RD).
$$
The mean of $T-x$ on $E$ equals $-c$ by transport. Replace each median by its mean using the volume term, $|E|=k$ and bounded $P(E)$. Summing and applying (7) proves (6).

## 3. The wrong-side volume of the infinite labels

If $\delta\ge R^d$, (3) follows from the bound $\Delta\le\omega_n R^n$ using the original alignment. Henceforth $\delta\le R^d$. Put
$$
 W=|A\cap H^+|+|B\cap H^-|.
$$
For every horizontal $\xi$ the label mismatch with the corresponding placement of the lens is at most
$$
                 W+|E\mathbin{\triangle}(\xi+K)|.
\tag{8}
$$
Indeed wherever neither solid is present, only a wrong half-space assignment can cause a mismatch.

Take a horizontal field $Y=(y-y_*,0)$, with $y_*$ to be chosen. Its divergence is $d$. Integrating over $A$ above the plane and $B$ below gives
$$
\begin{aligned}
 d W={}&\int_{AB\cap H^+}\nu_A\cdot Y\,dS
      -\int_{AB\cap H^-}\nu_A\cdot Y\,dS\\
      &-\int_{EA\cap H^+}\nu\cdot Y\,dS
       -\int_{EB\cap H^-}\nu\cdot Y\,dS .
\end{aligned}
\tag{9}
$$
For instance, approximate the half-space indicators by smooth functions of $z$ vanishing at zero; their gradients are orthogonal to $Y$. The wrong-side sets are bounded, so a compact cutoff equal to one on a sufficiently large ball suffices.

First suppose the closed perturbation ball misses $K$. Then $E=K$ up to null sets by volume, and there is no wrong-side cap in (9). Take $y_*$ the horizontal coordinate of the perturbation center. The nonzero terms are supported in that ball, where the $AB$ area is bounded by $C R^d$ by comparison with the flat reference and $\delta\le R^d$. Since $Y\cdot e=0$, Cauchy–Schwarz and (4) bound these terms by $C R\,R^{d/2}\sqrt\delta=C\mathcal D$. This proves (3) in this case.

Otherwise the support ball meets $K$, so the perturbation and both finite chambers lie in $B_{C_0 R}(0)$ for a constant depending only on the tensions. Take $y_*=c_h$, the horizontal part of the barycenter difference in (6); here $|c|\le CR$. In a slightly larger ball the $AB$ area is at most $CR^d$ by the same comparison (now with the lens reference); outside it $\nu_A=e$ on $AB$. Again, each of the first two terms of (9) has absolute value at most $C\mathcal D$. The same estimate holds for the full integral $\int_{AB}\nu_A\cdot Y\,dS$.

If $1\le\delta\le R^d$, the last two terms are at most $C R(1+\delta)\le C\mathcal D$ in absolute value by (5). For $0\le\delta\le1$ their **upper** bound follows instead from
$$
 -\nu\cdot Y=-\gamma|\nu_h|^2-\nu_h\cdot(Y-w_h)\le|x-c-w|
$$
and (6), where a subscript $h$ denotes horizontal part. Indeed $\sqrt D+RD\le C\mathcal D$. Thus always
$$
                 W\le C\mathcal D.
\tag{10}
$$
Together with (8) and the crude bound $2k$ on the solid discrepancy this settles (3) unless $\mathcal D<1$.

## 4. Anchoring the finite chamber to the plane

Assume now that the ball meets $K$ and $\mathcal D<1$. Then $R\sqrt D\le1$, so the right side of (6) is at most $C\sqrt D$. We continue using $Y=(y-c_h,0)$. The key signed moment is
$$
 \int_{\partial^* E}\sigma\,\nu\cdot Y\,dS
     =d\int_E (z-c_z)\,dx+O(R\sqrt D).
\tag{11}
$$
Indeed $w=\gamma\nu+\sigma e$ gives the exact algebraic identity
$$
 \sigma\nu\cdot Y=w_z\nu\cdot Y-\nu_z w\cdot Y .
$$
Replacing $w$ by $x-c$ in this last expression costs at most $CR\sqrt D$ in the integral by (6). The resulting integrand is the flux of $(z-c_z)Y-|Y|^2 e$, whose divergence is $d(z-c_z)$. This proves (11).

By the choice of $c$, the volume integral in (11) equals $\int_K z\,dx$. The same computation is exact for $K$ with $c=0$ because $w=x$ on its two caps. Write $k_-=|K\cap H^-|$. The horizontal flux of $(y,0)$ on the lower cap of $K$ is $d k_-$ by divergence on the lower solid; the cutting disk has zero horizontal flux. The upper cap contributes $d(k-k_-)$. Thus the right side of (11) is
$$
                  d(t k_--b k)+O(R\sqrt D).
$$
The left side equals $t\int_{EA}\nu\cdot Y\,dS-bdk$, since the total horizontal flux on $\partial^* E$ is $dk$. Consequently
$$
                  \int_{EA}\nu\cdot Y\,dS=d k_-+O(R\sqrt D).
\tag{12}
$$
No cap projection or graph representation is used.

The function $1_A-1_{H^-}$ is compactly supported. Testing its derivative with $Y$, with a cutoff outside the support and the solid, gives
$$
 d\bigl(|A\cap H^+|-|B\cap H^-|-|E\cap H^-|\bigr)
     =\int_{AB}\nu_A\cdot Y\,dS-\int_{EA}\nu\cdot Y\,dS.
$$
The subtracted half-space has zero horizontal flux. The $AB$ bound in §3, (10) and (12) give
$$
                   \big||E\cap H^-|-k_-\big|\le C\mathcal D .
\tag{13}
$$
Now choose a translate $\xi+K$ realizing the infimum in (5), which exists by boundedness and continuity of overlap. By (13),
$$
 \big||(\xi+K)\cap H^-|-k_-\big|\le C\mathcal D .
$$
In the opposite direction this expression is at least $c_0\min(|\xi_z|,1)$ for some $c_0>0$. Indeed the horizontal sections of $K$ have area bounded below in an interval around zero, and the volume below a moving plane is monotone. By the BV translation bound and the trivial bound $2k$,
$$
 \big|(\xi+K)\mathbin{\triangle}((\xi_h,0)+K)\big|
       \le C\min(|\xi_z|,1)\le C\mathcal D .
$$
This converts (5) into the required **horizontal** translation estimate. Equation (8) proves (3), and rescaling proves (2). The bounds used only uniform upper bounds on the radii and tensions, positive lower bounds on $t,\alpha-|a|,\beta-|b|$, and the dimension, giving the asserted compact uniformity. $\square$

## 5. Simultaneous sharpness

At any fixed $V$, choose a nonzero smooth $0\le\phi\le1$ supported in $B_{1/4}^d(0)$. Choose $y_0$ so far from the finite chamber that its whole projected support is avoided by $B_R^d(y_0)$. Leave the finite lens untouched and replace the flat interface there by
$$
               z=\epsilon R\,\phi((y-y_0)/R),\qquad 0<\epsilon<1/4,
$$
assigning $A$ below it. This is a perturbation compactly contained in $B_R((y_0,0))$. Its mismatch is exactly
$$
 \Delta=\epsilon R^{d+1}\int\phi,\qquad
 \delta=tR^d\int\big(\sqrt{1+\epsilon^2|\nabla\phi|^2}-1\big)
                         \asymp \epsilon^2 R^d .
$$
Indeed the new $A$-mass above the plane is unmatched in every finite-distance placement, and the original placement gives precisely that mismatch. Thus $\Delta^2/\delta$ is comparable to $R^{d+2}=R^{n+1}$, uniformly for small $\epsilon$. Sending $\epsilon$ to zero at fixed $R$ rules out any smaller power of the distance in a lower bound on $\delta$; varying $R$ proves sharpness of the large-radius scaling.

## Sources and scope

- [BCT] Marco Bonacini, Riccardo Cristoferi and Ihsan Topaloglu, [*A stability inequality for the planar lens partition*](https://arxiv.org/pdf/2407.21677), (2.8)–(2.11), Theorem 2.5; [published version](https://doi.org/10.1017/prm.2025.2). Their planar result treats equal weights and fixed perturbation radius. The distance here is the same labeled distance; the energy is weighted.
- [FMP] Alessio Figalli, Francesco Maggi and Aldo Pratelli, [*A mass transportation approach to quantitative isoperimetric inequalities*](https://people.math.ethz.ch/~afigalli/papers-pdf/A-mass-transportation-approach-to-quantitative-isoperimetric-inequalities.pdf), Theorems 1.1 and 2.3, §§2.1–2.2, in particular (2.18) and (2.24)–(2.27).
- [L] [The infinite double bubble for arbitrary strict isotropic tensions](https://github.com/blakestone-x/math/blob/71cba65fbd6d9590905c9fbde54264e75e8552e1/Square-Partitions/infinite-double-bubble-arbitrary-tensions-3427/theorem.md), §2, the flux identity.
- [Q] [A moving-axis Wulff inequality and the optimal error in the half-volume law](https://github.com/blakestone-x/math/blob/7ce2f54510aa5f4187b94cedc03d80a17977395d/Square-Partitions/sharp-moving-wulff-half-volume-law-3404/theorem.md), §1, the symmetric signed trace method.

A literature screen on 2026-12-17 included quantitative stability of locally minimizing partitions, the planar lens theorem, higher-dimensional infinite bubbles and weighted Wulff inequalities. This is a comparison with the specified results, not a historical priority claim. The estimate concerns compact perturbations of the flat-ended reference, not stability against arbitrary changes at infinity.
