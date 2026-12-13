# The square-root CDF remainder is the critical scale

Use [Theorem A](theorem.md) with fixed capacity one. In particular $H_n$ uses a split at any threshold atom, $\Delta_n=H_n-\mathbb E P_n$ is the expected offline deficit from this benchmark, $\gamma=1/(d+1)$, $c=(d+1)/(d+2)$, and $\Psi_h(x)=\mathbb E(hZ-|x|)_+$ for standard normal $Z$. This companion requires only Theorem A, not the horizon average.

## 1. A sharp threshold

**Theorem C.** Fix $d,\beta>0$. Suppose
$$
                  F(t)=t^d(1+O(t^\beta))\qquad(t\downarrow0).           \tag{1}
$$
Then
$$
 \Delta_n=O(1+n^{\gamma(1/2-\beta)}),\qquad
 \Delta_n\longrightarrow\frac12+\frac1{2(d+2)}
                       \quad\text{if }\beta>1/2 .                     \tag{2}
$$
At $\beta=1/2$ the deficit need not converge, and for $0<\beta<1/2$ the power in (2) is attained on a subsequence. Both types of example exist for purely atomic laws and for strictly positive $C^\infty$ densities on $(0,\infty)$, with the latter continuous also at zero if $d>1$. For the fractional deficit omit the rounding constant $1/2$.

**Upper bound and limit.** Put $a_0=d/(d+1)$. By integration by parts,
$$
           m(t)=a_0 t^{d+1}(1+O(t^\beta)),
 \qquad    g(v)=(a_0/v)^\gamma(1+O(v^{\beta\gamma})).
$$
The same expansion holds for $m(t-)$, so the inverse estimate follows by squeezing even at atoms. In the integral in Theorem A (3), put $s=s_n$ and $A=A_n$. For $0\le r\le 1/(2A)$ use
$$
 g((1-Ar)/n)-g((1+Ar)/n)
   =(a_0 n)^\gamma\big[2\gamma Ar+O(A^2r^2+s^\beta)\big].
$$
This is uniform by Taylor expansion on $[1/2,3/2]$. Since $\int_0^\infty r\bar\Phi(r)\,dr=1/4$ by the Gaussian second moment, $s(a_0 n)^\gamma\to1$ and $A^2/s\to c$, the main integral term tends to $c\gamma/2$. The integrated remainder is $O(\sqrt s+s^{\beta-1/2})$, proving the asserted upper estimates. We next prove the sharpness and describe the phase.

## 2. Two realizations of the same scale

Take $\alpha=1/\beta\ge2$. Put
$$
 t_j=j^{-\alpha},\qquad p_j=j^{-\alpha d}-(j+1)^{-\alpha d}.
$$

* **Atomic realization.** Put probability $p_j$ at $t_j$ for every $j\ge1$ and write $b_j=0$.
* **Smooth realization.** For $j\ge J$, with $J$ a sufficiently large integer, take $b_j=t_j/(j\log j)$ and a smooth bump of probability $p_j$ in $[t_j-b_j,t_j+b_j]$, of density $p_j b_j^{-1}\varphi((t-t_j)/b_j)$ with a fixed even nonnegative smooth probability density $\varphi$ supported in $[-1,1]$. The supports are disjoint for large $J$. Put the remaining probability $1-J^{-\alpha d}$ into a density proportional to $e^{-1/t-t}$ on $t>0$.

In the smooth case the density is positive and smooth on the open half-line; its bump height is $O(j^{-\alpha(d-1)}\log j)$, proving continuity upon extension by zero when $d>1$. More generally extension by zero is $C^l$ for any nonnegative integer $l$ with $d>1+l(1+1/\alpha)$, by differentiating the scaled bumps. Near $t_j$ the enclosed mass is $j^{-\alpha d}(1+O(1/j))$ uniformly from one center to the next, by telescoping and the negligible lower tail of the background. Both laws obey (1).

Set $v_j=m(t_j+b_j)$, using the actual law. Then
$$
 v_j\sim a_0 t_j^{d+1},\qquad
 v_j-v_{j+1}\sim\alpha(d+1)\frac{v_j}{j}.                              \tag{3}
$$
The first follows from (1); for the second the only non-background contribution to the difference is $p_j t_j$, by evenness in the smooth case. In either construction the sequence is eventually strictly decreasing to zero. For each large $n$ define
$$
     v_j\ge1/n>v_{j+1},\qquad
     \theta_n=\frac{v_j-1/n}{v_j-v_{j+1}}\in[0,1),
              \qquad j=j(n).
$$
Consequently $n v_j\to1$, $s_n\sim t_j$ and $A_n j^{\alpha/2}\to\sqrt c$.

## 3. Discrete phase and rare peaks

