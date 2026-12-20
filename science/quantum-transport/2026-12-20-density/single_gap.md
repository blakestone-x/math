# The sharp single-probe correction under programmed operation

## 1. Classification

Use [the moving cut model](../2026-12-20-moving-cut/cut.md) with one floating probe of $a$ modes. Let $m\le n$ be the positive mode counts of the two real leads in either order. The maximum cut is $C=m+\min(n,a)$. Write $D(\delta)$ for the optimal direct power per mode. Keep the full freedom of prescribed time-dependent scattering, with the ideal convention of no driving cost or sidebands.

**Proposed theorem.** At fixed temperatures and fixed mode counts the sustained-power supremum satisfies
$$
      C-\frac{P_{\max}(\delta)}{D(\delta)}
               \asymp
      \begin{cases}
          \delta^{6/13},&n<m+a,\\
          \delta,& n\ge m+a
      \end{cases}
                    \qquad(\delta\downarrow0).                    \tag{1}
$$
In particular the normalized loss from two has the first order in (1) with a single mode at every terminal. Both orders are attainable by locally attracting operation. The first uses [a prescribed periodic schedule](../2026-12-20-programmed/programmed.md), the second only a fixed reciprocal device.

The split comes from a capacity question. A maximizing cut puts the probe beside one lead and opposite the other, with the two active pairs competing at the opposite lead. When $n<m+a$, even the larger lead cannot fit the two full currents in coincident energy windows. A probe that shifts one window away from the other must recover its inventory. The proof measures this cost by a price given by a gradient in the inventory plane.

## 2. A directional price in the inventory plane

Assume $n<m+a$. Use the original large-$q$ prices of [the square-root argument](../2026-12-20-programmed/root_gap.md), Sections 2–3. Write
$$
 h=T_C/\Delta,\quad g=1/T_C-1/T_H,\quad
 x_i=\beta_i/g,\quad \chi_i=[x_i-h]_0^1,\quad
 \ell_i=\beta_i(E-\mu_i),\quad p_i=q+h+1-\chi_i.
$$
Set $M=M(q)=\max_X A_q(X)$ and $w=-F'$, so $g q^2 M\to v_*^3 w(v_*)/6$ with $v_*>3$ the maximizer of $v^3 w(v)$ for positive $v$. By translating and reflecting take $\mu_H=0$, $\mu_C=\Delta v$ with $v\ge0$. Then $E_0=T_Hv$ is the lead crossing and $v$ its logit.

For $v\notin[2,4]$ use no perturbation. The direct score $A_q(v)$ loses a fixed positive fraction of $M$ uniformly for large $q$ on this set, by the strict maximum, uniform compact limit and tail bound of the direct formula. Thus it suffices to consider $2\le v\le4$.

Put
$$
       \theta=q^{-6/13},\qquad R=\theta^2=q^{-12/13}.
$$
Here $R$ is a radius in state space. We modify only the probe price, replacing $p_i\ell_i$ by
$$
                 P_i=p_i\ell_i+\lambda e_i(E)
$$
for a small positive constant $\lambda$ to be chosen. Write $c=\pi^2/3$. The affine function $e_i$ will be the derivative of a bounded state function on the particle and energy inventories per unit density, evaluated on the direction $(1,E)$. For functions of the probe coordinates $\mu,T$ this derivative is
$$
                 \mathcal D_E=\partial_\mu+(\ell_i/c)\partial_T .
$$

Use smooth cutoff functions $\zeta_l(T)$ for $l=H,C$, equal to one near the corresponding $T_l$ and with disjoint compact supports in positive temperatures. Put $\sigma_H=-1,\sigma_C=1$ and fix $0<c\alpha<1$. Define
$$
 \begin{split}
      r_l^2&=(\mu-\mu_l)^2+c(T-T_l)^2,\qquad
      s_l^2=\alpha^2(\mu-\mu_l)^2+(T-T_l)^2,\\
      Z_l&=\mu-\mu_l+v(T-T_l),\qquad
                      \ell_i(E_0)-v=-Z_l/T .
 \end{split}
$$
Choose a smooth nondecreasing $H_0$ on the positive half-line equal to the identity on $[0,1]$ and constant beyond 4. Set
$$
            H_R(u)=R^2 H_0(u/R^2),\qquad
            \phi(s)=s^2/(1+s^2).
