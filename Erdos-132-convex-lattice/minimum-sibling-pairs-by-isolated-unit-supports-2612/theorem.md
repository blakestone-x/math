# Paying minimum sibling pairs by isolated unit-supported sites

Let a finite set of $n$ distinct planar sites have at least three distances. Normalize the largest three distinct distances as $D>1>d$, write $m$ for the smallest, and put
$$
   \sigma=D-1,\quad p=D^2-1,\quad \delta=1-d^2,\quad
   w_*=\sqrt{D^2-1/4}-\sqrt3/2.
$$
Multiplicity $\mu$ counts unordered pairs. The diameter graph on these sites has an edge for every pair at $D$. Let $A$ be the diameter endpoints and $B$ all other sites. A **support** of $Y\in B$ is any site at distance one from $Y$; it need not be active (in $A$). We assume **every** $Y\in B$ has some support. Unit pairs inside $B$ are unrestricted. A sibling pair at $O$ consists of two distinct degree-one diameter neighbors of $O$.

**Theorem.** Suppose the diameter graph is a forest, $D<5/4$, $m\le w_*$, and $\delta\ge\sigma$. If at most one unordered sibling pair at each $O$ is at $m$, then $\mu(m)\le n$.

In particular this includes arbitrary diameter **path** forests, even with any number of three-vertex components. There is no restriction on the number of components or on the sign of any multiplicity surplus. A selected seam (a point in $B$ at unit distance from two distinct diameter mates of one pivot) guarantees $m\le w_*$ by [2106 §1][2106]. The theorem does not assume every sibling distance exceeds $w_*$, the separation condition of [2106, Theorem 1][2106].

**Three-leaf extension.** With the same forest, support and scale hypotheses, if in addition $\delta/m>D$, one component may be a three-leaf star with **two** sibling pairs at $m$. The per-pivot condition still holds everywhere else.

In both statements the diameter itself is rare by acyclicity. It is distinct from the minimum.

## 1. Minimum-degree accounting

The following local facts are the pairwise and supported-layer arguments of [2106 §§1–2][2106], not an application of its global separation hypothesis.

1. A minimum pair in $A$ must be siblings. Indeed if two actives do not share a mate and are not mates, the two inequalities from the Ptolemy and projection cases there give separation at least $p$ or $p/D$, both $>w_*$. With a common mate but at least one nonleaf, the three-edge path test there gives separation $>w_*$. The forest assumption supplies the triangle and four-cycle exclusions in those comparisons.
2. Each active has at most one minimum neighbor in $B$. At an active with a diameter mate the direction to such a neighbor has cosine at least $(p+m^2)/(2Dm)\ge\sqrt{1-1/(4D^2)}>\sqrt3/2$ against the direction to the mate. Two such neighbors would be strictly closer than $m$.
3. The minimum graph induced on $B$ has maximum degree two. Each unit support witnesses its supported site at radius one and sees **all** of $B$ within one, whether the support is in $A$ or $B$. Thus the supported-layer angle argument in §2 there applies: $m\le w_*<.28$ and $1+(1-m)^2+(1-m)>D^2$.

Write $a=|A|,\ b=|B|$, let $U$ be the number of actives without a minimum neighbor in $B$, and let $V$ count vertices isolated in the minimum graph on $B$. The last two facts give
$$
              \mu(m)\le e_A+(a-U)+(b-V),                       \tag{1}
$$
where $e_A$ is the number of internal minimum pairs of $A$. The task is to pay for $e_A$ without presuming it vanishes.

The numerical estimates used below are
$$
  m\le w_*=\frac{p}{\sqrt{D^2-1/4}+\sqrt3/2}
        <\frac{3\sqrt3}{4}\sigma<\frac32\sigma,\qquad
  2m^2<\frac{27}{8}\sigma^2<\sigma\le\delta,\qquad
  D-d=\sigma+\frac{\delta}{1+d}>\frac32\sigma>m.              \tag{2}
