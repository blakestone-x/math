# Pruning longer separated stars

Keep the hypotheses and notation of [the separated-fork theorem](theorem.md), except allow each nontrivial diameter component to be a star with an **arbitrary** positive number $t$ of edges. Nontrivial stars with $t\ge2$ must still be pairwise nonconsecutive in the component cycle. Its order can be read by keeping one edge of each component. Write
\[
                   b_*=\sum_{\rm stars}(t-3)_+ .
\]

**Corollary.** If $\delta\ge p$ and $\mu(1)>n$, then
\[
              \mu(1)+\mu(d)\le2n-\ell-2b_* .
\]
Consequently the third length occurs on at most $n-1-\ell-2b_*$ pairs. Here $h\ge4$ components are still required; there is no restriction on isolates or unit cuts.

**Proof.** The leaves of each star form a consecutive block in the full active order: every outside diameter must cross all the spokes, forcing its endpoints into the two open chains between the pivot and its extreme leaves. Alternatively all directions from the pivot to its mates lie in an arc of width $\le\pi/3$ by the diameter bound, and each intervening active vertex would have a diameter unable to cross both extreme spokes. Thus keeping the two extreme leaves of every longer star gives exactly the required fork pattern. There is a third distance already on any active matching transversal by the two-step scan of the main proof.

The following local loss bound does not require a deficit condition. For a star centered at $U$, label its $t\ge3$ leaves $L_1,\ldots,L_t$ in angular order on the short arc of radius $D$. For any site $X\ne U$ the squared distance to a moving point $L$ on this arc is
\[
      |X-L|^2=UX^2+D^2-2D\cdot UX\cos\theta
\]
where $\theta$ is directed angle from $UX$ to $UL$. All leaf directions make acute angles with $UX$ by the diameter bound. They unwrap in $(-\pi/2,\pi/2)$ and this expression is strictly convex in the angular parameter. At both extremes it is at most one, since a leaf's only diameter mate is $U$. This remains true when $X$ is one of the leaves, with zero distance allowed in the comparison. Therefore:

1. No interior leaf has any unit partner.
2. If $XL_j=d$ at $1<j<t$, at least one immediate angular neighbor of $L_j$ is strictly farther from $X$ by strict convexity. That distance must be one, so that neighbor is an extreme leaf. The only possibilities are $XL_1=1,XL_2=d$ or $XL_t=1,XL_{t-1}=d$.

Each possibility determines **at most one** site $X$. For the first put $L_1=(0,0), L_2=(b,0)$ and $U=(b/2,H)$ with $H>0$. Then $b\le1$ and $X=(x,y)$ satisfies $2bx=b^2+\delta$. On $y\le0$ one would have
\[
      UX^2=1+D^2-bx-2Hy\ge 1+D^2-(b^2+\delta)/2>D^2 ,
\]
impossible. The two-circle intersection has at most one point with $y>0$. The other end is identical after reversal. This proves there are at most two incident $d$-pairs lost per longer star, even when $t=3$ and both tests concern the same leaf.

Delete all interior leaves simultaneously, writing $u=\sum(t-2)_+$, $q=\#\{t\ge3\}$, $n'=n-u$. This loses no unit pair and at most $2q$ pairs at $d$. No retained active becomes inactive; the inactive set and every cut component are unchanged. Every cut has its endpoints in opposed gaps of distinct successive components (cross all diameters), not in an interior leaf gap. Hence $\ell$ is unchanged. The reduced set has diameter $D$, second length one with $\mu'(1)=\mu(1)>n'$, and a third length $d'\le d$ with $1-(d')^2\ge p$. If $d'<d$, the retained number of pairs at $d$ is zero: any surviving such pair would still give the largest length below the preserved unit, since deletion introduces no new distances. Otherwise the retained number of pairs at $d$ is exactly $\mu'(d')$. Thus in either case
\[
 \mu(1)+\mu(d)\le\mu'(1)+\mu'(d')+2q
                \le2n'-\ell+2q=2n-\ell-2b_* .
\]
No assertion about preservation of lower distance ranks is used. $\square$
