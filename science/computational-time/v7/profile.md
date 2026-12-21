# A universal shape for the short placement interval

**Candidate asymptotic.** In [the Brownian placement problem](../v6/placement.md), a small optimal budget $\lambda$ spreads over an interval of width proportional to $\lambda^{2/3}$ about the midpoint. Rescale the interval to $[-1,1]$ and normalize the mass to one. Its limiting density is proportional to $(1-x^2)^{1/4}$ independently of the two barrier heights. The convergence claimed here is weak convergence of measures. The statement concerns the continuum objective. No uniformity in a graph approximation is assumed.

## 1. Constants and statement

Use the notation of [the support argument](support.md), with $m=1/2$, $M=K_0(m)$ and
$$
 A=-\frac{\mathrm e}2 K_0''(m),\qquad
 D=\frac{C_b l_m(a)^2}{\sqrt{2\pi}},\qquad
 B_0=\frac{\mathrm e^2 D}2 .
$$
Here $C_b$ is the common normalization of the killed bridge formula, so $K_0(t)=C_b\int_a^b l_t(y)l_{1-t}(y)\,dy$. The constants $A,D$ are positive, by (1) and (3) of the support argument. Define
$$
 Z=\int_{-1}^1(1-y^2)^{1/4}\,dy,\quad
 C=Z^{-1}\int_{-1}^1|y|^{1/2}(1-y^2)^{1/4}\,dy,\quad
 R=(B_0 C/A)^{2/3}.
$$
In particular $R$ does not depend on the common normalization.

For $\mu_\lambda$ the unique minimizer, let $\nu_\lambda$ be the law of $(t-m)/\lambda^{2/3}$ when $t$ has distribution $\mu_\lambda/\lambda$. We propose
$$
 \nu_\lambda\ \Rightarrow\ 
        \frac{(1-x^2/R^2)_+^{1/4}}{R Z}\,dx,\qquad
 \max_{t\in\operatorname{supp}\mu_\lambda}|t-m|
          =(R+o(1))\lambda^{2/3}.
$$
The optimized objective has the expansion
$$
 J(\mu_\lambda)
 =J(0)-\mathrm e M\lambda+\tfrac12\mathrm e^2 M\lambda^2
      -\tfrac67 A R^2\lambda^{7/3}+o(\lambda^{7/3}).               \tag{1}
$$

## 2. The local two-time kernel

Put $Q(s,t)=\mathbb E[\mathbf1_B I_s I_t]$. For $s<t$ the two-time bridge formula gives
$$
 K_0(s)-Q(s,t)=C_b\int_a^b\int_0^a
     l_s(y)p_{t-s}(y,z)l_{1-t}(z)\,dz\,dy.
$$
As $s,t\to m$, the right side divided by $\sqrt{t-s}$ tends to $D$. Indeed rescale $y-a$ and $a-z$ by $\sqrt{t-s}$. The scaled kernel tends to the free Gaussian density at the sum of the scaled distances, by the reflection formula since $a$ is interior. The same free Gaussian bounds it from above. Its integral over the positive quadrant equals $1/\sqrt{2\pi}$. The entrance profiles stay bounded and continuous. This also gives an $O(\sqrt{|s-t|})$ bound on $\Pr(B,I_s\ne I_t)$ in a fixed neighborhood of $m$.

The support of any optimizer tends uniformly to $m$ by the strict unperturbed maximum and uniform convergence of the first variation. For $t$ on that support, $K_{\mu_\lambda}(t)\ge K_{\mu_\lambda}(m)$ implies
$$
 c|t-m|^2\le K_0(m)-K_0(t)
       \le (1-e^{-\mathrm e\lambda})\Pr(B,I_t\ne I_m)
       \le C_1\lambda\sqrt{|t-m|}.
$$
Thus the supports of all $\nu_\lambda$ stay bounded. For $r=\lambda^{2/3}$, uniformly for bounded $x,y$,
$$
 \begin{aligned}
 K_0(m+rx)&=M-\mathrm e^{-1}A r^2 x^2+o(r^2),\\
 Q(m+rx,m+ry)&=M-D\sqrt{r}|x-y|^{1/2}+o(\sqrt r).
 \end{aligned}
$$

## 3. The rescaled energy

For any probability measure $\nu$ on a fixed compact interval, place mass $\lambda$ by $x\mapsto m+rx$. Taylor expansion of the exponential, with a uniform $O(\lambda^3)$ remainder, gives
$$
 J=J(0)-\mathrm e M\lambda+\tfrac12\mathrm e^2 M\lambda^2
            +\lambda^{7/3}\mathcal F(\nu)+o(\lambda^{7/3}),
$$
where
$$
 \mathcal F(\nu)=A\int x^2\,d\nu(x)
                  -B_0\iint|x-y|^{1/2}\,d\nu(x)d\nu(y).
$$
Uniformity and compactness show that every subsequential weak limit of $\nu_\lambda$ minimizes this energy among compactly supported probabilities. One compares with a fixed competitor, choosing a common compact interval containing its support and the rescaled optimizer supports.

