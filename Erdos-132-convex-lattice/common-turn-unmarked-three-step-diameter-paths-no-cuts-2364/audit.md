# Independent audit: unmarked common-turn paths without cuts

**PASS on the exact 2364 source below.** This is an internal nonauthor audit, not peer review or a formal verification. I supplied neither proof nor code for this packet. I previously reviewed 2357; it is a complementary scope reference **only**, not used for the argument here. The conclusion is a disjunction: one of ranks two, three and the minimum is rare, besides the diameter. The conditions retained are one active path with $L\ge6$, common two-step length $z<1$, no three-step mark and no unit pair between isolates.

SHA-256 in concatenation order:

    replay.txt   698a24f98e701b365a227272ce3104a94ff50758d9f5a9f5acd69a83c76eecca
    theorem.md   b4c12c2e2e4430d83f2f3e5e7350f7805bee28e89af96b32ad62cf8fff83f8c5
    verify.py    6e7ffbf5c81ab2587e2c0cdc20bc2b7a450320269627b8f8f0dd5450fc347e56
    aggregate    c969fc54556b3de1ff48de38a51f7f7f0bf85b1e44be2d5d39726c280485ef1a

The original replay matched exactly. I also rebuilt the short-order certificate using an independent cosine parameter and rational Chebyshev enclosures.

## Active phase and occupancy checks

Crossing of the two outside diameters in four successive vertices puts both outer vertices on one side of the middle line. This fixes the sign of the turn on every triple. At even step $j$ the induction starts from $Q>3$ and uses $Q>j-1$ to get $j\phi<\pi/2+\phi$. The strict $s_j<D$ removes the entire portion $[\pi/2-\phi,\pi/2+\phi)$, proving $Q>j+1$. Thus the even lengths increase and odd ones decrease over the required indices, and $2\rho\cos(3\phi)<1$ gives $\rho<1$ at $Q>5$. The only possible unit among active pairs is the largest even step, with multiplicity at most one for odd $L$ and two for even $L$. The two parity runs have $L-2$ internal gaps $2\theta$ and two positive gaps less than $\pi$. In particular zero is interior to the active hull and to $K$.

The radial formula follows by solving the tight unit equation in the nearest antipodal direction, and the inward seam displacement is $t=F_D(z)-F_1(z)$, $F_c(x)=\sqrt{c^2-x^2/4}$. Since triples of support centers are impossible for this polar order, unit richness gives $i\le j_0+e-L-1\le e-1$. This first forces an active unit and at least $L-1$ actual doubles, including a seam; it does not assume wholesale occupancy. The strict inequality between that active unit and $s_3$ gives $Q<e_*+3$. In the interval $(e_*+1,e_*+3)$ the numerator of $\cos\phi/\sin(e_*\phi)$ increases with $Q$ and the denominator decreases, giving $D<1/(2\cos(\pi/7)-1)<5/4$ by the cubic sign.