$$
Let $S$ be a smooth nondecreasing odd function equal to $\operatorname{sign}(z)$ on $|z|\ge\kappa$ for a sufficiently small fixed $\kappa>0$. The perturbation is
$$
 \begin{split}
     e_i&=\mathcal D_E V,\qquad
     V=\theta\sum_{l=H,C}\sigma_l\zeta_l(T)
       \left[c(T-T_l)\phi(s_l/R)
                           +q H_R(r_l^2) S(q Z_l)\right].
 \end{split}                                                     \tag{2}
$$
The first term detects states at distance at least $R$ from a lead. The second detects the much smaller displacement of the crossing. It is bounded because $H_R$ is capped. As in the square-root proof, the gradient price contributes zero in the long-time average for every admissible history or compact invariant law.

The following bounds use constants independent of $q,v$ and $0<\lambda\le1$. On either temperature support, omitting the subscript $l$ on $r$, they follow by differentiating (2).
* The derivative from the first term is bounded by $C_1\theta\min(1,r/R)(1+|\ell_i|)$.
* The derivative of $H_R$ in the second term contributes at most $C_1\theta q r\,\mathbf1_{r\le2R}(1+|\ell_i|)$.
* That of $S$ contributes at most $C_1\theta q^2\min(r^2,R^2)(1+|\ell_i|)$ and vanishes for $|qZ_l|\ge\kappa$.
* The derivative of the outer temperature cutoff on the second term costs at most $C_1\theta q R^2(1+|\ell_i|)$, supported away from the lead temperature.

Consequently $|e_i|\le C_2 q^{-4/13}(1+|\ell_i|)$ globally. A key identity near the lead is
$$
        \mathcal D_E r_l^2=-2 T_l(\ell_i-\ell_l).
                                                                    \tag{3}
$$
Thus the derivative of $H_R$ is aligned with the actual local logit difference to that lead. It can be absorbed by the large entropy penalty on that pair.

## 3. First forcing the limiting configuration

For any pair use the per-mode score
$$
       B_{ij}(\lambda)=\int
                [(P_i-P_j)(F(\ell_i)-F(\ell_j))]_+\,dE ,
$$
leaving lead prices unchanged. Write $k=|\chi_i-\chi_j|$. We use $B_{ij}(0)\le kM$ and the occupation-level directional projection of [the square-root proof](../2026-12-20-programmed/root_gap.md).

Consider any sequence $q\to\infty,\ \lambda\downarrow0$. Suppose that the instantaneous total reward satisfies
$$
                         B_{\rm act}/M\ge C-o(\lambda\theta).       \tag{4}
$$
We will reach a contradiction.

Pass to subsequences with all $k$ convergent. On pairs with $k$ bounded below, (3) of [the square-root proof](../2026-12-20-programmed/root_gap.md) applies with perturbation size $O(\lambda q^{-4/13})$ by the global bound on $e_i$. Thus $B_{ij}(\lambda)/M\le k+o(1)$. For saturation to leading order the slope gap must tend to one, the two slopes to $h,h+1$ and the absolute crossing logit to $v_*$.

On a probe-lead pair with $k\to0$, we claim
$$
                     B_{ij}(\lambda)/M\le C_3(k^2+\lambda^3)
                                                                    \tag{5}
$$
when the perturbation is active. Then $T$ belongs to a fixed compact interval. Only the support for the lead of this pair is possible for large indices, by the disjoint cutoffs. Write $r$ for its state distance. In the variable $z=\ell_i$ the difference $\ell_l-\ell_i=A+Bz$ has coefficient norm $|A|+|B|\asymp r$, and $k\le C_4 r$. Zero distance gives zero score. For $r>0$, if $|e_i|\le L(1+|z|)$ with $L$ bounded, the same shell estimate as in Section 3 of that proof gives
$$
                     B_{ij}(\lambda)/M\le
                              C_5 (k+\lambda L)^3/r.             \tag{6}
$$
Indeed on the positive set $|\ell_l-\ell_i|\le C_6 (k+\lambda L)(1+|z|)/q$. On $j\le|z|\le j+1$ this gives length $O((j+2)^2(k+\lambda L)/(qr))$, by the affine sublevel bound. The occupation difference costs one additional factor $O((k+\lambda L)(1+|z|)e^{-|z|/2}/q)$ and the price difference costs $O((k+\lambda L)(1+|z|))$. Summation proves (6).