The power-law equilibrium profile is classical. See Carrillo and Huang, [Explicit equilibrium solutions for the aggregation equation with power-law potentials](https://doi.org/10.3934/krm.2017007), [Section 3.2, formula (28)](https://arxiv.org/pdf/1602.06615#page=9) at their $b=1/2$ and $c=0$. The proposed contribution here is the reduction from the excursion functional to this energy, including localization, the exponent and the scaling constants. We give the relevant minimization argument to fix the normalization.

Let $\alpha=1/2$, $p=(1-\alpha)/2$ and
$$
 V(x)=Z^{-1}\int_{-1}^1 |x-y|^\alpha(1-y^2)^p\,dy.
$$
Then $V(x)=C(1+\alpha x^2)$ on $[-1,1]$. To check it, write $k(z)=|z|^\alpha$, use $zk'=\alpha k$ and $zk''=(\alpha-1)k'$ as distributional identities, and split $1-x^2=(1-y^2)-(x-y)(x+y)$. Integrating the first term once in $y$ gives $-2(p+1)$ times the integral of $yk'(x-y)$ against the normalized weight. Combining the two terms and using $\int yk'(x-y)(1-y^2)^p\,dy/Z=xV'-\alpha V$ yields
$$
          (1-x^2)V''=-(1+\alpha)xV'+2\alpha V,\qquad |x|<1.
$$
The weight times $1-y^2$ vanishes at both endpoints. These manipulations hold on interior test functions by distributional integration by parts, or by splitting off a smooth cutoff near the singularity. The equation is regular in the interior. Its even solution with $V(0)=C$ is the claimed quadratic by uniqueness. Also $V'$ is continuous up to and across the endpoints by local integrability of $k'$ and boundedness of the weight. Outside the interval $V''<0$ by direct differentiation.

Let $\nu_*$ denote the proposed rescaled density on $[-R,R]$. Its potential is $V_R(x)=R^\alpha V(x/R)$. By the choice of $R$ the first variation
$$
                     A x^2-2B_0 V_R(x)
$$
is constant throughout $[-R,R]$ and strictly larger elsewhere, since its derivative is continuous and it is strictly convex outside. For a nonzero compactly supported signed measure $\sigma$ of total mass zero,
$$
 \iint |x-y|^\alpha\,d\sigma(x)d\sigma(y)
       =-c_\alpha\int_0^\infty |\widehat\sigma(u)|^2 u^{-1-\alpha}\,du<0.
$$
This follows by integrating $1-\cos(uz)$ against $u^{-1-\alpha}$ and scaling, with $c_\alpha>0$ the inverse integral at $z=1$. Absolute integrability before cancellation follows from compact support and the quadratic bound near zero. Applying the identity to $\sigma=\nu-\nu_*$ proves strict minimality, so the full family converges weakly. The second moment of $\nu_*$ is $2R^2/7$ by beta integration. Substitution gives $\mathcal F(\nu_*)=-6AR^2/7$, proving (1).

## 4. Convergence of the outer endpoints

Weak convergence alone allows small outlying masses. To exclude them, expand the maximizing function uniformly for bounded $x$:
$$
 K_{\mu_\lambda}(m+rx)
   =M-\mathrm e\lambda M
     -\mathrm e^{-1}\lambda^{4/3}
          \left[A x^2-2B_0\int|x-y|^{1/2}\,d\nu_\lambda(y)\right]
      +o(\lambda^{4/3}).
$$
This uses the same two-time kernel and the uniform $O(\lambda^2)$ Taylor remainder in the first variation. The bracket converges uniformly on compact sets by weak convergence and uniform continuity of the kernel there. Every subsequential limit of support points in the rescaled coordinates must therefore minimize the limiting bracket, hence lies in $[-R,R]$. The reverse bound follows since the limiting density gives positive mass arbitrarily near both endpoints. This proves the endpoint statement and, together with the small-budget interval theorem, gives the claimed width.

## 5. Numerical test and priority

The [finite diagnostic](support_check.py) integrates the potential directly and tests 17 values against the interior quadratic and the exterior inequality. It then tests a feasible 41-point approximation of the rescaled placement in the actual killed bridge objective, using sine-kernel propagation with 1,088 and 1,344 modes. The grid weights are exact profile cell probabilities up to numerical evaluation of the beta integral. For $(a,b)=(1,2),(0.65,1.5),(1.3,2.5)$ the ratios of the observed improvement over a midpoint atom to the last term's magnitude in (1) range from 0.937 to 0.953 at $\lambda=0.02$ and from 0.994 to 0.995 at $\lambda=0.00016$. The predicted limiting ratio of this particular discrete competitor is about 0.99562. This checks the constants on a family of trial measures. It does not solve the continuum optimization numerically, and the truncation comparison gives no rigorous error bar.

The distribution of ordinary occupation time above a fixed level has substantial prior work, for example [Jansons (1997)](https://doi.org/10.1214/ECP.v2-984). Here one chooses the measure in the occupation integral and also imposes the upper killing level. In the centered rescaled energy the quadratic moment equals one half of the mean squared pair distance. This explains why a profile from one-dimensional aggregation appears after the excursion calculation. Priority for the excursion optimization and its small-mass expansion remains unconfirmed.
