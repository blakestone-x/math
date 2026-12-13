# Independent internal audit of the two-hinge short separation (2130)

**PASS** for theorem.md SHA-256
`eda9b6f47f7866e28c440029f91aa22442ab0aa27a7d5bca273651582089af2b`.
I compared the revised text bytewise with the first freeze: only the link to 2122 changed. This is an independent analytic check; it is not external peer review, a formalization, or an assertion of novelty.

## Equality and the normal budget

This uses the simultaneous inequality in 2122, not just its numerical conclusion. There are exactly two separated $P_4$ components, all other nontrivial components are edges, $h\ge4$, the original deficit satisfies $\delta\le p$, and both nondiameter ranks in question are rich. All sums in that inequality are therefore tight. The diameter directions are ordered by support: a diameter vector gives the unique maximizing and minimizing endpoints for the corresponding linear functional, and successive vectors sharing one endpoint are ordered by the other. Thus a projective half-turn consists of four internal turns and $h$ ordinary jumps. The latter each cost at least $2\sqrt p/D$ by swapping the vector heads; each hinge costs at least $\sqrt{2p}/D$ from $xy\ge p/2$. The resulting lower bound at $D=1.045$ exceeds $22/7$ already with $\sqrt2$ replaced by $1.4142$. This establishes $p<.093$.

Under $m>w$ neither seam can be selected by the separation formula at its mate. With no seam the inner tie costs two central singles to permit one tie; with just one central single even that tie is unavailable. Hence zero slack in the center forces $b=0$, $r_0=1$ and both inward slots at both hinges. This does not rely on an overrun elsewhere: the only central overrun in 2122 required selected seams. The passing alternative lies strictly past the radial direction by polygon order, and the radial position itself has separation $\sigma<w$.

## Angular comparison and the panel saving

The triangle with sides $D,1,w$ gives $\sin t_*=w/(2D)$ and $D-\cos t_*=w\cos\gamma$ using $p=w^2+\sqrt3w$. Its reflected choice of side is fixed by $C$. Before the radial direction, $t_*<a<\beta/2\le\gamma$. With $PV=d$, choosing $y\ge x$ gives $x^2(1-x^2/2)\le p$ by monotonicity in $\beta$, so $x<.315$. The sine difference then exceeds $2.73\sigma$, whereas the derivative bound for $\gamma-\arccos\sqrt{D^2-1/4}$ is below $2.6$. This yields $CY_*^2<1-p$. For $PV=1$, strict triangle inequality gives $x>\sigma$, so interpolation at the radial point gives $\delta<2\sigma-\sigma^2$. At $a=t_*$ the two positions have the same transverse coordinate; increasing $a$ reduces their separation. These are strict bounds without treating $Y_*$ as a site.

Each actual competing ray has $t>t_*$ by $QY\ge m>w$. The $PY$ comparison (including the unit polygon target) gives $t<t_C$ unless $PV=1$ and $\rho\le\delta$. In the remaining reversed case $\rho\in(w,\delta]$ gives $t_C\ge\gamma$ by monotonicity up to $\sqrt p$. For $A=\arccos((1+\delta)/2)$, the test $2w\cos(A-\gamma)-\delta-w^2$ decreases up to $b=2\sigma-\sigma^2$. I re-expanded the expression at $b$ after multiplication by $2D$ and checked the radical bound: the difference of squares is $b^2(2-2b-b^2)/3>0$. With $w^2<(4/3)\sigma^2-.35\sigma^3$, $p+w^2<2.11\sigma$ and $p-w^2<2\sigma$, the stated lower estimate leaves $.59\sigma^3$. This covers $\rho=\delta$ as well.

On the panel a nonlast inward single before the radial direction pays no outer tie, flank, transfer or mark. Its removal is from that account only. If it is last, it is the sole outer position by strict decrease of the distance from $P$; the comparison just checked kills the opposite ties and, with the two-radial-step alternative, the flank. The absent seam bounds the remaining leaf flank by its single count. At saturation there is room for the half-credit. At an unsaturated strip the arm losses pay the ordinary mark and possible reciprocal; an active leaf mark instead removes the leaf list and the cut passing contact. At an empty vacancy the sole $Q$-single cannot receive on its wing; a leaf receipt excludes its single mark, and a junction mark excludes both transfers and single marks. An active marked leaf empties its list, and the other junction is absent here. These checks give one actual spare without requiring a credit at the neighboring component.

## The last two jumps

If both positions are beyond radial and $PV=1$, reflect to put $y\ge x$. The sine equations and the strict tilt give $\tan s>\tan\gamma$, so $y^2-y+p>0$. The bound $y\ge\sqrt{p/2}>2p$ eliminates the small root, and $.896^2-.896+.093<0$ implies $y>.896$. In particular each hinge spends more than $7/8$ radians internally. I checked the numerical guards with rational arithmetic, including $.551-.551^3/6>.5225$, $1-.578^2/2>.83$, $1+2(.896)(.54)(.83)>1.8$, and $2.045(1+1/.896)-1.8<2.54$. The bound $d^2-y^2<p(1+1/y)-\delta$ follows by multiplying $1-y<p/y$ by $1+y$.

For the chosen next ordinary turn the two crossed lengths bounded by one give $A>.97\sigma$ and $-A\cos\omega+B\sin\omega>.97\sigma$. Thus $\omega\le\pi/4$ would imply $B>A+1.37\sigma$. The chord test then yields $UR'^2-y^2>(.55\cdot.97+1.55\cdot1.37)\sigma>2.65\sigma$, impossible. The two chosen turns are distinct even if they touch the same regular component. The cost $7/4+\pi/2$ exceeds the half-turn. This proves $m\le w$.

Finally 2122's pin deletion and case 1 of 2120 supply rarity only under the additional test $\delta/m+m>\sqrt3$ in this argument. Since $\sqrt3w-w^2=p-2w^2$ and $\sigma<w$, the whole closed band claimed is sufficient. Equality at $m=w$ and $\delta=p-2w^2$ is not covered by that test.

Signed by an independent internal referee, 2026-12-13.