At $\alpha=2$ the exact limiting profile is
$$
 \Delta_n=
   \frac12+2\sum_{r\in\mathbb Z}
       \Psi_{\sqrt c}\big(2(d+1)(r-\theta_n)\big)+o(1).                \tag{4}
$$
At $\alpha>2$ let $l$ be whichever of $j,j+1$ minimizes $|n v_l-1|$ (either in a tie). Then
$$
 \frac{\Delta_n-1/2}{j^{\alpha/2-1}}
     =\alpha\,\Psi_{\sqrt c}\big(j^{\alpha/2}(n v_l-1)\big)+o(1).        \tag{5}
$$
The error in (5) is on the displayed scale, not an additive $o(1)$ in the original count.

**Proof of both profiles.** Work in the price formula (4) of Theorem A. Apart from null endpoints, separate the size axis $t=1/z$ into bump intervals $[t_i-b_i,t_i+b_i]$ and intervening gap intervals
$$
                    t_i+b_i<t<t_{i-1}-b_{i-1}.
$$
For the atomic model the bump intervals have length zero. All central prices in the theorem have $1/z\asymp s_n$, so all involved indices $i$ are comparable to $j$. For a gap at $i$ its length on the **price** axis is
$$
         \frac1{t_i+b_i}-\frac1{t_{i-1}-b_{i-1}}
                     \sim \alpha i^{\alpha-1}.
$$
A bump interval has price length $O(i^{\alpha-1}/\log i)$ in the smooth case. On a gap $m(t)=v_i$ up to a background error exponentially small in $i^\alpha$, negligible even after multiplication by $n j^{\alpha/2}$. On a bump interval the rank is between $v_{i+1}$ and $v_i$.

Let $i=j+r$. Uniformly for the relevant comparable indices, consecutive differences $n(v_i-v_{i+1})$ are bounded above and below by positive multiples of $1/j$ by (3). Thus on either interval the distance $|n m(t)-1|$ is at least a fixed positive multiple of $(|r|-2)_+/j$ for all large $n$. We use here the brackets by consecutive ranks, $[v_{i+1},v_i]$ on a bump and $[v_i,v_{i-1}]$ on a gap. Since $A_n\asymp j^{-\alpha/2}$, after division by $j^{\alpha/2-1}$ the contribution from each gap is at most
$$
                       C e^{-c' j^{\alpha-2} (|r|-2)_+^2}.
$$
Indeed $\Psi_h(x)\le h\,e^{-x^2/(2h^2)}/\sqrt{2\pi}$ by direct integration. Each bump contribution has the additional factor $O(1/\log j)$, so their sum on this scale tends to zero. The bounds are summable in $r$, uniformly in $n$.

For fixed $r$, the whole gap eventually lies in the central region since $n m(t)\to1$ there. Its scaled contribution is
$$
                     \alpha\,\Psi_{\sqrt c}
                        \big(j^{\alpha/2}(nv_{j+r}-1)\big)+o(1)
$$
using the length, negligible background variation and the Lipschitz bound on $\Psi$ in both arguments. At $\alpha=2$,
$$
                   j(nv_{j+r}-1)=2(d+1)(\theta_n-r)+o(1)
$$
for each fixed $r$ by (3). Evenness and the uniform summable tail give (4). At $\alpha>2$ every gap except the nearest has $|nv_i-1|\gtrsim1/j$ for the involved indices, since even the second-nearest bracketing rank has distance at least half their separation. Thus those fixed-index contributions vanish on the normalized scale. The same uniform tail argument gives (5).

**Consequences.** The right side of (4) without the error is a continuous periodic function of phase, not a constant. The summand at $r=0$ has a strictly negative jump in its first derivative at phase zero, because $\Psi_h'(0+)=-1/2$ and $\Psi_h'(0-)=1/2$. The remaining terms have uniformly summable derivatives near zero. Every phase modulo one is approached by integer horizons: round the reciprocal of $v_j-\theta(v_j-v_{j+1})$ for $0<\theta<1$, since the reciprocal mesh in rank is $O(v_j^2)=o(v_j/j)$. For phase zero use $n=\lceil1/v_j\rceil$. This proves nonconvergence. As a consistency check, its period average is $1/2+c/(2(d+1))$ by $\int_{\mathbb R}\Psi_h(x)\,dx=h^2/2$.

At $\alpha>2$, taking $n=\lceil1/v_j\rceil$ makes $j^{\alpha/2}|nv_j-1|\to0$. Thus the scaled deficit in (5) approaches $\alpha\sqrt{c/(2\pi)}$, its largest limiting value. Since $j\asymp n^{\gamma/\alpha}$, the power in (2) is sharp. Taking the reciprocal midpoint instead makes the scaled deficit tend to zero. This completes Theorem C.

