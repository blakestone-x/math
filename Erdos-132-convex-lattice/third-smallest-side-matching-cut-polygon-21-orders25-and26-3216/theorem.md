# Third-smallest sides in the matching 21-site cut polygon (3216)

Let $S$ have $n=25$ or $26$ distinct planar sites. Normalize the three largest lengths to $D>1>d$. A length is rare if at most $n$ original unordered pairs attain it. Write $m,\ell,\tau$ for the three smallest distinct actual lengths, in increasing order. Let $A$ be the original diameter endpoints (actives), $C$ the endpoints of original unit pairs between diameter isolates (cuts), and $H$ the polygon on $A\cup C$.

**Theorem.** Suppose $m\ge\sqrt{D^2-1/4}-\sqrt3/2$, $|A|+|C|=21$, the cuts form a nonempty matching, and a true diameter-component jump is vacant. Suppose there are at least three edge-bearing components, one with a retained path of order at least eight after suppressing only original strictly intermediate fan leaves in the description. If an original active–active side of $H$ has length $\tau$, then $S$ has two distinct rare distances.

The theorem isolates the third-rank-side alternative. The rank-two side alternative, shared cuts, and all-occupied configurations are not part of this proof.

## 1. Original structural input

Suppose failure. Use the exact matching-cut structure theorem [3214][matching] on this original polygon. The twelve actual lengths are $\lambda_1=m<\lambda_2=\ell<\lambda_3=\tau<\cdots<\lambda_{10}=d<\lambda_{11}=1<\lambda_{12}=D$. At each occupied jump there is exactly one cut. Its short and long open sides have nine and ten vertices respectively. All four actual arms of every cut are unit, and both original same-shore extremal chords at that cut are $d$. The cuts reflect their own four real terminal neighbors across the cut line. Hence at any terminal edge $AB=D$ of the cut, writing $U$ for the cut endpoint close to $A$, $V$ for its partner close to $B$, one has
\[
  a=UA,\ b=VB\in\{m,\ell\},\quad UB=VA=UV=1,\quad
  p-\delta=a^2b^2,\quad
  p=2ab\cos(\arcsin(a/2)-\arcsin(b/2)),                            \tag{1}
\]
where $p=D^2-1$ and $\delta=1-d^2<p$. In particular $\delta=2ab\cos(\arcsin(a/2)+\arcsin(b/2))$. All genuine marked switches use the same unordered side type, either $\{m,\ell\}$ or $\{\ell,\ell\}$, and the cut side-product type is strictly below the mark's type in the ordered list $m^2,m\ell,\ell^2$. For a switch of sides $z_1,z_2$ the real mark identity is
\[
 p=2z_1z_2\cos\bigl(\arcsin(z_1/(2D))+\arcsin(z_2/(2D))\bigr).
                                                                    \tag{2}
\]
The strict bounds from [3214][matching] give $\ell/m<100/97$, $\tau/m<200/97$, $m/D<37/200$, and $D^2<6/5$. The last also follows from its six-induced-edge bound $p/D^2\le(2-\sqrt3)/4$.

Every vacant jump has an actual $\tau$ base, and all these bases lie on the common short open arc of every cut. Every index interval in a closed short arc that contains a genuine interior $\tau$ side but not both cut endpoints has length $\lambda_{k+2}$ when its span is $k$. In particular this assertion holds at either one of the genuine cut endpoints, not only in the open arc. Occupied jumps form one consecutive block of the component cycle. Write $h$ for the number of nontrivial components, $q$ for the occupied count, $\beta$ for the multiedge count, $b$ for genuinely missing original active marks or vacant legs, $u$ for originally suppressed fan leaves, and $i$ for pins. Then $h=3,4$, $1\le q<h$, and
\[
           |A|=21-2q,\qquad
           \beta+u+b+i\le h-1 .                                  \tag{3}
\]
We use the sharper short-shore populations of [3214 §7][matching] only as stated and explicitly check their surviving options below. In both $h=3$ and $h=4$ at least one actual long-path switch is marked, hence (2) supplies a real scalar.

