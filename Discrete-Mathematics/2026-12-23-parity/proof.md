# From one coefficient to the square-root bound

**LEAN-VERIFIED** · [Statements](README.md) · [Path theorem](robust.md) · [Transcript](verification.txt)

## 1. The finite improvement

[Boost.lean](lean/Boost.lean) calls $A/B$ good if for all sufficiently large exact degrees $z$ there is a diameter-two undirected circulant of order $w$ with $Az^2<Bw$. With positive denominators, it proves that if $A/B$ is good then $a/b$ is good whenever

$$a(A+B)^2<2bAB.$$

The right-hand map is $f(c)=2c/(1+c)^2$. The doubling comes from representing even and odd targets separately. The task is to make one symmetric set good both for adding to itself and for covering a quotient. This adapts [Jia and Shen, Lemma 3 and `3](https://arxiv.org/abs/2612.32407). A directed generating set can give opposite jumps unrelated slopes. We must keep the whole construction symmetric.

Fix a large integer $K$ to absorb finite losses. [Cluster.lean](../2026-12-23-frontiers/circulants/lean/Cluster.lean) gives arbitrarily large $x$ with two distinct primes in $((K+1)x,(K+2)x]$. This uses divergence of the sum of reciprocal primes. Take $x\ge400K$ large enough for the input theorem at $z=Kx$. The neighbors of zero with zero adjoined give a symmetric set $S$ of size $z+1$ covering $\mathbb Z_w$ by two sums. Thus $w\le(z+1)^2$. Both primes exceed $z+1$, so at least one, called $p$, is coprime to $w$.

Remove the elements fixed by negation. For all but $3(z+1)+1$ base targets we can still use two summands in distinct negation orbits. Indeed, discard zero, doubles of elements of $S$, $S$ itself and $S$ translated by $\lfloor w/2\rfloor$. See [separate](../2026-12-23-exact-degrees/circulants/lean/Lines.lean). Enumerate the retained labels within indices $0,\ldots,p-2$. Complete this to a function $g$ on all $p$ indices by using zero for vacant positions.

## 2. Two sets of slopes

Use the cyclic product

$$\mathbb Z_{2w}\times\mathbb Z_q\times\mathbb Z_R\times\mathbb Z_r\times\mathbb Z_U,\qquad
R=q+L,\quad U=r+M=ph.$$

[CyclicLift.lean](lean/CyclicLift.lean) takes $L=2w\cdot w!\cdot p$ and $q$ large with $q\equiv1\bmod L$. Then $M=2wqR\cdot(p-1)!$ is coprime to $p$. Take $h$ large with $h\equiv1\bmod M$ and put $r=ph-M$. These choices give pairwise coprimality of the five moduli. The last four increase in two pairs with fixed separations $L,M$, chosen in that order.

Write $s(a)$ for the smaller of the standard representatives of $a$ and $-a$ modulo $w$. Define the heights

$$H=\lfloor q/2\rfloor+(w+1)L,\qquad J=\lfloor r/2\rfloor+pM.$$

[Oriented.lean](lean/Oriented.lean) builds $Y$ from the points

$$(2g(k),u,s(g(k))u,v,kv),\qquad 0\le k<p,\quad 0\le u\le H,\quad |v|\le J,$$

and their negatives. The first coordinate uses the homomorphism $a\mapsto 2a$ from order $w$ to order $2w$.

**Even targets.** For retained labels $a,b$ from distinct negation orbits the first slopes $s(a),s(b)$ differ. [The centered congruence solver](../2026-12-23-exact-degrees/circulants/lean/Increments.lean) fills the $q,R$ coordinates using signed parameters $u_1,u_2$. When $u_1\ge0$ choose a label for $a$. When $u_1<0$ choose a label for $-a$ and negate the whole point, including its second parameter. The same rule applies to $b$. The resulting indices are distinct because their first slopes differ. Both are below $p-1$, so $(p-1)!$ in $M$ suffices for a second application of the solver. This covers every fiber over an undiscarded even target.

**Odd targets.** [ParityBase.lean](lean/ParityBase.lean) builds a symmetric set $X$ consisting of all $(2a+1,0,b,0,c)$ with $c\equiv0\bmod p$. It costs at most $wRh$ points. For $X+Y$ we need only match the two horizontal coordinates and the last coordinate modulo $p$. Choose the overall sign to make the centered representative of the first horizontal coordinate nonnegative. In the selected sign, let $v$ be the centered representative of the second horizontal coordinate. If $p\nmid v$, the last coordinate determines $k$ by division in $\mathbb Z_p$. This time every one of the $p$ indices is available. [Projection.lean](lean/Projection.lean) charges at most $2(\lfloor r/p\rfloor+1)$ exceptional horizontal residues, a set closed under negation.

## 3. All errors and degree costs

The [two-layer estimate](lean/TwoLayers.lean) gives a symmetric set with size at most $d$ and an exceptional set of size at most $e$ in order $N_0$, where

$$
\begin{aligned}
I&=q+2(w+1)L+2,\qquad J'=r+2pM+2,\\
d&=pIJ'+wRh,\qquad N_0=2wqRrU,\\
e&=(3(z+1)+1)qRrU+2wqR\cdot2(\lfloor r/p\rfloor+1)U.
\end{aligned}
$$

Choose $q,r$ large enough that $K(I-q)\le q$, $K(J'-r)\le r$ and $p\le r$. By [LiftCost.lean](lean/LiftCost.lean), $KIJ'\le(K+3)qr$. The bounds $z\le p\le z+2x$, $w\le4z^2$ and $pd\le(p^2+w)IJ'$ yield

$$zd\le(z^2+47zx+w)qr,\qquad e\le156z(qr)^2.$$

With $\rho=xqr$ the condition $x\ge400K$ gives $e+3d+1\le\rho^2$. In particular

$$z(d+4\rho)\le(C+w)qr,\qquad C=z^2+51zx.$$

[Gain.lean](lean/Gain.lean) chooses $K$ so that $a((A+B)K+51B)^2<2bABK^2$, possible by the original strict gap. Since $Az^2/B\le w\le C$ and $y/(C+y)^2$ is increasing up to $C$, cross multiplication gives $a(C+w)^2<2bwz^2$. Consequently $a(d+4\rho)^2<bN_0$. These are exactly the inequalities required by [the earlier finite transfer](../2026-12-23-exact-degrees/circulants/proof.md). It repairs the exceptional layers and fills the degree on both parities.

## 4. Reach every real coefficient below the fixed point

[Threshold.lean](lean/Threshold.lean) uses finite induction. For $(a+b)^2<2b^2$ put $t=32b$ and $n=bt$. Prove goodness of $j/n$ for $0\le j\le at$. The [earlier theorem](../2026-12-23-exact-degrees/circulants/lean/AllDegrees.lean) handles values at most $2/5$. For a step above that range we have

$$(j+n)^2+t^2\le2n^2,\qquad (j+n)^2<jt^2,$$

using $t^2=32n$ and $2n<5(j+1)$. Thus $(j+1)(j+n)^2<2jn^2$, as required by the improvement theorem. Cancel $t$ at the last step. [RootTwo.lean](lean/RootTwo.lean) chooses a rational between the given real coefficient and $\sqrt2-1$ by rounding on a fine enough grid.

## 5. Keep two different summands

[Distinct.lean](lean/Distinct.lean) strengthens the last transfer from any finite certificate. The ordinary slope construction already has distinct first components. In a repaired layer, the two chosen points have the form

$$(0,s-1,e+1),\qquad (b,1,\rho j-1).$$

They can coincide only for $b=0$ and $s=2$. In that case represent the negative target and negate both summands. The first modulus for $s$ exceeds four, so $-2\ne2$. This change costs nothing. All core jumps avoid the fixed points of negation.

## 6. Lift all jumps and tolerate failures

The [robust transfer](lean/RobustTransfer.lean) sets $k=\lfloor D/m\rfloor+1$ and reserves two further units of slack. The resulting cyclic base has even order $n>16$, $k+1<n$, $ak^2<bn$ and a core set $S$ with $|S|+1<\lfloor D/m\rfloor$. Take the full inverse image of $S$ from order $mn$ under reduction modulo $n$. [Preimages.lean](lean/Preimages.lean) proves that each fiber has exactly $m$ elements, even when $m,n$ share a factor. For a target reducing to $x+y$ with $x\ne y$, both fibers of first jumps work. This gives $2m$ distinct middle vertices for any distinct endpoints.

[Outages.lean](lean/Outages.lean) handles forbidden jump pairs. When the projected target is nonzero, $x,-x,y,-y$ are four distinct labels. Each forbidden pair can block at most one first jump over $x$. When the projected target is zero, every lifted first jump works. Each forbidden pair blocks at most four first jumps, and $|S|^2\ge n>16$. This second count is what allows $m$ to grow without an extra threshold depending on $m$.

[Survival.lean](lean/Survival.lean) pads to degree $D$ without losing the core. Since $D<mk$, the new order $N=mn$ satisfies $aD^2<bmN$. [GraphTheorem.lean](lean/GraphTheorem.lean) translates the conclusion into Mathlib's graph predicates. [ComparisonStrong.lean](lean/ComparisonStrong.lean) proves the strict-threshold equivalence by taking an intermediate rational in a certificate's strict gap and, in the reverse direction, specializing to $m=1$.
