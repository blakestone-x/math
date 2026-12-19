# Joint costs of modes, probes and forest diameter

Use the [matched forest model](../2026-12-19-disconnected/diameter.md) with $N$ separately balanced probes, $M\ge N$ total probe modes, integer maximum path length $D\in[1,N]$ and maximum probe temperature $T\ge 2$, including $T=\infty$. Set $s=\min(D,T)$. With $\Delta$ denoting the infimum power loss under these budgets, we propose the following uniform orders as $N\to\infty$
$$
 \boxed{\displaystyle
 \Delta\asymp
 \begin{cases}
 \max\{N^{-2},M^{-1/2}\},&D\le2,\\
 \max\{N^{-4},\min(N^{-2},M^{-1/2}),(Ms)^{-1/2}\},&D\ge3.
 \end{cases}}                                                     \tag{1}
$$
The lower bounds permit reciprocal probabilities. The constructions use disjoint swaps or reciprocal partial swaps with maximum degree three. Temperatures and potentials of different probes can coincide. The same orders hold under either matched heat convention.

For $D\le2$ use [the star theorem](stars.md). For larger $D$ the terms $N^{-4}$ and $(Ms)^{-1/2}$ follow from the [resource theorem](../2026-12-19-resource-rates/resources.md), [diameter bound](../2026-12-19-disconnected/diameter.md) and [temperature bound](../2026-12-19-thermal/thermal.md), since summed link capacity is at most $M$ on a forest. The remaining lower bound follows by the proof of (10) of the resource theorem, replacing $NM$ by $M$ in (9) and the following estimates. Indeed the only graph dependence is the sum of the pair capacities. This gives $\Delta\gtrsim\min\{N^{-2},M^{-1/2}\}$.

For $D\ge3$, [the six-probe construction](stars.md) already proves the upper bound for $M\ge N^4$ or bounded $s$. We prove a family of path constructions to cover the remaining counts. Fix positive integers $p,d$ and put $n=pd$. Take any $m\ge n$ available modes before fixed count factors and write
$$
                  \rho=\max\{n^{-2},(md)^{-1/2}\}.
$$
For all sufficiently large $d$ we will attain loss $O(\rho)$ with $O(n)$ probes, $O(m)$ modes, length $O(d)$ and temperatures at most $C d$. We use disjoint paths, with the same saddle and coordinate notation as [the one-mode diameter construction](diameter-upper.md). All estimates are uniform in $m,p$ and sufficiently large $d$.

## 1. The regime with relatively few modes

Fix a small constant $\delta>0$ chosen later. Suppose $n\rho\ge\delta$. Then $m\le n^2/(d\delta^2)$ for large $d$. Follow the one-mode diameter construction with its parameter $\eta$ replaced throughout by $\rho$ and $r=\lceil m/n\rceil$ modes available per edge. We specify the changes to its bounds.

We still have $1/n\le\rho/\delta$ and $\rho\le1/d$. Thus the same mesh and correcting shifts give $O_\delta(\rho(1+|x|)^3)$ logit errors. The removed tail contacts take $O(1/\rho)=O_\delta(n)$ groups by the cone construction and $O(1/\rho+d^{-2}/\rho^2)=O_\delta(m)$ modes, by using parallel modes on each pair in place of copies. For a middle edge the half-windows of width $d\rho$ supply particle current of order at least $d\rho^2=1/m$ per mode. Thus $O(r)$ modes suffice for the required $O(1/n)$ current. At the outer portions the crossing energies have size at most $C d/(n\rho)=O_\delta(d)$ as required. Windows at distances of order $(d/(p r\rho))^{1/3}$ on each side of a crossing give moment of order at least $1/(pr)$, so $O(r)$ modes suffice. Their widths are $o(d)$ since $pr\rho\gtrsim 1/d$. This proves the count estimates in the first regime.

## 2. Finer accuracy with additional modes

Suppose now $n\rho<\delta$. Write $h=1/n$, so
$$
                         h^2\le\rho<\delta h .
$$
The earlier first-order thinning near contacts would give too much loss. To avoid it, each external contact will preserve its prescribed particle amount up to controlled corrections, with its mean energy determined by the actual occupation difference. We will keep the cumulative particle current nonzero throughout each path, allowing the energy current to increase from order $h$ to order $1/p$.