## 2. Fixed short-side exit obstructions

We first give computations only for true vertices of the original $S$, using original type and arm information from §1. Throughout, a terminal cut source $U$ sees the true short-side active $B$ at one, lies near the opposite true terminal active $A$ with $AB=D$, and the candidate short exit $X$ is the next short-side site farther inside the relevant component or next vacancy. Thus $U$ and $X$ lie on the same side of the line $AB$. Indeed in the cyclic order starting at $B$ along the short arc into its component, $X$ precedes the opposite cut endpoint $U$, which immediately precedes the opposite active $A$; reverse this order at the other terminal. For these comparisons put
\[
           r_x=(p+x^2)/(2Dx),\qquad c_x=\sqrt{1-r_x^2}.
\]
For $m\le x\le\ell$, $r_x<1/3$ since $p\le2\ell^2$ and
\[
     r_x\le\ell^2/(Dm)+\ell/(2D)
     <\bigl((100/97)^2+50/97\bigr)37/200<1/3.
\]
For $m\le x\le\tau$ the same argument with $\tau/(2D)$ at the second term gives $r_x<2/5$. Also $a,b<1/2$ and $\ell/(2D)<37/388<\sin(\pi/32)$.

**The same-side reciprocal comparison.** This applies at any true diameter $AB$ if $U$ and $X$ are on the same side of it, $UB=AX=1$, and $AU=x,\ BX=y$ lie in $[m,\tau]$. It does not require a cut line parallel to, or coincident with, $AB$. Set $A=(0,0)$, $B=(D,0)$, with $U=(xr_x,xc_x)$ and $X=(D-yr_y,yc_y)$ on the positive side (both positions follow by squared-distance subtraction). Then
\[
            UX^2=1-p-2xy(c_xc_y-r_xr_y)<1-p<d^2,                 \tag{4}
\]
since $r_x^2+r_y^2<1$. In particular an exit from the long-side terminal **leaf** $A$ into its genuine first four-site path $A,B,P,X$ cannot be $d$ if $AX$ is the actual first marked switch. An exit past the one short-side point of a true terminal **bare** edge cannot be $d$ if the real crossed leg $AX$ in the next vacancy is marked. If that exit is required to be $d$, charge the corresponding actual missing switch or the corresponding actual missing leg, respectively.

**No pivot-type short exit.** Suppose instead that $A$ is the terminal pivot and that the next short-side target $X$ is another true mate of $A$, with side $z=BX\in\{m,\ell\}$ (it is a consecutive original active side in that component). Put $A=(0,0),B=(D,0)$; actual $U$ is $(ar_a,ac_a)$ and $X=(D-z^2/(2D),z\sqrt{1-z^2/(4D^2)})$ on the same side. If $UX=d$, subtraction from $UB=1$ gives
\[
     \delta_{\rm exit}
        =2az\cos\bigl(\arcsin r_a+\arcsin(z/(2D))\bigr)
        =\delta .                                               \tag{5}
\]
The expression increases in $z$ on $(0,\ell]$: differentiating gives a positive factor times $1-\frac{z}{\sqrt{4D^2-z^2}}\tan(\arcsin r_a+\arcsin(z/(2D)))$, positive since both angles are below $\pi/8$ and the first fraction is less than one. At $z=b$ its angle is strictly larger than the strip angle $\arcsin(a/2)+\arcsin(b/2)$ in (1). To see this with signs, write $\sigma=D-1$. Since $\arcsin'$ is at least one and at most $2/\sqrt3$ on $[0,1/2]$,
\[
 \arcsin r_a-\arcsin(a/2)\ge
     \frac{\sigma(D+1-a^2)}{2Da}
     >\frac{\sigma b}{\sqrt3D}
     \ge\arcsin(b/2)-\arcsin(b/(2D)).
\]
The middle inequality follows from $a,b<1/2$. Thus (5) requires $z>b$, and hence $z=\ell,b=m$.

