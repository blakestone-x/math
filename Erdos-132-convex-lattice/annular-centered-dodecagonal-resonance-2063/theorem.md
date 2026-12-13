# Rigidity at the centered dodecagonal resonance

Let $n\ge19$ distinct points of the plane include $O$. Normalize the least positive length to $1$, put
$$
           c=\sqrt3/2,\qquad d=\sqrt{2+\sqrt3}=2\cos15^\circ,
$$
and suppose **all** other points have radii in $[d,d+c]$ about $O$, with at least one at radius $d$. Assume the second distinct length is $d$.

**Theorem.** If more than $n$ unordered pairs are at distance $1$, then $n=19$ and the noncentral set consists, up to a rigid motion, of

* the twelve vertices of a regular unit-side dodecagon centered at $O$,
* the six outward equilateral apices on alternating sides.

Consequently there are always two different positive lengths each occurring on at most $n$ pairs under these radial and rank assumptions. This is the center-tie case excluded by [2061](../annular-dodecagonal-resonance-2061/theorem.md), not an unrestricted assertion about [Erdős #132](https://www.erdosproblems.com/132). In particular we do **not** assume a rarity bound on the second length or use the absence of center pairs at that length.

## 1. Which angular estimates survive a center tie

Put $N=n-1$. Assume the unit length is nonrare. We use the local geometry and compressed angular estimate of 2061, with the following precise transfer.

* All unit pairs are noncentral, and all noncentral radii have minimum $r=d\in(1.60,1.96]$. The rays are distinct. Every noncentral unit chord spans at most two gaps of the cyclic order on its minor arc and every two-gap one is the base of an equilateral triangle on three consecutive rays, called an **ear**. Different ears are vertex-disjoint; the two possible extra unit steps at the base endpoints are along the outward triangle symmetry axes, called **spokes**. These facts of 2061 §1 use the width, the lower radius and the absence of lengths strictly between $1,d$, not the number of $d$-pairs. In particular they use no center edge. We omit the entire missing-flank count from that section: the deduction of a full ear there would not be justified here.
* In 2061 §2 we use the base coordinates and the direction of a unit link joining two ears. We do **not** need its radius cap from a full ear since here $r=d$ is given.
* Delete the middle rays (apices) of the $t$ ears from the cyclic list. Each base is now a gap; call every other remaining gap a link. A link is an original gap. Its type $k=0,1,2$ counts its endpoints belonging to ears. Let $j_k$ count nonunit links of type $k$, and $h$ unit links of type 2, called shared links. The angular bound of 2061 §3, first row, holds also for $N=18$. Indeed $t\le N/3$, so even here the compressed list has at least twelve rays, and there is no unit chord over two consecutive compressed gaps: a unit skip on the original list has its apex deleted and the complementary arc has too many gaps. The ordinary-step angle bound uses only that such a nonunit chord has length at least $d$. All the numerical guards are in 2061 §5.

For clarity the resulting version of (5) of 2061, in milliradians, is
$$
             2000\pi\ \ge\ 355N+5t-113h+50j_0+82j_1+114j_2.          \tag{1}
$$
Each base was given $489$, each link requested $355+113k$, with $113$ subtracted at a shared link. Thus every unit spoke, shared or not, was credited with $468$ in (1). If a type-zero unit link has too little angle, it can cost a neighboring nonunit link at most $355-210=145$ at the adjacent non-ear endpoint, as in 2061 §3. Even after every possible such payment, type $k$ nonunit links of angle at least $695$ retain the displayed surpluses $695-355-113k-145(2-k)$. These are local credits, usable independently of improvements to base and spoke angles.

For $N\ge20$, (1) is impossible since $h\le t\le N/3$ gives at least $319N$ on the right. At $N=19$ we have $h\le4$: otherwise a cycle filling all sites by ears would force $3\mid19$, or a chain of six consecutive ears joined by shared links would close by one more unit step (2061 §2), with the remaining ray forcing a further unit skip sharing a vertex. Hence the right side would be at least $355\cdot19-108\cdot4=6313$. We conclude $N=18$, and now $h\ge2$ from (1).

## 2. A linked pair pins the center to within $.077$

Take a maximal run of $\ell\ge2$ consecutive ears joined by shared links, or the whole cycle if it consists of ears joined this way. The bases and intervening steps follow successive sides of a regular unit dodecagon, since the direction turns left by $30^\circ$ at each such step in counterclockwise order (2061 §2). Any additional unit spoke at either end of a noncyclic run extends this same polygon by one more edge. Its circumradius is $1/(2\sin15^\circ)=d$. Denote its center by $C$. Its apothem is $1+c$; each apex lies at distance $a=1+2c$ from $C$, on the outward base-midpoint ray.

Let $z=|OC|$. In the coordinates of 2061 §2, relative to $O$ the first base midpoint is $(v,-x)$ with $|v|<.28$, $1+c=\sqrt{d^2-1/4}\le x\le d$, and $C=(v,1+c-x)$. This gives $z<.30$. Suppose $z>0$. Write $e=(C-O)/z$. For every dodecagon vertex of the run written as $C+d w$, $|w|=1$, the radius floor $d$ gives
$$
                 e\cdot w\ge -z/(2d)>-.08 .                      \tag{2}
$$
For just the first two ears the first and fourth vertex rays from $C$ lie at $-45^\circ,45^\circ$ relative to the central direction between them. Thus $e$ lies within $50^\circ$ of that direction: both angular differences are below $95^\circ$ by (2), using $\sin5^\circ>.08$. The two apex rays from $C$ are at $\pm30^\circ$, so one has unit direction $w'$ within $30^\circ$ of $e$. Project its radius vector from $O$ on $w'$:
$$
                d+c\ \ge\ |C+a w'-O|\ \ge\ a+cz .
$$
It follows that $z<.077$, since $d<1.932$ and $1+1.077c>1.932$. The trigonometric comparison at $5^\circ$ follows already from $\sin x\ge x-x^3/6$ in radians and $3.14<\pi<22/7$.

This gives two useful improvements.

1. Every base or unit spoke of this run has endpoints of radii between $d$ and $d+.077$. Its minor angle exceeds $.500$ radians. Indeed
$$
         \sin^2(\theta/2)\ge\frac{1-.077^2}{4(1.932+.077)^2}
                       >.248^2>\sin^2(.25),
$$
where the last bound follows from the alternating Taylor polynomial through degree five. The gap width is at least this minor angle.
2. If $\ell\ge4$, then $C=O$. In fact eight consecutive vertex rays would have to lie in the open arc of width $190^\circ$ around $e$ by (2), whereas they require at least $210^\circ$ (their largest complementary gap is $150^\circ$). Thus in such a run each base and internal step has angle at least $\pi/6>.523$ radians.

## 3. The cyclic budget forces the entire polygon

Suppose $h<t$. Then the shared links form disjoint linear runs, counting isolated ears as runs of length one. Indeed a cycle of shared links could only occupy the entire cyclic list. Let $g\ge1$ count only the runs with at least two ears. These runs contain $h+g$ ears, since each run of length $\ell$ contains $\ell-1$ shared links.

Improve (1) for each such run. We gain $11$ on each base and $32$ on each shared link. We may also allocate $32$ at each of the two exterior incidences. At a unit spoke this uses the angle improvement of §2; otherwise it uses the retained $82$ or $114$ on a nonunit link. A nonunit link can face two such requests only if of type 2, and then $114\ge64$. A unit exterior spoke cannot have two requests since that would join the runs. This remains true across the starting position in the cyclic list and for a nonunit link closing a single run. Discarding all unused surpluses, the improvement over the first three terms in (1) per run is at least
$$
                     11\ell+32(\ell-1)+64=43(\ell-1)+75 .
$$
If any run has length at least four we gain a further $23\cdot7=161$ from its first four bases and three intervening steps. Denote this condition by $J=1$, otherwise put $J=0$. Thus
$$
                  2000\pi\ \ge\ 6390+5t-70h+75g+161J .          \tag{3}
$$
Here $2\le h<t\le6$, $g\ge1$, $h+g\le t$. If $J=1$ then $h\le5$ and $t\ge4$, giving at least $6390+20-350+75+161=6296$. If $J=0$ then $h\le2g$ and $h+g\le6$ imply $h\le4$. For $h=2$ the bound is at least $6390+15-140+75=6340$. For $h=3$ or $4$, $g\ge2$ and $t\ge h+2$, giving at least $6390+10-65\cdot4+150=6290$. All exceed $2000\pi$ (use $22/7$).

It follows that $h=t$. Every ear links to the next one; no unused site intervenes, so $3t=18$. This is the entire regular dodecagon with alternating apices, with $C=O$ by §2.

## 4. A different rare length

The six apices form a regular hexagon of radius $a=1+\sqrt3$. Its chord of angular size $120^\circ$ has length
$$
              \sqrt3\,a=3+\sqrt3>a+d ,
$$
since $d<2$. Thus it occurs only among the apices and has exactly six pairs. It is shorter than the diameter $2a$. This proves the two-rare assertion in the rigid case; if the unit length is already rare use it and the diameter (rare and larger than two by 2061 §1).

The rigid case is real: the radial width $a-d$ is less than $c$, the dodecagon gives unit edges and the other unit pairs join each apex to the endpoints of its base, for 24 unit pairs. Within the polygon the next chord is $d$; from an apex the next vertex angle is $45^\circ$, giving squared distance $a^2+d^2-\sqrt2\,ad=d^2$ since $a=\sqrt2\,d$. The center radii and within-hexagon lengths are at least $d$. Thus even both first ranks can be nonrare (already the twelve center-to-polygon pairs and twelve polygon second steps have length $d$). The proof uses no external case search.