Use the same ideal signed contact measures as in Section 1 of the one-mode diameter proof, with $\eta=\rho$. Thus the three ideal total coordinates $(1,x,Z_l)$ vanish, the retained set satisfies $|x|\le C_0\log(1/\rho)$ and $r_l(x)=\min\{1,|x-x_l^0|\}\ge\sqrt\rho$, and the assigned magnitude as a fraction of $|j_l|$ lies between $1/2$ and
$$
                        1-A\rho u(x)^8/r_l(x),\qquad u(x)=1+|x|.
$$
Use a sufficiently large fixed $A$ chosen at the end. The uniform depletion before the three moment corrections can leave heat below target by any sufficiently large fixed multiple of $\rho$, with power still within $O(\rho)$. The extra margin will cover the changes of hot heat from perturbed contact means.

For the removed collection take bins of lengths
$$
            \ell_i\le C h\, r_l(x)^{1/2}u(x)^{5/4},                   \tag{2}
$$
with $r_l,u$ comparable across a bin. The mesh exists with $O(n)$ bins by [the matching argument](../2026-12-19-disconnected/matching.md), in its proof of achievability, since $\sqrt\rho\ge h$ and $\log(1/\rho)\le2\log n$. In particular $\ell_i/r_l(x)=o(1)$ uniformly. For the long paths below replace the power of $u$ in (2) by $3$, using transformed density $r_l^{-1/2}u^{-3}$. This gives the additional bound $\sum_i(1+|\xi_i|)=O(n)$ before splitting. The larger power $8$ used in the depletion estimate still gives integrable weighted losses at the tails.

As before, remove the contacts beyond $C_1\log d$ together with compact balancing contacts of size $O(d^{-2})$. For this collection alone apply the matching proof with the mesh (2) and shift the cold chord by $\rho$ instead of $h^2$. We record why all estimates still hold. If a bin carries density $\alpha_i(x) j_l(x)$ with a nonnegative varying fraction $\alpha_i$, form the ideal and actual bin moments in (5) of that proof with the same weight $\alpha_i$ in the integrals. The mean cancellation there is then with respect to $\alpha_i|j_l|$, so no derivative of the weight is required. The earlier relative particle error becomes $O(\rho u_i^4/r_i)$ with $u_i=u(\xi_i)$ and $r_i=r_l(\xi_i)$ at the ideal mean $\xi_i$. The mean error bound is now $C\ell_i(s_i\ell_i+\rho)/r_i$, in the notation of that proof. This removed collection lies entirely away from the current zeros, so $r_i$ is bounded below. The new term $C\ell_i\rho/r_i$ is $O(h^2 u_i^{5/4})$ and the improved far-bin estimate (6) still holds. Thus the relative mass adjustment (8) of that proof is still $O(h^2 u_i^4/r_i)$. This takes at most the reserved pointwise capacity margin for these contacts including their bin fractions, for sufficiently large $A$. The two aggregate moments at each lead are unchanged. There are $O(n)$ matching groups and the positive internal particle demands total $O(d^{-2})$. They use $O(n+d^{-2}/\rho^2)=O(m)$ modes.

## 3. Assigning the long paths

We adapt Sections 2–3 of the one-mode diameter proof. Use $B=0$ for the **reference coordinate** in that allocation, so $y_l=Z_l$. All actual probe slopes will be strictly positive. Keep the two outer reservations at returns near $-2$ and $1$, of total energies $W_->0$ and $-W_+<0$. Their $d$ paired bins per path have respective energies $W_- h$ and $-W_+ h$. Choose these fixed reservations small enough for each of their individual particle amounts to be at most $h/20$ in magnitude as well as for all the required density margins. Use the same two energy adjustment reservations. Omit all additional correcting pairs, since the first outer portion will absorb the internal entropy costs here.

The three individual contacts still have respective amounts $h,-2h,h$ and zero sum in the return coordinate, but their locations now differ. Choose a sufficiently large fixed $K$. For the first contacts choose their $p$ mean returns equally spaced in a small interval about $K$, on the hot contact after the direct interval. For the last contacts choose mean returns equally spaced in the same order in a small interval of the same length about $-K$, on the cold contact before the direct interval. Force each middle negative contact to have mean return the midpoint of the two given returns, on the cold lead near zero **return**, where its current is strictly negative. The first and last mean energies are respectively large positive and large negative, exceeding any fixed threshold in magnitude by increasing $K$. These reservations can be made with uniform densities in the return coordinate on intervals of width $C_K h$. Indeed the lead densities on the fixed compact supports have the required signs and are bounded away from zero, the spacings within each list are of order $1/p$, and $h p=1/d\to0$. All these compact supports fit below the removed-tail cutoff for sufficiently large $d$.