If the actual mark type is $m,\ell$, the lower cut tier is $m,m$, so $a=b=m$ and $p=2m^2$. Put $\alpha=\arcsin(m/(2D))$, $\eta=\arcsin(\ell/(2D))$ and $\rho=\arcsin r_m$. Then $\rho-\alpha\ge p/(2Dm)$ and $\sin(\alpha+\eta)\ge\sin(2\alpha)>(9/10)m/D$. Integrating sine between the two acute sums in (2) and (5) gives
\[
                 p-\delta_{\rm exit}>
                   (9/10)p m\ell/D^2>m^4=p-\delta ,
\]
contradicting (5); the strict last step uses $D^2<6/5$. If the mark type is $\ell,\ell$, put $y=\ell^2$ and $\gamma=\arcsin(\ell/(2D))$. Since $\ell^2<p$ (from $p\ge2m^2$ and $\ell/m<100/97$), $r_a$ decreases for $a\le\ell$, so (5) for fixed $z=\ell$ increases in $a$ up to $a=\ell$. At that maximum (2) gives $p=2y-y^2/D^2$ and $r_\ell=\sin(3\gamma)$, with $3\gamma<\pi/2$. Hence
\[
        p-\max\delta_{\rm exit}
            =2y(\cos(2\gamma)-\cos(4\gamma))
            =y^2(3-y/D^2)/D^2>y^2\ge p-\delta .
\]
Again (5) is impossible. This excludes an actual pivot-type short exit for either mark type, irrespective of any adjacent mark deficit.

**The short-centered true $P_3$.** A third relevant picture has $B$ the sole original short-shore active in a true $P_3$, with true long mates $A,A'$. Suppose the next vacancy leg $A'X$ is marked, $BX=\tau$, and both $U$ and $X$ lie on the same side of $BA$ as in the preceding comparisons. In the original cyclic order $A'$ lies beyond $A$ on the opposite side of $BA$. Put $B$ at the origin and $BA$ on the positive horizontal direction with $U,X$ above. The ray $BA'$ has angle $-\phi$, with $0<\phi\le2\arcsin(\ell/(2D))<\pi/16$ since $AA'$ is a true long fan side. By $A'X=1$, the angle of $BX$ is $\arccos r_\tau-\phi$: its sum with $\phi$ has positive cosine and is between zero and $\pi+\phi<3\pi/2$, so it must be below $\pi/2$. This angle exceeds $\pi/3-\pi/16>\pi/6$ since $r_\tau<2/5$. The angle of $BU$ is less than $\pi/6$ since $BU=1$, $AU=a<1/2$ and $U$ has positive horizontal coordinate. Rotate $X$ upward to the virtual point $X_0$ with $BX_0=\tau$ and angle $\arccos r_\tau$. This strictly increases its distance to $U$. But $AX_0=1$ by construction, so (4) gives $UX<UX_0<d$. Thus this short-centered fork cannot produce the required exit when its actual next leg is marked.

## 3. One occupied jump

When $q=1$, write the reference cut at indices 0 and 10; the short open arc is $1,\ldots,9$. There are at least two distinct actual $\tau$ bases (one per vacancy). Thus some is contained in each of the literal span-eight intervals $[0,8]$ and $[2,10]$. By §1 both original short exits $0$–$8$ and $10$–$2$ are $d$. Their targets are actual actives, since this is the sole cut.

For $h=3,\beta=1$ the occupied jump is between the two bare companions by [3214 §7][matching]. Both short exits then cross the two different vacant jumps adjoining those bares. By (4) they demand two distinct missing crossed legs, but (3) permits at most one. For $h=3,\beta=2$ we have $u=b=i=0$. The occupied jump touches either the long path or the one bare. A bare is impossible by the full-leg comparison. At a long-path terminal the first two short-side actives lie in that component. If the true opposite terminal $A$ is the pivot, its next short mate is excluded by (5); if $A$ is the leaf, the genuine first switch is marked and (4) excludes its exit. This disposes of $h=3$.

