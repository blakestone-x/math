# A uniform directional bound at large bias

**Proposed theorem.** In the [directional model](../2026-12-19-directional-heat/directional.md) with two probes, one mode at each terminal, lead temperatures $2,1$ and absolute bias at least $12$, one has
$$
                         P<0.371 .
$$
No heat constraint is needed. The proof allows arbitrary measurable doubly stochastic transmissions and all probe temperatures and potentials. It uses a single-lead estimate accounting for both possible probe insertions in a directed cycle.

## 1. The insertion bound

By reflection suppose $v\ge12$. Use $x=E-v$, logits $z_H=E/2$, $z_C=x$, $z_i=\beta_i(E-\mu_i)$ for the two probes, and $F(z)=(1+e^z)^{-1}$. For parameters $m>0,s$ use prices $p_H=v,\ p_C=0,\ p_i=m z_i-x-s$. By the two balances the integrated reward equals $P$. Write $r_i=(p_i+x+s)/m$ on all four terminals. Thus the probes have $r_i=z_i$, while
$$
               r_H=(E+s)/m,\qquad r_C=(x+s)/m .
$$

For one lead with true logit $a$ and price coordinate $t$, call a probe available when its logit lies strictly between $a,t$. Let $D_0(a,t)=0$. For $n=1,2$ and $a\le t$ define
$$
 D_n(a,t)=m\max_{a=z_0\le z_1\le\cdots\le z_n\le t}
        \sum_{j=1}^n(t-z_j)(F(z_{j-1})-F(z_j)).
$$
For $a>t$ use $D_n(-a,-t)$. Ties do not affect the formula, and $D_n$ increases weakly with $n$. If the respective leads have at most $n_H,n_C$ available probes at an energy, the directional reward there is at most
$$
      [v(F(z_H)-F(z_C))]_+ +D_{n_H}(z_H,r_H)+D_{n_C}(z_C,r_C).
                                                                  \tag{1}
$$

To see this, integrate the currents of rows with $r_i>u$ over levels $u$, multiplying by $m$. Price translation drops out since the current sum vanishes. At a level, the outgoing occupation sum of these rows minus the arriving sum is at most the gain from replacing some of their high occupations by equally many lower occupations from outside. This follows by minimizing the arriving sum under column capacities, which selects the smallest occupations. Pair the exchanged members one-to-one, retaining only positive gains. No two probes can contribute a positive exchange, since they have $r_i=z_i$. The two leads can contribute at most the positive direct difference at levels between their two prices, giving the first term of (1).

For a lead with $a<t$, its positive exchanges with a probe can occur only on $a<u<t$ and use a probe logit in $(a,u]$. The best possible occupation difference takes the greatest such probe logit. Integrating this upper bound by splitting at the ordered available logits gives the displayed sum defining $D_n$, by telescoping. Reflection of both coordinates gives the same claim for $a>t$. At any level each lead is used at most once, proving (1). This argument retains a directed three-cycle's possible gain over the best individual probe. The direct term integrates to $v\log(1+e^{-v})<.00008$ for $v\ge12$.

## 2. Forcing different witnesses

Use the upper quadratures in [large.py](large.py), justified below. Each of the ten rows in [large.txt](large.txt) includes the direct allowance, quadrature error and tails, and is below $.371$. If $P\ge.371$, the first two rows require these witnesses:

* At $m=1.37,s=.30$ a probe $B$ must be available to the hot lead at some $0<E<9$. Thus $E/2<z_B(E)<(E+.30)/1.37$ there.
* At $m=1.65,s=.10$ a probe $A$ must be available to the cold lead at $x=-r$ with $.6<r<6$. Thus $-r<z_A(v-r)<(-r+.10)/1.65$ there.

For each test the checker sets the number of available probes to zero on the specified window and allows two everywhere else. We may select different probes. Otherwise there is only one common witness, with potential in $(v-6,9)$ by monotonicity. At $m=1.50,s=.10$ the hot availability interval of logits for $0<E<9$ is contained in the hot test interval at that energy. The cold availability interval for $-6<x<-1$ is likewise contained in the cold test interval. If the common potential is at most $7.5$, both $0<E<6$ for hot and $-4.5<x<-1$ for cold are empty of available probes. Indeed the common witness is negative on the first and positive on the second. If it exceeds $7.5$, use instead $0<E<7.5$ for hot and $-3<x<-1$ for cold. The third and fourth quadrature rows exclude these cases.

Call a probe slow if $\beta_i<1/2$ and regular otherwise. The following consequences of the witnesses apply in all later tests, which use $s=0$.

* If $B$ is slow, $\mu_B<0$ by its hot witness. It is unavailable on both negative sides, $E<0$ for hot and $x<0$ for cold, since $z_B(E)>E/2$ for $E<0$ and is positive for $E\ge0$.
* If $A$ is slow, $\mu_A>v-r+2(r-.10)/1.65>v$ by $r>.6$. It is unavailable on both positive sides, $E>0$ for hot and $x>0$ for cold.
* If $A$ is regular, $\mu_A>v-6\ge6$. It is unavailable at $0<E<6$, and at $E=-u<0$ whenever $(1/m-1/2)u\le3$, since $z_A(-u)<-(u+6)/2$.
* If $B$ is regular, $\mu_B<9$. It is unavailable at $-3<x<0$ and at $0<x<12$. In the latter interval $z_B(E)>E/2\ge x$ by extrapolation from its hot witness.

## 3. Excluding every slope choice

If $A$ is regular and $B$ slow, take $m=1.50$. On $-18<E<0$ neither is available to hot, while on $0<E<6$ only $B$ can be available. Cold has at most one on $x<0$. If $A$ is slow and $B$ regular, take $m=1.55$. Hot has at most one on $E>0$, cold at most one on $-3<x<0$ and none on $0<x<12$. The next two quadrature rows exclude both cases.