For the remaining ordinary contacts take the mesh (2) with power $3$ as stated above. By exponential decay the three absolute coordinates of each bin are bounded by $C h e^{-c|\xi_i|}$. Apply the grouping and path allocation of Section 3 of the one-mode diameter proof, with transformed return equal to the actual ideal return. Use mesh factors sufficiently small that every particle amount is at most $h/20$ before grouping. The bounds there apply unchanged, including the $O(n)$ sum of weighted counts and the compact supplies for balancing far cells. In particular each path has $O(d)$ vertices counted with weight $1+|\xi_i|$, bins with mean energies $|\xi_i|\le C\log d$, and zero aggregate particle, energy and return coordinates. Each ordinary group has at most three vertices and exactly zero sums in the particle and return coordinates. The return cutoff separating compact and far groups can be set before choosing $K$. The discrepancy in per-path energies to be handled by the two adjustment reservations may include $O_K(h)$ from the three individual contacts, which is still $o(1/p)$. Use the same assignment by splitting those reservations into consecutive fractions.

The order of vertices is the following.

1. Start with the first individual positive contact. Then place the first outer portion, with each of its $d$ paired bins split into **two consecutive vertices**, one for each lead. Their cumulative energy gain is $W_-/p$.
2. Place the compact groups and energy adjustment pairs in positive-first order by energy sign. Then place the groups containing a far negative return, the middle individual negative contact and the groups containing a far positive return.
3. Add the last outer portion, each paired bin again using two consecutive vertices, with total energy change $-W_+/p$. End with the last individual positive contact.

Within every pair the sum of the two ideal particle amounts and of the two signed return moments is zero. On every edge, the cumulative signed particle amount is of order $h$ in absolute value. It is positive before the middle individual contact and negative after it. At far cells outside the compact region the outgoing particle amount has sign opposite to the return, excluding the first and last individual contacts. The middle energy currents are of order $1/p$ and positive for sufficiently large $d$ by the same ordering argument as in the one-mode diameter proof. The additional energy from the individual contacts is only $O_K(h)$.

## 4. Paths for perturbed contact means

Fix one resulting path with vertices $i=1,\ldots,a$. Write $q_i,\xi_i,z_i$ for its original assigned particle amount, mean energy and mean return. The assigned signed density on the contacting lead is $\alpha_i(x)j_l(x)$, including all shares. Vary the mean energies in the closed box
$$
                    |\xi_i'-\xi_i|\le C_4 h^2 u_i^6 .              \tag{3}
$$
Here $C_4$ is any sufficiently large fixed constant. For each such choice multiply both assigned amounts on every first-outer-portion pair by the same factor $1+\gamma$ to give exact zero summed energy at the perturbed means. Write $\widetilde q_i$ for the resulting amounts, unchanged on all other vertices. This preserves zero sums of the particle and return coordinates. The energy perturbation in the whole path before scaling is $O_{C_4}(h^2/p)$, since $\sum_i |q_i|u_i^6=O(1/p)$ by exponential bin bounds and the $O(d)$ count, with fixed compact supports for the reserved bins. The energy of the first outer pairs at the perturbed means is $W_-/p+O_{C_4}(h^2/p)$. Thus $\gamma=O_{C_4}(h^2)$ and depends continuously on the means.

For the cumulative currents $J_i=\sum_{j\le i}\widetilde q_j$, $W_i=\sum_{j\le i}\widetilde q_j\xi_j'$, put $s_i=\min(i,a-i,d)$ for the edges $i<a$. Uniformly over the box, for large enough $d$,
$$
 |J_i|\asymp h,\qquad W_i\asymp h s_i,\qquad
 W_i-\xi_i' J_i\gtrsim h s_i\quad (2\le i<a).                       \tag{4}
$$
In the middle this follows from Section 3 and $h\log d=o(1/p)$. On the first outer portion the initial positive energy is $h\xi_1'$. Each completed pair adds $h(W_-+o(1))$ and an incomplete pair changes this by $O(h)$ with a constant independent of $K$. Choose the initial energy coefficient $\xi_1'$ large enough to exceed the incomplete-pair constant and the bounded correction $|\xi_i'J_i|/h$ there. On the last outer portion use the identical argument from the right, since the terminal energy sum is zero, $-h\xi_a'$ is large on the $h$ scale, and each completed pair adds $h(W_++o(1))$ in reverse order. This proves (4), including the end edges.

