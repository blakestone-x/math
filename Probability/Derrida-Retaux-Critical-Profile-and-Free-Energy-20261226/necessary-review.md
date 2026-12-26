# Independent audit of the moment threshold, 26 December 2026

I checked the proof in [necessary.tex](necessary.tex), including the hypotheses from [orbit.tex](orbit.tex), [orbitprofile.tex](orbitprofile.tex), [transverse.tex](transverse.tex), and [pc-real.tex](pc-real.tex). The argument passes. This is a proof review within the project. I did not derive the initial proof and no computation is required for the result.

## Assumptions and dependencies

The arity law has mean $m>1$ and some exponential moment. The real input mixture has finite ordinary expectation and $0<p_c<1$. At $p_c$ the free energy vanishes by continuity. In particular the bound (realM) implies $M_{1,0}^*<\infty$ since $p_c>0$. Each critical zero probability is strictly positive by the initial mixture and the event of all zero children. The strict condition $g_i^c<\rho$ at every finite time excludes the finite-radius example in the orbit section. Together with $g_i^c\to1$ it gives a common margin inside the radius. The second alternative in the orbit theorem supplies $A M_{1,i}=1+O(h_i)$, and the first part of the orbit profile theorem supplies $h_i=O(1/(i+1))$. Neither invokes a finite second or third tilted moment. The latter bound uses the contradiction on long intervals of comparable tilt, before any expansion requiring the third moment.

## The truncated moment estimate

For $s=1/n$, the exact representation is
$$
 W_i=s^{-2}\int x[2w(sx/2)-w(sx)] f_i(dx).
$$
The bracket is $\int_0^1(1-e^{-sxv/2})^2\,dv$, uniformly comparable to $\min((sx)^2,1)$. This also proves the Cauchy–Schwarz estimate for each $E_i$ using the bounded first moment. The first moment on $x<\epsilon/h_i$ is $O(\epsilon+h_i)$ uniformly, since $h_i$ is the integral of $1-m^{-x}$ against $f_i$. Thus $W_i$ bounds a positive multiple of $\min((\epsilon/h_i)^2,n^2)$ at all late times. A zero $h_i$ there would force extinction permanently and contradict the limiting first moment.

In the compensated expansion (orbitcomp), extracting the coefficient of $sE_i$ gives $u_i-\phi''(g_i)M_{1,i}/m=O(h_i)$. Terms independent of frequency cancel on subtracting. After division by $s$ the three surviving error bounds are $C$, $Ch_i\sqrt{W_i}$ and $CsW_i$. Dividing the difference of squares by at least $\sqrt{u_iW_i}$, using $u_i\ge1$ and the lower bound above, gives the stated square-root inequality after absorbing $Cs\sqrt{W_i/P_i}$. Its iteration costs uniformly bounded factors through time $n$. The series of $h_i/\sqrt{P_i}$ converges by $u_i\ge1+Ah_i$ and bounded $u_i$, and the sum of $s/\sqrt{P_i}$ through time $n$ is at most one. At the upper endpoint $W_n\le Cn^2$ requires only the first moment.

The single surviving branch at fixed depth $i_0$ contributes the tilted input translated by $-i_0$ with factor $\prod_{j<i_0}\phi'(p_j)/m>0$, where $p_j$ here denotes the critical zero probability. On $x>2i_0$ the truncated weight after translation is at least $1/8$ of the original. On the complement the original weight has bounded integral uniformly in $n$. The divergent initial truncated integral can therefore absorb the additive constants, proving (prodnecessary) and $P_n=o(n^2)$.

## Continuation of the first-weight estimates

For $d=p-p_c$ and $N=\lfloor d^{-1/2}\rfloor$, one has $dN^2\to1$. For fixed $T$, smallness of both $\sup_{i\le TN}dP_i$ and $\sum_{i\le TN}dP_i/(i+1)$ follows by bounding $P_i\le\delta i^2$ past a fixed index and then taking $\delta\downarrow0$. In the transport from the transverse section, $D_0,U_0$ are finite by $M_{1,0}^*<\infty$. The weight there called $W_i$ is distinct from the compensated transform above and is unused here.

Under the temporary excess bounds the arguments stay in a common compact interval inside the radius. Each log multiplier changes by at most $CB\epsilon_i/(i+1)$, so the product ratio is at most two for fixed $B$ and large $N$. The jump probability is $O(1/(i+1))$ by the previous generation's positive-output bound and comparison of the kernel mass at zero with $\phi'(\mathbb P_+(X_i=0))/m$. The first jump moment depends only on $g_i^\pm$ and $M_{1,i}^\pm$ with bounded derivatives of the generating function. Its critical value differs from one by $O(1/(i+1))$. The perturbed change is $O(B\epsilon_i)$. These estimates use no second moment.

The last-block argument and drift identity then bound $\overline U_j$ by $U_0\exp(C\sum(i+1)^{-2}+CB\sum\epsilon_i/(i+1))$, uniformly in $B$ after $N$ is chosen sufficiently large for this fixed $B$. This also gives $D_j=O(1/(j+1))$. The first two identities in (realder) close the induction with constants independent of $B$. The bounded ordinary mean at time $\lfloor TN\rfloor$ gives the required lower limit $T\log m$ by the elementary upper bound on free energy. Arbitrary $T$ proves divergence.

## Scope of the conjecture comparison

[Hu and Shi, arXiv:1705.03792, Conjecture 1.3](https://arxiv.org/abs/1705.03792) explicitly ask for a finite positive constant under positive critical probability in the binary model. The result gives the exact third-moment condition at an interior critical point. The finite direction invokes the separate sharp window and the infinite direction uses no tail regularity. The qualification concerning finite-time contact in the more general offspring setting should remain.