$$
Here $D+1<9/4,\ \sigma<1/4$. In particular if $O\in A$ has a minimum neighbor $Y\in B$, then **every** diameter mate of $O$ is at unit distance from $Y$: its distance is at most one and at least $D-m>d$. Thus $O$ has at most two mates, by intersecting the two distinct circles centered at $O,Y$ of radii $D,1$.

## 2. Isolation when the two opposite short distances agree

Let $L,R$ be a sibling pair at $O$ with $LR=m$, and suppose $OY=m$ for $Y\in B$. Then $LY=RY=1$. Put $F(x)=\sqrt{1-x^2/4}$, $H(x)=\sqrt{D^2-x^2/4}$, and $\rho(x)=H(x)-F(x)$ for $0\le x\le1$. The two centers $O,Y$ are on the same side of $LR$, since $H(m)+F(m)>m$. Thus
$$
  m=\rho(m)>\rho(0)=\sigma,\qquad
  p=m^2+2mF(m),\qquad mF(m)=\sigma-\tfrac12(m^2-\sigma^2)<\sigma. \tag{3}
$$
The strict increase of $\rho$ follows from $\rho(x)=p/(H(x)+F(x))$. The last strict inequality in (3) is the gain over a projection test using only the diameter.

We claim $Y$ is isolated in the minimum graph of $B$. Suppose $YZ=m$ with $Z\in B$.

* If $LZ=1$, then
  $$
         |RZ^2-1|=|2(R-L)\cdot(Y-Z)|\le2m^2<\delta,
  $$
  so $RZ=1$ too. But the two distinct unit intersections for $L,R$ would be separated by $2F(m)>m$. The same holds with $L,R$ exchanged.
* Otherwise $LZ,RZ\le d$. Take any support $T$ of $Z$, which exists by hypothesis, possibly in $B$. We must first exclude a possible **additional** common support at $T$. We have $T\ne O$ since $OZ\le2m<1$, and $T\notin\{L,R\}$. The leaves $L,R$ give $TL,TR\le1$; also $TO\le1$ since $O$ has exactly the two mates $L,R$ by (2). In a frame with $L,R=(\mp m/2,0)$ and $O,Y$ above, $T$ has height at most $F(m)$, so $YT<OT\le1$. In fact $YT\le d$.
  
  Set $Y=0,\ Z=m e$ with $e$ unit. The two supports $L,R$ of $Y$ satisfy $e\cdot L,e\cdot R\ge(m+\delta/m)/2$, by subtracting squared distances to $Z,Y$. Conversely $e\cdot T\le(m-\delta/m)/2$. Writing $M=(L+R)/2$ gives
  $$
     \delta/m\le |M-T|\le\sqrt{1-m^2/4}=F(m),
  $$
  where the upper bound is the parallelogram identity using $TL,TR\le1$. This contradicts (3) and $\delta\ge\sigma$.

Different such pivots cannot charge the same $Y$. They each have exactly two diameter mates, both leaves, so their four distinct leaves have pairwise distances at most one. On the unit circle around $Y$ their directions lie in an arc of length at most $\pi/3$: unwrap relative to any one ray within $\pm\pi/3$ and apply the same separation bound to the two extremes. The two pair-midpoint rays lie strictly inside this arc, since each pair has positive span. The corresponding pivot rays from $Y$ are opposite those midpoint rays by the same-side height formula. Hence they differ by strictly less than $\pi/3$ on the circle of radius $m$ about $Y$, contradicting minimality.

Pay for a minimum sibling pair by its pivot in $U$ when possible, and otherwise by its isolated vertex in $V$ just proved. With at most one pair per pivot this gives $e_A\le U+V$. Equation (1) proves the theorem.

## 3. The extra three-leaf star

Assume $\delta/m>D$. First observe a useful boundary fact independent of the star. If two members $Y,Z$ of $B$ are at $m$, they share a unit support. Otherwise take any support of each. Relative to the other endpoint both supports have distance at most $d$. The same subtraction along $YZ$ would separate these supports by at least $\delta/m>D$.