For the four contributions to $L$ listed after (2), their cubes divided by $r$ are bounded respectively by constants times
$$
       \theta^3/R=\theta,\qquad
       \theta^3 q^3 R^2=q^{-3/13},\qquad
       \theta^3 q^6 R^5=1,\qquad
       (\theta q R^2)^3 .
$$
This proves (5). In particular each such score is $o(M)$.

Summing the pair bounds with capacities and thresholding the unperturbed prices as before, (4) now forces saturation of every pair with positive limiting $k$. The direct pair gives $v\to v_*$. At least one probe-lead gap is bounded below by $1/2$, so the probe approaches the temperature of the other lead $l$, and the cut placing it beside $l$ must be maximizing. Write $j$ for the opposite lead. The cross pair with $j$ has a bounded crossing and the probe potential is bounded, but we do not yet assume it tends to $\mu_l$.

### Overlap forces a displacement

On this sequence we must have
$$
                              q|Z_l|>\kappa                       \tag{7}
$$
eventually for a sufficiently small choice of the fixed threshold $\kappa$. Otherwise take a subsequence with $q|Z_l|\le\kappa$. On the direct scaled interval
$$
              v_*/4\le z=q(\ell_C-\ell_H)\le v_*/2
$$
we have $q|\ell_i-\ell_l|\le \kappa/T_l+o(1)$ by the formula at $E_0$, the convergence of the probe temperature and the bounded scaled displacement. Choose $\kappa$ so $\kappa/\min(T_H,T_C)<v_*/16$. Thus both cross pairs incident on $j$ have the same sign of occupation difference from it, each of magnitude at least $c_0/q$ on this interval. Their price differences in the rewarding direction are bounded below by a positive constant. Indeed in hot-to-cold order they are $v_*-z+O(\kappa/\min(T_H,T_C))+o(1)$, with coefficient one on the bounded logit error.

The two pair capacities sum to $m+\min(n_j,a)>n_j$ by $n<m+a$, where $n_j$ is the mode count of $j$. In the occupation-level projection each pair current is built up on the interval of occupations between its endpoints, at intensity bounded by its capacity. These two intervals have a common portion of length at least $c_0/q$ at every such energy, and their combined intensity there is at most $n_j$. Thus the two currents together miss their full capacities by at least $c_0/q$ in absolute particle density. This costs a positive constant times $q^{-2}$ in the total score after integration in energy, contradicting (4) and the $o(M)$ bound on possible excesses. This proves (7).

## 4. Once the crossings are separated

We refine the pair estimates on the putative sequence (4). Use $i$ for the probe, $l$ for its own lead and $j$ for the opposite lead. The cutoffs are now constant at the probe, and (7) makes $S(qZ_l)$ a constant sign locally. The internal edge $il$ has $k\to0$. Its score obeys
$$
                  B_{il}(\lambda)/M\le C_7(k^2+\lambda^3\theta).
                                                                    \tag{8}
$$
Indeed the derivative of $H_R$ contributes a multiple of $\ell_i-\ell_l$ by (3), with coefficient $O(\lambda\theta q)=o(q)$ after perturbation. Move it into the coefficient of the logit difference in (6), which stays at least $q/2$ in magnitude with its original dissipative sign. The only remaining perturbation there is the first term, whose cubed bound divided by $r$ is $O(\theta)$. This gives (8).

On the productive edge $ij$ write $X$ for the signed crossing logit and $d$ for the cold-side logit minus the hot-side one. Both positive score sets lie in $|d|\le C_8/q$, by Section 3 of the square-root proof. We claim that throughout this interval
$$
              \sigma_l\operatorname{sign}(X)e_i(E)
                                             \ge c_1\theta         \tag{9}
$$
for a fixed $c_1>0$ and large indices.

First the contribution of the term with $\phi$ to the left is at least $\theta(|\ell_i|-1)\phi(s_l/R)$ by (1) of that proof. Here $\ell_i=X+O(1/q)$, with $|X|\to v_*>3$. If $r_l>2R$ this alone suffices since $H_R'=0$. For $r_l\le2R$ one has $X\to v_*>0$ and
$$
       |E-E_0|=O(|Z_l|+1/q),\qquad
       \ell_i(E)-\ell_l(E)=-Z_l/T+O(R(|Z_l|+1/q)).
$$
Indeed the cross gap at $E_0$ has magnitude $|Z_l|/T$, its slope stays bounded below and the internal slope gap is $O(R)$. The error in the second formula is $o(|Z_l|)$ by (7). Therefore (3) gives
$$
            S(q Z_l)\mathcal D_E r_l^2\ge c_2 |Z_l| .