For $h=4,\beta=2$ the occupied jump is again between both bare companions and at most one debit is available, the same contradiction. The other $h=4$ possibility has $\beta=3,u=b=i=0$. If the occupied jump touches the bare or the long path, the preceding comparisons apply. Otherwise it is between the other two actual nonbare paths. In a path with at least two short actives, the actual exit inside that component is either through a terminal pivot of the opposite (long) side with its second true mate, or through its true terminal leaf and genuine first switch; these are the pivot and leaf cases above. In the latter case the second short site is the fourth vertex of the terminal path, since $A,B$ are its first leaf and pivot. If the path has only one short active it is a true short-centered $P_3$ (a connected component across the cut with just one short vertex is a star, and $u=0$). Its next vacancy leg is real and marked, contradicting the short-centered comparison. This proves the one-occupied-jump clause independently of the following multi-cut case.

## 4. Consecutive occupied jumps and the two forced exits

Choose any two successive occupied jumps bordering a component $T_0$ in the occupied block. Unwrap at the first cut so its endpoints are $(0,K)$ with $K=10$ or $11$, and use forward order in both shores. If $T_0$ has $A_0$ original active vertices in the first shore and $B_0$ in the second, the second cut has respective indices $(A_0+1,K+B_0+1)$: the original diameter word puts precisely this component's true actives in between on both shores. The cuts are disjoint and cross, so the second cut's two indices lie strictly in the two open arcs of the first, including when the old indexing wrapped. Its forward span is $K+B_0-A_0$, again 10 or 11. Here there are no intermediate cut sites because these are consecutive jumps.

If $B_0=A_0+1$, then $K=10$ and the second span is 11. The first short arc is $1,\ldots,9$, and the second short arc runs from its opposite endpoint through the cyclic wrap to $A_0+1$, giving common short vertices exactly $1,\ldots,A_0$. These all belong to $T_0$. If $A_0=B_0+1$, then $K=11$ and the second span is 10. The first short arc is $12,\ldots,20$, and intersecting with the second short one gives exactly $12,\ldots,11+B_0$, again within $T_0$. Neither interval can contain a genuine vacant base. Any larger imbalance already violates spans 10 and 11. Since a $\tau$ vacant base is present in every common short arc, $A_0=B_0=:f$. Interchanging the two shores if needed, we can now take $K=10$. Denote the cuts
\[
    C_0=(U_0,V_0)=(0,10),\quad C_1=(U_1,V_1)=(f+1,f+11),
\]
where the notation identifies their **actual** cyclic positions, not metric coordinates. The common short interval is $f+2,\ldots,9$.

The balanced intermediate component cannot be bare. Indeed if $f=1$, the short span-eight cross-cut chord $U_1V_0=2$–$10$ contains a genuine $\tau$ side and therefore is $d$. The bare diameter has ends at positions 1 and 11. The two near cut sites $U_1,V_0$ are on the **same** strict side of that chord by the cyclic order $1,2,10,11$, each unit to the opposite bare end by a true arm and at one of $m,\ell$ from its nearby end by (1). Applying (4) to those two original cut sites gives strictly below $d$, a contradiction.

For $f\ge2$ the two true inward short exits are $U_1$ at $f+1$ to the next inward second-shore active at $f+9$, and $V_0$ at 10 to the next inward first-shore active at 2. These are span eight in the respective short closed arcs, and each contains every common $\tau$ base. They are therefore both $d$. At a balanced actual path, if the nearby true opposite-shore terminal is a pivot, §2 rules out the exit. If it is a leaf, the next short-side active of that path is its true fourth vertex and $d$ requires its actual first switch to be missing. These tests do not regard the arms from the other cut as ordinary unit marks.

For $h=4,q=3$ there are two components between successive occupied jumps. Both must be balanced nonbares. But [3214 §7][matching] permits either only one nonbare or precisely $P_8$ plus a short-centered $P_3$ and two bare edges. The $P_3$ is unbalanced, so this is impossible. For $h=3,q=2$, the sole occupied-internal component is balanced nonbare. There cannot be only one nonbare: its original shores then have sizes $6,7$. Therefore $\beta=2$ and $u=b=i=0$; the balanced occupied-internal component is an actual path of even order at least four. The pivot/leaf test forces a missing switch, again impossible.