Let $K'=\bigcap_{T\in S}\overline B(T,1)$, where $S=A\cup B$ is the original set. Each member of $B$ lies in $K'$ and on its boundary by the support hypothesis. With at least two distinct members of $B$, $K'$ has interior: their midpoint is strictly within each disk by strict convexity. For a minimum pair in $B$ take a common unit support $T$. The short arc of its unit circle between the pair lies on $\partial K'$, and its open part is strictly inside every **other** disk. Indeed each other disk cuts that circle in an arc shorter than a semicircle containing both endpoints, so also the entire short arc, strictly on its interior. No other member of $B$ is on this short arc, as its distance to an endpoint would be below $m$. Thus for $b\ge3$ each minimum edge joins consecutive vertices in the cyclic boundary order. A cycle then requires every consecutive pair and covers the whole boundary by these arcs; with at least three vertices the empty-between arc for each consecutive pair is unique. In particular if $\partial K'$ has a point outside $B$ tight at two different centers, the minimum graph of $B$ is a forest. This conclusion holds trivially for $b\le2$.

Now let $O$ have precisely the three leaf mates of the exceptional star. They lie on a short arc of their diameter-radius circle (their pairwise distances at most one bound their angular span by $2\arcsin(1/(2D))<\pi/3$). If two pairs realize $m$, the leaves in angular order are $L,P,R$ with $LP=PR=m$ and $x=LR\le2m$. The pivot has no minimum neighbor in $B$ by the last assertion of (2). Use it to pay for one of these pairs. All other pivots use §2.

In the coordinates $L,R=(\mp x/2,0)$ and $O=(0,H(x))$, take $Y=(0,F(x))$. The middle leaf is $P=(0,H(x)-D)$ by equal spacing on the short arc, so $PY=D-\rho(x)<1$. Also $OY=\rho(x)\le w_*<1$. Every other site except $L,R,O,P$ is within one of all of $L,R,O$, since this is a star component. Its height is at most $F(x)$, so it is strictly closer to $Y$ than to $O$. Hence $Y\in\partial K'$ and exactly $L,R$ are tight there, regardless of whether $Y$ was a site.

If $Y\in B$, it is isolated in the minimum graph on $B$. Any minimum neighbor would share one of $L,R$, and the other squared distance then differs from one by at most $2xm\le4m^2<\delta$. Indeed $4w_*<D$ is equivalent to $15D^2-4\sqrt3 D-16<0$, which holds by monotonicity up to $D=5/4$ (there the value is $119/16-5\sqrt3<0$). Thus both supports are shared, impossible since $2F(x)>m$. This isolated vertex is not already charged by §2, since its only two supports are the exceptional leaves. It pays the second pair.

If $Y\notin B$, the boundary fact gives a forest in $B$. Let $V'$ be the **set** of isolated vertices already charged in §2. If $B\setminus V'$ is nonempty, the internal minimum count of $B$ is at most $b-|V'|-1$ by deleting those isolates, giving the extra unit needed in (1) with $|V'|$ in place of $V$. If $B=V'$ (including the empty case), then $L$ has no minimum neighbor in $B$: such a neighbor would be unit at $O$ by (2), but each charged witness in §2 has only its two leaf supports. Indeed the same height comparison there applies to every other site except its pivot, which is itself at distance $m<1$. The leaf $L$ has not been charged as a pivot. Its unused incidence now pays the last pair, completing the extension.

## Scope and checks

This is a minimum-distance argument, not a third-rank bound. It allows inactive-to-inactive unit pairs and does not use any claim that a supported isolate has an active support. It does not address unsupported isolates, arbitrary multiplicities of tied sibling pairs, or the unrestricted planar conjecture. The accompanying integer/rational checks are auxiliary arithmetic and accounting checks, not a search over configurations. Run `python3 -IB verify.py`.

[2106]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md
