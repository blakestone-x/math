# Independent internal audit of the two separated hinges theorem (2133)

**PASS** for theorem.md SHA-256
`ad6ee983f48c597dba37c0586e6b35b2e9e035fe1591253ff32701b58a116b2f`.
The two edits from the first freeze correct links to 2122. This is an independent analytic review, not external peer review, formal verification, or a novelty assessment.

## Scope and dependencies

I used the exact 2122 sum proof (f3b88618…) and 2130 short-separation proof (eda9b6f4…), the local geometry and panel calculations of 2094, the high-deficit inequality 2081 and the first alternative of 2120. The separation order survives any choice of one diameter per component because the blocks project to the same cyclic order. The hypothesis is two $P_4$ components, at least two single-edge components, at least one intervening single edge in each direction, and arbitrary isolated sites. No bound on the number of sites or cuts is needed.

The diameter has $h+4$ pairs on at least $2h+4$ sites. If the second and third ranks are both rich, 2081 excludes $\delta\ge p$, including equality. The 2122 sum then forces both counts to be $n+1$, no cut-component excess and at least two $d$-partners for each pin. In particular an unused unit in the simultaneous budgets cannot occur. By 2130 the minimum $m$ is at most $w$. The two paths have no pairs of sibling leaves. Therefore 2120 gives minimum rarity in the strict range $\delta/m+m>\sqrt3$. The complement, including equality, is the only case that needs the new argument.

## The strict radial bracket and direction of the inward slot

Let $r=QJ'$. At either radial endpoint the unit step $X$ from $Q$ satisfies $1-XJ'^2=(p-\sigma r^2)/D$ by the cosine law, and the direction of $J'$ bisects the arc. Thus the endpoints give the worst bound. I checked the identity
$$
 p-\sigma w^2-D(p-2w^2)=(D+1)(w^2-\sigma^2)>0.
$$
As $r\le w$, this is strict even when $\delta=p-2w^2$ and neither seam is selected. In particular $JJ'<d$; the inner-list monotonicity of 2094, valid at the geometric endpoints, eliminates all central ties. Only two inward slots can use the center allowance. Hence tightness forces no central singles, $PV\in\{1,d\}$ and both slots occupied.

Take the orientation $x\le y$. For $PV=d$ the positive sine difference forces $\theta<\beta$. For $PV=1$, if instead $\theta\ge\beta$, the product identity first gives $x^2<p<.093<.305^2$. The two inequalities on $\delta$ give
$$
 \sigma x^2\ge 2Dw^2-\sigma p.
$$
In particular $x^2>.5\sigma$ by $2(1.13)^2-2.045>.5$. Since $.695^2/2>2.045^2(.045)$, it follows that $x(1-x)>p$, whence $B<\gamma$. The reference triangle of 2130 therefore gives $\sin(B+t_*)>D\sin B\ge\sin(B+t)$, with the relevant directions below $\pi/2$. Thus $t<t_*$ and $m\le VC<w$. The acute same-side comparison at $V$ now forces $\angle PVC<\pi/6$: each of $\angle QVP,\angle QVC$ is below $\pi/6$. But $\delta\le\sqrt3 m-m^2$ and monotonicity up to $w$ give the opposite inequality from the cosine law at $V$. This also excludes $t=0$ and the passing polygon alternative. The inward position is an ordinary single strictly before radial.

## Both ray orders and the unused unit

For $PV=d$, the cosine comparison places every competing $V$-ray before $VC$. Such a ray is no earlier than the geometric $VJ'$ and so $CY\le CJ'<d$. For the reversed order with $PV=1$, concavity on $[m,1]$ gives $\sqrt3\rho-\rho^2\ge\delta$ for $\rho=VC$, since $\sqrt3-1>.093$. Hence $\angle PVC\ge\pi/6$ while $\angle PVY<\pi/3$. The ray order gives $\angle CVY<\angle PVC$ and $VY=VP=1$, so $CY<CP=d$. This comparison includes a selected seam and the unit polygon neighbor; it does not assume $m>w$.

A nonlast inward single is not charged to its outer list: it cannot be the terminal flank or tie, a mark or a transfer. Its inward charge remains. If it is last, it is the only outer $Q$-position by the preceding strict $P$-distance comparison. The ray test excludes every opposite tie. It excludes the $N$ flank as well when $VN=1$; otherwise the strict radial comparison applies since $N$ sees $Q,U,V$ within $d$. With one outer $Q$-single the remaining target is $m_1+2$. The two remaining slots suffice at full and single vacancies, with an empty leaf list and at most one slot if the leaf is marked. At an empty vacancy the bound $L_1+S_0\le m_1+1$ leaves one unit for the mutually exclusive junction mark, single mark or receipt; the active leaf mark instead removes both slots. At an occupied end the arm credits handle the possible single mark and reciprocal, and the saturated exception is excluded by 2094. In particular the second seam can be present without being counted as a credit.

This saves one unit in the actual 2122 account, without borrowing from any other component. The nonstrict complementary range is impossible, so the conditional minimum conclusion holds at every deficit. The unrestricted two-rare-distances statement follows for this graph family by cases. The construction in 2100 used by 2122 realizes both rich ranks, and the proof here does not attempt to rule out those examples.

Signed by an independent internal referee, 2026-12-13.