When both are slow, at most one probe is available at either lead at every energy. Use $m=1.55$. Rows seven and eight force availability on $5.2<E<9.4$ for hot and on $0<x<2.6$ for cold, respectively. Only $B$ can supply either one. At the earlier hot energy $z_B>2.6$, whereas at the later cold energy $z_B<2.6$, impossible.

Finally take two regular probes and $m=1.55$. Hot has at most one available probe on $-20<E<6$, and cold at most one on $-3<x<12$. The last two rows force availability to hot at $E=-u$ with $1.5<u<10$, necessarily from $B$, and to cold at $0<x<5$, necessarily from $A$. Pairing these placements with their respective original witnesses gives
$$
      .5\le\beta_A<1,\qquad
      .5\le\beta_B<
        \frac{1}{1.37}+\frac{.30}{1.37(1.5)}<.9.
$$
For $A$ both cold endpoint logits have magnitude less than the absolute cold variable. For $B$ the positive hot endpoint is below $(E+.30)/1.37$ and the negative endpoint above $-u/1.55$. These are secant bounds. Consequently
$$
 \mu_A>v-r+(r-.10)/1.65>v-2.5,\qquad
 \mu_B<E(1-.5/.9)<4
$$
using the positive hot witness energy $E<9$ in the second inequality.

Use the cut $\{H,B\}\mid\{C,A\}$. By probe balance, $\int j_H$ equals the integrated net particle flow across it. The [occupation-level projection](../2026-12-19-directional-law/law.md) allows independent pair capacities one. Each temperature difference is at most one, and the potential rise exceeds $v-6.5$. For a pair with temperature difference of magnitude $q>0$ and positive potential rise $w$, the integrated favorable flow is $q\log(1+e^{-w/q})$ by splitting at the unique crossing. For equal temperatures it is zero. Thus $P\le4v e^{6.5-v}\le48e^{-5.5}<.20$, the last contradiction.

## 4. Certified upper quadratures

Run **python3 -B large.py** with assertions enabled. All bounds use integers or exact fractions. Floating bisection only proposes logits for a rigorous tangent bound.

**Maximization at a grid point.** Reflect if needed to $a\le t$. For $n=2$ put $p=F(a), y=F(z_1), u=F(z_2)$ and maximize
$$
       (t-z_1)(p-y)+(t-z_2)(y-u)
$$
on $F(t)\le u\le y\le p$. The variables are $y,u$, so $z_1,z_2$ are their inverse Fermi logits. Put $g(y)=y(1-y)$ and $B(p,y)=p+y-2py$. The diagonal entries of the negative Hessian are $B(p,y)/g(y)^2$ and $B(y,u)/g(u)^2$, and the off-diagonal is $-1/g(u)$. Both numerators are at least $g(y)$ by evaluating their affine forms at $p=y,1$ and at $u=0,y$. Hence the function is concave. For one probe just the first diagonal applies. With $y_i=F(z_i)$ and $z_{n+1}=t$ the gradient components are
$$
             (y_{i-1}-y_i)/g(y_i)-(z_{i+1}-z_i).
$$
Thus at any admissible proposal the value plus the sum of absolute gradient entries is an upper bound, since all coordinates lie between zero and one. Multiply by $m$.

The checker uses integer logits divided by $L$ and encloses occupations in integer units $1/D$ with width $B=10^6$. It bounds $\exp(|z|/128)$ for $|z|\le48$ by 46 Taylor terms after the constant. Flooring each recurrence term loses less than two units per term because $|z|/128\le3/8$. The remaining tail is at most $2(3/8)^{47}/47!<1/D$. Thus adding 100 units suffices. Seven outward squarings and directed division give the asserted occupation intervals, also checked for width. The product $y(1-y)$ is 1-Lipschitz on the unit interval, and the difference of two lower occupation endpoints has error at most $B/D$. These give the two numerator error terms and the denominator lower bound in **upper**. The output rounds upward in units $10^{-12}$ before summing. The proposal cannot weaken validity because its ordering and endpoints are checked.

**Between grid points.** Write $a=b x,\ t=(x+s)/m$ with $b=1/2$ or $1$ and the integration variable $x$ local to each lead. At any interior point freeze an optimizing list of probe logits. Its selected cycle reward extends as a smooth function over that grid cell and is at most $D_n$ at either endpoint. Indeed it is still a feasible permutation on that lead and the $n$ probes, and (1) for just one lead applies even if the frozen logits cease to lie in order between the lead coordinates. For the reflected case reflect the entire frozen formula. With $z_1$ denoting the first fixed logit, the only nonlinear term has second derivative
$$
            2 b F'(a)+m(t-z_1)b^2 F''(a).
$$
Over the cell $m|t-z_1|\le .66|x|+.34$, since $|1-m b|\le .65$, $s\le.30$ and the cell length is $.01$. The absolute second derivative is below one by $|F'|,|F''|\le\min(1/4,e^{-|a|})$ and $\max_{u\ge0}u e^{-u}=1/e$. Hence the linear interpolant of the endpoint upper bounds plus half the product of the distances to both endpoints bounds the interior maximum. This costs at most length times $.01^2/12$ after integration over each cell. All case boundaries are grid points.

For $|x|>48$, telescoping bounds the envelope by $2|x|e^{-|x|/2}$ since both coordinates have magnitude at least $|x|/2$ and the same sign. The four tails together cost below $10^{-7}$. This accounts for all terms of the checker. The elementary exponential comparisons used here and in the last cut follow, for example, by summing the positive exponential series through degree 60.