$$
Since $H_R'\ge0$, the second term of (2) helps. For $r_l\le R$ we have $H_R'=1$ and this contribution is at least $c_2\kappa\theta$. For $R<r_l\le2R$ use the first term again since $s_l\asymp r_l$. This proves (9).

In hot-to-cold order the unperturbed price difference is $k' X-J d$ with $k'=1-k\to1$ and $J=q+O(1)$. For $d$ opposite in sign to $X$ this difference has magnitude bounded away from zero, and the $o(1)$ perturbation cannot create positive reward. For $d$ of the same sign, (9) reduces the signed rewarding price difference by at least $c_1\lambda\theta$. On $v_*/4\le q|d|\le v_*/2$ of this sign both scores are positive, and the occupation difference has magnitude at least $c_3/q$. The length in energy is comparable to $1/q$. Thus
$$
               B_{ij}(\lambda)/M\le 1-k-c_4\lambda\theta.
$$
Combine with (8), the direct score bound and $m_{ij}(1-k)+m_{il}k+m\le C$. Since the mode list is fixed, $k\to0$ and $\lambda\to0$, this contradicts (4).

It follows that for some small fixed $\lambda>0$ and all sufficiently large $q$, every instantaneous state obeys
$$
                B_{\rm act}/M\le C-\lambda^2\theta .
$$
Otherwise choose $\lambda=1/N$ and a violating $q\ge N$, obtaining (4). The perturbation rule depends only on the lead states, the chosen $q$ and the instantaneous probe state. Averaging, using $\delta=\delta(q)$ and $q<h/\delta$ as in the finite comparison, gives a loss at least a constant times $\delta^{6/13}$ in (1). The opposite estimate follows from the programmed construction, using $D(\delta)=K_*\delta^2(1+O(\delta))$.

## 5. Enough modes for simultaneous use

Suppose $n\ge m+a$. The [uniform cubic shortfall](../2026-12-20-moving-cut/cubic_gap.md) bounds the normalized loss below by a positive constant times $\delta$ since $C-m=a>0$. Here we show attainability in this order.

Use $\mu_H=0$, $\mu_C=\Delta v_*$ and $E_0=T_H v_*$. Put the probe beside the smaller lead $l$ and write $j$ for the larger lead. Use the $m+a$ available modes at $j$ to swap with all $m$ modes of $l$ and all $a$ probe modes simultaneously on
$$
                          0<g(E-E_0)<t .
$$
Also swap one probe mode with one mode of $l$ on a fixed interval, say $1<g(E-E_0)<2$. Reflect all unused modes.

At $t=0$ the probe equilibrates at the state of $l$. The derivative of its two outgoing moments in the inventory coordinates is a product $A G^{-1}$ of a positive definite matrix with the inverse of another. Here $G$ is the full-line weighted moment matrix in Section 6 of [the programmed construction](../2026-12-20-programmed/programmed.md), and $A$ is the same integral over the fixed interval alone. The derivative formula follows by varying the probe occupation only. Positivity holds since a nonzero affine function cannot vanish throughout the interval. The balance derivative is therefore nonsingular and the linearized inventory dynamics has strictly negative eigenvalues, by similarity to a symmetric negative definite matrix. The balances vary smoothly in $t$, using oriented integration for the continuation through zero. At the initial state their residual is $O(t^2)$ by the lead crossing. Thus the implicit function theorem gives a locally exponentially attracting equilibrium within $O(t^2)$ of the lead state.

Consequently the productive currents, summed in hot-to-cold order, and their entropy production are respectively
$$
             \frac{C w(v_*)}{2g}t^2+O(t^3),\qquad
             \frac{C w(v_*)}{3g}t^3+O(t^4).
$$
Indeed on the short interval the effective logit gaps equal $g(E-E_0)+O(t^2)$ and the logits are $v_*+O(t)$. The fixed interval contributes $O(t^4)$ to entropy, and by probe balance the productive currents sum to the hot particle current. The relative deficit is $2ht/(3v_*)+O(t^2)$. Set $t=3v_*\delta(1-A\delta)/(2h)$ for a sufficiently large fixed $A$ to meet the target with power $C K_*\delta^2(1+O(\delta))$. This finishes (1).

This is an AI-assisted mathematical derivation for independent review.