It remains $h=4,q=2$. The occupied-internal and vacancy-internal components are distinct (one each). If the long path is not vacancy-internal, the exact short-shore allocation in [3214 §7][matching] assigns four originals to it, two to the vacancy-internal component, and one to each of the other two. Therefore the occupied-internal balanced nonbare must be the long component itself and has four sites on each shore. It is a true $P_8$ with no hidden leaf in it. There is another nonbare since the vacancy-internal component has at least two short actives. Hence $b\le1$ by (3). But its two forced inward exits require both original first/last switches to be missing (or already contradict the pivot test); these are distinct in $P_8$. Impossible.

If the long path is vacancy-internal, its baseline is four on the short shore, and each of the other components initially gets one. There is precisely one extra short slot. The occupied-internal balanced nonbare uses it and so has two actives on each shore, an original $P_4$ (the other four-site tree is a star with unequal shores). The forced two inward $d$ exits either contradict the pivot test or require its single genuine switch missing. Thus $\beta=2,u=i=0,b=1$ by (3), and the long component, with only two other bare companions, is exactly an original $P_9$ by the original active count 17. Its four short-shore actives are the odd-index vertices $P_1,P_3,P_5,P_7$ of the path $P_0,\ldots,P_8$ in forward short-shore order; its five even-index vertices are on the other shore. It lies between the two actual vacancies, each a full original unit-leg trapezoid because the sole missing active flag is the $P_4$ switch. Both original vacant short bases have length $\tau$. This is the only remaining shape.

## 5. The last $P_9$ residue: rank saturation versus a single rotation

In the exact residue of §4 the consecutive occupied cuts have $f=2$, and are $(0,10)$ and $(3,13)$. The common short interval is $4,\ldots,9$. Write the actual short-shore portion as
\[
       U_1,\ X,\ P_1,\ P_3,\ P_5,\ P_7,\ Y,\ V_0
             \quad\text{at indices }3,4,5,6,7,8,9,10 ,
\]
where $X,Y$ are the short ends of the two true bares. The boundary bases $XP_1$ and $P_7Y$ both equal $\tau$. The exact full crossed legs are $XP_0=YP_8=1$ at their two vacancies.

All fan sides of the actual long path are two-step chords used by genuine marked switches (the only missing switch is in $P_4$), hence are at most $\ell$. Let $h_j$ be the positive half-turn of the next actual projective diameter direction along this path; by its fan chord each is $\arcsin(z/(2D))<\pi/32$. The local mark identity is $p/D^2=8\sin h_j\sin h_{j+1}\cos(h_j+h_{j+1})$ [2680 §2][turn]. This expression strictly increases in either positive angle in the indicated range, for example $\cot h_j-\tan(h_j+h_{j+1})>0$. As all the consecutive switches are marked, the half-turns alternate $u,v,u,v,\ldots$. Extend this alternating turn sequence **virtually** at the two ends, keeping diameter step length $D$. The positions of existing $P_0,\ldots,P_8$ do not change. Write $\theta=u+v<\pi/16$. After two directed graph steps, the directed step vector rotates by the same signed angle $2\theta$ at every index. Thus there is one ambient rotation $\mathcal R$ with $\mathcal R(P_j)=P_{j+2}$ for all integer indices: successive step vectors satisfy the rotated equality, which makes $P_{j+2}-\mathcal R_0 P_j$ constant for the linear rotation $\mathcal R_0$. Since $0<2\theta<\pi$, the corresponding affine map is a rotation about a fixed point. Each parity lies on its own circle about that center with step $2\theta$.