I checked [2106 Theorem 1](https://github.com/blakestone-x/math/blob/ca0d070b79a42cb3df27c51160fd61aa42c863af/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md) directly: the active graph is a forest with no sibling leaves, $m\le t<w$, and its supported class equals the boundary isolates by no cuts. Its active minimum-degree upper bound is one, no active-active minimum is possible, and $i=0$ suffices there to make the minimum rare. Therefore $i=1$, $e=2$, $j_0=L$, $L$ even. Both ordinary junctions as well as every seam are actual sites. No other restriction from 2106 is needed.

## Original third rank

The unit and seam distances give $\gamma D^2=1-t^2$, $F^2=D^{-2}+t^2(1-D^{-2})$ and $F^2-E^2=(1+\gamma)t^2>0$. The two actual endpoint-seam pairs at shift $L-2$ realize $F$, and $s_3$ is low, so $d\ge\max(F,s_3)$ on the original set. The lower even steps satisfy $s_j\le s_{L-4}<s_3$ because $Q>L-1$; the odd steps above three are strictly below $s_3$. Thus active-active, active-seam, active-ordinary and active-interior contributions are at most $L-3,2,4,2$ respectively. For the last two categories a noncentral point sees at most two active sites at any one distance by intersecting two circles; the only possible central site has $\rho<1/D<d$.

For active-single incidences, both neighbors in the antipodal order exhaust possible farthest nonsupports. The half-gap sum is at most $b+2\theta<\pi/2$. On negative offsets $r'/r>\tan\alpha$ makes the derivative of $r\sin(\beta+\alpha)$ positive, by the lower bound $\cos\beta/\cos\alpha$. On nonnegative offsets the derivative is positive directly. Thus each adjacent center gives at most one incident pair at $d$, for at most $2L$ pairs independently of the number of singles.

Every isolate disk of radius $d$ contains all actual doubles, hence all open support arcs strictly by short-arc clipping. The weighted active inequalities give $|T|^2\le1-\rho^2<d^2$. For $2\le j\le L-3$, if $P_jT<1$ then $X_j$ is strictly inside the isolate disk by interpolation; at equality the two seam bounds for $T$ lie at $E<d$ from $X_j$. The residual five actual sites give at most five internal pairs by the planar diameter count (a collinear set gives at most one). Summing gives $\mu(d)\le3L+10$ and $2L+1+s<3L+10$, i.e. $s\le L+8$.

## Minimum and complete arcs

The concentric disk of radius $r_0=1-\rho>1/3>m$ lies inside $K$, and the unit normal at each supported isolate strictly exposes it. If $q\ge5$ such sites were at $m$ from the interior isolate $U$, all those normals would have positive dot product with $U-O$ and fit in an open semicircle. At each site the strict supporting inequality places the normal in the open angular nearest-direction cell of the ray from $U$. In lifted cyclic order the span between first and last normals exceeds the span between the adjacent internal cell boundaries. Each successive ray gap is at least $\pi/3$, giving a lower bound $(q-2)\pi/3\ge\pi$, impossible. This includes $U=O$, when the dot product condition already fails.

For an internal minimum edge $XY$ of the supported layer, both normals point within $\pi/2$ of $X-O$ because $r_0>m$. The horizontal components have opposite strict signs. Hence $O$ is off the line, and in the coordinates with $O$ below it the specified lifts of their angles differ by less than $\pi$. A supported site above the line would force angular difference greater than the sum of the two base angles, at least $2\pi/3$ as $XY$ is shortest. The two unit normals would be more than $\sqrt3$ apart, whereas expanding their definitions bounds their distance by $D+m<1.53$. Thus all these minimum edges are sides, and at most $|B|$ occur. The active and interior bounds give at least $|B|-2$ such sides under minimum richness. Moreover $m<t$ would leave only the two path ends with possible active minimum incidences, by the midpoint lens of the two neighbors of each internal active. This gives at most $|B|+6\le N$ pairs. Hence $m=t$.

As every junction is occupied, each polygon side belongs to exactly one of the $L$ support arcs, so at least $L-2$ arcs are complete. Their successive equal chords advance in the same direction, through $2\arcsin(t/2)$, with at most $L+9$ steps, counting only the interior singles. For $L\ge14$ the lower bound on $\gamma z/t$ exceeds three already at $\sin\phi=11/91$ and $\sqrt3$ replaced by $17/10$. At least $L-6$ complete equal-half-gap arcs then need three singles each, contradicting $s\le L+8$. At the four smaller even orders the type populations $L-4,2,2$ force at least two distinct types to occur among the complete arcs.

## Checks of the interval argument

For the original sine-parameter verifier I checked the two necessary sign ranges, both terminal types with either order of their endpoints, and the full step loop $1$ through $L+9$. Its radial square roots are of nonnegative quantities on the physical range; reciprocal use requires a positive interval lower endpoint. The products enclose both signs by taking all four corners, the square roots round outward through integer comparisons and the zero clips only weaken necessary nonnegativity. The two children include their shared midpoint, and the depth assertion is not used as a rejection. It is safe to bisect on reaching two possible types before the end of the step loop.

My [independent check](independent.py) takes $w=\cos\theta$ in a rational enclosure of $(\cos(\pi/(L-1)),\cos(\pi/(L+1)))$ using $3.14<\pi<22/7$ and the quadratic and quartic cosine bounds. Set $A=2(1-T_{L-2}(w))=1/\rho^2$, with $T_j$ the Chebyshev polynomial. The radii divided by $\rho$ are
$$
 \frac{A-1}{\sqrt{A-1+c^2}+c}
$$
for $c=w$ or $c=\sqrt{(1-T_{L-j}(w))/2}$ with $j=1,3$. These square roots use positive half-gap cosines. With normalized radii $x,y,z$ the squared seam shift is $(1-x)^2/A$, and the endpoint squares use $4x^2(1-w^2)/A$ or the normalized law of cosines with $j=3,5$. The length of an $n$-step chain has square $2(1-T_n(1-t^2/2))$. I enclose $T_j$ by its rational midpoint value plus or minus $j^2$ times the input radius: $|T_j'|\le j^2$ follows from $|\sin(jt)|\le j|\sin t|$ and continuity. All arithmetic uses exact fractions and outward root or polynomial bounds, not sampling.

Run `python3 -IB independent.py | cmp - independent.txt` with the standard library and assertions. Across all four orders this covers 1,763 terminal intervals, with maximum depth 23. No interval allows two distinct types. The finite exclusion and the large-order argument together suffice for the scoped claim.