Prescribe the entropy on each edge by
$$
       R_i=L\rho h \sqrt{d/s_i}\,(1+|z_i|+|z_{i+1}|),               \tag{5}
$$
with a large fixed $L$. Its sum is $O_K(L\rho/p)$ by the weighted counts on the middle and $\sum_{j=1}^d\sqrt{d/j}=O(d)$ on either outer portion. Change the return targets from $z_i$ to $\widehat z_i=z_i+\delta_i$ on the positive contacts of the first outer pairs alone. Use a common shift there so that
$$
                       \sum_i \widetilde q_i \widehat z_i=-\sum_{i<a} R_i .
$$
These contacts carry total positive amount comparable to $1/p$ by their compact coordinates and prescribed energies. Hence $|\delta_i|=O_K(L\rho)$ and each shift varies continuously with the means.

## 5. Slopes and internal modes

Write
$$
 H_i=\sum_{j\le i}\widehat z_j\widetilde q_j+\sum_{j<i}R_j .
$$
Then $H_a=0$. For every $i<a$, the same expression using unshifted returns and omitting the entropy terms equals $h(K+O(1))$ with the constant independent of $K$. The first individual contact gives $h(K+O(1))$, the middle individual one contributes $O(h)$, and all other complete pairs and groups have vanishing signed return sum. Even a partial ordinary group has contribution $O(h)$ independently of $K$ by exponential decay. The shift and entropy terms alter the sum by at most $C_K L\rho/p\le C_K L\delta h$. Thus we can ensure
$$
                         H_i=h(K+O(1))\quad(i<a)                    \tag{6}
$$
first choosing $K$ large, then $L$ as below, then $\delta$ sufficiently small for the last perturbation to be at most $h$.