In particular the actual short quartet has consecutive side $z\in\{m,\ell\}$. Its two-step chord $P_1P_5$ exceeds $\ell$, since $2z\cos\theta\ge2m\cos(\pi/16)>\ell$. Its span two in a short open arc has rank at most four (extend to the whole eight-step open span), so it is $\tau$ or $\lambda_4$. If it is $\lambda_4$, the span-three chord $P_1P_7$ is exactly $\lambda_5$ by strict nesting and the analogous span-three upper rank. The virtual predecessor $P_{-1}$ of the short quartet on its circle would then have distances $\lambda_4,\lambda_5$ to $P_3,P_5$ respectively. The actual $X$ has the same distances by saturation of $XP_1=\tau$ in the corresponding real span-two and span-three intervals. Both points are on the same strict side of the line $P_3P_5$: $X$ by original convex order (these are consecutive actual sites), and the virtual predecessor by its ordered circular extension, which here uses only four steps and cannot wrap. The two-circle intersections force $X=P_{-1}$, contradicting $XP_1=\tau>z$. Consequently
\[
                                |P_1P_5|=\tau .
\]

The virtual $P_{-3}$ has $|P_{-3}P_1|=\tau$ by two short-circle steps and $|P_{-3}P_0|=1$ by the three-step mark identity along the virtual alternating extension. These are also the actual distances of $X$ to $P_1,P_0$. We verify the strict side in this two-circle comparison. In complex coordinates let the unit graph step $e_0$ from $P_0$ to $P_1$ be $-1$ and use $e_{j+1}=-\exp(2\mathrm{i}\epsilon h_j)e_j$ for the fixed sign $\epsilon\in\{1,-1\}$. Start the alternating sequence at $h_0=u,h_1=v$ and extend backward with $h_{-1}=v$. Then
\[
 \begin{split}
       P_3-P_1&=-2\mathrm{i}\epsilon D\sin v\,
                         \exp(\mathrm{i}\epsilon(2u+v)),\\
       P_{-3}-P_1&=2\mathrm{i}\epsilon D\sin v\,
                         \exp(-\mathrm{i}\epsilon v)(1+\exp(-2\mathrm{i}\epsilon\theta)).
 \end{split}
\]
Their imaginary signs are opposite, since $\cos(2u+v),\cos v,\cos(v+2\theta)>0$. Also $X$ is on the opposite side of the true diameter line $P_0P_1$ from $P_3$ by the actual cyclic order $X,P_1,P_3,\ldots,P_0$. Thus $X=P_{-3}$, not the other intersection. Reversing the actual path and the original order gives $Y=P_{11}$ by the identical argument and the real leg $YP_8=1$.

Finally, the real rank-saturated distances
\[
          U_1P_1=XP_3=\lambda_4,\qquad
          U_1P_3=XP_5=\lambda_5,\qquad
          U_1P_5=XP_7=\lambda_6
\]
are obtained from their literal spans two, three, and four through $XP_1$. The three anchors $P_3,P_5,P_7$ are noncollinear original sites, so $\mathcal R(U_1)=X$ and $U_1=P_{-5}$. But the original span-five chords $U_1P_7$ and $XY$ both have rank seven by their actual $\tau$ side. On the common virtual short circle they have, respectively, six and seven steps; their distances are $2r\sin(6\theta)$ and $2r\sin(7\theta)$ for its true radius $r>0$. They are strictly different since $0<6\theta<7\theta<\pi/2$. No virtual vertex here was treated as an original site without the displayed uniqueness comparison. This last contradiction eliminates the exact remaining shape. With §§3–4 it proves the theorem. $\square$

**Reproduction.** Run sha256sum -c 3216.sha256 and python3 -IB verify.py | diff -u replay.txt -. The certificate checks exact bounds, cyclic rank and population implications; the geometric argument is analytic.

## Immutable references

[turn]: https://github.com/blakestone-x/math/blob/7cbfdcfc5ed5a9086603866eb9c4156825648fc3/Erdos-132-convex-lattice/arbitrary-path-low-ratio-shoulder-2680/theorem.md
[matching]: https://github.com/blakestone-x/math/blob/044fa782bb1d6124ef6746adcaf8400321a9e48d/Erdos-132-convex-lattice/matching-cut-polygon-21-vacancy-orders25-and26-3214/theorem.md
