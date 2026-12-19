# One part per million with 42 determinant poles and over 39% less peak delay

**Computer-assisted example.** The [previous calculation](../2026-12-19-elliptic/README.md) requires 42 determinant poles to lose at most one part per million of the ideal switch coefficient. Here a design using exactly 42 has normalized peak proper delay below **1640.05**. Every profile maximizing power at its own order and meeting that target has normalized peak above **2693**, even with freedom to change the phases. Thus the delay saving exceeds 39% against the best delay of those power-maximizing profiles.

The objective has changed from maximizing power at fixed order to meeting a power specification at that same order. At scalar order 21, the power-optimal profile loses about 0.737293 parts per million. The new design loses about 0.995885. Both claims concern the leading coefficient in the fixed-order near-Carnot limit. The comparison normalizes spread identically in all designs. It does not bound delays of arbitrary off-optimum profiles from below by 2693 or measure the time response of an actual device.

## 1. Explicit switch

Read integers from [witness.json](witness.json). With $H=10^8$ take
$$
 \begin{aligned}
 P(z)&=z(Hz^2-h)\prod_{a}\big((H+a)z^2-(H-a)\big),\\
 Q(z)&=c\prod_b\big((H+b)-(H-b)z^2\big),\\
 W(z)&=Q(z)^2/(P(z)^2+Q(z)^2).
 \end{aligned}
$$
Here $h,c$ are input integers. There are nine entries in each list. All roots are real. The roots of the odd degree-21 polynomial $P$ are inside $(-1,1)$ and those of the even degree-18 polynomial $Q$ are outside $[-1,1]$. Use the [commuting construction](delay.md) with the lower spectral factor including the positive leading coefficient. It is a reciprocal rational unitary switch with 42 determinant poles. Standardize by $z=\sqrt{3M_2/M_0}\,x$, where $M_j=\int_{\mathbb R} z^j W(z)\,dz$ for $j=0,2$.

## 2. Finite certificate

The [checker](finite.py) interprets each integer pair as a center divided by $Z=10^{40}$. On the disk of radius $e=10^{-32}$ about center $z_j$ it isolates one simple root of $P-(-1)^j iQ$ with indexing from zero. It expands $Z^{21}(P-(-1)^j iQ)(z_j+et)$ and checks on $|t|=1$ that the linear term dominates all other terms, by taking the maximum absolute real or imaginary component of the former against the sum of absolute components of the latter. Rouché gives the result. Positive-side disks have reflected partners under $z\mapsto-\bar z$ with the same sign label by parity. The axis disk is its own partner so its root is on the axis. The resulting 21 upper disks are disjoint and strictly above the real axis. Conjugation supplies all remaining roots of $P^2+Q^2$.

For each upper root $z$ put $g=P'/P-Q'/Q$. Closing the moment contour above gives
$$
 M_k=\pi\sum_{z}\operatorname{Im}\frac{z^k}{g(z)},\qquad k=0,2 .
$$
Indeed the residue is $-z^k/(2g(z))$, the arc vanishes, and the moments are real. Reflections give equal summands. On each disk the imaginary part exceeds 0.001 and the modulus is less than two. Hence $|g'|\le39\cdot10^6$ by counting the real roots of both polynomials with multiplicity. The center has $|g|>1$, so throughout the disk $|g|>1/2$. Consequently $|(z^k/g)'|\le8+16\cdot39\cdot10^6$ there. The total uncertainty of either sum before multiplying by $\pi$ is below $10^{-20}$. The code uses rational complex arithmetic, Machin bounds on $\pi$ and integer square roots.

The two delays are the positive phase kernels summed separately by sign label. Both are even. At a nonnegative real argument an upper root $u+iv$ with $u>0$ and its reflected partner contribute at most
$$
 2/v+2v/(u^2+v^2),
$$
by bounding the first by its peak and the second by its value at zero. For an axis root use $2/v$ alone. Replacing numerator heights by upper disk bounds and each denominator coordinate by a lower bound covers the **whole line**. Finally multiply both bounds by the width scale. This estimates the peak without assuming it occurs at a sampled energy.

## 3. Uniform comparison to power-optimal shapes

For $n\ge21$ let $q_0=e^{-\pi\sqrt{n/2}}$ and use the elliptic parameters of the [height proof](../2026-12-19-elliptic/height.md). Then
$$
 m=\frac{\vartheta_2(0,q_0)^4}{\vartheta_3(0,q_0)^4}
 \le \frac{16q_0}{(1-q_0^2)^4},\qquad
 \kappa=\frac{4m\sqrt{1-m}}{(2-m)^2}\le\frac{4m}{(2-m)^2}<K=0.0006073 .
$$
The theta estimate bounds the denominator from below by one and uses $j(j+1)\ge2j$ in the numerator series. It suffices to check the last inequality at the largest nome, using the upper bound on $m$. The earlier [integer calculator](../2026-12-19-elliptic/budget.py) verifies the order cutoff.

Put $\gamma=2\arctan(Q(1)/P(1))$ for the **power-optimal** polynomials. The [strict disk theorem](../2026-12-19-geometry/disk.md) gives $\gamma<\pi/2$. The [real-axis identity (10)](../2026-12-19-geometry/roots.md) at $x=1$ has $\kappa V(1)=\gamma$ and $J(0)=\pi/2$. Drop its nonnegative $(n-1)I(1)$ term and use $\chi+1\ge1$. For $0<u\le1$ its kernel $A(u)=K_{\rm ell}(1-u^2)$ is at most $(\pi/2)(1+\log(1/u))$. Indeed, after reflecting the integration variable to put the singular endpoint at zero, the denominator is at least $\max(u,2\theta/\pi)$ on $[0,\pi/2]$. Therefore with $l=\log(1/\kappa)$,
$$
 0<\pi/2-\gamma
 \le \frac2\pi\left(\int_0^\kappa A(u)du+\kappa\int_\kappa^1\frac{A(u)}u du\right)
 \le\kappa(2+2l+l^2/2)<50K .
$$
The majorant increases with $\kappa$ and $\log(1/K)<8$. The phase identity and [power residue formula (2)](../2026-12-19-elliptic/alternative.md) give the minimum possible largest proper delay **at 1** as
$$
 \frac{\sin\gamma+2R_n/\pi}{\kappa}
 \ge \frac{1-(50K)^2/2+2(1-10^{-6})/\pi}{K}>2693 .
$$
This suffices for the peak comparison. The all-order statement depends on the earlier analytic power and height proofs. The new switch bounds use only the explicit inputs and finite checks.