Give vertex $i$ the logit $\mathcal L_i(x)=\widehat z_i+B_i(x-\xi_i')$. Use slope $3/4$ on the two end vertices. At each interior vertex use
$$
                  B_i=\frac{H_i-\widehat z_i J_i}{W_i-\xi_i'J_i}.
$$
The numerator is positive and at least $c h$ by (6), the sign property at the far cells, and the choice of $K$ exceeding the fixed compact bounds by a sufficiently large factor. The denominator satisfies (4). Thus all slopes are at least $c/d$ and uniformly bounded above. More precisely the slopes at both ends of edge $i$ are bounded by $C_K(1+|z_i|+|z_{i+1}|)/s_i$. Here consecutive edge indices have $s_{i+1}/s_i$ between $1/2$ and 2. These estimates are independent of $C_4,L,\delta$ once (6) holds and $d$ is sufficiently large. At an ordinary far cell the possible extra factor in the numerator is $O(\log d)$, and those cells only occur with $s_i=d$.

Testing the cumulative currents with the affine logits shows, as in [the open-path proof](path.md), that at $X_i=W_i/J_i$ the two logits on edge $i$ equal $H_i/J_i$ and $(H_i+R_i)/J_i$. This holds also at the two ends since the incoming currents at the first and the outgoing currents at the last vanish, with $H_a=0$. By (4) and (6) these logits are bounded independently of fixed $L$ for large $d$, since $R_i/h=O_K(L\rho\sqrt d\log d)=o(1)$. Their signed difference has the required sign and magnitude at least $c L\rho\sqrt{d/s_i}(1+|z_i|+|z_{i+1}|)$.

Use two half-windows on either side of $X_i$ of width $\rho\sqrt{d s_i}$. The logit slopes give at most half the indicated difference in variation for sufficiently large fixed $L$. The occupation differences have a uniform lower bound proportional to this difference by the Fermi derivative on bounded logits. Each full half-window therefore supplies at least $c_K L\rho^2 d$ in particle magnitude, and the two means strictly bracket $X_i$. This realizes the exact edge currents with $O(1+h/(d\rho^2))=O(m/n)$ parallel modes per edge. Reserve separate modes for adjacent links and for external operations. The total internal count is $O(m)$.

## 6. Solving the perturbed means exactly

We verify that the box (3) contains self-consistent choices. At each vertex take the actual density
$$
                  g_i(x)=\alpha_i(x)(F(a_l(x))-F(\mathcal L_i(x)))
$$
before any further rescaling. Define a map on the box by assigning to vertex $i$ the mean energy of $g_i$. We use the same estimates as in [the matching proof](../2026-12-19-disconnected/matching.md) with the following details to account for the dependence of the slopes on the entire path.

Let $J_i'=\int g_i$ and $E_i=\mathcal L_i-Z_l$ on the assigned bin. Throughout the box,
$$
 |E_i|\le C_K\ell_i+C_K C_4 h^2 u_i^6+|\delta_i|
$$
by the bounded slopes and weighted mean definitions. Thus $|E_i|/r_i=o(1)$ uniformly, using $\ell_i\le C h\sqrt{r_i}u_i^3$, $r_i\ge\sqrt\rho\ge h$ and the fact that nonzero shifts occur only on fixed compact intervals away from the zeros. Here and below $r_i=r_l(\xi_i)$. Consequently $g_i$ has the same sign as the assigned density wherever that density is nonzero, by the bound $|j_l|\gtrsim r_l g(Z_l)$ with $g=-F'$. The map is continuous by the formulas above and dominated convergence. The variation of the mean from $\xi_i$ is at most
$$
    C\ell_i\sup |E_i|/r_i
       \le C_{K,L} h^2 u_i^6+o(1) C_4 h^2 u_i^6.
$$
Indeed subtract the ideal density under the integral against $x-\xi_i$. The linear error is bounded by $C|E_i|/r_i$ relative to the assigned absolute density. The shift term uses $\rho\le h$ on compact supports, and the $C_4$ term uses $\ell_i/r_i=o(1)$. Choosing fixed $C_4$ sufficiently large makes this a self-map for large $d$. Brouwer gives the required simultaneous fixed point.

It remains to restore the assigned particle amounts without exceeding capacity. The first-order cancellation in the matching proof gives, uniformly at the fixed point,
$$
 \left|J_i'/q_i-1\right|\le C\left(
 \frac{\ell_i^2}{r_i^2}+
 \frac{|\delta_i|+C_4 h^2 u_i^6}{r_i}
 +\frac{\sup|E_i|^2}{r_i}\right)
 \le C'\rho u_i^8/r_i .                                              \tag{7}
$$
Indeed the average of $E_i$ under weight $\alpha_i|j_l|$ equals $\delta_i+B_i(\xi_i-\xi_i')$. Subtract this average before testing the linear term with $g(Z_l)/|j_l|$, whose derivative is $O(1/r_i^2)$. The remainder after subtracting the average is $O(\ell_i)$ by the slope bound. This proves the first two terms, and $|F''|\le g$ with the small logit error bounds the quadratic remainder. For the last inequality use $\ell_i^2\lesssim h^2 r_i u_i^6$, $h^2\le\rho$ and $h^2u_i^6=o(1)$.

Use the contact probability $\alpha_i(x)\widetilde q_i/J_i'$. This is positive where assigned and realizes both prescribed moments at the fixed point. Since $|\gamma|=O(h^2)$ and (7) is uniformly small, the required multiplier is at most $1+C''\rho u(x)^8/r_l(x)$ throughout the bin. Choose the initial $A$ sufficiently large. The total probabilities, including all matching contacts, now satisfy the unit lead capacities. At each energy the lead choices are between disjoint sets of probes since each vertex has only one contact label. The internal modes are separate, so the same mixture and purification as in the matching proof realize all moments by reciprocal operations.

Relative to the initial ideal assignment, the total changes of power and heat are $O(h^2)$ by (3), the bound on $\gamma$, and the argument for the absolute weighted sums in Section 4. Choose the initial heat margin larger than this possible change and restore exact heat if desired by mixing with a higher-heat direct operation at the same bias before purification. All errors remain $O(\rho)$.

The order of choices is consistent. Use the uniform density assumptions first for compact reservations and mesh estimates. Fix $K$ after the compact cutoff separating the ordinary groups. Then fix $L$ and take $\delta$ sufficiently small, followed by $C_4$ and the depletion constants. All estimates hold for large enough $d$ independently of $p,m$, with $n\rho<\delta$ in this construction. The first regime uses this fixed $\delta$.

## 7. Returning to the given budgets

For $D\ge3$, $M<N^4$ and $s$ sufficiently large take $d$ a sufficiently small fixed fraction of $s$ rounded down. Choose $p$ of order $N/d$ so $n=pd$ is a sufficiently small fixed fraction of $N$. Take $m$ a small fixed fraction of $M$ rounded down with $m\ge n$. The uniform factors in the path count, mode count, path length and temperature are absorbed by these choices, reducing the fractions for $d,n$ as needed. Then
$$
                 \rho\asymp\max\{N^{-2},(Ms)^{-1/2}\}
$$
which equals the required order in this regime. Together with the earlier cases this proves (1).
